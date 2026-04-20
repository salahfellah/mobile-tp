import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData buildTheme() {
    const seedColor = Color(0xFF2D6BFF);
    final colorScheme = ColorScheme.fromSeed(seedColor: seedColor);
    final textTheme = ThemeData.light().textTheme.apply(fontFamily: 'DMSans');

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: textTheme,
      fontFamily: 'DMSans',
      scaffoldBackgroundColor: const Color(0xFFF4F7FB),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: Colors.white,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: seedColor,
        inactiveTrackColor: seedColor.withValues(alpha: 0.16),
        thumbColor: seedColor,
        overlayColor: seedColor.withValues(alpha: 0.12),
      ),
    );
  }
}
