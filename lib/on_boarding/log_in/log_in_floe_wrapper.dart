


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../log_in/log_in_cubit.dart';
import 'log_in_screen.dart';

class LogInFlowWrapper extends StatelessWidget {
  const LogInFlowWrapper({super.key,});


  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LogInCubit(),
      child:  LogInScreen(),
    );
  }
}


