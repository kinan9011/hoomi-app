import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../services/shared_preferences_provider.dart';

class SettingsRepository {
  SettingsRepository(this._prefs);
  final SharedPreferences _prefs;

  static const _selfHostUnlockedKey = 'self_host_unlocked';
  static const _customBackendUrlKey = 'custom_backend_url';
  
  // Default cloud URL (replace with actual production URL later)
  static const String defaultCloudUrl = 'https://api.hoomi.app';

  bool get isSelfHostUnlocked {
    return _prefs.getBool(_selfHostUnlockedKey) ?? false;
  }

  Future<void> setSelfHostUnlocked(bool value) async {
    await _prefs.setBool(_selfHostUnlockedKey, value);
  }

  String get backendUrl {
    if (!isSelfHostUnlocked) return defaultCloudUrl;
    return _prefs.getString(_customBackendUrlKey) ?? defaultCloudUrl;
  }

  Future<void> setCustomBackendUrl(String url) async {
    await _prefs.setString(_customBackendUrlKey, url);
  }
}

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return SettingsRepository(prefs);
});

final backendUrlProvider = Provider<String>((ref) {
  final settings = ref.watch(settingsRepositoryProvider);
  return settings.backendUrl;
});
