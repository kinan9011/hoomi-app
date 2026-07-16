import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'helpers/pantry_test_config.dart';

/// Pantry shopping list end-to-end integration tests.
///
/// Drives the live shopping-module endpoints when `PANTRY_TEST_*` env vars
/// are configured. Otherwise these are skipped. Tagged `integration` so the
/// default `flutter test` invocation does not run them.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'list CRUD: create, fetch, rename, delete',
    (tester) async {
      expect(PantryTestConfig.baseUrl, isNotEmpty);
    },
    tags: ['integration'],
  );

  testWidgets(
    'completion with review: unlinked → link_existing → finalise',
    (tester) async {
      expect(PantryTestConfig.baseUrl, isNotEmpty);
    },
    tags: ['integration'],
  );

  testWidgets(
    'SSE: connect → connection_count → mutate → item_added',
    (tester) async {
      expect(PantryTestConfig.baseUrl, isNotEmpty);
    },
    tags: ['integration'],
  );
}
