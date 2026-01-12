import 'package:flutter/material.dart';

class CommonRegisterButton extends StatelessWidget {
  const CommonRegisterButton({
    super.key,
    required this.onPressedWork,
    
    required this.value,
  });

  final VoidCallback onPressedWork;
  
  final dynamic value;

  Color backgroundColorManage() {
    // bool case
    if (value is bool) {
      if (value == true) {
        return Colors.black;
      } else {
        return Colors.grey;
      }
    }

    // int case
    if (value is int) {
      if (value == 1) {
        return Colors.black;
      }   else {
        return Colors.grey;
      }
    }

    // fallback - unknown type
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Align(
        alignment: Alignment.bottomRight,
        child: CircleAvatar(
          radius: 25,
          backgroundColor: backgroundColorManage(),
          child: Center(
            child: IconButton(
              onPressed: onPressedWork,
              icon: Icon(Icons.arrow_forward, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}

