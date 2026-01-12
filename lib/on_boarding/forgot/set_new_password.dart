import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SetNewPassword extends StatelessWidget {
  const SetNewPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// your Name Text
              SizedBox(height: 50),

              SizedBox(height: 50,),
              Text(
                textScaler: TextScaler.linear(1.0),
                "Set New Password",
                style: GoogleFonts.abhayaLibre(
                  fontSize: 27,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 5),
              Text(
                textScaler: TextScaler.linear(1.0),
                "It must have at least 8 characters, 1 letter, 1 number and 1 special character.",
                style: GoogleFonts.abhayaLibre(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 30),
              /// text field
              TextField(
                style: GoogleFonts.inter(fontSize: 16, color: Colors.black),
                decoration: InputDecoration(
                  hintText: "Password",
                  hintStyle: GoogleFonts.abhayaLibre(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey,
                  ),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade500),
                  ),
                ),
              ),
              SizedBox(height: 30),

            ],
          ),
        ),
      ),
    );
  }
}
