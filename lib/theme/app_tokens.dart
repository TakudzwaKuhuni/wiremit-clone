import 'package:flutter/material.dart';

class AppTokens {
  // Colours - semantic names, not green/black
  static const primary = Color(0xFF0B5C36); // dark green, passes WCAG AA with white
  static const primaryLight = Color(0xFFE6F2EB);
  static const background = Color(0xFFF6F7F6);
  static const surface = Colors.white;
  static const textPrimary = Color(0xFF111827);
  static const textSecondary = Color(0xFF6B7280);
  static const border = Color(0xFFE5E7EB);
  static const success = Color(0xFF15803D);
  static const error = Color(0xFFB42318);
  static const warning = Color(0xFFB45309);

  // Spacing - 4pt grid, screen padding 20
  static const double s4 = 4;
  static const double s8 = 8;
  static const double s12 = 12;
  static const double s16 = 16;
  static const double s20 = 20;
  static const double s24 = 24;
  static const double s32 = 32;

  // Radius
  static const double radiusInput = 8;
  static const double radiusCard = 12;
  static const double radiusPill = 999;

  // Type scale - 6 sizes only
  static const double display = 32;
  static const double title = 22;
  static const double heading = 18;
  static const double body = 16;
  static const double caption = 13;
  static const double button = 16;
}