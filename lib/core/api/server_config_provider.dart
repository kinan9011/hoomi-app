import 'package:flutter/foundation.dart' show defaultTargetPlatform;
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

  final SharedPreferences _preferences;

  @override
  Future<String?> getString(String key) async => _preferences.getString(key);

  @override
  Future<void> setString(String key, String value) async =>
      _preferences.setString(key, value);

  @override
  Future<void> remove(String key) async => _preferences.remove(key);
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

// Overridden in main.dart with the pre-initialized SharedPreferences instance.
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in main.dart',
  );
});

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
  try {
    final prefs = ref.read(sharedPreferencesProvider);
    return SharedPreferencesServerStore(prefs);
  } catch (_) {
    return InMemoryServerStore();
  }
});

final initialServerUrlProvider = Provider<String?>((ref) => null);

final serverConfigControllerProvider =
    StateNotifierProvider<
      ServerConfigController,
      AsyncValue<ServerConfigState>
    >((ref) {
      return ServerConfigController(
        ref.read(serverPreferencesStoreProvider),
        ref.read(initialServerUrlProvider),
      );
    });

final currentBaseUrlProvider = Provider<String>((ref) {
  return ref
      .watch(serverConfigControllerProvider)
      .maybeWhen(
        data: (state) => state.currentBaseUrl,
        orElse: () => Env.defaultBaseUrl,
      );
});

final currentServerUrlValidationProvider = Provider<ServerUrlValidationResult>((
  ref,
) {
  return ref
      .watch(serverConfigControllerProvider)
      .maybeWhen(
        data: (state) => state.validation,
        orElse: () => validateServerUrl(Env.defaultBaseUrl),
      );
});

class ServerConfigController
    extends StateNotifier<AsyncValue<ServerConfigState>> {
  ServerConfigController(this._preferences, String? preloadedUrl)
    : super(AsyncData(_resolveInitial(preloadedUrl)));

  final ServerPreferencesStore _preferences;

  static ServerConfigState _resolveInitial(String? preloadedUrl) {
    final resolvedUrl = (preloadedUrl == null || preloadedUrl.trim().isEmpty)
        ? Env.defaultBaseUrl
        : normalizeServerUrl(preloadedUrl);
    return ServerConfigState(
      currentBaseUrl: resolvedUrl,
      validation: validateServerUrl(resolvedUrl),
      usesCustomUrl: preloadedUrl != null && preloadedUrl.trim().isNotEmpty,
    );
  }

  Future<void> saveServerUrl(String value) async {
    final result = validateServerUrl(value);
    if (!result.isValid || result.normalizedValue == null) {
      return;
    }
    // iOS App Transport Security refuses non-local http; never persist it.
    if (insecureServerPolicy(result, platform: defaultTargetPlatform) ==
        InsecureServerPolicy.blockedOnIos) {
      return;
    }

    final normalized = result.normalizedValue!;
    if (normalized == Env.defaultBaseUrl) {
      await _preferences.remove(Env.keyCustomServerUrl);
      state = AsyncData(
        ServerConfigState(
          currentBaseUrl: Env.defaultBaseUrl,
          validation: validateServerUrl(Env.defaultBaseUrl),
          usesCustomUrl: false,
        ),
      );
      return;
    }

    printLog('[ServerConfig] Saving URL: $normalized');
    await _preferences.setString(Env.keyCustomServerUrl, normalized);
    printLog('[ServerConfig] URL saved to prefs');
    state = AsyncData(
      ServerConfigState(
        currentBaseUrl: normalized,
        validation: result,
        usesCustomUrl: true,
      ),
    );
  }
}
