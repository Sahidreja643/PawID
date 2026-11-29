
import 'package:flutter/material.dart';

class AppTheme {
  static const Color pink = Color(0xFFE88AB5);
  static const Color lightPink = Color(0xFFFFE4F0);
  static const Color background = Color(0xFFFFF5FA);
  static const Color darkPink = Color(0xFFC64F8B);
  static const Color pearl = Color(0xFFFFFBFD);
  static const Color gold = Color(0xFFD6AD68);

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: pink,
        brightness: Brightness.light,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        foregroundColor: darkPink,
        elevation: 0,
        centerTitle: true,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: pearl,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 17,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: lightPink),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: lightPink),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(
            color: pink,
            width: 1.5,
          ),
        ),
      ),
    );
  }
}
