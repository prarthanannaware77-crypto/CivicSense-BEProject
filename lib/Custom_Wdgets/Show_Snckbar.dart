import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ShowSnckbar {
  void showSnackBar(BuildContext context, String message, {Color? bgcolor}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(19)),
        content: Text(
          message,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w400,
            fontSize: 14,
            color: bgcolor,
          ),
        ),
      ),
    );
  }
}
