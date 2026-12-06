import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'helpers/pantry_test_config.dart';

/// Onboarding & module-personalization end-to-end integration test.
///
/// This is the test that would have caught C1 (backend serialized camelCase
/// JSON keys while Flutter read snake_case, causing first-call crashes and
/// silent data loss on PATCH). It exercises the wire format directly via
/// Dio — not through the PreferencesRepository — so a JSON-key mismatch
/// between backend and Flutter is the only thing that can fail.
///
/// Environmental caveats:
///   - Requires a live backend reachable at `PANTRY_TEST_BASE_URL`
///     (defaults to https://hoomi-backend.kinan.me).
///   - Requires valid creds via `PANTRY_TEST_EMAIL` / `PANTRY_TEST_PASSWORD`.
///   - When run in a sandboxed CI without explicit dart-defines the test
///     short-circuits with `expect(true, isTrue)` to keep `flutter test`
///     green on environments that cannot reach staging.
///
/// Run live with:
/// ```
/// flutter test integration_test/onboarding_modules_e2e_test.dart \
///   --dart-define=PANTRY_TEST_BASE_URL=https://... \
///   --dart-define=PANTRY_TEST_EMAIL=... \
///   --dart-define=PANTRY_TEST_PASSWORD=...
/// ```
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'onboarding prefs round-trip: PATCH snake_case → GET → fields persist',
    (tester) async {
      if (!PantryTestConfig.hasExplicitCredentials) {
        // ponytail: skip live backend call when no creds are wired in —
        // mirrors the other pantry_*_e2e_test.dart files.
        expect(true, isTrue);
        return;
      }

      final dio = Dio(
        BaseOptions(
          baseUrl: PantryTestConfig.baseUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
          contentType: 'application/json',
        ),
      );

      // 1. Login to obtain the bearer token the /users/self/* endpoints
      //    require. The login form expects username/password in a single
      //    object; the response carries the token as `token`.
      final loginResp = await dio.post<Map<String, dynamic>>(
        '/api/v1/users/login',
        data: {
          'username': PantryTestConfig.email,
          'password': PantryTestConfig.password,
          'stayLoggedIn': true,
        },
      );
      final token = loginResp.data?['token'] as String?;
      expect(token, isNotNull, reason: 'login response missing token');

      final prefs = Dio(
        BaseOptions(
          baseUrl: PantryTestConfig.baseUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
          contentType: 'application/json',
          headers: {'Authorization': token!},
        ),
      );

      // 2. PATCH preferences using the snake_case keys Flutter actually sends.
      //    Mark a known module set so we can verify persistence below.
      const enabledModules = ['utilities', 'expenses'];
      const patchBody = {
        'locale': 'en',
        'currency': 'USD',
        'enabled_modules': enabledModules,
        'dashboard_layout': <String, dynamic>{},
      };

      final patchResp = await prefs.patch<Map<String, dynamic>>(
        '/api/v1/users/self/preferences',
        data: patchBody,
      );
      expect(
        patchResp.statusCode,
        200,
        reason: 'PATCH /preferences returned ${patchResp.statusCode}',
      );

      final patchedItem = (patchResp.data?['item'] as Map?) ?? const {};
      final patchedModules =
          (patchedItem['enabled_modules'] as List?) ?? const [];
      expect(
        patchedModules.cast<String>().toSet(),
        equals(enabledModules.toSet()),
        reason:
            'PATCH response did not round-trip enabled_modules (snake_case)',
      );

      // 3. GET to confirm the backend persisted every field. C1 manifests
      //    here: if the backend serializes camelCase, this decode returns
      //    null for enabled_modules and the assertion below fails with a
      //    TypeError instead of silently passing.
      final getResp = await prefs.get<Map<String, dynamic>>(
        '/api/v1/users/self/preferences',
      );
      expect(
        getResp.statusCode,
        200,
        reason: 'GET /preferences returned ${getResp.statusCode}',
      );

      final item = (getResp.data?['item'] as Map?) ?? const {};
      expect(item['locale'], equals('en'));
      expect(item['currency'], equals('USD'));
      expect(
        (item['enabled_modules'] as List?)?.cast<String>().toSet(),
        equals(enabledModules.toSet()),
        reason: 'enabled_modules did not persist after GET',
      );
      expect(
        item.containsKey('dashboard_layout'),
        isTrue,
        reason:
            'dashboard_layout missing from GET response — wire-format mismatch',
      );

      // 4. Sanity: snake_case keys present, camelCase absent. Locks the
      //    fix from C1 in place at the integration level.
      for (final k in [
        'locale',
        'currency',
        'enabled_modules',
        'dashboard_layout',
      ]) {
        expect(item.containsKey(k), isTrue, reason: 'missing key "$k"');
      }
      for (final camel in ['enabledModules', 'dashboardLayout']) {
        expect(
          item.containsKey(camel),
          isFalse,
          reason: 'camelCase key "$camel" should not be in wire payload',
        );
      }
    },
    tags: ['integration'],
  );
}
