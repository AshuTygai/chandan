import 'package:flutter/foundation.dart';

class UserEmailState {
  ValueNotifier<int> userEmailBool = ValueNotifier(3);

  // event
  void changeUserEmailBool(int value) {
    userEmailBool.value = value;
  }
}
