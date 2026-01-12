import 'package:english_with_chadan/on_boarding/register/common_register_widget/common_button_widget.dart';
import 'package:english_with_chadan/on_boarding/register/common_register_widget/common_text_field.dart';
import 'package:english_with_chadan/on_boarding/register/common_register_widget/common_text_widget.dart';
import 'package:english_with_chadan/on_boarding/register/email.dart';
import 'package:english_with_chadan/on_boarding/user_name_state.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'common_register_widget/common_app_bar.dart';

class UserNameScreen extends StatefulWidget {
  UserNameScreen({super.key});

  @override
  State<UserNameScreen> createState() => _UserNameScreenState();
}

class _UserNameScreenState extends State<UserNameScreen> {
  final UserNameState userNameState = UserNameState();

  final TextEditingController userTextFieldController = TextEditingController();

  @override
  void dispose() {
    userTextFieldController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print("build main");
    return SafeArea(
      top: false,
      child: Scaffold(
        appBar: const PreferredSize(
          preferredSize: Size.fromHeight(60),
          child: CommonAppBar(),
        ),
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              /// text
              const CommonTextWidget(textString: "Your name"),
              const SizedBox(height: 10),

              /// text field
              SizedBox(
                height: 50,
                child: CommonTextFiled(
                  onChangedFunction: (value) {
                    if (value.toString().trim().length >= 4) {
                      userNameState.changeUserNameBool(true);
                    } else {
                      userNameState.changeUserNameBool(false);
                    }
                  },
                  textFieldController: userTextFieldController,
                  hintText: "Enter your Full Name",
                ),
              ),
              const Spacer(),

              /// register_button
              ValueListenableBuilder(
                valueListenable: userNameState.userNameBool,
                builder: (context, value, child) {
                  return CommonRegisterButton(
                    onPressedWork: () {
                      value
                          ? Navigator.push(
                              context,
                              PageTransition(
                                duration: Duration(milliseconds: 300),
                                type: PageTransitionType.rightToLeft,
                                child: EmailScreen(
                                  userName: userTextFieldController.text
                                      .toString()
                                      .trim(),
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
