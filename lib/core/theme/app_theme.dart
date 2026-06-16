import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData darkTheme =
  ThemeData(
    brightness: Brightness.dark,

    scaffoldBackgroundColor:
    const Color(0xFF050505),

    useMaterial3: true,

    colorScheme:
    const ColorScheme.dark(
      primary: Color(0xFF0A84FF),
      surface: Color(0xFF111111),
    ),
  );
}