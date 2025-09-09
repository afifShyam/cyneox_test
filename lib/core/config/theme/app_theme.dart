import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // 🔹 Base Colors
  static const Color primaryColor = Color(0xFFDB3022);
  static const Color secondaryColor = Color(0xFFFFBA49);
  static const Color errorColor = Color(0xFFF01F0E);

  // 🔹 Light Colors
  static const Color lightBackground = Color(0xFFF9F9F9);
  static const Color lightSurface = Colors.white;
  static const Color lightOnPrimary = Colors.white;
  static const Color lightOnSecondary = Colors.black;
  static const Color lightOnBackground = Colors.black;
  static const Color lightOnSurface = Color(0xFF222222);
  static const Color lightOnError = Colors.white;
  static const Color lightGrey = Color(0xFFF6F6F6);
  static const Color grey = Color(0xFF9B9B9B);

  // 🔹 Dark Colors
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkOnPrimary = Colors.white;
  static const Color darkOnSecondary = Colors.white;
  static const Color darkOnBackground = Colors.white;
  static const Color darkOnSurface = Colors.white;
  static const Color darkOnError = Colors.black;

  // 🔹 Light Theme
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      primary: primaryColor,
      secondary: secondaryColor,
      surface: lightSurface,
      error: errorColor,
      onPrimary: lightOnPrimary,
      onSecondary: lightOnSecondary,
      onSurface: lightOnSurface,
      onError: lightOnError,
    ),
    scaffoldBackgroundColor: lightBackground,
    appBarTheme: AppBarTheme(
      backgroundColor: lightSurface,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: GoogleFonts.roboto(
        color: lightOnSurface,
        fontSize: 18,
        fontWeight: FontWeight.w500,
      ),
      iconTheme: const IconThemeData(color: lightOnSurface),
    ),
    textTheme: _textTheme(lightOnSurface),
    elevatedButtonTheme: _elevatedButtonTheme(lightOnPrimary),
    inputDecorationTheme: _inputDecorationTheme(grey),
  );

  // 🔹 Dark Theme
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: primaryColor,
      secondary: secondaryColor,
      surface: darkSurface,
      error: errorColor,
      onPrimary: darkOnPrimary,
      onSecondary: darkOnSecondary,
      onSurface: darkOnSurface,
      onError: darkOnError,
    ),
    scaffoldBackgroundColor: darkBackground,
    appBarTheme: AppBarTheme(
      backgroundColor: darkSurface,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: GoogleFonts.roboto(
        color: darkOnSurface,
        fontSize: 18,
        fontWeight: FontWeight.w500,
      ),
      iconTheme: const IconThemeData(color: darkOnSurface),
    ),
    textTheme: _textTheme(darkOnSurface),
    elevatedButtonTheme: _elevatedButtonTheme(darkOnPrimary),
    inputDecorationTheme: _inputDecorationTheme(Colors.grey),
  );

  // 🔹 Shared Configurations
  static TextTheme _textTheme(Color onSurface) => TextTheme(
    displayLarge: GoogleFonts.roboto(
      fontSize: 34,
      fontWeight: FontWeight.w400,
      color: onSurface,
    ),
    displayMedium: GoogleFonts.roboto(
      fontSize: 28,
      fontWeight: FontWeight.w500,
      color: onSurface,
    ),
    titleLarge: GoogleFonts.roboto(
      fontSize: 22,
      fontWeight: FontWeight.w500,
      color: onSurface,
    ),
    titleMedium: GoogleFonts.roboto(
      fontSize: 18,
      fontWeight: FontWeight.w500,
      color: onSurface,
    ),
    bodyLarge: GoogleFonts.roboto(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: onSurface,
    ),
    bodyMedium: GoogleFonts.roboto(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: onSurface,
    ),
    labelLarge: GoogleFonts.roboto(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: onSurface,
    ),
  );

  static ElevatedButtonThemeData _elevatedButtonTheme(
    Color onPrimary,
  ) => ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: primaryColor,
      foregroundColor: onPrimary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
      textStyle: GoogleFonts.roboto(fontSize: 14, fontWeight: FontWeight.w500),
    ),
  );

  static InputDecorationTheme _inputDecorationTheme(Color hintColor) =>
      InputDecorationTheme(
        filled: true,
        fillColor: Colors.white10,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: BorderSide.none,
        ),
        hintStyle: GoogleFonts.roboto(color: hintColor, fontSize: 14),
      );
}
