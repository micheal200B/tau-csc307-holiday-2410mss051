import 'package:flutter/material.dart';

class AppTheme {
  static const Color seed = Color(0xFF3F51B5);

  static ThemeData get light =>
      _build(Brightness.light, const Color(0xFFF3F4FA));

  static ThemeData get dark =>
      _build(Brightness.dark, const Color(0xFF10121A));

  static ThemeData _build(Brightness brightness, Color background) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: seed,
        brightness: brightness,
      ),
      scaffoldBackgroundColor: background,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        centerTitle: false,
      ),
    );
  }
}
