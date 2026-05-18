import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Custom ThemeExtension for Hoomi brand color tokens.
/// Access via: Theme.of(context).extension<`HoomiColors`>()!
// Note: @immutable removed — v2 tokens are runtime-computed via oklchToColor (not const-evaluable).
class HoomiColors extends ThemeExtension<HoomiColors> {
  HoomiColors({
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.secondary,
    required this.secondaryContainer,
    required this.surface,
    required this.surfaceVariant,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.error,
    required this.errorContainer,
    required this.success,
    required this.successContainer,
    required this.warning,
    required this.warningContainer,
    required this.danger,
    required this.dangerContainer,
    required this.info,
    required this.infoContainer,
    required this.outline,
    required this.outlineVariant,
  });

  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color secondary;
  final Color secondaryContainer;
  final Color surface;
  final Color surfaceVariant;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color error;
  final Color errorContainer;
  final Color success;
  final Color successContainer;
  final Color warning;
  final Color warningContainer;
  final Color danger;
  final Color dangerContainer;
  final Color info;
  final Color infoContainer;
  final Color outline;
  final Color outlineVariant;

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

    // Step 3: sRGB gamma compression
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

  static final light = HoomiColors(
    primary: const Color(0xFFB86B45),
    onPrimary: const Color(0xFFFFFFFF),
    primaryContainer: const Color(0xFFF2DED2),
    secondary: const Color(0xFF5B6784),
    secondaryContainer: const Color(0xFFDFE3F6),
    surface: const Color(0xFFFBFAF6),
    surfaceVariant: const Color(0xFFF3F1EC),
    onSurface: const Color(0xFF2C241E),
    onSurfaceVariant: const Color(0xFF5E5147),
    error: const Color(0xFFB3261E),
    errorContainer: const Color(0xFFF9DEDC),
    success: const Color(0xFF2E7D32),
    successContainer: const Color(0xFFE8F5E9),
    warning: const Color(0xFFF9A825),
    warningContainer: const Color(0xFFFFF8E1),
    danger: const Color(0xFFC62828),
    dangerContainer: const Color(0xFFFFEBEE),
    info: const Color(0xFF1565C0),
    infoContainer: const Color(0xFFE3F2FD),
    outline: const Color(0xFFCFC1B6),
    outlineVariant: const Color(0xFFE8DED5),
  );

  static final dark = HoomiColors(
    primary: const Color(0xFFD9946F),
    onPrimary: const Color(0xFF2A140A),
    primaryContainer: const Color(0xFF5C3323),
    secondary: const Color(0xFFD8C2B5),
    secondaryContainer: const Color(0xFF4A3A31),
    surface: const Color(0xFF24211D),
    surfaceVariant: const Color(0xFF332F29),
    onSurface: const Color(0xFFF4EEE8),
    onSurfaceVariant: const Color(0xFFD5C7BC),
    error: const Color(0xFFF2B8B5),
    errorContainer: const Color(0xFF8C1D18),
    success: const Color(0xFF81C784),
    successContainer: const Color(0xFF1B5E20),
    warning: const Color(0xFFFFD54F),
    warningContainer: const Color(0xFF5D4037),
    danger: const Color(0xFFEF9A9A),
    dangerContainer: const Color(0xFF8C1D18),
    info: const Color(0xFF64B5F6),
    infoContainer: const Color(0xFF0D47A1),
    outline: const Color(0xFF5F564F),
    outlineVariant: const Color(0xFF4A433D),
  );

  @override
  HoomiColors copyWith({
    Color? primary,
    Color? onPrimary,
    Color? primaryContainer,
    Color? secondary,
    Color? secondaryContainer,
    Color? surface,
    Color? surfaceVariant,
    Color? onSurface,
    Color? onSurfaceVariant,
    Color? error,
    Color? errorContainer,
    Color? success,
    Color? successContainer,
    Color? warning,
    Color? warningContainer,
    Color? danger,
    Color? dangerContainer,
    Color? info,
    Color? infoContainer,
    Color? outline,
    Color? outlineVariant,
  }) {
    return HoomiColors(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      primaryContainer: primaryContainer ?? this.primaryContainer,
      secondary: secondary ?? this.secondary,
      secondaryContainer: secondaryContainer ?? this.secondaryContainer,
      surface: surface ?? this.surface,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      onSurface: onSurface ?? this.onSurface,
      onSurfaceVariant: onSurfaceVariant ?? this.onSurfaceVariant,
      error: error ?? this.error,
      errorContainer: errorContainer ?? this.errorContainer,
      success: success ?? this.success,
      successContainer: successContainer ?? this.successContainer,
      warning: warning ?? this.warning,
      warningContainer: warningContainer ?? this.warningContainer,
      danger: danger ?? this.danger,
      dangerContainer: dangerContainer ?? this.dangerContainer,
      info: info ?? this.info,
      infoContainer: infoContainer ?? this.infoContainer,
      outline: outline ?? this.outline,
      outlineVariant: outlineVariant ?? this.outlineVariant,
    );
  }

  @override
  HoomiColors lerp(HoomiColors? other, double t) {
    if (other is! HoomiColors) return this;
    return HoomiColors(
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      primaryContainer: Color.lerp(
        primaryContainer,
        other.primaryContainer,
        t,
      )!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      secondaryContainer: Color.lerp(
        secondaryContainer,
        other.secondaryContainer,
        t,
      )!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceVariant: Color.lerp(surfaceVariant, other.surfaceVariant, t)!,
      onSurface: Color.lerp(onSurface, other.onSurface, t)!,
      onSurfaceVariant: Color.lerp(
        onSurfaceVariant,
        other.onSurfaceVariant,
        t,
      )!,
      error: Color.lerp(error, other.error, t)!,
      errorContainer: Color.lerp(errorContainer, other.errorContainer, t)!,
      success: Color.lerp(success, other.success, t)!,
      successContainer: Color.lerp(
        successContainer,
        other.successContainer,
        t,
      )!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningContainer: Color.lerp(
        warningContainer,
        other.warningContainer,
        t,
      )!,
      danger: Color.lerp(danger, other.danger, t)!,
      dangerContainer: Color.lerp(dangerContainer, other.dangerContainer, t)!,
      info: Color.lerp(info, other.info, t)!,
      infoContainer: Color.lerp(infoContainer, other.infoContainer, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      outlineVariant: Color.lerp(outlineVariant, other.outlineVariant, t)!,
    );
  }
}

enum HoomiAccentPalette { terracotta, forest, indigo, graphite, tan }
