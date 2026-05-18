import 'package:flutter/material.dart';
import 'hoomi_colors.dart';
import 'hoomi_typography.dart';

/// Hoomi application theme.
/// Provides Material 3 [ThemeData] with custom [HoomiColors] and [HoomiTypography]
/// extensions attached. All downstream widgets consume tokens via these extensions.
///
/// Note: lightTheme/darkTheme use HoomiColors.forAccent(terracotta) as fallback.
/// Phase 33 Plan 03 replaces these static getters with AppTheme.buildTheme().
class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    final colors = HoomiColors.forAccent(
      HoomiAccentPalette.terracotta,
      Brightness.light,
    );
    final colorScheme = ColorScheme.fromSeed(
      seedColor: colors.accent,
      brightness: Brightness.light,
      surface: colors.surface,
      onSurface: colors.ink,
      error: colors.danger,
      outline: colors.hairline,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: HoomiTypography.buildTextTheme(brightness: Brightness.light),
      extensions: [colors, HoomiTypography.light],
    );
  }

  static ThemeData get darkTheme {
    final colors = HoomiColors.forAccent(
      HoomiAccentPalette.terracotta,
      Brightness.dark,
    );
    final colorScheme = ColorScheme.fromSeed(
      seedColor: colors.accent,
      brightness: Brightness.dark,
      surface: colors.surface,
      onSurface: colors.ink,
      error: colors.danger,
      outline: colors.hairline,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: HoomiTypography.buildTextTheme(brightness: Brightness.dark),
      extensions: [colors, HoomiTypography.dark],
    );
  }
}
