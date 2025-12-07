import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppThemes {
  static final ThemeData retailTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: const Color(0xFF0052CC), // Classic Bank Blue
    scaffoldBackgroundColor: const Color(0xFFF4F5F7), // Light Grey background
    highlightColor: Colors.white,
    focusColor: Color(0xFF172B4D),
    cardColor: Colors.white,
    dividerColor: Colors.grey.shade300,
    textTheme: GoogleFonts.interTextTheme(ThemeData.light().textTheme).apply(
      bodyColor: const Color(0xFF172B4D), // Dark Blue-Grey text
      displayColor: const Color(0xFF172B4D),
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF0052CC),
      brightness: Brightness.light,
      surface: Colors.white,
      primary: const Color(0xFF0052CC),
      secondary: const Color(0xFF2684FF),
      tertiary: const Color.fromARGB(255, 149, 180, 220),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFF4F5F7),
      foregroundColor: Color(0xFF172B4D),
      elevation: 0,
      centerTitle: false,
    ),
  );

  static final ThemeData neobankTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: const Color.fromRGBO(179, 228, 89, 1),
    scaffoldBackgroundColor: const Color.fromRGBO(1, 1, 1, 1),
    cardColor: const Color.fromARGB(103, 17, 17, 1),
    dividerColor: const Color.fromRGBO(179, 228, 89, 1),
    focusColor: const Color.fromARGB(255, 17, 17, 1),
    highlightColor: Colors.white,
    textTheme: GoogleFonts.rajdhaniTextTheme(
      ThemeData.dark().textTheme,
    ).apply(bodyColor: Colors.white, displayColor: Colors.white),
    colorScheme: const ColorScheme.dark(
      primary: Color.fromRGBO(179, 228, 89, 1),
      secondary: Color.fromRGBO(49, 67, 32, 1),
      tertiary: Color.fromRGBO(23, 30, 16, 1), // Neon Purple
      surface: Color.fromRGBO(1, 1, 1, 1),
      onSurface: Colors.white,
      error: Color(0xFFFF5252),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color.fromRGBO(1, 1, 1, 1),
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: false,
    ),
  );
}
