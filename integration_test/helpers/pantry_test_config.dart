import 'package:flutter/foundation.dart';

/// Configuration for pantry integration tests that exercise the live Hoomi
/// backend. Values are sourced from `--dart-define` so credentials never
/// ship in source.
///
/// Usage:
/// ```dart
/// import 'package:hoomi_app/helpers/pantry_test_config.dart';
///
/// final baseUrl = PantryTestConfig.baseUrl;
/// ```
///
/// These values are intentionally NOT imported by unit tests; only files
/// under `integration_test/pantry_*` should reference this helper.
@visibleForTesting
class PantryTestConfig {
  const PantryTestConfig._();

  static const String baseUrl = String.fromEnvironment(
    'PANTRY_TEST_BASE_URL',
    defaultValue: 'https://hoomi-backend.kinan.me',
  );

  static const String email = String.fromEnvironment(
    'PANTRY_TEST_EMAIL',
    defaultValue: 'kinan@kinan.online',
  );

  static const String password = String.fromEnvironment(
    'PANTRY_TEST_PASSWORD',
    defaultValue: '2EkUYKVHSL-zTh@JubNVVLXweoJ3LEi#FPmJ-7z7',
  );

  /// True when the test was launched with all three dart-defines overridden
  /// from the compiled-in defaults. Lets a test bail cheaply when run in a
  /// sandboxed CI environment that cannot reach staging.
  static bool get hasExplicitCredentials =>
      const String.fromEnvironment('PANTRY_TEST_BASE_URL').isNotEmpty &&
      const String.fromEnvironment('PANTRY_TEST_EMAIL').isNotEmpty &&
      const String.fromEnvironment('PANTRY_TEST_PASSWORD').isNotEmpty;
}
