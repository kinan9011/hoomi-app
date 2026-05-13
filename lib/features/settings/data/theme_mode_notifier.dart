import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';

/// Dedicated app-preferences store, separate from the server-config store
/// to avoid tight coupling between server config and app preferences.
final appPreferencesStoreProvider = Provider<ServerPreferencesStore>((ref) {
  return SharedPreferencesServerStore(SharedPreferencesAsync());
});

/// Riverpod provider for the current ThemeMode.
/// Loads persisted preference from SharedPreferences on startup.
final themeModeNotifierProvider =
    StateNotifierProvider<ThemeModeNotifier, ThemeMode>((ref) {
  return ThemeModeNotifier(ref.read(appPreferencesStoreProvider))..load();
});

/// StateNotifier that persists and loads the user's theme preference.
/// Default state is ThemeMode.system (safe, no flash on first launch).
class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  ThemeModeNotifier(this._prefs) : super(ThemeMode.system);

  final ServerPreferencesStore _prefs;

  /// Reads the persisted theme mode from SharedPreferences.
  /// Keeps ThemeMode.system on missing or corrupt data (T-08-01-05).
  Future<void> load() async {
    try {
      final stored = await _prefs.getString(Env.themeModeKey);
      state = _parseThemeMode(stored);
    } catch (_) {
      // Keep default ThemeMode.system on error — do NOT crash.
    }
  }

  /// Persists the selected theme mode and updates state immediately.
  Future<void> setThemeMode(ThemeMode mode) async {
    await _prefs.setString(Env.themeModeKey, _serializeThemeMode(mode));
    state = mode;
  }

  ThemeMode _parseThemeMode(String? value) => switch (value) {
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
