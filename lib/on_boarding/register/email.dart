import 'package:english_with_chadan/on_boarding/register/common_register_widget/common_button_widget.dart';
import 'package:english_with_chadan/on_boarding/register/common_register_widget/common_text_field.dart';
import 'package:english_with_chadan/on_boarding/register/common_register_widget/common_text_widget.dart';
import 'package:english_with_chadan/on_boarding/register/user_email_state.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import '../sign_up_/register_flow_wrapper.dart';
import 'common_register_widget/common_app_bar.dart';

class EmailScreen extends StatefulWidget {
  const EmailScreen({super.key , required this.userName});
  final  String userName ;

  @override
  State<EmailScreen> createState() => _EmailScreenState();
}

class _EmailScreenState extends State<EmailScreen> {
  final TextEditingController mEmailText = TextEditingController();

  final UserEmailState userEmailState = UserEmailState();

  @override
  void dispose() {
     mEmailText.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(60),
          child: CommonAppBar(),
        ),
        body: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// your Name Text
              SizedBox(height: 20),

              CommonTextWidget(textString: "Email"),

              SizedBox(height: 10),

              /// text field
              SizedBox(
                height: 50,
                child: CommonTextFiled(
                  onChangedFunction: (value) {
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
                  textFieldController: mEmailText,
                  hintText: "Enter your Email",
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
                  return CommonRegisterButton(
                    onPressedWork: () {
                      value == 1
                          ? Navigator.push(
                              context,
                              PageTransition(
                                duration: Duration(milliseconds: 300),
                                type: PageTransitionType.rightToLeft,
                                child: RegisterFlowWrapper(
                                  email: mEmailText.text.trim(),
                                  userName: widget.userName,
                                ),
                              ),
                            )
                          : null;
                    },
                    value: value,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

