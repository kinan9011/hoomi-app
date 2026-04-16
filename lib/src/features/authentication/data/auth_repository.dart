import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../services/secure_storage_provider.dart';
import '../../../services/shared_preferences_provider.dart';

class AuthRepository {
  AuthRepository(this._secureStorage, this._prefs);
  final FlutterSecureStorage _secureStorage;
  final SharedPreferences _prefs;

  static const _authTokenKey = 'auth_token';

  Future<String?> get authToken => _secureStorage.read(key: _authTokenKey);

  Future<void> setAuthToken(String token) async {
    await _secureStorage.write(key: _authTokenKey, value: token);
  }

  Future<void> clearAuthToken() async {
    await _secureStorage.delete(key: _authTokenKey);
    // Also ensure shared preferences is cleared during manual logout if it somehow persists
    if (_prefs.containsKey(_authTokenKey)) {
      await _prefs.remove(_authTokenKey);
    }
  }

  /// Migrates the auth token from [SharedPreferences] to [FlutterSecureStorage].
  /// This should be called once on app startup.
  Future<void> migrateFromSharedPreferences() async {
    final oldToken = _prefs.getString(_authTokenKey);
    if (oldToken != null) {
      // Write to secure storage if it's not already there
      final currentSecureToken = await authToken;
      if (currentSecureToken == null) {
        await setAuthToken(oldToken);
      }
      // Remove from shared preferences
      await _prefs.remove(_authTokenKey);
    }
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final secureStorage = ref.watch(secureStorageProvider);
  final prefs = ref.watch(sharedPreferencesProvider);
  return AuthRepository(secureStorage, prefs);
});

final authTokenProvider = FutureProvider<String?>((ref) {
  final authRepo = ref.watch(authRepositoryProvider);
  return authRepo.authToken;
});
