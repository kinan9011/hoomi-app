import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../api/server_config_provider.dart';
import '../logging/logs.dart';

/// SharedPreferences key for the developer-only force-offline toggle.
const String kForceOfflinePrefKey = 'dev_force_offline_mode';

/// StateNotifier that owns the developer "force offline mode" override.
///
/// Persisted to [SharedPreferences] under [kForceOfflinePrefKey].
/// Gated by [kReleaseMode] — `setOverride` throws in release builds.
class ForceOfflineNotifier extends StateNotifier<bool> {
  ForceOfflineNotifier(this._prefs)
    : super(_prefs.getBool(kForceOfflinePrefKey) ?? false);

  final SharedPreferences _prefs;

  Future<void> setOverride({required bool value}) async {
    if (kReleaseMode) {
      throw StateError(
        'ForceOfflineNotifier.setOverride is dev-only and disabled in release '
        'builds (kReleaseMode == true).',
      );
    }
    state = value;
    try {
      await _prefs.setBool(kForceOfflinePrefKey, value);
    } catch (e) {
      printLog('[ForceOfflineNotifier] persist: $e');
    }
  }
}

/// Riverpod provider for the force-offline override.
///
/// Requires [sharedPreferencesProvider] to be overridden (done in main.dart).
final forceOfflineProvider = StateNotifierProvider<ForceOfflineNotifier, bool>(
  (ref) {
    final prefs = ref.watch(sharedPreferencesProvider);
    return ForceOfflineNotifier(prefs);
  },
);
