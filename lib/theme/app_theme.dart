import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData light() => ThemeData(
    scaffoldBackgroundColor: const Color(0xFFF7F8FA),
    primaryColor: const Color(0xFF6C63FF),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
    ),
    textTheme: const TextTheme(bodyLarge: TextStyle(color: Colors.black87)),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: const Color(0xFF6C63FF),
      ),
    ),
  );

  static ThemeData dark() => ThemeData(
    scaffoldBackgroundColor: const Color(0xFF121212),
    primaryColor: const Color(0xFFBB86FC),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
    ),
    textTheme: const TextTheme(bodyLarge: TextStyle(color: Colors.white70)),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.black,
        backgroundColor: const Color(0xFFBB86FC),
      ),
    ),
  );
}