import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CommonTextFiled extends StatelessWidget {
  const CommonTextFiled({
    super.key,
    required this.onChangedFunction,
    required this.textFieldController,
    required this.hintText,
  });
  final void Function(String value) onChangedFunction;
  final TextEditingController textFieldController;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: textFieldController,
      onChanged: onChangedFunction,

      cursorColor: Colors.black,

      style: GoogleFonts.inter(fontSize: 16, color: Colors.black),

      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.inter(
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
    );
  }
}

