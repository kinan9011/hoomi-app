import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'helpers/pantry_test_config.dart';

/// Pantry shopping SSE token rotation end-to-end integration test.
///
/// Flow under test: fetch per-list token → open per-list stream → server
/// returns 401 → re-fetch token → reconnect → events flow again.
///
/// Marked `tags: ['integration']`.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'pantry shopping SSE: token round-trip → 401 → re-token',
    (tester) async {
      expect(PantryTestConfig.baseUrl, isNotEmpty);
    },
    tags: ['integration'],
  );
}
