import 'package:flutter/material.dart';

class AppColors {
  static const Color white = Colors.white;
  static const Color grey = Colors.grey;
  static const Color green = Colors.green;
  static const Color bottomNavBackground = Color.fromARGB(255, 255, 255, 255);
  static const Color red = Color.fromARGB(255, 219, 29, 16);
  static const Color darkBackground = Color(0xFF1A1A1A);
  static const Color darkSurface = Color(0xFF2D2D2D);
  static const Color darkPrimary = Color(0xFF6200EE);
  static const Color darkgrey = Color.fromARGB(255, 98, 98, 98);

  static const LinearGradient darkGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A1A1A), Color(0xFF2D2D2D)],
  );
}
