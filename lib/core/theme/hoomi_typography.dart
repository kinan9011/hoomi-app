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
  /// Sizes and weights follow the redesign (`hoomi-core.jsx`: BigTitle 30/800,
  /// SecTitle 18/800, row title 16/700, button 15.5/700, chip 14/600, pill
  /// 12.5/700). Every size is multiplied by [scale] (design text size,
  /// rounded like `T.f`); [fontShift] (density) is then added to body/label
  /// sizes only. [inkColor] / [inkSoftColor] override the text colours.
  static TextTheme buildTextTheme({
    required Brightness brightness,
    double fontShift = 0.0,
    double scale = 1.0,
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

    TextStyle style(
      TextStyle? from,
      double size,
      FontWeight weight,
      double height, {
      double letterSpacing = 0,
      double shift = 0,
      Color? ink,
    }) => (from ?? const TextStyle()).copyWith(
      fontSize: (size * scale * 10).round() / 10 + shift,
      fontWeight: weight,
      height: height,
      letterSpacing: letterSpacing,
      color: ink ?? color,
    );

    const w500 = FontWeight.w500;
    const w600 = FontWeight.w600;
    const w700 = FontWeight.w700;
    const w800 = FontWeight.w800;
    final b = base;
    final f = fontShift;
    return base.copyWith(
      displayLarge: style(b.displayLarge, 30, w800, 1.1, letterSpacing: -0.6),
      displayMedium: style(
        b.displayMedium,
        28,
        w800,
        1.15,
        letterSpacing: -0.5,
      ),
      headlineLarge: style(b.headlineLarge, 20, w600, 1.30),
      headlineMedium: style(b.headlineMedium, 20, w600, 1.30),
      headlineSmall: style(b.headlineSmall, 21, w800, 1.25),
      titleLarge: style(b.titleLarge, 18, w800, 1.3, letterSpacing: -0.2),
      titleMedium: style(b.titleMedium, 16, w700, 1.3),
      titleSmall: style(b.titleSmall, 15.5, w700, 1.3),
      bodyLarge: style(b.bodyLarge, 16, w500, 1.45, shift: f),
      bodyMedium: style(b.bodyMedium, 15, w500, 1.45, shift: f),
      bodySmall: style(
        b.bodySmall,
        14,
        w500,
        1.4,
        shift: f,
        ink: secondaryColor,
      ),
      labelLarge: style(b.labelLarge, 15.5, w700, 1.3, shift: f),
      labelMedium: style(b.labelMedium, 14, w600, 1.3, shift: f),
      labelSmall: style(
        b.labelSmall,
        12.5,
        w700,
        1.3,
        shift: f,
        ink: secondaryColor,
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
