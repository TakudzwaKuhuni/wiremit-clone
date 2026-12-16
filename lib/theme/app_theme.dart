import 'package:flutter/material.dart';
import 'app_tokens.dart';

class AppTheme {
  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppTokens.background,
      fontFamily: 'Poppins',
      colorScheme: const ColorScheme.light(
        primary: AppTokens.primary,
        surface: AppTokens.surface,
        error: AppTokens.error,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppTokens.background,
        elevation: 0,
        titleTextStyle: TextStyle(
          fontFamily: 'Poppins',
          fontSize: AppTokens.title,
          fontWeight: FontWeight.w600,
          color: AppTokens.textPrimary,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTokens.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTokens.radiusPill),
          ),
          textStyle: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: AppTokens.button,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}