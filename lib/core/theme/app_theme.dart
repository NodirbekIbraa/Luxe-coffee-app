import 'package:flutter/material.dart';

class AppTheme {
  // Dark Theme
  static ThemeData dark = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0A0A0A),
    primaryColor: const Color(0xFFD4AF37),
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFFD4AF37),
      surface: Color(0xFF1A1A1A),
      background: Color(0xFF0A0A0A),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF0A0A0A),
      elevation: 0,
    ),
    dividerColor: const Color(0xFF2A2A2A),
    fontFamily: 'SF Pro Display',
  );

  // Light Theme
  static ThemeData light = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF5F5F5),
    primaryColor: const Color(0xFFD4AF37),
    colorScheme: const ColorScheme.light(
      primary: Color(0xFFD4AF37),
      surface: Color(0xFFFFFFFF),
      background: Color(0xFFF5F5F5),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFF5F5F5),
      elevation: 0,
    ),
    dividerColor: const Color(0xFFE0E0E0),
    fontFamily: 'SF Pro Display',
  );
}