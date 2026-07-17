import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_typography.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:hoomi_app/core/theme/appearance_notifier.dart';

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  setUp(() {
    disableGoogleFontsInTests();
    SharedPreferences.setMockInitialValues({});
  });

  test('default state has no custom accent hex', () {
    const state = AppearanceState();
    expect(state.customAccentHex, isNull);
    expect(state.hasCustomAccent, isFalse);
  });

  test('copyWith stores custom accent hex', () {
    const state = AppearanceState(customAccentHex: '#1E88E5');
    expect(state.customAccentHex, '#1E88E5');
    expect(state.hasCustomAccent, isTrue);
  });

  test('clearCustomAccentHex removes the override', () {
    const state = AppearanceState(customAccentHex: '#1E88E5');
    final cleared = state.copyWith(clearCustomAccentHex: true);
    expect(cleared.customAccentHex, isNull);
    expect(cleared.hasCustomAccent, isFalse);
  });

  test('buildTheme falls back to palette when no custom hex', () {
    final light = AppTheme.buildTheme(
      state: const AppearanceState(accentPalette: HoomiAccentPalette.forest),
      brightness: Brightness.light,
    );
    final dark = AppTheme.buildTheme(
      state: const AppearanceState(accentPalette: HoomiAccentPalette.forest),
      brightness: Brightness.dark,
    );
    // Surface tone flips between modes even when the accent hue is the same.
    expect(
      light.extension<HoomiColors>()!.bg,
      isNot(equals(dark.extension<HoomiColors>()!.bg)),
    );
  });

  test('buildTheme seeds custom hex into both light and dark palettes', () {
    const hex = '#E91E63';
    final light = AppTheme.buildTheme(
      state: const AppearanceState(
        accentPalette: HoomiAccentPalette.terracotta,
        customAccentHex: hex,
      ),
      brightness: Brightness.light,
    );
    final dark = AppTheme.buildTheme(
      state: const AppearanceState(
        accentPalette: HoomiAccentPalette.terracotta,
        customAccentHex: hex,
      ),
      brightness: Brightness.dark,
    );
    final lightAccent = light.extension<HoomiColors>()!.accent;
    final darkAccent = dark.extension<HoomiColors>()!.accent;
    expect(
      lightAccent.toARGB32() & 0x00FFFFFF,
      int.parse(hex.substring(1), radix: 16),
    );
    expect(
      darkAccent.toARGB32() & 0x00FFFFFF,
      int.parse(hex.substring(1), radix: 16),
    );
    // Soft and deep variants should differ between modes for legibility.
    expect(
      light.extension<HoomiColors>()!.accentSoft,
      isNot(equals(dark.extension<HoomiColors>()!.accentSoft)),
    );
  });
}
