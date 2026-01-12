
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../forget_password/forget_password_cubit.dart';
import '../../forget_password/forget_password_state.dart';
import '../register/user_email_state.dart';

class ExistsEmailAddress extends StatelessWidget {
  ExistsEmailAddress({super.key});
  final TextEditingController existEmailController = TextEditingController();
  final UserEmailState userEmailState = UserEmailState();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: BlocListener<ForgetPasswordCubit, ForgetPasswordState>(
        listener: (context, state) {
          {
            if (state is ForgetPasswordLoadingState) {
              showDialog(
                context: context,
                builder: (context) {
                  return Center(
                    child: CircularProgressIndicator(color: Colors.yellow),
                  );
                },
              );
            }
            if (state is ForgetPasswordErrorState) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    "${state.errorMessage}",
                    style: TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.red,
                ),
              );
            }
            if (state is ForgetPasswordSuccessState) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    "Reset link sent! \n Check your inbox or spam folder",
                  ),
                ),
              );
            }
          }
          ;
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(backgroundColor: Colors.yellow, toolbarHeight: 0),
          body: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// your Name Text
                SizedBox(height: 50),
                Center(
                  child: Text(
                    textScaler: TextScaler.linear(1.0),
                    "Forgot Password",
                    style: GoogleFonts.abhayaLibre(
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                      color: Colors.blue,
                    ),
                  ),
                ),
                SizedBox(height: 50),
                Text(
                  textScaler: TextScaler.linear(1.0),
                  "Email",
                  style: GoogleFonts.abhayaLibre(
                    fontSize: 27,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 20),

                /// text field
                SizedBox(
                  height: 50,
                  child: TextField(
                    controller: existEmailController,
                    onChanged: (value) {
                      final regex = RegExp(
                        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                      );

                      if (regex.hasMatch(value.trim())) {
                        userEmailState.changeUserEmailBool(1);
                      } else if (!regex.hasMatch(value.trim()) &&
                          value.trim().isNotEmpty) {
                        userEmailState.changeUserEmailBool(2);
                      } else if (value.toString().trim().isEmpty) {
                        userEmailState.changeUserEmailBool(3);
                      } else {
                        userEmailState.changeUserEmailBool(0);
                      }
                    },
                    autofocus: true,
                    cursorColor: Colors.black,

                    style: GoogleFonts.inter(fontSize: 16, color: Colors.black),

                    decoration: InputDecoration(
                      hintText: "Enter your Email",
                      hintStyle: GoogleFonts.abhayaLibre(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                      ),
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
                ValueListenableBuilder(
                  valueListenable: userEmailState.userEmailBool,
                  builder: (context, value, child) {
                    if (value == 3) {
                      return Text(
                        "",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    } else if (value == 2 || value == 0) {
                      return Text(
                        " Invalid Email Format",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    } else if (value == 1) {
                      return Text(
                        " Valid Email ✔",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    }
                    return SizedBox(height: 10);
                  },
                ),

                Spacer(),

                ValueListenableBuilder(
                  valueListenable: userEmailState.userEmailBool,
                  builder: (context, value, child) {
                    return SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          if (existEmailController.text
                              .toString()
                              .trim()
                              .isNotEmpty) {
                            BlocProvider.of<ForgetPasswordCubit>(
                              context,
                            ).sendPasswordEmail(
                              existEmailController.text.trim().toString(),
                            );
                            print(existEmailController.text.trim().toString());
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          backgroundColor: value == 1
                              ? Colors.yellow
                              : Colors.grey.shade300,
                        ),
                        child: Text(
                          "Send Forgot Email Link",
                          style: TextStyle(fontSize: 18, color: Colors.black),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
