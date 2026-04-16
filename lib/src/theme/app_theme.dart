import 'package:flutter/material.dart';
import 'hoomi_colors.dart';
import 'hoomi_typography.dart';

/// Hoomi application theme.
/// Provides Material 3 [ThemeData] with custom [HoomiColors] and [HoomiTypography]
/// extensions attached. All downstream widgets consume tokens via these extensions.
class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF1A5CFF),
      brightness: Brightness.light,
      primary: HoomiColors.light.primary,
      onPrimary: HoomiColors.light.onPrimary,
      primaryContainer: HoomiColors.light.primaryContainer,
      secondary: HoomiColors.light.secondary,
      secondaryContainer: HoomiColors.light.secondaryContainer,
      surface: HoomiColors.light.surface,
      onSurface: HoomiColors.light.onSurface,
      error: HoomiColors.light.error,
      errorContainer: HoomiColors.light.errorContainer,
      outline: HoomiColors.light.outline,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: HoomiTypography.buildTextTheme(brightness: Brightness.light),
      extensions: const [
        HoomiColors.light,
        HoomiTypography.light,
      ],
    );
  }

  static ThemeData get darkTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF1A5CFF),
      brightness: Brightness.dark,
      primary: HoomiColors.dark.primary,
      onPrimary: HoomiColors.dark.onPrimary,
      primaryContainer: HoomiColors.dark.primaryContainer,
      secondary: HoomiColors.dark.secondary,
      secondaryContainer: HoomiColors.dark.secondaryContainer,
      surface: HoomiColors.dark.surface,
      onSurface: HoomiColors.dark.onSurface,
      error: HoomiColors.dark.error,
      errorContainer: HoomiColors.dark.errorContainer,
      outline: HoomiColors.dark.outline,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: HoomiTypography.buildTextTheme(brightness: Brightness.dark),
      extensions: const [
        HoomiColors.dark,
        HoomiTypography.dark,
      ],
    );
  }
}
