import 'package:flutter/material.dart';

import '../models/app_theme_mode.dart';

class AppTheme {
  static ThemeData resolve(AppThemeMode mode) {
    return switch (mode) {
      AppThemeMode.light => _buildTheme(
        brightness: Brightness.light,
        seedColor: const Color(0xFF1E88E5),
        scaffoldColor: const Color(0xFFF5F7FB),
      ),
      AppThemeMode.dark => _buildTheme(
        brightness: Brightness.dark,
        seedColor: const Color(0xFF00C2A8),
        scaffoldColor: const Color(0xFF111419),
      ),
      AppThemeMode.highContrast => _buildTheme(
        brightness: Brightness.light,
        seedColor: const Color(0xFF111111),
        scaffoldColor: const Color(0xFFFFF9DA),
        overrideScheme: const ColorScheme(
          brightness: Brightness.light,
          primary: Color(0xFF111111),
          onPrimary: Colors.white,
          secondary: Color(0xFFF2C200),
          onSecondary: Colors.black,
          error: Color(0xFFB00020),
          onError: Colors.white,
          surface: Colors.white,
          onSurface: Color(0xFF111111),
          surfaceContainerHighest: Color(0xFFFFF0A8),
          onSurfaceVariant: Color(0xFF2C2C2C),
          outline: Color(0xFF111111),
          shadow: Colors.black,
          inverseSurface: Color(0xFF111111),
          onInverseSurface: Colors.white,
          inversePrimary: Color(0xFFF2C200),
          surfaceTint: Color(0xFF111111),
        ),
      ),
    };
  }

  static ThemeData _buildTheme({
    required Brightness brightness,
    required Color seedColor,
    required Color scaffoldColor,
    ColorScheme? overrideScheme,
  }) {
    final colorScheme =
        overrideScheme ??
        ColorScheme.fromSeed(seedColor: seedColor, brightness: brightness);
    final baseTheme = ThemeData(brightness: brightness);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      fontFamily: 'DMSans',
      textTheme: baseTheme.textTheme.apply(fontFamily: 'DMSans'),
      scaffoldBackgroundColor: scaffoldColor,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: colorScheme.surface,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color: colorScheme.outline.withValues(alpha: 0.15),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.4),
        ),
      ),
    );
  }
}
