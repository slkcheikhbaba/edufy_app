import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryBlue = Color(0xFF1E3A8A);
  static const Color lightBlue = Color(0xFF93C5FD);
  static const Color backgroundGrey = Color(0xFFF5F5F5);
  static const Color white = Colors.white;
  static const Color greyText = Color(0xFF757575);
  static const Color linkBlue = Color(0xFF2563EB);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [lightBlue, primaryBlue],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
