import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData buildTheme() {
    const seedColor = Color(0xFF14A37F);
    final colorScheme = ColorScheme.fromSeed(seedColor: seedColor);
    final textTheme = ThemeData.light().textTheme.apply(fontFamily: 'DMSans');

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: 'DMSans',
      textTheme: textTheme,
      scaffoldBackgroundColor: const Color(0xFFF3F8F6),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
      ),
    );
  }
}
