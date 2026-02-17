import 'package:flutter/material.dart';

class CustomTheme {
  static ThemeData buildTheme() {
    const seedColor = Color(0xFF075E54);
    final colorScheme = ColorScheme.fromSeed(seedColor: seedColor);

    return ThemeData.from(colorScheme: colorScheme, useMaterial3: true).copyWith(
      textTheme: ThemeData.light().textTheme.apply(fontFamily: 'OpenSans'),
      primaryColor: colorScheme.primary,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      hintColor: colorScheme.secondary,
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
    );
  }
}
