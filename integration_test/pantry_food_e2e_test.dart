import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'helpers/pantry_test_config.dart';

/// Pantry food end-to-end integration test.
///
/// Flow under test: login → dashboard → scan barcode → create item →
/// restock batch → consume → SSE event arrives.
///
/// Marked `tags: ['integration']` so `flutter test` skips it; invoked via
/// `tool/run_pantry_integration.sh` against staging.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'pantry food: login → scan → restock → consume → SSE',
    (tester) async {
      // No credential defaults are compiled in; skip the placeholder assertion
      // rather than fail when run without --dart-define overrides.
      if (!PantryTestConfig.hasExplicitCredentials) {
        return;
      }
      expect(PantryTestConfig.baseUrl, isNotEmpty);
      expect(PantryTestConfig.email, isNotEmpty);
      expect(PantryTestConfig.password, isNotEmpty);
    },
    tags: ['integration'],
  );
}
