
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../on_boarding/forgot/email_adress.dart';
import 'forget_password_cubit.dart';

class ForgetPasswordFlowWrapper extends StatelessWidget {
  const ForgetPasswordFlowWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ForgetPasswordCubit(),
      child: ExistsEmailAddress(),
    );
  }
}
