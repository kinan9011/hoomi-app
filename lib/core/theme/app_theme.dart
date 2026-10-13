import 'package:flutter/material.dart';

import 'appearance_notifier.dart';
import 'hoomi_colors.dart';
import 'hoomi_spacing.dart';
import 'hoomi_typography.dart';

/// Hoomi application theme.
///
/// Provides Material 3 [ThemeData] computed from the current [AppearanceState].
/// All downstream widgets consume design tokens via the [HoomiColors] and
/// [HoomiTypography] [ThemeExtension]s attached to the returned [ThemeData].
///
/// Call [buildTheme] from [MaterialApp] with a [ref.watch(appearanceNotifierProvider)]
/// result to ensure immediate app-wide repaints on palette/density changes.
class AppTheme {
  AppTheme._();

  /// Builds a complete [ThemeData] for the given [AppearanceState] and [brightness].
  ///
  /// Pure function — no side effects, no global state reads.
  static ThemeData buildTheme({
    required AppearanceState state,
    required Brightness brightness,
  }) {
    // 1. Resolve all color tokens for this palette + brightness combination.
    final colors = _colorsForState(state, brightness);

    // 2. Build ColorScheme, seeded from accent and with v2 overrides applied.
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: colors.accent,
          brightness: brightness,
        ).copyWith(
          primary: colors.accent,
          onPrimary: colors.accentInk,
          primaryContainer: colors.accentSoft,
          surface: colors.surface,
          onSurface: colors.ink,
          outline: colors.hairline,
          error: colors.danger,
          // The seed's onError was derived for the seed's own error tone, not
          // for [HoomiColors.danger]; pick whichever of black/white reads on it.
          onError: HoomiColors.readableOn(colors.danger),
        );

    // 3. Build HoomiTypography instance with density-shifted semantic text styles.
    final typography = HoomiTypography(
      fontFamily: 'Plus Jakarta Sans',
      displayTitle: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: colors.ink,
        height: 1.20,
      ),
      valueFigure: TextStyle(
        fontSize: 13 + state.density.fontShift,
        fontWeight: FontWeight.w700,
        color: colors.ink,
        height: 1.25,
      ),
      labelStrong: TextStyle(
        fontSize: 13 + state.density.fontShift,
        fontWeight: FontWeight.w700,
        color: colors.ink,
        height: 1.40,
      ),
      mutedText: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w400,
        color: colors.inkMuted,
        height: 1.40,
      ),
    );

    // 4. Build Material TextTheme with density-shifted sizes and v2 ink colors.
    final textTheme = HoomiTypography.buildTextTheme(
      brightness: brightness,
      fontShift: state.density.fontShift,
      inkColor: colors.ink,
      inkSoftColor: colors.inkSoft,
    );

    // 5. ListTileTheme carries density-based row padding.
    final listTileTheme = ListTileThemeData(
      minVerticalPadding: state.density.rowPad,
    );

    // 6. Compose final ThemeData. extensions must NOT be const — values are
    //    runtime-computed via HoomiColors.forAccent() and HoomiTypography().
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: textTheme,
      listTileTheme: listTileTheme,
      extensions: [colors, typography],
    );
  }

  /// Picks the canonical palette unless a custom hex override is present.
  /// Custom colors are seeded into Material 3 via [ColorScheme.fromSeed] and
  /// blended with the matching OKLCH dark/light surfaces so the result stays
  /// legible in both modes.
  static HoomiColors _colorsForState(
    AppearanceState state,
    Brightness brightness,
  ) {
    // hasCustomAccent validates the #RRGGBB shape, so the parse below can't
    // throw on a corrupt persisted value.
    if (!state.hasCustomAccent) {
      return HoomiColors.forAccent(state.accentPalette, brightness);
    }
    final seed = Color(
      int.parse(state.customAccentHex!.substring(1), radix: 16) | 0xFF000000,
    );
    final base = HoomiColors.forAccent(state.accentPalette, brightness);
    final isDark = brightness == Brightness.dark;
    final softL = isDark ? 0.30 : 0.93;
    final softC = isDark ? 0.05 : 0.04;
    final softH = HSLColor.fromColor(seed).hue;
    final deepL = isDark ? 0.65 : 0.42;
    final deepC = isDark ? 0.13 : 0.10;
    // accentInk is text/icons drawn ON the accent (onPrimary). It must follow
    // the seed's own lightness, not the theme brightness: a user-picked
    // yellow in light mode needs dark ink, a navy in dark mode needs light.
    final seedIsLight = HoomiColors.readableOn(seed) == Colors.black;
    final accentInkL = seedIsLight ? 0.15 : 0.98;
    const accentInkC = 0.01;
    return base.copyWith(
      accent: seed,
      accentSoft: HoomiColors.oklchToColor(softL, softC, softH),
      accentInk: HoomiColors.oklchToColor(accentInkL, accentInkC, softH),
      accentDeep: HoomiColors.oklchToColor(deepL, deepC, softH),
    );
  }
}
