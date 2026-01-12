
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'log_in_state.dart';

class LogInCubit extends Cubit<LogInState> {
  LogInCubit() : super(LogInInitialState());

  // events

  void logInProcess(String emailAddress, String password) async {

    emit(LogInLoadingState());
    try {
     UserCredential userCredential =      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailAddress,
        password: password,
      );

      if(userCredential.user != null){
        var data =   userCredential.user!.uid;
        var prefes = await SharedPreferences.getInstance();
          await prefes.setString("userId", data);
          await Purchases.logIn(data);
      }
      emit(LogInSuccessState());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        emit(LogInErrorState(errorMessage: "No user found for that email."));
      } else if (e.code == 'wrong-password') {
        emit(LogInErrorState(errorMessage: 'Wrong password'));
      } else if (e.code == 'network-request-failed') {
        emit(LogInErrorState(errorMessage: "No Internet"));
      } else {
        emit(
          LogInErrorState(
            errorMessage: "Login failed : Please check your email and password",
          ),
        );
      }
    } catch (e) {
      emit(LogInErrorState(errorMessage: "Unexpected Error : ${e}"));
    }
  }
}

