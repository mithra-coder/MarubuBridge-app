import 'package:flutter/material.dart';

/// Cultural palette and Material 3 theme definitions for MarabuBridge.
class AppTheme {
  AppTheme._();

  static const Color terracotta = Color(0xFFB84A27);
  static const Color turmericGold = Color(0xFFD99B26);
  static const Color indigoDye = Color(0xFF23395B);
  static const Color leafGreen = Color(0xFF2E6F40);
  static const Color warmParchment = Color(0xFFFBF7F0);
  static const Color warmSand = Color(0xFFF2E8D9);
  static const Color deepCharcoal = Color(0xFF1E1B18);
  static const Color darkSurface = Color(0xFF28231F);

  static ThemeData get lightTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: terracotta,
      onPrimary: Colors.white,
      primaryContainer: Color(0xFFFFDBD0),
      onPrimaryContainer: Color(0xFF3E1204),
      secondary: indigoDye,
      onSecondary: Colors.white,
      secondaryContainer: Color(0xFFD7E2F4),
      onSecondaryContainer: Color(0xFF102038),
      tertiary: turmericGold,
      onTertiary: Color(0xFF261900),
      surface: warmParchment,
      onSurface: deepCharcoal,
      surfaceContainerHighest: warmSand,
      onSurfaceVariant: Color(0xFF5C5248),
      outline: Color(0xFFCBBBA9),
      error: Color(0xFFBA1A1A),
      onError: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: warmParchment,
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.4,
          height: 1.2,
          color: deepCharcoal,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
          color: deepCharcoal,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          height: 1.5,
          color: Color(0xFF4A4138),
        ),
        labelLarge: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFFFFB59D),
      onPrimary: Color(0xFF5F1600),
      primaryContainer: Color(0xFF8C3114),
      onPrimaryContainer: Color(0xFFFFDBD0),
      secondary: Color(0xFFABC4EA),
      onSecondary: Color(0xFF102038),
      secondaryContainer: Color(0xFF2B4369),
      onSecondaryContainer: Color(0xFFD7E2F4),
      tertiary: turmericGold,
      onTertiary: Color(0xFF261900),
      surface: deepCharcoal,
      onSurface: warmParchment,
      surfaceContainerHighest: darkSurface,
      onSurfaceVariant: Color(0xFFD1C4B4),
      outline: Color(0xFF6B5F52),
      error: Color(0xFFFFB4AB),
      onError: Color(0xFF690005),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: deepCharcoal,
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.4,
          height: 1.2,
          color: warmParchment,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
          color: warmParchment,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          height: 1.5,
          color: Color(0xFFD7CBC0),
        ),
        labelLarge: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}
