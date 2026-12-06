import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/glass_options.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';

Future<(AppearanceNotifier, InMemoryServerStore)> _loaded(
  Map<String, String> stored,
) async {
  final store = InMemoryServerStore();
  for (final e in stored.entries) {
    await store.setString(e.key, e.value);
  }
  final n = AppearanceNotifier(store);
  await n.load();
  return (n, store);
}

void main() {
  test('fresh install loads Frost defaults with system theme', () async {
    final (n, _) = await _loaded({});
    final s = n.state;
    expect(s.themeMode, ThemeMode.system);
    expect(s.accentHue, 340);
    expect(s.bgStyle, HoomiBgStyle.blobs);
    expect(s.blur, 26);
    expect(s.opacity, 0.55);
    expect(s.glassTint, HoomiGlassTint.neutral);
    expect(s.cardStyle, HoomiCardStyle.glass);
    expect(s.radius, 26);
    expect(s.textSize, HoomiTextSize.standard);
    expect(s.barStyle, HoomiBarStyle.floating);
    expect(s.density, HoomiDensity.comfortable);
    expect(s.customAccentHex, isNull);
  });

  test(
    'migrates palette forest to hue 160 and removes accent_palette key',
    () async {
      const expected = {
        'terracotta': 38.0,
        'forest': 160.0,
        'indigo': 275.0,
        'graphite': 50.0,
        'tan': 65.0,
      };
      for (final e in expected.entries) {
        final (n, store) = await _loaded({Env.keyAccentPalette: e.key});
        expect(n.state.accentHue, e.value, reason: e.key);
        expect(await store.getString(Env.keyAccentPalette), isNull);
        expect(
          double.parse((await store.getString(Env.keyAccentHue))!),
          e.value,
        );
        // Second launch reads the migrated hue, not the default.
        final again = AppearanceNotifier(store);
        await again.load();
        expect(again.state.accentHue, e.value, reason: '${e.key} reload');
      }
    },
  );

  test('an explicit accent_hue wins over a leftover palette', () async {
    final (n, store) = await _loaded({
      Env.keyAccentPalette: 'forest',
      Env.keyAccentHue: '250',
    });
    expect(n.state.accentHue, 250);
    expect(await store.getString(Env.keyAccentPalette), isNull);
  });

  test('legacy custom hex without hue migrates to its own hue', () async {
    final (n, _) = await _loaded({
      Env.keyAccentPalette: 'forest',
      Env.keyCustomAccentHex: '#31835D',
    });
    expect(n.state.customAccentHex, '#31835D');
    expect(
      n.state.accentHue,
      closeTo(HoomiColors.hueOf(const Color(0xFF31835D)), 0.5),
    );
  });

  test(
    'migrates card_style elevated→glass, flat→solid, outlined→outline',
    () async {
      const expected = {
        'elevated': HoomiCardStyle.glass,
        'flat': HoomiCardStyle.solid,
        'outlined': HoomiCardStyle.outline,
      };
      for (final e in expected.entries) {
        final (n, store) = await _loaded({Env.keyCardStyle: e.key});
        expect(n.state.cardStyle, e.value, reason: e.key);
        expect(await store.getString(Env.keyCardStyle), e.value.name);
      }
    },
  );

  test('migrates bottom_bar_style notched→floating, liquidGlass→floating, '
      'flat→docked', () async {
    const expected = {
      'notched': HoomiBarStyle.floating,
      'liquidGlass': HoomiBarStyle.floating,
      'flat': HoomiBarStyle.docked,
    };
    for (final e in expected.entries) {
      final (n, store) = await _loaded({Env.keyBottomBarStyle: e.key});
      expect(n.state.barStyle, e.value, reason: e.key);
      expect(await store.getString(Env.keyBottomBarStyle), e.value.name);
    }
  });

  test('forest + flat card + notched bar migrate together', () async {
    final (n, _) = await _loaded({
      Env.keyAccentPalette: 'forest',
      Env.keyCardStyle: 'flat',
      Env.keyBottomBarStyle: 'notched',
    });
    expect(n.state.accentHue, 160);
    expect(n.state.cardStyle, HoomiCardStyle.solid);
    expect(n.state.barStyle, HoomiBarStyle.floating);
  });

  test('clamps corrupt values', () async {
    final (n, _) = await _loaded({
      Env.keyGlassBlur: '-5',
      Env.keyGlassOpacity: '3',
      Env.keyCornerRadius: 'abc',
      Env.keyAccentHue: '400',
      Env.keyTextSize: 'huge',
      Env.keyBgStyle: '',
      Env.keyGlassTint: 'NaN',
    });
    expect(n.state.blur, 0);
    expect(n.state.opacity, 0.95);
    expect(n.state.radius, 26);
    expect(n.state.accentHue, 40);
    expect(n.state.textSize, HoomiTextSize.standard);
    expect(n.state.bgStyle, HoomiBgStyle.blobs);
    expect(n.state.glassTint, HoomiGlassTint.neutral);
  });

  test('non-finite numbers fall back to defaults', () async {
    final (n, _) = await _loaded({
      Env.keyGlassBlur: 'NaN',
      Env.keyAccentHue: 'Infinity',
    });
    expect(n.state.blur, 26);
    expect(n.state.accentHue, 340);
  });

  test('applyPreset(aurora) sets dark, hue 290, blur 30, opacity 0.42, '
      'accent tint, radius 22', () async {
    final (n, store) = await _loaded({Env.keyDensity: 'cozy'});
    await n.applyPreset(HoomiPreset.aurora);
    final s = n.state;
    expect(s.themeMode, ThemeMode.dark);
    expect(s.accentHue, 290);
    expect(s.blur, 30);
    expect(s.opacity, 0.42);
    expect(s.glassTint, HoomiGlassTint.accent);
    expect(s.radius, 22);
    expect(s.barStyle, HoomiBarStyle.floating);
    expect(s.density, HoomiDensity.cozy, reason: 'density is kept');

    final reloaded = AppearanceNotifier(store);
    await reloaded.load();
    expect(reloaded.state.themeMode, ThemeMode.dark);
    expect(reloaded.state.accentHue, 290);
    expect(reloaded.state.opacity, 0.42);
    expect(reloaded.state.glassTint, HoomiGlassTint.accent);
  });

  test('applyPreset(daylight) uses gradient, large text, docked bar', () async {
    final (n, _) = await _loaded({});
    await n.applyPreset(HoomiPreset.daylight);
    expect(n.state.themeMode, ThemeMode.light);
    expect(n.state.accentHue, 185);
    expect(n.state.bgStyle, HoomiBgStyle.gradient);
    expect(n.state.textSize, HoomiTextSize.large);
    expect(n.state.barStyle, HoomiBarStyle.docked);
  });

  test('resetToDefault restores Frost with system theme', () async {
    final (n, store) = await _loaded({});
    await n.applyPreset(HoomiPreset.aurora);
    await n.setDensity(HoomiDensity.compact);
    await n.resetToDefault();
    expect(n.state.themeMode, ThemeMode.system);
    expect(n.state.accentHue, 340);
    expect(n.state.density, HoomiDensity.comfortable);
    expect(await store.getString(Env.keyThemeMode), 'system');
  });

  test("setCustomAccentHex('#31835D') sets accentHue ≈ hueOf", () async {
    final (n, store) = await _loaded({});
    await n.setCustomAccentHex('#31835D');
    final hue = HoomiColors.hueOf(const Color(0xFF31835D));
    expect(n.state.accentHue, closeTo(hue, 0.01));
    expect(n.state.effectiveHue, closeTo(hue, 0.01));
    expect(await store.getString(Env.keyCustomAccentHex), '#31835D');
  });

  test('setAccentHue normalises and leaves custom colour mode', () async {
    final (n, store) = await _loaded({});
    await n.setCustomAccentHex('#31835D');
    await n.setAccentHue(-20);
    expect(n.state.accentHue, 340);
    expect(n.state.hasCustomAccent, isFalse);
    expect(await store.getString(Env.keyCustomAccentHex), isNull);
    expect(await store.getString(Env.keyAccentHue), '340.0');
  });

  test('slider setters apply live without persisting until asked', () async {
    final (n, store) = await _loaded({});
    await n.setBlur(12, persist: false);
    await n.setOpacity(0.05, persist: false);
    await n.setRadius(100, persist: false);
    await n.setAccentHue(200, persist: false);
    expect(n.state.blur, 12);
    expect(n.state.opacity, 0.15);
    expect(n.state.radius, 32);
    expect(n.state.accentHue, 200);
    expect(await store.getString(Env.keyGlassBlur), isNull);
    expect(await store.getString(Env.keyAccentHue), isNull);
    await n.setBlur(12);
    expect(await store.getString(Env.keyGlassBlur), '12.0');
  });

  test('enum setters persist by name', () async {
    final (n, store) = await _loaded({});
    await n.setBgStyle(HoomiBgStyle.plain);
    await n.setCardStyle(HoomiCardStyle.outline);
    await n.setGlassTint(HoomiGlassTint.accent);
    await n.setTextSize(HoomiTextSize.xl);
    await n.setBarStyle(HoomiBarStyle.docked);
    expect(await store.getString(Env.keyBgStyle), 'plain');
    expect(await store.getString(Env.keyCardStyle), 'outline');
    expect(await store.getString(Env.keyGlassTint), 'accent');
    expect(await store.getString(Env.keyTextSize), 'xl');
    expect(await store.getString(Env.keyBottomBarStyle), 'docked');
    final reloaded = AppearanceNotifier(store);
    await reloaded.load();
    expect(reloaded.state.cardStyle, HoomiCardStyle.outline);
    expect(reloaded.state.textSize, HoomiTextSize.xl);
    expect(reloaded.state.barStyle, HoomiBarStyle.docked);
  });
}
