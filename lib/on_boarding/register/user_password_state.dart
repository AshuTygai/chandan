import 'package:flutter/cupertino.dart';

class UserPasswordState {
  ValueNotifier<int> userPasswordInt= ValueNotifier(3);

  // event
  void changeUserPassWordInt(int value) {
    userPasswordInt.value = value;
  }
}

