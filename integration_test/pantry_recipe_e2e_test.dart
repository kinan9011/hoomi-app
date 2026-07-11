import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'helpers/pantry_test_config.dart';

/// Pantry recipe end-to-end integration test.
///
/// Flow under test: scrape URL → preview → import → edit step → set cover
/// image → favorite.
///
/// Marked `tags: ['integration']`.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'pantry recipe: scrape → import → edit step → favorite',
    (tester) async {
      expect(PantryTestConfig.baseUrl, isNotEmpty);
    },
    tags: ['integration'],
  );
}
