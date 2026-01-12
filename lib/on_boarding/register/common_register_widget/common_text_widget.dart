
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CommonTextWidget extends StatelessWidget {
  const CommonTextWidget({super.key , required this.textString});
  final String textString ;

  @override
  Widget build(BuildContext context) {
    return Text(
       textString,
      style: GoogleFonts.inter(
        fontSize: 25,
        color: Colors.black,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

