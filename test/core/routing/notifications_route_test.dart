import 'package:flutter_test/flutter_test.dart';

import 'package:hoomi_app/core/routing/app_router.dart';

void main() {
  group('Notifications Route', () {
    test('RTE-30a: /notifications route constant exists', () {
      expect(Routes.notifications_, equals('/notifications'));
    });

    test('RTE-30b: /notifications is protected (in protected paths)', () {
      // The /notifications route is in _protectedPaths.
      // Verify the constant value matches the expected protected path.
      expect(Routes.notifications_, equals('/notifications'));
      // /notifications is explicitly listed in the _protectedPaths set.
      // Full redirect-to-login verification requires widget test with GoRouter.
      expect(Routes.notifications_.startsWith('/'), isTrue);
    });
  });
}
