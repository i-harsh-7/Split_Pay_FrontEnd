import 'package:flutter/material.dart';

class AppTheme {
  static const Color _lightPrimary = Color(0xFF1ABC9C); // Mint green
  static const Color _lightBackground = Color(0xFFF9FAFB); // Off-white
  static const Color _lightText = Color(0xFF1A1A1A); // Near-black

  static const Color _darkPrimary = Color(0xFF20C997); // Softer mint
  static const Color _darkBackground = Color(0xFF121212); // True dark
  static const Color _darkSurface = Color(0xFF1E1E1E); // Slightly lighter grey
  static const Color _darkText = Color(0xFFEDEDED); // Soft white

  // 🌤️ Light Theme
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: _lightPrimary,
    scaffoldBackgroundColor: _lightBackground,
    colorScheme: ColorScheme.light(
      primary: _lightPrimary,
      secondary: _lightPrimary.withValues(alpha: 0.8),
      background: _lightBackground,
      surface: Colors.white,
      onPrimary: Colors.white,
      onBackground: _lightText,
      onSurface: _lightText,
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.white,
      foregroundColor: _lightText,
      titleTextStyle: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 20,
        color: _lightText,
      ),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: _lightText),
      bodyMedium: TextStyle(color: _lightText),
      titleLarge: TextStyle(
        fontWeight: FontWeight.bold,
        color: _lightText,
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: _lightPrimary,
      foregroundColor: Colors.white,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _lightPrimary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
    ),
  );

  // 🌑 Dark Theme
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: _darkPrimary,
    scaffoldBackgroundColor: _darkBackground,
    colorScheme: ColorScheme.dark(
      primary: _darkPrimary,
      secondary: _darkPrimary.withOpacity(0.9),
      background: _darkBackground,
      surface: _darkSurface,
      onPrimary: Colors.black,
      onBackground: _darkText,
      onSurface: _darkText,
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: _darkSurface,
      foregroundColor: _darkText,
      titleTextStyle: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 20,
        color: _darkText,
      ),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: _darkText),
      bodyMedium: TextStyle(color: _darkText),
      titleLarge: TextStyle(
        fontWeight: FontWeight.bold,
        color: _darkText,
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: _darkPrimary,
      foregroundColor: Colors.black,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _darkPrimary,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
    ),
  );
}