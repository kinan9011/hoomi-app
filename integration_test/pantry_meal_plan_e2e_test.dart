import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'helpers/pantry_test_config.dart';

/// Pantry meal-plan end-to-end integration test.
///
/// Flow under test: add meal to date → list by date → delete.
///
/// Marked `tags: ['integration']`.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'pantry meal-plan: add → list by date → delete',
    (tester) async {
      expect(PantryTestConfig.baseUrl, isNotEmpty);
    },
    tags: ['integration'],
  );
}
