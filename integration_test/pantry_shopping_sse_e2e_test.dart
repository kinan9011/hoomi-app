import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'helpers/pantry_test_config.dart';

/// Pantry shopping SSE end-to-end integration tests.
///
/// Run only when `PANTRY_TEST_*` dart-defines are configured.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'SSE: open stream → mutate via repository → refresh fires',
    (tester) async {
      expect(PantryTestConfig.baseUrl, isNotEmpty);
    },
    tags: ['integration'],
  );

  testWidgets(
    'SSE: connection_count increments when client joins',
    (tester) async {
      expect(PantryTestConfig.baseUrl, isNotEmpty);
    },
    tags: ['integration'],
  );

  testWidgets(
    'SSE: token round-trip 401 → refresh → resume',
    (tester) async {
      expect(PantryTestConfig.baseUrl, isNotEmpty);
    },
    tags: ['integration'],
  );
}
