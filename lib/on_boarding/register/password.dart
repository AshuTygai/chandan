import 'package:english_with_chadan/main_content/home_screen.dart';
import 'package:english_with_chadan/on_boarding/register/common_register_widget/common_text_field.dart';
import 'package:english_with_chadan/on_boarding/register/common_register_widget/common_text_widget.dart';
import 'package:english_with_chadan/on_boarding/register/user_password_state.dart';
import 'package:english_with_chadan/on_boarding/sign_up_/sign_up_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../sign_up_/sign_up_state.dart';
import 'common_register_widget/common_app_bar.dart';

class PasswordScreen extends StatefulWidget {
  const PasswordScreen({
    super.key,
    required this.email,
    required this.userName,
  });
  final String email;
  final String userName;

  @override
  State<PasswordScreen> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends State<PasswordScreen> {
  final TextEditingController mPasswordScreen = TextEditingController();
  final UserPasswordState userPasswordState = UserPasswordState();

  String messgsage(int value) {
    if (value == 1) {
      return "";
    } else if (value == 2) {
      return "Please add at least 1 number (0-9)";
    } else if (value == 3) {
      return "";
    } else if (value == 4) {
      return "Please add at least 1 letter (a-z , A-z)";
    } else if (value == 5) {
      return "Password must be at least 8 characters";
    }
    return "";
  }

  @override
  void dispose() {
    mPasswordScreen.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,

      child: BlocListener<SignUpCubit, SignUpState>(
        listener: (context, state) {
          if (state is SignUpLoadingState) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) {
                return const Center(
                  child: CircularProgressIndicator(color: Colors.yellow),
                );
              },
            );
          }

          if (state is SignUpErrorState) {
            Navigator.pop(context);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.errorMessage)));
          }

          if (state is SignUpSuccessState) {
            FocusScope.of(context).unfocus();
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => HomeScreen()),
            );
          }
        },
        child: Scaffold(
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(60),
            child: CommonAppBar(),
          ),
          backgroundColor: Colors.white,
          body: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// your Name Text
                SizedBox(height: 20),
                CommonTextWidget(textString: "Create Password"),
                SizedBox(height: 10),
                Text(
                  "It must have at least 8 characters, 1 letter(a-z , A-z) and 1 number(0-9)",
                  style: GoogleFonts.inter(fontSize: 14, color: Colors.black),
                ),
                SizedBox(height: 20),

                /// text field
                SizedBox(
                  height: 50,

                  child: CommonTextFiled(
                    onChangedFunction: (value) {
                      RegExp passwordPattern = RegExp(
                        r'^(?=.*[A-Za-z])(?=.*\d).{8,}$',
                      );

                      if (passwordPattern.hasMatch(value.trim())) {
                        userPasswordState.changeUserPassWordInt(1);
                      } else if (RegExp(r'[a-zA-Z]').hasMatch(value.trim()) &&
                          value.trim().isNotEmpty &&
                          value.length >= 8) {
                        userPasswordState.changeUserPassWordInt(2);
                      } else if (value.toString().trim().isEmpty) {
                        userPasswordState.changeUserPassWordInt(3);
                      } else if (RegExp(r'[0-9]').hasMatch(value.trim()) &&
                          value.trim().isNotEmpty &&
                          value.length >= 8) {
                        userPasswordState.changeUserPassWordInt(4);
                      } else if (value.trim().length < 8) {
                        userPasswordState.changeUserPassWordInt(5);
                      }
                    },
                    textFieldController: mPasswordScreen,
                    hintText: "Password",
                  ),
                ),
                ValueListenableBuilder(
                  valueListenable: userPasswordState.userPasswordInt,
                  builder: (context, value, child) {
                    return Text(
                      messgsage(value),
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  },
                ),
                Spacer(),

                ValueListenableBuilder(
                  valueListenable: userPasswordState.userPasswordInt,
                  builder: (context, value, child) {
                    return SizedBox(
                      height: 45,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: value == 1
                            ? () {
                                BlocProvider.of<SignUpCubit>(
                                  context,
                                ).createUser(
                                  widget.email.trim(),
                                  mPasswordScreen.text.trim(),
                                  widget.userName,
                                );
                              }
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: value == 1
                              ? Colors.yellow.shade400
                              : Colors.grey,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          "Register",
                          style: TextStyle(fontSize: 20, color: Colors.black),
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

