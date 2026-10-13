import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Initializer that disables GoogleFonts runtime font fetching when running
/// inside flutter_test. Called from `main.dart` in test mode and from
/// production test setups.
void disableGoogleFontsInTests() {
  if (const bool.fromEnvironment('FLUTTER_TEST')) {
    GoogleFonts.config.allowRuntimeFetching = false;
  }
}

/// Custom ThemeExtension for Hoomi typography tokens.
/// Access via: Theme.of(context).extension[HoomiTypography]()!
/// Prefer Theme.of(context).textTheme for standard Material roles.
/// Use this extension for Hoomi-specific semantic overrides.
class HoomiTypography extends ThemeExtension<HoomiTypography> {
  HoomiTypography({
    required this.fontFamily,
    required this.displayTitle,
    required this.valueFigure,
    required this.labelStrong,
    required this.mutedText,
  });

  final String fontFamily;

  /// 28sp, w700, lh 1.20 — page/section display headings.
  /// Exempt from fontShift; size is fixed.
  final TextStyle displayTitle;

  /// 13sp + fontShift, w700, lh 1.25 — monetary / numeric value emphasis.
  final TextStyle valueFigure;

  /// 13sp + fontShift, w700, lh 1.40 — strong inline labels and metadata.
  final TextStyle labelStrong;

  /// 11sp, w400, lh 1.40 — muted/placeholder/timestamp text.
  /// Exempt from fontShift; size is fixed.
  final TextStyle mutedText;

  /// Builds a Material [TextTheme] for the given [brightness].
  ///
  /// [fontShift] is added to body/label font sizes (not display). Default 0.0.
  /// [inkColor] is the primary text color override; falls back to hardcoded values.
  /// [inkSoftColor] is the secondary text color override; falls back to hardcoded values.
  static TextTheme buildTextTheme({
    required Brightness brightness,
    double fontShift = 0.0,
    Color? inkColor,
    Color? inkSoftColor,
  }) {
    // In tests, skip the network roundtrip and start with an empty
    // TextTheme. Production builds keep the Plus Jakarta Sans typography.
    final base =
        (const bool.fromEnvironment('FLUTTER_TEST') ||
            // Platform throws on web; guard before touching it.
            !kIsWeb &&
                kDebugMode &&
                Platform.environment.containsKey('FLUTTER_TEST'))
        ? const TextTheme()
        : GoogleFonts.plusJakartaSansTextTheme();
    final color =
        inkColor ??
        (brightness == Brightness.light
            ? const Color(0xFF2C241E)
            : const Color(0xFFF4EEE8));
    final secondaryColor =
        inkSoftColor ??
        (brightness == Brightness.light
            ? const Color(0xFF5E5147)
            : const Color(0xFFD5C7BC));

    return base.copyWith(
      displayLarge: base.displayLarge?.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        height: 1.20,
        letterSpacing: 0,
        color: color,
      ),
      displayMedium: base.displayMedium?.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w700,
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
        fontSize: 16,
        fontWeight: FontWeight.w700,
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
        fontSize: 16 + fontShift,
        fontWeight: FontWeight.w400,
        height: 1.50,
        letterSpacing: 0,
        color: color,
      ),
      bodyMedium: base.bodyMedium?.copyWith(
        fontSize: 13 + fontShift,
        fontWeight: FontWeight.w400,
        height: 1.50,
        letterSpacing: 0,
        color: color,
      ),
      bodySmall: base.bodySmall?.copyWith(
        fontSize: 13 + fontShift,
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
        fontSize: 11 + fontShift,
        fontWeight: FontWeight.w700,
        height: 1.43,
        letterSpacing: 0,
        color: secondaryColor,
      ),
    );
  }

  @override
  HoomiTypography copyWith({
    String? fontFamily,
    TextStyle? displayTitle,
    TextStyle? valueFigure,
    TextStyle? labelStrong,
    TextStyle? mutedText,
  }) {
    return HoomiTypography(
      fontFamily: fontFamily ?? this.fontFamily,
      displayTitle: displayTitle ?? this.displayTitle,
      valueFigure: valueFigure ?? this.valueFigure,
      labelStrong: labelStrong ?? this.labelStrong,
      mutedText: mutedText ?? this.mutedText,
    );
  }

  @override
  HoomiTypography lerp(HoomiTypography? other, double t) {
    if (other is! HoomiTypography) return this;
    return HoomiTypography(
      fontFamily: fontFamily,
      displayTitle: TextStyle.lerp(displayTitle, other.displayTitle, t)!,
      valueFigure: TextStyle.lerp(valueFigure, other.valueFigure, t)!,
      labelStrong: TextStyle.lerp(labelStrong, other.labelStrong, t)!,
      mutedText: TextStyle.lerp(mutedText, other.mutedText, t)!,
    );
  }
}
