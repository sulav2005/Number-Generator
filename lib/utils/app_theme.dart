import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color.fromARGB(255, 7, 3, 29),
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color.fromARGB(255, 3, 7, 62),
      brightness: Brightness.dark,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color.fromARGB(255, 5, 113, 190),
      foregroundColor: Colors.black,
      centerTitle: true,
    ),
  );
}