import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import 'theme_mode_notifier.dart';

/// Riverpod provider for the current app locale.
/// Null state means device default — passed directly to MaterialApp.locale.
final localeNotifierProvider =
    StateNotifierProvider<LocaleNotifier, Locale?>((ref) {
  return LocaleNotifier(ref.read(appPreferencesStoreProvider))..load();
});

/// StateNotifier that persists and loads the user's locale preference.
/// Null state = device default. Only emits Locale('en') or Locale('ar').
class LocaleNotifier extends StateNotifier<Locale?> {
  LocaleNotifier(this._prefs) : super(null);

  final ServerPreferencesStore _prefs;

  /// Reads the persisted locale from SharedPreferences.
  /// Keeps null (device default) on missing or corrupt data.
  Future<void> load() async {
    try {
      final stored = await _prefs.getString(environment['KEY_APP_LOCALE'] as String);
      state = stored != null ? Locale(stored) : null;
    } catch (e) {
      printLog('[LocaleNotifier] load: $e');
    }
  }

  /// Persists the selected locale and updates MaterialApp immediately.
  /// Only accepts 'en' or 'ar' — both are in AppLocalizations.supportedLocales.
  /// Passing any other value silently breaks MaterialApp locale resolution
  /// (Pitfall 4 in RESEARCH.md).
  Future<void> setLocale(String languageCode) async {
    assert(
      languageCode == 'en' || languageCode == 'ar',
      'LocaleNotifier.setLocale: only en and ar are supported; got $languageCode',
    );
    await _prefs.setString(environment['KEY_APP_LOCALE'] as String, languageCode);
    state = Locale(languageCode);
  }

  /// Removes the locale preference and reverts to device default.
  Future<void> clearLocale() async {
    await _prefs.remove(environment['KEY_APP_LOCALE'] as String);
    state = null;
  }
}
