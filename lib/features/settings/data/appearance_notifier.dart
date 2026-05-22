import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';

/// Dedicated app-preferences store, separate from the server-config store
/// to avoid tight coupling between server config and app preferences.
///
/// Moved here from theme_mode_notifier.dart — appearance_notifier.dart is
/// now the single source of truth for all appearance preferences.
final appPreferencesStoreProvider = Provider<ServerPreferencesStore>((ref) {
  return createServerPreferencesStore();
});

/// Immutable value class holding all appearance preferences.
@immutable
class AppearanceState {
  const AppearanceState({
    this.accentPalette = HoomiAccentPalette.terracotta,
    this.density = HoomiDensity.comfortable,
    this.cardStyle = HoomiCardStyle.elevated,
    this.themeMode = ThemeMode.system,
  });

  final HoomiAccentPalette accentPalette;
  final HoomiDensity density;
  final HoomiCardStyle cardStyle;
  final ThemeMode themeMode;

  AppearanceState copyWith({
    HoomiAccentPalette? accentPalette,
    HoomiDensity? density,
    HoomiCardStyle? cardStyle,
    ThemeMode? themeMode,
  }) =>
      AppearanceState(
        accentPalette: accentPalette ?? this.accentPalette,
        density: density ?? this.density,
        cardStyle: cardStyle ?? this.cardStyle,
        themeMode: themeMode ?? this.themeMode,
      );
}

/// StateNotifier that persists and loads all appearance preferences.
/// Mirrors the ThemeModeNotifier pattern but manages 4 fields.
/// Default state is [AppearanceState()] which falls back to safe defaults.
class AppearanceNotifier extends StateNotifier<AppearanceState> {
  AppearanceNotifier(this._prefs) : super(const AppearanceState());

  final ServerPreferencesStore _prefs;

  /// Reads all persisted appearance preferences from SharedPreferences.
  /// Keeps defaults for missing or corrupt values — T-33-03 compliance.
  Future<void> load() async {
    try {
      final palette = await _prefs.getString(environment['KEY_ACCENT_PALETTE'] as String);
      final density = await _prefs.getString(environment['KEY_DENSITY'] as String);
      final cardStyle = await _prefs.getString(environment['KEY_CARD_STYLE'] as String);
      final themeMode = await _prefs.getString(environment['KEY_THEME_MODE'] as String);
      state = AppearanceState(
        accentPalette: _parsePalette(palette),
        density: _parseDensity(density),
        cardStyle: _parseCardStyle(cardStyle),
        themeMode: _parseThemeMode(themeMode),
      );
    } catch (e) {
      printLog('[AppearanceNotifier] load: $e');
    }
  }

  /// Persists the accent palette selection and updates state immediately.
  Future<void> setAccentPalette(HoomiAccentPalette p) async {
    await _prefs.setString(environment['KEY_ACCENT_PALETTE'] as String, p.name);
    state = state.copyWith(accentPalette: p);
  }

  /// Persists the density selection and updates state immediately.
  Future<void> setDensity(HoomiDensity d) async {
    await _prefs.setString(environment['KEY_DENSITY'] as String, d.name);
    state = state.copyWith(density: d);
  }

  /// Persists the card style selection and updates state immediately.
  Future<void> setCardStyle(HoomiCardStyle s) async {
    await _prefs.setString(environment['KEY_CARD_STYLE'] as String, s.name);
    state = state.copyWith(cardStyle: s);
  }

  /// Persists the theme mode selection and updates state immediately.
  Future<void> setThemeMode(ThemeMode m) async {
    await _prefs.setString(environment['KEY_THEME_MODE'] as String, _serializeThemeMode(m));
    state = state.copyWith(themeMode: m);
  }

  HoomiAccentPalette _parsePalette(String? v) =>
      HoomiAccentPalette.values.firstWhere(
        (e) => e.name == v,
        orElse: () => HoomiAccentPalette.terracotta,
      );

  HoomiDensity _parseDensity(String? v) => HoomiDensity.values.firstWhere(
        (e) => e.name == v,
        orElse: () => HoomiDensity.comfortable,
      );

  HoomiCardStyle _parseCardStyle(String? v) =>
      HoomiCardStyle.values.firstWhere(
        (e) => e.name == v,
        orElse: () => HoomiCardStyle.elevated,
      );

  ThemeMode _parseThemeMode(String? v) => switch (v) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      };

  String _serializeThemeMode(ThemeMode mode) => switch (mode) {
        ThemeMode.light => 'light',
        ThemeMode.dark => 'dark',
        ThemeMode.system => 'system',
      };
}

/// Single source of truth for all appearance preferences.
/// Replaces [ThemeModeNotifier]'s StateNotifierProvider.
final appearanceNotifierProvider =
    StateNotifierProvider<AppearanceNotifier, AppearanceState>((ref) {
  return AppearanceNotifier(ref.read(appPreferencesStoreProvider))..load();
});

/// Backward-compatible forwarding alias for [themeModeNotifierProvider].
/// Any code watching [themeModeNotifierProvider] for [ThemeMode] continues to work.
/// Replaces the old StateNotifierProvider with a simple Provider that delegates
/// to [appearanceNotifierProvider].
final themeModeNotifierProvider = Provider<ThemeMode>(
  (ref) => ref.watch(appearanceNotifierProvider).themeMode,
);
