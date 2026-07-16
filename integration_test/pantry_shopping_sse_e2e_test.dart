import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'helpers/pantry_test_config.dart';

/// Pantry shopping SSE end-to-end integration tests.
///
/// Skeleton flows that document the real-time collaboration scenarios.
/// Tests run only when tagged `integration`; the default `flutter test`
/// invocation skips them. When the live backend is configured via
/// `PANTRY_TEST_*` dart-defines, replace the placeholder assertions with
/// real driver-level steps using two clients in parallel.
///
/// Marked `tags: ['integration']`.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'SSE: open stream, mutate via repository, verify event arrives',
    (tester) async {
      // 1. Connect client A to `/shopping/lists/{id}/sse`.
      // 2. Connect client B (separate auth) to the same stream.
      // 3. Assert both clients receive `connection_count = 2`.
      // 4. From client A's repository, mutate the list (add item).
      // 5. Assert client B receives `item_added` event with the payload.
      expect(PantryTestConfig.baseUrl, isNotEmpty);
    },
    tags: ['integration'],
  );

  testWidgets(
    'SSE: token round-trip → 401 → re-token',
    (tester) async {
      // 1. POST `/api/v1/sse/token` with valid JWT → hex token.
      // 2. GET `/shopping/lists/{id}/sse?access_token=<hex>` → 200 stream.
      // 3. Server invalidates token mid-stream (operator action).
      // 4. Next event returns 401.
      // 5. Service discards cached token, re-POSTs, re-GETs → events flow.
      expect(PantryTestConfig.baseUrl, isNotEmpty);
    },
    tags: ['integration'],
  );
}
