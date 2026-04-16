import 'package:flutter/material.dart';

/// Custom ThemeExtension for Hoomi brand color tokens.
/// Access via: Theme.of(context).extension<`HoomiColors`>()!
@immutable
class HoomiColors extends ThemeExtension<HoomiColors> {
  const HoomiColors({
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
  final Color outline;
  final Color outlineVariant;

  /// Light theme token set — matches UI-SPEC.md color table.
  static const light = HoomiColors(
    primary: Color(0xFF1A5CFF),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFD6E4FF),
    secondary: Color(0xFF5B6784),
    secondaryContainer: Color(0xFFDFE3F6),
    surface: Color(0xFFF8F9FF),
    surfaceVariant: Color(0xFFE4E7F5),
    onSurface: Color(0xFF10142A),
    onSurfaceVariant: Color(0xFF44475E),
    error: Color(0xFFB3261E),
    errorContainer: Color(0xFFF9DEDC),
    outline: Color(0xFF787B9E),
    outlineVariant: Color(0xFFC5C7E0),
  );

  /// Dark theme token set — matches UI-SPEC.md dark color table.
  static const dark = HoomiColors(
    primary: Color(0xFFADC6FF),
    onPrimary: Color(0xFF003285),
    primaryContainer: Color(0xFF004099),
    secondary: Color(0xFFBEC6DC),
    secondaryContainer: Color(0xFF434B5E),
    surface: Color(0xFF10142A),
    surfaceVariant: Color(0xFF1E2340),
    onSurface: Color(0xFFE3E5F8),
    onSurfaceVariant: Color(0xFFC5C7E0),
    error: Color(0xFFF2B8B5),
    errorContainer: Color(0xFF8C1D18),
    outline: Color(0xFF8F93B3),
    outlineVariant: Color(0xFF44475E),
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
      primaryContainer: Color.lerp(primaryContainer, other.primaryContainer, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      secondaryContainer: Color.lerp(secondaryContainer, other.secondaryContainer, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceVariant: Color.lerp(surfaceVariant, other.surfaceVariant, t)!,
      onSurface: Color.lerp(onSurface, other.onSurface, t)!,
      onSurfaceVariant: Color.lerp(onSurfaceVariant, other.onSurfaceVariant, t)!,
      error: Color.lerp(error, other.error, t)!,
      errorContainer: Color.lerp(errorContainer, other.errorContainer, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      outlineVariant: Color.lerp(outlineVariant, other.outlineVariant, t)!,
    );
  }
}
