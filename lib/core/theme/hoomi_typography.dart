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

  static const String _fontFamily = 'Plus Jakarta Sans';

  static TextTheme buildTextTheme({Brightness brightness = Brightness.light}) {
    final base = GoogleFonts.plusJakartaSansTextTheme();
    final color = brightness == Brightness.light
        ? const Color(0xFF2C241E)
        : const Color(0xFFF4EEE8);
    final secondaryColor = brightness == Brightness.light
        ? const Color(0xFF5E5147)
        : const Color(0xFFD5C7BC);

    return base.copyWith(
      displayLarge: base.displayLarge?.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        height: 1.20,
        letterSpacing: 0,
        color: color,
      ),
      displayMedium: base.displayMedium?.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        height: 1.20,
        letterSpacing: 0,
        color: color,
      ),
      headlineLarge: base.headlineLarge?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        height: 1.30,
        letterSpacing: 0,
        color: color,
      ),
      headlineMedium: base.headlineMedium?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        height: 1.30,
        letterSpacing: 0,
        color: color,
      ),
      titleLarge: base.titleLarge?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        height: 1.30,
        letterSpacing: 0,
        color: color,
      ),
      titleMedium: base.titleMedium?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.43,
        letterSpacing: 0,
        color: color,
      ),
      bodyLarge: base.bodyLarge?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.50,
        letterSpacing: 0,
        color: color,
      ),
      bodyMedium: base.bodyMedium?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.50,
        letterSpacing: 0,
        color: secondaryColor,
      ),
      bodySmall: base.bodySmall?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.43,
        letterSpacing: 0,
        color: secondaryColor,
      ),
      labelLarge: base.labelLarge?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.43,
        letterSpacing: 0,
        color: color,
      ),
      labelMedium: base.labelMedium?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.43,
        letterSpacing: 0,
        color: color,
      ),
      labelSmall: base.labelSmall?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.43,
        letterSpacing: 0,
        color: secondaryColor,
      ),
    );
  }

  static const light = HoomiTypography(fontFamily: _fontFamily);
  static const dark = HoomiTypography(fontFamily: _fontFamily);

  @override
  HoomiTypography copyWith({String? fontFamily}) {
    return HoomiTypography(fontFamily: fontFamily ?? this.fontFamily);
  }

  @override
  HoomiTypography lerp(HoomiTypography? other, double t) => this;
}
