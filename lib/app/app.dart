import 'package:flutter/material.dart';
import '../screens/login/login_screen.dart';

class EdufyApp extends StatelessWidget {
  const EdufyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}
