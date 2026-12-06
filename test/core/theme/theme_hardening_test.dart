import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';

double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

class _ThrowingStore implements ServerPreferencesStore {
  @override
  Future<String?> getString(String key) async => null;
  @override
  Future<void> setString(String key, String value) async =>
      throw StateError('disk full');
  @override
  Future<void> remove(String key) async => throw StateError('disk full');
}

/// Store whose reads block until [release] completes, to model a slow load.
class _SlowStore extends InMemoryServerStore {
  final release = Completer<void>();
  @override
  Future<String?> getString(String key) async {
    await release.future;
    return super.getString(key);
  }
}

void main() {
  group('custom accent', () {
    for (final corrupt in ['#', '#ZZZ', '#12345', '#GGGGGG', 'nothex']) {
      test('corrupt persisted hex "$corrupt" does not crash buildTheme', () {
        final state = AppearanceState(customAccentHex: corrupt);
        expect(state.hasCustomAccent, isFalse);
        for (final b in Brightness.values) {
          expect(
            () => AppTheme.buildTheme(state: state, brightness: b),
            returnsNormally,
          );
        }
      });
    }

    test('onPrimary is readable on a light custom accent in light mode', () {
      // Bright yellow: the old fixed near-white ink gave ~1.2:1.
      final theme = AppTheme.buildTheme(
        state: AppearanceState(customAccentHex: '#FFEB3B'),
        brightness: Brightness.light,
      );
      expect(
        _contrast(theme.colorScheme.primary, theme.colorScheme.onPrimary),
        greaterThanOrEqualTo(4.5),
      );
    });

    test('onPrimary is readable on a dark custom accent in dark mode', () {
      // Navy: the old fixed near-black dark-mode ink gave ~1.3:1.
      final theme = AppTheme.buildTheme(
        state: AppearanceState(customAccentHex: '#0D1B4C'),
        brightness: Brightness.dark,
      );
      expect(
        _contrast(theme.colorScheme.primary, theme.colorScheme.onPrimary),
        greaterThanOrEqualTo(4.5),
      );
    });
  });

  test('onError is readable on the danger token in both modes', () {
    for (final b in Brightness.values) {
      final theme = AppTheme.buildTheme(
        state: AppearanceState(),
        brightness: b,
      );
      expect(
        _contrast(theme.colorScheme.error, theme.colorScheme.onError),
        greaterThanOrEqualTo(4.5),
        reason: '$b',
      );
    }
  });

  test('readableOn picks the higher-contrast ink', () {
    expect(HoomiColors.readableOn(Colors.white), Colors.black);
    expect(HoomiColors.readableOn(Colors.black), Colors.white);
  });

  group('AppearanceNotifier', () {
    test(
      'persistence failure still applies the choice and does not throw',
      () async {
        final n = AppearanceNotifier(_ThrowingStore());
        await n.setThemeMode(ThemeMode.dark);
        await n.setDensity(HoomiDensity.cozy);
        await n.setCustomAccentHex(null);
        expect(n.state.themeMode, ThemeMode.dark);
        expect(n.state.density, HoomiDensity.cozy);
      },
    );

    test('a slow load does not clobber a choice made meanwhile', () async {
      final store = _SlowStore();
      await store.setString(Env.keyThemeMode, 'light');
      final n = AppearanceNotifier(store);
      final loading = n.load();
      await n.setThemeMode(ThemeMode.dark);
      store.release.complete();
      await loading;
      expect(n.state.themeMode, ThemeMode.dark);
    });

    test('load normalizes shorthand and drops malformed custom hex', () async {
      final store = InMemoryServerStore();
      await store.setString(Env.keyCustomAccentHex, '#abc');
      final n = AppearanceNotifier(store);
      await n.load();
      expect(n.state.customAccentHex, '#AABBCC');

      await store.setString(Env.keyCustomAccentHex, '#ZZ');
      final n2 = AppearanceNotifier(store);
      await n2.load();
      expect(n2.state.customAccentHex, isNull);
    });

    test('setCustomAccentHex canonicalizes to uppercase #RRGGBB', () async {
      final store = InMemoryServerStore();
      final n = AppearanceNotifier(store);
      await n.setCustomAccentHex('1e88e5');
      expect(n.state.customAccentHex, '#1E88E5');
      expect(await store.getString(Env.keyCustomAccentHex), '#1E88E5');
    });
  });
}
