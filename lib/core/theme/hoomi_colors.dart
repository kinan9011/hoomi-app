import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../env.dart';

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

  /// WCAG 2.x contrast ratio of two opaque colours (1–21).
  static double contrast(Color a, Color b) {
    final la = a.computeLuminance();
    final lb = b.computeLuminance();
    return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
  }

  /// Light-mode accent fill and the ink drawn on it (`makeT`: accent
  /// `oklch(0.56 0.18 h)`, ink white).
  ///
  // ponytail: prototype deviation for hues ≈108–245 (yellow-green, green,
  // teal, cyan, sky): white on oklch(0.56 0.18 h) drops to 3.8–4.49:1 there,
  // so the ink switches to a dark ink oklch(0.15 0.03 h), and at the band
  // edges (≈108–140 / 240–245) the accent lightens in 0.005 L steps (max
  // +0.01 L) until that ink reaches 4.5:1. Every other hue keeps the
  // prototype pair. Guarded by test/core/theme/contrast_test.dart.
  static ({Color accent, Color ink}) lightAccent(double h) {
    const white = Color(0xFFFFFFFF);
    var accent = oklch(0.56, 0.18, h);
    if (contrast(white, accent) >= 4.5) return (accent: accent, ink: white);
    final ink = oklch(0.15, 0.03, h);
    for (var l = 0.565; contrast(ink, accent) < 4.5 && l <= 0.7; l += 0.005) {
      accent = oklch(l, 0.18, h);
    }
    return (accent: accent, ink: ink);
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

  /// [oklchToColor] with an alpha channel (CSS `oklch(l c h / alpha)`).
  static Color oklch(double l, double c, double h, [double alpha = 1]) =>
      oklchToColor(l, c, h).withValues(alpha: alpha);

  /// OKLab chroma under which [hueOf] treats a colour as grey.
  static const double greyChroma = 0.005;

  /// OKLCH hue of [color] in degrees, 0–360 (sRGB → OKLab → atan2).
  ///
  /// Greys and near-greys (OKLab chroma below [greyChroma]) have no
  /// meaningful hue — rounding noise would pick an arbitrary one — so they
  /// return [Env.defaultAccentHue].
  static double hueOf(Color color) {
    double linear(double v) => v <= 0.04045
        ? v / 12.92
        : math.pow((v + 0.055) / 1.055, 2.4).toDouble();
    double cbrt(double v) => math.pow(v, 1 / 3).toDouble();
    final r = linear(color.r);
    final g = linear(color.g);
    final b = linear(color.b);
    final l = cbrt(0.4122214708 * r + 0.5363325363 * g + 0.0514459929 * b);
    final m = cbrt(0.2119034982 * r + 0.6806995451 * g + 0.1073969566 * b);
    final s = cbrt(0.0883024619 * r + 0.2817188376 * g + 0.6299787005 * b);
    final labA = 1.9779984951 * l - 2.4285922050 * m + 0.4505937099 * s;
    final labB = 0.0259040371 * l + 0.7827717662 * m - 0.8086757660 * s;
    if (math.sqrt(labA * labA + labB * labB) < greyChroma) {
      return Env.defaultAccentHue;
    }
    return (math.atan2(labB, labA) * 180 / math.pi + 360) % 360;
  }

  // ---------------------------------------------------------------------------
  // Factory: all tokens from one accent hue — design `makeT`
  // (`hoomi-core.jsx:121-150`, background base `:159`).
  // ---------------------------------------------------------------------------
  static HoomiColors forHue(double hue, Brightness brightness) {
    final h = hue;
    final d = brightness == Brightness.dark;
    final bg = d ? oklch(0.17, 0.03, h) : oklch(0.965, 0.014, h);
    final solidCard = d ? oklch(0.23, 0.015, h) : oklch(0.995, 0.003, h);
    final field = d ? oklch(1, 0, 0, 0.08) : oklch(1, 0, 0, 0.65);
    final hair = d ? oklch(1, 0, 0, 0.12) : oklch(0.3, 0.03, h, 0.12);
    Color toneFg(double hue, double c) =>
        d ? oklch(0.82, c, hue) : oklch(0.47, c, hue);
    final light = lightAccent(h);
    return HoomiColors(
      bg: bg,
      bgRaised: solidCard,
      surface: solidCard,
      surfaceAlt: Color.alphaBlend(field, bg),
      ink: d ? oklch(0.97, 0.005, h) : oklch(0.2, 0.02, h),
      inkSoft: d ? oklch(0.84, 0.01, h) : oklch(0.38, 0.02, h),
      inkMuted: d ? oklch(0.72, 0.015, h) : oklch(0.48, 0.02, h),
      hairline: hair,
      hairlineSoft: hair.withValues(alpha: hair.a / 2),
      accent: d ? oklch(0.76, 0.15, h) : light.accent,
      accentSoft: d ? oklch(0.4, 0.1, h, 0.6) : oklch(0.91, 0.06, h, 0.9),
      accentInk: d ? oklch(0.2, 0.04, h) : light.ink,
      accentDeep: oklch(d ? 0.6 : 0.46, 0.18, h),
      success: toneFg(150, 0.14),
      warning: toneFg(70, 0.13),
      danger: toneFg(25, 0.17),
      info: toneFg(240, 0.12),
    );
  }

  // ---------------------------------------------------------------------------
  // Static fallback for deferred feature files that use ?? HoomiColors.light
  // ---------------------------------------------------------------------------
  static final HoomiColors light = HoomiColors.forHue(340, Brightness.light);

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
