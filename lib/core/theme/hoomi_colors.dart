import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Custom ThemeExtension for Hoomi brand v2 color tokens.
///
/// Access via: `Theme.of(context).extension<HoomiColors>()!`
///
/// Token vocabulary: bg, bgRaised, surface, surfaceAlt, ink, inkSoft, inkMuted,
/// hairline, hairlineSoft, accent, accentSoft, accentInk, accentDeep,
/// success, warning, danger, info.
///
/// Note: @immutable removed — constructor cannot be const because
/// oklchToColor() calls math.cos/sin which are not const-evaluable.
class HoomiColors extends ThemeExtension<HoomiColors> {
  HoomiColors({
    required this.bg,
    required this.bgRaised,
    required this.surface,
    required this.surfaceAlt,
    required this.ink,
    required this.inkSoft,
    required this.inkMuted,
    required this.hairline,
    required this.hairlineSoft,
    required this.accent,
    required this.accentSoft,
    required this.accentInk,
    required this.accentDeep,
    required this.success,
    required this.warning,
    required this.danger,
    required this.info,
  });

  // Surface tokens
  final Color bg;
  final Color bgRaised;
  final Color surface;
  final Color surfaceAlt;

  // Ink tokens
  final Color ink;
  final Color inkSoft;
  final Color inkMuted;

  // Hairline tokens
  final Color hairline;
  final Color hairlineSoft;

  // Accent tokens
  final Color accent;
  final Color accentSoft;
  final Color accentInk;
  final Color accentDeep;

  // Semantic state tokens
  final Color success;
  final Color warning;
  final Color danger;
  final Color info;

  /// Black or white — whichever has the higher WCAG contrast on [background].
  ///
  /// Unlike [ThemeData.estimateBrightnessForColor] (which keeps white until
  /// luminance ~0.34), this flips to black at the true crossover (~0.18), so
  /// mid-tone fills such as the dark-mode danger red get legible text.
  static Color readableOn(Color background) {
    final l = background.computeLuminance();
    final whiteContrast = 1.05 / (l + 0.05);
    final blackContrast = (l + 0.05) / 0.05;
    return blackContrast > whiteContrast ? Colors.black : Colors.white;
  }

  /// Converts an OKLCH color to a Flutter [Color].
  ///
  /// Algorithm: OKLCH → OKLab → linear sRGB → gamma-compressed sRGB.
  /// Source: CSS Color Level 4 spec + OKLab paper (Ottosson 2020).
  static Color oklchToColor(double l, double c, double h) {
    // Step 1: OKLCH → OKLab
    final hRad = h * (math.pi / 180.0);
    final a = c * math.cos(hRad);
    final b = c * math.sin(hRad);

    // Step 2: OKLab → linear sRGB (via OKLab→XYZ→sRGB matrix)
    final lr = l + 0.3963377774 * a + 0.2158037573 * b;
    final mr = l - 0.1055613458 * a - 0.0638541728 * b;
    final sr = l - 0.0894841775 * a - 1.2914855480 * b;

    final lx = lr * lr * lr;
    final mx = mr * mr * mr;
    final sx = sr * sr * sr;

    final red = 4.0767416621 * lx - 3.3077115913 * mx + 0.2309699292 * sx;
    final green = -1.2684380046 * lx + 2.6097574011 * mx - 0.3413193965 * sx;
    final blue = -0.0041960863 * lx - 0.7034186147 * mx + 1.7076147010 * sx;

    // Step 3: sRGB gamma compression + clamp
    double gamma(double v) {
      final clamped = v.clamp(0.0, 1.0);
      return clamped <= 0.0031308
          ? 12.92 * clamped
          : 1.055 * (math.pow(clamped, 1.0 / 2.4) as double) - 0.055;
    }

    return Color.fromARGB(
      255,
      (gamma(red) * 255).round().clamp(0, 255),
      (gamma(green) * 255).round().clamp(0, 255),
      (gamma(blue) * 255).round().clamp(0, 255),
    );
  }

  // ---------------------------------------------------------------------------
  // Accent palette OKLCH tuples
  // ---------------------------------------------------------------------------
  // Each tuple: (baseL, baseC, baseH, softL_L, softL_C, softL_H,
  //              softD_L, softD_C, softD_H, inkL, inkC, inkH,
  //              deepL, deepC, deepH)
  static _AccentTokens _accentTokens(
    HoomiAccentPalette palette,
    Brightness brightness,
  ) {
    switch (palette) {
      case HoomiAccentPalette.terracotta:
        return _AccentTokens(
          base: oklchToColor(0.65, 0.14, 38),
          soft: brightness == Brightness.light
              ? oklchToColor(0.93, 0.04, 50)
              : oklchToColor(0.32, 0.06, 38),
          accentInk: oklchToColor(0.98, 0.01, 60),
          deep: brightness == Brightness.light
              ? oklchToColor(0.42, 0.10, 35)
              : oklchToColor(0.65, 0.14, 38), // dark: deep = base
        );
      case HoomiAccentPalette.forest:
        return _AccentTokens(
          base: oklchToColor(0.55, 0.10, 160),
          soft: brightness == Brightness.light
              ? oklchToColor(0.93, 0.03, 160)
              : oklchToColor(0.30, 0.05, 160),
          accentInk: oklchToColor(0.98, 0.01, 160),
          deep: brightness == Brightness.light
              ? oklchToColor(0.38, 0.08, 160)
              : oklchToColor(0.55, 0.10, 160),
        );
      case HoomiAccentPalette.indigo:
        return _AccentTokens(
          base: oklchToColor(0.55, 0.13, 275),
          soft: brightness == Brightness.light
              ? oklchToColor(0.93, 0.03, 275)
              : oklchToColor(0.30, 0.06, 275),
          accentInk: oklchToColor(0.98, 0.01, 275),
          deep: brightness == Brightness.light
              ? oklchToColor(0.40, 0.10, 275)
              : oklchToColor(0.55, 0.13, 275),
        );
      case HoomiAccentPalette.graphite:
        return _AccentTokens(
          base: oklchToColor(0.30, 0.02, 60),
          soft: brightness == Brightness.light
              ? oklchToColor(0.94, 0.01, 60)
              : oklchToColor(0.28, 0.01, 60),
          accentInk: oklchToColor(0.98, 0.005, 60),
          deep: brightness == Brightness.light
              ? oklchToColor(0.20, 0.01, 60)
              : oklchToColor(0.30, 0.02, 60),
        );
      case HoomiAccentPalette.tan:
        return _AccentTokens(
          base: oklchToColor(0.58, 0.09, 65),
          soft: brightness == Brightness.light
              ? oklchToColor(0.94, 0.03, 65)
              : oklchToColor(0.30, 0.04, 65),
          accentInk: oklchToColor(0.98, 0.01, 65),
          deep: brightness == Brightness.light
              ? oklchToColor(0.40, 0.07, 65)
              : oklchToColor(0.58, 0.09, 65),
        );
    }
  }

  // ---------------------------------------------------------------------------
  // Factory: compute all 17 tokens for a given accent palette and brightness
  // ---------------------------------------------------------------------------
  static HoomiColors forAccent(
    HoomiAccentPalette palette,
    Brightness brightness,
  ) {
    final a = _accentTokens(palette, brightness);

    if (brightness == Brightness.dark) {
      return HoomiColors(
        bg: oklchToColor(0.18, 0.008, 50),
        bgRaised: oklchToColor(0.22, 0.01, 50),
        surface: oklchToColor(0.24, 0.012, 50),
        surfaceAlt: oklchToColor(0.27, 0.013, 50),
        ink: oklchToColor(0.97, 0.005, 60),
        inkSoft: oklchToColor(0.78, 0.01, 60),
        inkMuted: oklchToColor(0.58, 0.01, 60),
        hairline: oklchToColor(0.32, 0.01, 50),
        hairlineSoft: oklchToColor(0.28, 0.008, 50),
        accent: a.base,
        accentSoft: a.soft,
        accentInk: a.accentInk,
        accentDeep: a.deep,
        success: oklchToColor(0.70, 0.13, 150),
        warning: oklchToColor(0.78, 0.14, 75),
        danger: oklchToColor(0.66, 0.18, 25),
        info: oklchToColor(0.68, 0.10, 230),
      );
    }

    // Brightness.light
    return HoomiColors(
      bg: oklchToColor(0.985, 0.006, 60),
      bgRaised: oklchToColor(0.995, 0.004, 60),
      surface: oklchToColor(1.0, 0.0, 0.0),
      surfaceAlt: oklchToColor(0.965, 0.008, 60),
      ink: oklchToColor(0.18, 0.01, 50),
      inkSoft: oklchToColor(0.38, 0.01, 50),
      inkMuted: oklchToColor(0.58, 0.008, 50),
      hairline: oklchToColor(0.91, 0.008, 60),
      hairlineSoft: oklchToColor(0.95, 0.006, 60),
      accent: a.base,
      accentSoft: a.soft,
      accentInk: a.accentInk,
      accentDeep: a.deep,
      success: oklchToColor(0.55, 0.13, 150),
      warning: oklchToColor(0.70, 0.15, 75),
      danger: oklchToColor(0.55, 0.20, 25),
      info: oklchToColor(0.55, 0.13, 230),
    );
  }

  // ---------------------------------------------------------------------------
  // Static fallback for deferred feature files that use ?? HoomiColors.light
  // ---------------------------------------------------------------------------
  static final HoomiColors light = HoomiColors.forAccent(
    HoomiAccentPalette.terracotta,
    Brightness.light,
  );

  // ---------------------------------------------------------------------------
  // Deprecated v1 compatibility getters — maps v1 field names to v2 equivalents.
  // Feature screens are migrated in Phases 35-40; these aliases prevent compile
  // breakage in the interim. (Rule 3 deviation: blocking compile errors)
  // ---------------------------------------------------------------------------

  /// Deprecated: use [accent] instead. Kept for Phase 35-40 migration.
  @Deprecated('Use accent instead')
  Color get primary => accent;

  /// Deprecated: use [accentInk] instead. Kept for Phase 35-40 migration.
  @Deprecated('Use accentInk instead')
  Color get onPrimary => accentInk;

  /// Deprecated: use [accentSoft] instead. Kept for Phase 35-40 migration.
  @Deprecated('Use accentSoft instead')
  Color get primaryContainer => accentSoft;

  /// Deprecated: use [inkSoft] instead. Kept for Phase 35-40 migration.
  @Deprecated('Use inkSoft instead')
  Color get secondary => inkSoft;

  /// Deprecated: use [surfaceAlt] instead. Kept for Phase 35-40 migration.
  @Deprecated('Use surfaceAlt instead')
  Color get secondaryContainer => surfaceAlt;

  /// Deprecated: use [surfaceAlt] instead. Kept for Phase 35-40 migration.
  @Deprecated('Use surfaceAlt instead')
  Color get surfaceVariant => surfaceAlt;

  /// Deprecated: use [ink] instead. Kept for Phase 35-40 migration.
  @Deprecated('Use ink instead')
  Color get onSurface => ink;

  /// Deprecated: use [inkSoft] instead. Kept for Phase 35-40 migration.
  @Deprecated('Use inkSoft instead')
  Color get onSurfaceVariant => inkSoft;

  /// Deprecated: use [danger] instead. Kept for Phase 35-40 migration.
  @Deprecated('Use danger instead')
  Color get error => danger;

  /// Deprecated: use [danger.withValues(alpha: 0.15)] instead. Kept for Phase 35-40 migration.
  @Deprecated('Use danger with low opacity instead')
  Color get errorContainer => danger.withValues(alpha: 0.15);

  /// Deprecated: use [success.withValues(alpha: 0.15)] instead. Kept for Phase 35-40 migration.
  @Deprecated('Use success with low opacity instead')
  Color get successContainer => success.withValues(alpha: 0.15);

  /// Deprecated: use [warning.withValues(alpha: 0.15)] instead. Kept for Phase 35-40 migration.
  @Deprecated('Use warning with low opacity instead')
  Color get warningContainer => warning.withValues(alpha: 0.15);

  /// Deprecated: use [danger.withValues(alpha: 0.15)] instead. Kept for Phase 35-40 migration.
  @Deprecated('Use danger with low opacity instead')
  Color get dangerContainer => danger.withValues(alpha: 0.15);

  /// Deprecated: use [hairline] instead. Kept for Phase 35-40 migration.
  @Deprecated('Use hairline instead')
  Color get outline => hairline;

  /// Deprecated: use [hairlineSoft] instead. Kept for Phase 35-40 migration.
  @Deprecated('Use hairlineSoft instead')
  Color get outlineVariant => hairlineSoft;

  // ---------------------------------------------------------------------------
  // ThemeExtension boilerplate
  // ---------------------------------------------------------------------------
  @override
  HoomiColors copyWith({
    Color? bg,
    Color? bgRaised,
    Color? surface,
    Color? surfaceAlt,
    Color? ink,
    Color? inkSoft,
    Color? inkMuted,
    Color? hairline,
    Color? hairlineSoft,
    Color? accent,
    Color? accentSoft,
    Color? accentInk,
    Color? accentDeep,
    Color? success,
    Color? warning,
    Color? danger,
    Color? info,
  }) {
    return HoomiColors(
      bg: bg ?? this.bg,
      bgRaised: bgRaised ?? this.bgRaised,
      surface: surface ?? this.surface,
      surfaceAlt: surfaceAlt ?? this.surfaceAlt,
      ink: ink ?? this.ink,
      inkSoft: inkSoft ?? this.inkSoft,
      inkMuted: inkMuted ?? this.inkMuted,
      hairline: hairline ?? this.hairline,
      hairlineSoft: hairlineSoft ?? this.hairlineSoft,
      accent: accent ?? this.accent,
      accentSoft: accentSoft ?? this.accentSoft,
      accentInk: accentInk ?? this.accentInk,
      accentDeep: accentDeep ?? this.accentDeep,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      danger: danger ?? this.danger,
      info: info ?? this.info,
    );
  }

  @override
  HoomiColors lerp(HoomiColors? other, double t) {
    if (other is! HoomiColors) return this;
    return HoomiColors(
      bg: Color.lerp(bg, other.bg, t)!,
      bgRaised: Color.lerp(bgRaised, other.bgRaised, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      inkSoft: Color.lerp(inkSoft, other.inkSoft, t)!,
      inkMuted: Color.lerp(inkMuted, other.inkMuted, t)!,
      hairline: Color.lerp(hairline, other.hairline, t)!,
      hairlineSoft: Color.lerp(hairlineSoft, other.hairlineSoft, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      accentInk: Color.lerp(accentInk, other.accentInk, t)!,
      accentDeep: Color.lerp(accentDeep, other.accentDeep, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      info: Color.lerp(info, other.info, t)!,
    );
  }
}

// ---------------------------------------------------------------------------
// Private helper: accent OKLCH resolved colors
// ---------------------------------------------------------------------------
class _AccentTokens {
  const _AccentTokens({
    required this.base,
    required this.soft,
    required this.accentInk,
    required this.deep,
  });

  final Color base;
  final Color soft;
  final Color accentInk;
  final Color deep;
}

// ---------------------------------------------------------------------------
// Accent palette enum
// ---------------------------------------------------------------------------
enum HoomiAccentPalette { terracotta, forest, indigo, graphite, tan }
