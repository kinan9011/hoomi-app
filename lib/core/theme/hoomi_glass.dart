import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'appearance_notifier.dart';
import 'glass_options.dart';
import 'hoomi_colors.dart';

/// Foreground/background pair for pills, thumbs and status chips
/// (design `tone()`, `hoomi-core.jsx:133`).
@immutable
class HoomiTone {
  const HoomiTone(this.fg, this.bg);
  final Color fg, bg;
}

/// Glass-only design tokens (`makeT`, `hoomi-core.jsx:121-150`) that
/// [HoomiColors] has no field for: blur, card cover, radius, tones and the
/// card / bar / sheet decorations.
///
/// Decorations carry no blur — glass widgets wrap them in a `BackdropFilter`
/// using [cardBlur] / [barBlur] / [sheetBlur]. Access via `context.glass`.
class HoomiGlass extends ThemeExtension<HoomiGlass> {
  HoomiGlass._({
    required this.dark,
    required this.hue,
    required this.radius,
    required this.blur,
    required this.opacity,
    required this.textScale,
    required this.cardStyle,
    required this.bgStyle,
    required this.barStyle,
    required this.ink,
    required this.inkSoft,
    required this.inkMuted,
    required this.hair,
    required this.rim,
    required this.field,
    required this.accent,
    required this.accentInk,
    required this.accentSoft,
    required this.accentText,
    required this.accentDeep,
    required this.scrim,
    required this.glassBase,
    required this.shadow,
    required this.ok,
    required this.warn,
    required this.danger,
    required this.info,
  });

  factory HoomiGlass.resolve(AppearanceState s, Brightness b) {
    final d = b == Brightness.dark;
    final h = s.effectiveHue;
    Color ok(double l, double c, double hue, [double a = 1]) =>
        HoomiColors.oklch(l, c, hue, a);
    HoomiTone tone(double hue, double c) => _tone(d, hue, c);

    // A user-picked custom colour is used as-is; its ink follows the colour's
    // own lightness (a yellow needs dark ink even in light mode).
    // Light-mode accent pair is contrast-corrected for hues ≈108–245 (see
    // HoomiColors.lightAccent).
    final custom = s.customAccent;
    final light = HoomiColors.lightAccent(h);
    final accent = custom ?? (d ? ok(0.76, 0.15, h) : light.accent);
    final accentInk = custom == null
        ? (d ? ok(0.2, 0.04, h) : light.ink)
        : ok(
            HoomiColors.readableOn(custom) == Colors.black ? 0.15 : 0.98,
            0.01,
            h,
          );

    return HoomiGlass._(
      dark: d,
      hue: h,
      radius: s.radius,
      blur: s.blur,
      opacity: s.opacity,
      textScale: s.textSize.scale,
      cardStyle: s.cardStyle,
      bgStyle: s.bgStyle,
      barStyle: s.barStyle,
      ink: d ? ok(0.97, 0.005, h) : ok(0.2, 0.02, h),
      inkSoft: d ? ok(0.84, 0.01, h) : ok(0.38, 0.02, h),
      inkMuted: d ? ok(0.72, 0.015, h) : ok(0.48, 0.02, h),
      hair: d ? ok(1, 0, 0, 0.12) : ok(0.3, 0.03, h, 0.12),
      rim: d ? ok(1, 0, 0, 0.13) : ok(1, 0, 0, 0.75),
      field: d ? ok(1, 0, 0, 0.08) : ok(1, 0, 0, 0.65),
      accent: accent,
      accentInk: accentInk,
      accentSoft: d ? ok(0.4, 0.1, h, 0.6) : ok(0.91, 0.06, h, 0.9),
      accentText: d ? ok(0.9, 0.08, h) : ok(0.42, 0.16, h),
      accentDeep: ok(d ? 0.6 : 0.46, 0.18, h),
      scrim: ok(0.1, 0.02, 0, 0.38),
      glassBase: switch ((s.glassTint, d)) {
        (HoomiGlassTint.accent, true) => ok(0.3, 0.06, h),
        (HoomiGlassTint.accent, false) => ok(0.975, 0.03, h),
        (HoomiGlassTint.neutral, true) => ok(0.25, 0.012, h),
        (HoomiGlassTint.neutral, false) => ok(0.995, 0.004, h),
      },
      shadow: [
        BoxShadow(
          offset: const Offset(0, 10),
          blurRadius: 30,
          color: d ? ok(0, 0, 0, 0.35) : ok(0.35, 0.08, h, 0.10),
        ),
      ],
      ok: tone(150, 0.14),
      warn: tone(warnHue, 0.13),
      danger: tone(dangerHue, 0.17),
      info: tone(240, 0.12),
    );
  }

  final bool dark;
  final double hue, radius, blur, opacity, textScale;
  final HoomiCardStyle cardStyle;
  final HoomiBgStyle bgStyle;
  final HoomiBarStyle barStyle;
  final Color ink, inkSoft, inkMuted, hair, rim, field;
  final Color accent, accentInk, accentSoft, accentText, accentDeep;
  final Color scrim;

  /// Opaque glass fill colour (`gb`); decorations apply the cover alpha.
  final Color glassBase;
  final List<BoxShadow> shadow;
  final HoomiTone ok, warn, danger, info;

  /// Hues of the [warn] and [danger] tones, for widgets that take a hue
  /// rather than a colour (e.g. `HBar`).
  static const double warnHue = 70;
  static const double dangerHue = 25;

  /// Module / category tone for a hue (thumbs, module pills).
  HoomiTone modTone(double hue) => _tone(dark, hue, 0.13);

  static HoomiTone _tone(bool d, double hue, double c) => HoomiTone(
    d ? HoomiColors.oklch(0.82, c, hue) : HoomiColors.oklch(0.47, c, hue),
    d
        ? HoomiColors.oklch(0.36, 0.08, hue, 0.6)
        : HoomiColors.oklch(0.93, 0.05, hue, 0.9),
  );

  BoxDecoration _glassOf(double cover, BorderRadius? r) => BoxDecoration(
    color: glassBase.withValues(alpha: cover),
    border: Border.all(color: rim),
    boxShadow: shadow,
    borderRadius: r,
  );

  /// Card surface for the user's [cardStyle] (`T.card`).
  BoxDecoration card({double? radius}) {
    final r = BorderRadius.circular(radius ?? this.radius);
    final h = hue;
    return switch (cardStyle) {
      HoomiCardStyle.glass => _glassOf(opacity, r),
      HoomiCardStyle.solid => BoxDecoration(
        color: dark
            ? HoomiColors.oklch(0.23, 0.015, h)
            : HoomiColors.oklch(0.995, 0.003, h),
        border: Border.all(color: hair),
        boxShadow: dark
            ? null
            : [
                BoxShadow(
                  offset: const Offset(0, 2),
                  blurRadius: 10,
                  color: HoomiColors.oklch(0.35, 0.05, h, 0.07),
                ),
              ],
        borderRadius: r,
      ),
      HoomiCardStyle.outline => BoxDecoration(
        color: glassBase.withValues(alpha: 0.14),
        border: Border.all(
          width: 1.5,
          color: dark
              ? HoomiColors.oklch(1, 0, 0, 0.3)
              : HoomiColors.oklch(0.3, 0.03, h, 0.24),
        ),
        borderRadius: r,
      ),
    };
  }

  /// Backdrop blur behind cards; only glass cards blur.
  double get cardBlur => cardStyle == HoomiCardStyle.glass ? blur : 0;

  /// Bars, icon buttons, search pills. No radius — callers add their shape.
  BoxDecoration get bar => _glassOf(math.max(opacity, 0.72), null);

  /// Top and bottom bars: the user's own cover, so content scrolling under
  /// them shows through the blur. No radius — callers add their shape.
  BoxDecoration get chrome => _glassOf(opacity, null);

  /// Sheets, dialogs, drawer. No radius — callers add their shape.
  BoxDecoration get sheet => _glassOf(math.max(opacity, 0.84), null);

  double get barBlur => math.max(blur, 20);
  double get sheetBlur => math.max(blur, 24);

  // ponytail: tokens are rebuilt from AppearanceState on every change, so
  // nobody copies them; lerp snaps at the midpoint instead of tweening 30
  // fields. Tween per field if theme cross-fades ever look jumpy.
  @override
  HoomiGlass copyWith() => this;

  @override
  HoomiGlass lerp(HoomiGlass? other, double t) =>
      other == null || t < 0.5 ? this : other;
}

final Map<Brightness, HoomiGlass> _defaultGlass = {};

extension HoomiGlassContext on BuildContext {
  /// Glass tokens of the ambient theme (always attached by `AppTheme`).
  /// Themes without them (plain `MaterialApp` in tests, previews) get the
  /// default appearance's tokens instead of a crash.
  HoomiGlass get glass {
    final theme = Theme.of(this);
    return theme.extension<HoomiGlass>() ??
        _defaultGlass.putIfAbsent(
          theme.brightness,
          () => HoomiGlass.resolve(const AppearanceState(), theme.brightness),
        );
  }
}
