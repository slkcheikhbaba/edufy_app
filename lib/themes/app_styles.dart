import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppStyles {
  static const TextStyle appTitle = TextStyle(
    color: Colors.white,
    fontSize: 34,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle welcomeTitle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle subtitle = TextStyle(color: AppColors.greyText);

  static const TextStyle linkText = TextStyle(color: AppColors.linkBlue);

  static const TextStyle buttonText = TextStyle(
    fontSize: 16,
    color: Colors.white,
    fontWeight: FontWeight.bold,
  );

  static const BoxDecoration cardDecoration = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(40),
      topRight: Radius.circular(40),
      bottomLeft: Radius.circular(22),
      bottomRight: Radius.circular(22),
    ),
    boxShadow: [
      BoxShadow(
        color: Color.fromRGBO(0, 0, 0, 0.20),
        blurRadius: 10,
        offset: Offset(0, 8),
      ),
    ],
  );

  static const InputBorder textFieldBorder = OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(12)),
  );
}
