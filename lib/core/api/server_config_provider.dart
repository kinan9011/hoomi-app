import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../env.dart';
import '../logging/logs.dart';
import 'server_url.dart';

abstract class ServerPreferencesStore {
  Future<String?> getString(String key);
  Future<void> setString(String key, String value);
  Future<void> remove(String key);
}

class SharedPreferencesServerStore implements ServerPreferencesStore {
  SharedPreferencesServerStore(this._preferences);

  final SharedPreferencesAsync _preferences;

  @override
  Future<String?> getString(String key) => _preferences.getString(key);

  @override
  Future<void> setString(String key, String value) =>
      _preferences.setString(key, value);

  @override
  Future<void> remove(String key) => _preferences.remove(key);
}

class InMemoryServerStore implements ServerPreferencesStore {
  final Map<String, String> _values = <String, String>{};

  @override
  Future<String?> getString(String key) async => _values[key];

  @override
  Future<void> setString(String key, String value) async {
    _values[key] = value;
  }

  @override
  Future<void> remove(String key) async {
    _values.remove(key);
  }
}

ServerPreferencesStore createServerPreferencesStore() {
  try {
    return SharedPreferencesServerStore(SharedPreferencesAsync());
  } catch (e) {
    printLog('[ServerConfig] SharedPreferences unavailable: $e');
    return InMemoryServerStore();
  }
}

class ServerConfigState {
  const ServerConfigState({
    required this.currentBaseUrl,
    required this.validation,
    required this.usesCustomUrl,
  });

  final String currentBaseUrl;
  final ServerUrlValidationResult validation;
  final bool usesCustomUrl;
}

final serverPreferencesStoreProvider = Provider<ServerPreferencesStore>((ref) {
  return createServerPreferencesStore();
});

final serverConfigControllerProvider =
    StateNotifierProvider<
      ServerConfigController,
      AsyncValue<ServerConfigState>
    >((ref) {
      return ServerConfigController(ref.read(serverPreferencesStoreProvider));
    });

final currentBaseUrlProvider = Provider<String>((ref) {
  return ref
      .watch(serverConfigControllerProvider)
      .maybeWhen(
        data: (state) => state.currentBaseUrl,
        orElse: () => environment['DEFAULT_BASE_URL'] as String,
      );
});

final currentServerUrlValidationProvider = Provider<ServerUrlValidationResult>((
  ref,
) {
  return ref
      .watch(serverConfigControllerProvider)
      .maybeWhen(
        data: (state) => state.validation,
        orElse: () => validateServerUrl(environment['DEFAULT_BASE_URL'] as String),
      );
});

class ServerConfigController
    extends StateNotifier<AsyncValue<ServerConfigState>> {
  ServerConfigController(this._preferences) : super(const AsyncLoading()) {
    _load();
  }

  final ServerPreferencesStore _preferences;

  Future<void> _load() async {
    try {
      final customUrl = await _preferences.getString(environment['KEY_CUSTOM_SERVER_URL'] as String);
      final resolvedUrl = (customUrl == null || customUrl.trim().isEmpty)
          ? environment['DEFAULT_BASE_URL'] as String
          : normalizeServerUrl(customUrl);

      state = AsyncData(
        ServerConfigState(
          currentBaseUrl: resolvedUrl,
          validation: validateServerUrl(resolvedUrl),
          usesCustomUrl: customUrl != null && customUrl.trim().isNotEmpty,
        ),
      );
    } catch (error, stackTrace) {
      printError(error, stackTrace, '[ServerConfig] config load failed');
      state = AsyncError(error, stackTrace);
    }
  }

  Future<void> saveServerUrl(String value) async {
    final result = validateServerUrl(value);
    if (!result.isValid || result.normalizedValue == null) {
      return;
    }

    final normalized = result.normalizedValue!;
    if (normalized == environment['DEFAULT_BASE_URL'] as String) {
      await _preferences.remove(environment['KEY_CUSTOM_SERVER_URL'] as String);
      state = AsyncData(
        ServerConfigState(
          currentBaseUrl: environment['DEFAULT_BASE_URL'] as String,
          validation: validateServerUrl(environment['DEFAULT_BASE_URL'] as String),
          usesCustomUrl: false,
        ),
      );
      return;
    }

    await _preferences.setString(environment['KEY_CUSTOM_SERVER_URL'] as String, normalized);
    state = AsyncData(
      ServerConfigState(
        currentBaseUrl: normalized,
        validation: result,
        usesCustomUrl: true,
      ),
    );
  }
}
