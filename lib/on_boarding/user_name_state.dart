import 'package:flutter/cupertino.dart';

class UserNameState {
  ValueNotifier<bool> userNameBool = ValueNotifier(false);

  // event
  void changeUserNameBool(bool value) {
    userNameBool.value = value;
  }
}

