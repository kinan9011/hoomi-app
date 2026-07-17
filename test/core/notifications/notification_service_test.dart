import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:hoomi_app/core/notifications/notification_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('NotificationService', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('is a singleton — instance returns the same object', () {
      final a = NotificationService.instance;
      final b = NotificationService.instance;
      expect(identical(a, b), isTrue);
    });

    test(
      'requestPermissionIfNeeded() writes fcm_permission_asked on first call',
      () async {
        // Firebase is not initialised in test — the method must not throw.
        await expectLater(
          NotificationService.instance.requestPermissionIfNeeded(),
          completes,
        );

        final prefs = await SharedPreferences.getInstance();
        expect(prefs.getBool('fcm_permission_asked'), isTrue);
      },
    );

    test(
      'requestPermissionIfNeeded() is a no-op on second call (idempotent)',
      () async {
        // Pre-seed the flag to simulate "already asked".
        SharedPreferences.setMockInitialValues({'fcm_permission_asked': true});

        // Should complete without attempting Firebase (which would throw in test).
        await expectLater(
          NotificationService.instance.requestPermissionIfNeeded(),
          completes,
        );

        // Flag should still be true — not changed.
        final prefs = await SharedPreferences.getInstance();
        expect(prefs.getBool('fcm_permission_asked'), isTrue);
      },
    );

    test(
      'registerFcmToken() returns early when Dio is not available gracefully',
      () async {
        // With Firebase not initialised getToken() will throw; the method must
        // catch and not rethrow.
        await expectLater(
          NotificationService.instance.registerFcmToken(null),
          completes,
        );
      },
    );

    test(
      'init() is idempotent — second call returns without re-initialising',
      () async {
        // Both calls must complete without throwing even without Firebase.
        await expectLater(NotificationService.instance.init(), completes);
        await expectLater(NotificationService.instance.init(), completes);
      },
    );
  });
}
