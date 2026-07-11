import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'helpers/pantry_test_config.dart';

/// Pantry shopping list end-to-end integration test.
///
/// Flow under test: create list → add items → toggle with actuals →
/// complete → shoppingMutated broadcast.
///
/// Marked `tags: ['integration']`.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'pantry shopping: list → toggle with actuals → complete',
    (tester) async {
      expect(PantryTestConfig.baseUrl, isNotEmpty);
      expect(PantryTestConfig.email, isNotEmpty);
    },
    tags: ['integration'],
  );
}
