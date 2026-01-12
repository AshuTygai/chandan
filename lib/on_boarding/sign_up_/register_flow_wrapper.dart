import 'package:english_with_chadan/on_boarding/sign_up_/sign_up_cubit.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../register/password.dart';

class RegisterFlowWrapper extends StatelessWidget {
  const RegisterFlowWrapper({super.key , required this.email , required this.userName});
  final String email ;
  final String userName;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignUpCubit(),
      child: PasswordScreen(email: email.trim(), userName: userName,),
    );
  }
}

