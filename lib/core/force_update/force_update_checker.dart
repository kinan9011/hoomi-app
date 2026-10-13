import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// Returns true when [current] is strictly less than [min] using numeric
/// major.minor.patch comparison (so 1.10.0 > 1.9.0).
///
/// A leading `v` and any `+build` / `-prerelease` suffix are ignored. If
/// either side is not a parseable version this returns false: a malformed
/// value must never lock users out (same fail-open rule as D-17). Before,
/// unparseable segments became 0, so `1.2.3+45` read as 1.2.0 and could
/// force-update an already-current app.
///
/// Exposed with @visibleForTesting so unit tests in test/core/force_update_test.dart
/// can call it directly without going through the full async check.
@visibleForTesting
bool isVersionLessThan(String current, String min) {
  final currentParts = _parseVersion(current);
  final minParts = _parseVersion(min);
  if (currentParts == null || minParts == null) return false;

  for (var i = 0; i < 3; i++) {
    if (currentParts[i] < minParts[i]) return true;
    if (currentParts[i] > minParts[i]) return false;
  }
  return false; // equal is not less-than
}

List<int>? _parseVersion(String version) {
  final core = version
      .trim()
      .replaceFirst(RegExp('^[vV]'), '')
      .split(RegExp(r'[+-]'))
      .first;
  final parts = <int>[];
  for (final segment in core.split('.')) {
    final n = int.tryParse(segment);
    if (n == null || n < 0) return null;
    parts.add(n);
  }
  while (parts.length < 3) {
    parts.add(0);
  }
  return parts;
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
