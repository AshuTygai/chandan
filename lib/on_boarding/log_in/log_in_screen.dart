import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';

import '../../forget_password/forget_password_flow_wrapper.dart';
import '../../log_in/log_in_cubit.dart';
import '../../log_in/log_in_state.dart';
import '../../main_content/home_screen.dart';
import '../register/user_name.dart';

class LogInScreen extends StatefulWidget {
  LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  final TextEditingController email = TextEditingController();

  final TextEditingController password = TextEditingController();

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: BlocListener<LogInCubit, LogInState>(
        listener: (context, state) {
          if (state is LogInLoadingState) {
            showDialog(
              context: context,
              builder: (context) {
                return Center(
                  child: CircularProgressIndicator(color: Colors.yellow),
                );
              },
            );
          }
          if (state is LogInErrorState) {
            Navigator.pop(context);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("${state.errorMessage}")));
          }
          if (state is LogInSuccessState) {

            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => HomeScreen()),
            );
          }
        },
        child: Scaffold(
          resizeToAvoidBottomInset: true,
          backgroundColor: Colors.white,
          appBar: AppBar(backgroundColor: Colors.yellow, toolbarHeight: 0),
          body: SingleChildScrollView(
            reverse: true,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,

                children: [
                  SizedBox(height: 80),
                  Image.asset("aessets/images/logo.jpeg", width: 200),

                  SizedBox(height: 50),

                  Text(
                    textScaler: TextScaler.linear(1.0),
                    "HELLO AGAIN",
                    style: GoogleFonts.poppins(
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),

                  Text(
                    textScaler: TextScaler.linear(1.0),
                    "Welcome back , you've been missed!",
                    style: GoogleFonts.abhayaLibre(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 30),
                  SizedBox(
                    height: 50,
                    child: TextField(
                      controller: email,
                      autofocus: false,
                      cursorColor: Colors.black,

                      style: GoogleFonts.inter(
                        fontSize: 16,
                        color: Colors.black,
                      ),

                      decoration: InputDecoration(
                        labelText: "Email",
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                          borderRadius: BorderRadius.circular(10),
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.black),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  SizedBox(
                    height: 50,
                    child: TextField(
                      controller: password,
                      autofocus: false,
                      cursorColor: Colors.black,

                      style: GoogleFonts.inter(
                        fontSize: 16,
                        color: Colors.black,
                      ),

                      decoration: InputDecoration(
                        labelText: "Password",
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                          borderRadius: BorderRadius.circular(10),
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.black),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 5),

                  Align(
                    alignment: Alignment.topRight,
                    child: InkWell(
                      onTap: () {
                        if (email.text.isNotEmpty && password.text.isNotEmpty) {
                          Navigator.push(
                            context,
                            PageTransition(
                              duration: Duration(milliseconds: 300),
                              type: PageTransitionType.rightToLeft,
                              child: ForgetPasswordFlowWrapper(),
                            ),
                          );
                        }

                      },
                      child: Text(
                        textScaler: TextScaler.linear(1.0),
                        "Forgot Password",

                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          decorationColor: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),

                  SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        BlocProvider.of<LogInCubit>(
                          context,
                        ).logInProcess(email.text.trim(), password.text.trim());
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.yellow.shade400,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text("Log In", style: TextStyle(fontSize: 20)),
                    ),
                  ),
                  SizedBox(height: 20),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "Not a member ? ",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => UserNameScreen(),
                                ),
                              );
                            },

                          text: "Register now",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

