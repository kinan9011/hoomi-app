import 'package:flutter_test/flutter_test.dart';

import 'package:hoomi_app/core/routing/app_router.dart';

void main() {
  group('Notifications Route', () {
    test('RTE-30a: /notifications route constant exists', () {
      expect(AppRoutes.notifications, equals('/notifications'));
    });

    test('RTE-30b: /notifications is protected (in protected paths)', () {
      // The /notifications route is in _protectedPaths (app_router.dart line 521).
      // This test verifies the constant value matches the expected protected path.
      // Wave implementation will verify redirect behavior end-to-end.
      expect(AppRoutes.notifications, equals('/notifications'));
      // Placeholder assertion to force RED until routing integration is verified:
      expect(
        false,
        isTrue,
        reason:
            'RTE-30b stub — Wave 6 will verify /notifications redirects to login when unauthenticated',
      );
    });
  });
}
