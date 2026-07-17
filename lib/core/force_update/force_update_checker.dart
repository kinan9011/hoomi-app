import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// Returns true when [current] is strictly less than [min] using semver
/// major.minor.patch comparison.
///
/// Exposed with @visibleForTesting so unit tests in test/core/force_update_test.dart
/// can call it directly without going through the full async check.
@visibleForTesting
bool isVersionLessThan(String current, String min) {
  final currentParts = current
      .split('.')
      .map((s) => int.tryParse(s) ?? 0)
      .toList();
  final minParts = min.split('.').map((s) => int.tryParse(s) ?? 0).toList();

  // Pad to at least 3 segments
  while (currentParts.length < 3) {
    currentParts.add(0);
  }
  while (minParts.length < 3) {
    minParts.add(0);
  }

  for (var i = 0; i < 3; i++) {
    if (currentParts[i] < minParts[i]) return true;
    if (currentParts[i] > minParts[i]) return false;
  }
  return false; // equal is not less-than
}

/// Fetches the minimum required version from the backend.
///
/// Returns the version string (e.g. '1.2.0') on success, or null if the
/// endpoint is unreachable, times out, or returns a malformed response.
/// Never throws — all exceptions are swallowed and null is returned.
Future<String?> _fetchMinVersion(Dio dio) async {
  try {
    final response = await dio.get<dynamic>('/api/v1/app/min-version');
    final data = response.data;
    if (data is Map && data.containsKey('min_version')) {
      final value = data['min_version'];
      if (value is String && value.isNotEmpty) {
        return value;
      }
    }
    return null;
  } catch (_) {
    // Network failure, timeout, or malformed response — proceed normally (D-17)
    return null;
  }
}

/// Checks whether the running app version is below the backend's minimum
/// required version.
///
/// Returns the [minVersion] string when the app is stale and must be updated.
/// Returns null when the app is up-to-date, the check failed, or a network
/// error occurred. Network failure NEVER blocks launch.
///
/// [dio] must be a standalone Dio instance (no interceptors) to avoid circular
/// dependencies with the full dioProvider which requires Riverpod context.
Future<String?> runForceUpdateCheck(Dio dio) async {
  try {
    final packageInfo = await PackageInfo.fromPlatform();
    final currentVersion = packageInfo.version;
    final minVersion = await _fetchMinVersion(dio);
    if (minVersion != null && isVersionLessThan(currentVersion, minVersion)) {
      return minVersion;
    }
  } catch (_) {
    // Any unexpected failure — proceed normally (D-17)
  }
  return null;
}
