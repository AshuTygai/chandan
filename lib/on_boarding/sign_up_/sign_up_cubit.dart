import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:english_with_chadan/on_boarding/sign_up_/sign_up_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(SignUpInitialState());

  void createUser(String email, String password, String userName) async {
    if (email.isEmpty || password.isEmpty) {
      emit(SignUpErrorState(errorMessage: "Email & Password cannot be empty"));
      return;
    }

    emit(SignUpLoadingState());

    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      if (userCredential.user != null) {

        String userUiD = userCredential.user!.uid;
        // sign up krte waqt ho gya sahi h aise log in krte waqt kr deta hu sahi h yeh baat ha aisa hi hai
        await Purchases.logIn(userUiD);

        FirebaseFirestore firestore = FirebaseFirestore.instance;
        DocumentReference docRef = firestore.collection("UserData").doc(userUiD);

        await docRef.set({
          "UserName": userName.toString(),
          "email": email,
          "password": password,
        });


        var prefes = await SharedPreferences.getInstance();

        await prefes.setString("userId", userUiD.toString());

        print("set value scuess");

        emit(SignUpSuccessState());
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        emit(SignUpErrorState(errorMessage: "Password is too weak."));
      } else if (e.code == 'email-already-in-use') {
        emit(SignUpErrorState(errorMessage: "This email already exists."));
      } else if (e.code == 'invalid-email') {
        emit(SignUpErrorState(errorMessage: "Please enter a valid email."));
      } else if (e.code == 'network-request-failed') {
        emit(SignUpErrorState(errorMessage: "No Internet"));
      } else {
        emit(
          SignUpErrorState(errorMessage: "Something went wrong : ${e.message}"),
        );
      }
    } catch (e) {
      emit(SignUpErrorState(errorMessage: "Unexpected Error : $e"));
    }
  }
}
