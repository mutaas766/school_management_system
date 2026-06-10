import 'package:flutter/material.dart';


class AppTheme {
  static const Color primary = Color(0xFF0D47A1);
  static const Color secondary = Color(0xFF1565C0);
  static const Color accent = Color(0xFF42A5F5);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    primarySwatch: Colors.blue,
    scaffoldBackgroundColor: const Color(0xFFF4F6FB),

    colorScheme: ColorScheme.fromSeed(
      seedColor: primary,
      primary: primary,
      secondary: accent,
      brightness: Brightness.light,
    ),


    appBarTheme: const AppBarTheme(
      backgroundColor: primary,
      foregroundColor: Colors.white,
      centerTitle: true,
      elevation: 0,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.white,
      ),
    ),

        cardTheme: CardThemeData(
           
           color: Colors.white,
            elevation: 4,
            shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );
}