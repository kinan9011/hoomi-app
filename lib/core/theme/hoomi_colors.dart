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

  static const light = HoomiColors(
    primary: Color(0xFFB86B45),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFF2DED2),
    secondary: Color(0xFF5B6784),
    secondaryContainer: Color(0xFFDFE3F6),
    surface: Color(0xFFFBFAF6),
    surfaceVariant: Color(0xFFF3F1EC),
    onSurface: Color(0xFF2C241E),
    onSurfaceVariant: Color(0xFF5E5147),
    error: Color(0xFFB3261E),
    errorContainer: Color(0xFFF9DEDC),
    success: Color(0xFF2E7D32),
    successContainer: Color(0xFFE8F5E9),
    warning: Color(0xFFF9A825),
    warningContainer: Color(0xFFFFF8E1),
    danger: Color(0xFFC62828),
    dangerContainer: Color(0xFFFFEBEE),
    info: Color(0xFF1565C0),
    infoContainer: Color(0xFFE3F2FD),
    outline: Color(0xFFCFC1B6),
    outlineVariant: Color(0xFFE8DED5),
  );

  static const dark = HoomiColors(
    primary: Color(0xFFD9946F),
    onPrimary: Color(0xFF2A140A),
    primaryContainer: Color(0xFF5C3323),
    secondary: Color(0xFFD8C2B5),
    secondaryContainer: Color(0xFF4A3A31),
    surface: Color(0xFF24211D),
    surfaceVariant: Color(0xFF332F29),
    onSurface: Color(0xFFF4EEE8),
    onSurfaceVariant: Color(0xFFD5C7BC),
    error: Color(0xFFF2B8B5),
    errorContainer: Color(0xFF8C1D18),
    success: Color(0xFF81C784),
    successContainer: Color(0xFF1B5E20),
    warning: Color(0xFFFFD54F),
    warningContainer: Color(0xFF5D4037),
    danger: Color(0xFFEF9A9A),
    dangerContainer: Color(0xFF8C1D18),
    info: Color(0xFF64B5F6),
    infoContainer: Color(0xFF0D47A1),
    outline: Color(0xFF5F564F),
    outlineVariant: Color(0xFF4A433D),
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
