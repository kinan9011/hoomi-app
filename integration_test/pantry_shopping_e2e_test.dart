import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'helpers/pantry_test_config.dart';

/// Pantry shopping list end-to-end integration tests.
///
/// Skeleton flows that document the happy-path scenarios for shopping parity.
/// Tests run only when tagged `integration`; the default `flutter test`
/// invocation skips them. When the live backend is configured via
/// `PANTRY_TEST_*` dart-defines, replace the placeholder assertions with
/// real driver-level steps.
///
/// Marked `tags: ['integration']`.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'list screen: load lists, filter to active',
    (tester) async {
      // 1. Launch app and sign in (covered by `auth_flow_test.dart`).
      // 2. Navigate to `/shopping`.
      // 3. Assert the lists screen renders without error.
      // 4. Tap the `Active` filter pill.
      // 5. Assert only lists with `status = active` remain visible.
      expect(PantryTestConfig.baseUrl, isNotEmpty);
    },
    tags: ['integration'],
  );

  testWidgets(
    'detail: open list, toggle item via capture dialog',
    (tester) async {
      // 1. From lists screen, tap a list card.
      // 2. Assert detail screen renders with list name + items.
      // 3. Tap an unchecked item → capture dialog opens.
      // 4. Enter actual quantity + price, tap Save.
      // 5. Assert item becomes checked and `connectedUsers` badge
      //    increments when another client connects via SSE.
      expect(PantryTestConfig.baseUrl, isNotEmpty);
    },
    tags: ['integration'],
  );

  testWidgets(
    'complete: open summary after completion',
    (tester) async {
      // 1. From detail screen, open overflow menu.
      // 2. Tap `Complete list`.
      // 3. If unchecked items remain, choose `Check all` on the gate sheet.
      // 4. After server response, summary modal renders with totals.
      // 5. Assert `actualTotal` matches the captured prices.
      expect(PantryTestConfig.baseUrl, isNotEmpty);
    },
    tags: ['integration'],
  );
}
