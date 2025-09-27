import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors (Islamic Green)
  static const Color primaryGreen = Color(0xFF2E7D32);
  static const Color primaryGreenLight = Color(0xFF4CAF50);
  static const Color primaryGreenDark = Color(0xFF1B5E20);
  
  // Secondary Colors (Golden)
  static const Color secondaryGold = Color(0xFFFFB300);
  static const Color secondaryGoldLight = Color(0xFFFFC107);
  static const Color secondaryGoldDark = Color(0xFFF57C00);
  
  // Neutral Colors
  static const Color neutral50 = Color(0xFFFAFAFA);
  static const Color neutral100 = Color(0xFFF5F5F5);
  static const Color neutral200 = Color(0xFFEEEEEE);
  static const Color neutral300 = Color(0xFFE0E0E0);
  static const Color neutral400 = Color(0xFFBDBDBD);
  static const Color neutral500 = Color(0xFF9E9E9E);
  static const Color neutral600 = Color(0xFF757575);
  static const Color neutral700 = Color(0xFF616161);
  static const Color neutral800 = Color(0xFF424242);
  static const Color neutral900 = Color(0xFF212121);

  static const ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: primaryGreen,
    onPrimary: Colors.white,
    secondary: secondaryGold,
    onSecondary: Colors.black,
    error: Color(0xFFD32F2F),
    onError: Colors.white,
    surface: Color(0xFFFFFBFE),
    onSurface: Color(0xFF1C1B1F),
  );

  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: primaryGreenLight,
    onPrimary: Colors.black,
    secondary: secondaryGoldLight,
    onSecondary: Colors.black,
    error: Color(0xFFEF5350),
    onError: Colors.black,
    surface: Color(0xFF1C1B1F),
    onSurface: Color(0xFFE6E1E5),
  );
}