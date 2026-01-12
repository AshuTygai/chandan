import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'forget_password_state.dart';

class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  ForgetPasswordCubit() : super(ForgetPasswordInitialState());

  // event

  void sendPasswordEmail(String email) async {
    emit(ForgetPasswordLoadingState());
    try {

      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      emit(ForgetPasswordSuccessState());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        emit(ForgetPasswordErrorState(errorMessage: "Email not registered"));
      } else if (e.code == 'invalid-email') {
        emit(ForgetPasswordErrorState(errorMessage: "Invalid email address"));
      } else if (e.code == 'too-many-requests') {
        emit(
          ForgetPasswordErrorState(
            errorMessage: "Too many attempts, try later",
          ),
        );
      } else if (e.code == 'network-request-failed') {
        emit(ForgetPasswordErrorState(errorMessage: "No internet connection"));
      } else {
        emit(ForgetPasswordErrorState(errorMessage: "Something went wrong"));
      }
    }  catch (e) {
      emit(ForgetPasswordErrorState(errorMessage: "Unexpected Error : ${e}"));
    }
  }
}


 