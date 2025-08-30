import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFF6A5AE0);
  static const Color primaryLightColor = Color(0xFFB8B2F1);
  static const Color secondaryColor = Color(0xFF2C2C2C);
  static const Color backgroundColor = Color(0xFFF9F9F9);
  static const Color textColor = Color(0xFF333333);
  static const Color textLightColor = Color(0xFF757575);
  static const Color highPriorityColor = Color(0xFFFF4757);
  static const Color mediumPriorityColor = Color(0xFFFFA502);
  static const Color lowPriorityColor = Color(0xFF2ED573);

  static final ThemeData lightTheme = ThemeData(
    primaryColor: primaryColor,
    scaffoldBackgroundColor: backgroundColor,
    brightness: Brightness.light,
    textTheme: GoogleFonts.interTextTheme(
      ThemeData.light().textTheme,
    ).copyWith(
      displayLarge: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: textColor),
      bodyLarge: const TextStyle(fontSize: 16, color: textColor),
      bodyMedium: const TextStyle(fontSize: 14, color: textLightColor),
      labelLarge: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
    ),
    appBarTheme: const AppBarTheme(
      color: backgroundColor,
      elevation: 0,
      iconTheme: IconThemeData(color: secondaryColor),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      selectedItemColor: primaryColor,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.all(primaryColor),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
      ),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200, width: 1),
      ),
    ),
  );
}