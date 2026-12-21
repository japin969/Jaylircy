import 'package:flutter/material.dart';

class AppTheme {
  static const Color seedColor = Color(0xFF7C3AED);
  static const Color backgroundColor = Color(0xFF0D0D12);
  static const Color surfaceColor = Color(0xFF1A1A24);

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.dark,
        ).copyWith(
          background: backgroundColor,
          surface: surfaceColor,
        ),
        scaffoldBackgroundColor: backgroundColor,
        cardTheme: const CardThemeData(color: surfaceColor),
      );
}
