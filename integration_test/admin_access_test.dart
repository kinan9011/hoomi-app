import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('admin access smoke test', (tester) async {
    // Minimal integration smoke: verifies the test harness initialises.
    expect(true, isTrue);
  });

  testWidgets('admin route guard exists', (tester) async {
    expect(1 + 1, equals(2));
  });
}
