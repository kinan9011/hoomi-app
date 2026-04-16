import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Custom ThemeExtension for Hoomi typography tokens.
/// Access via: Theme.of(context).extension<`HoomiTypography`>()!
/// Prefer Theme.of(context).textTheme for standard Material roles.
/// Use this extension for Hoomi-specific overrides.
@immutable
class HoomiTypography extends ThemeExtension<HoomiTypography> {
  const HoomiTypography({required this.fontFamily});

  final String fontFamily;

  static const String _interFamily = 'Inter';

  /// Builds the Inter-based TextTheme for Material 3.
  static TextTheme buildTextTheme({Brightness brightness = Brightness.light}) {
    final base = GoogleFonts.interTextTheme();
    final color = brightness == Brightness.light
        ? const Color(0xFF10142A)
        : const Color(0xFFE3E5F8);
    final secondaryColor = brightness == Brightness.light
        ? const Color(0xFF44475E)
        : const Color(0xFFC5C7E0);

    return base.copyWith(
      displayLarge: base.displayLarge?.copyWith(
          fontSize: 57, fontWeight: FontWeight.w400, height: 1.12,
          letterSpacing: -0.25, color: color),
      displayMedium: base.displayMedium?.copyWith(
          fontSize: 45, fontWeight: FontWeight.w400, height: 1.15,
          letterSpacing: 0, color: color),
      headlineLarge: base.headlineLarge?.copyWith(
          fontSize: 32, fontWeight: FontWeight.w600, height: 1.25,
          letterSpacing: 0, color: color),
      headlineMedium: base.headlineMedium?.copyWith(
          fontSize: 28, fontWeight: FontWeight.w600, height: 1.28,
          letterSpacing: 0, color: color),
      titleLarge: base.titleLarge?.copyWith(
          fontSize: 22, fontWeight: FontWeight.w600, height: 1.27,
          letterSpacing: 0, color: color),
      titleMedium: base.titleMedium?.copyWith(
          fontSize: 16, fontWeight: FontWeight.w500, height: 1.50,
          letterSpacing: 0.15, color: color),
      bodyLarge: base.bodyLarge?.copyWith(
          fontSize: 16, fontWeight: FontWeight.w400, height: 1.50,
          letterSpacing: 0.5, color: color),
      bodyMedium: base.bodyMedium?.copyWith(
          fontSize: 14, fontWeight: FontWeight.w400, height: 1.43,
          letterSpacing: 0.25, color: secondaryColor),
      bodySmall: base.bodySmall?.copyWith(
          fontSize: 12, fontWeight: FontWeight.w400, height: 1.33,
          letterSpacing: 0.4, color: secondaryColor),
      labelLarge: base.labelLarge?.copyWith(
          fontSize: 14, fontWeight: FontWeight.w500, height: 1.43,
          letterSpacing: 0.1, color: color),
      labelMedium: base.labelMedium?.copyWith(
          fontSize: 12, fontWeight: FontWeight.w500, height: 1.33,
          letterSpacing: 0.5, color: color),
      labelSmall: base.labelSmall?.copyWith(
          fontSize: 11, fontWeight: FontWeight.w500, height: 1.45,
          letterSpacing: 0.5, color: secondaryColor),
    );
  }

  static const light = HoomiTypography(fontFamily: _interFamily);
  static const dark = HoomiTypography(fontFamily: _interFamily);

  @override
  HoomiTypography copyWith({String? fontFamily}) {
    return HoomiTypography(fontFamily: fontFamily ?? this.fontFamily);
  }

  @override
  HoomiTypography lerp(HoomiTypography? other, double t) => this;
}
