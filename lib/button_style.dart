import 'package:flutter/material.dart';

class AppButtonStyles {
  AppButtonStyles._();

  static ButtonStyle primaryButtonStyle = OutlinedButton.styleFrom(
    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    backgroundColor: Colors.indigo[300],
    foregroundColor: Colors.white,minimumSize: Size(double.infinity, 50),elevation: 1.0,
  );
}
