import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/analytics/analytics_service.dart';

void main() {
  group('AnalyticsService (enableAnalytics=false)', () {
    setUp(() {
      // Reset singleton state for each test by ensuring _analytics is null.
      // The service returns early when _analytics is null (flag is false by default).
    });

    test('logEvent does not throw when service is uninitialised', () async {
      final service = AnalyticsService.instance;
      // Should return immediately without error (no Firebase, flag is false).
      await expectLater(() => service.logEvent('test_event'), returnsNormally);
    });

    test('logEvent with null parameters does not throw', () async {
      final service = AnalyticsService.instance;
      await expectLater(
        () => service.logEvent('test_event', parameters: null),
        returnsNormally,
      );
    });

    test(
      'logScreenView does not throw when service is uninitialised',
      () async {
        final service = AnalyticsService.instance;
        await expectLater(
          () => service.logScreenView(screenName: 'home'),
          returnsNormally,
        );
      },
    );
  });

  group('AnalyticsNavigatorObserver', () {
    test('didPush with null route name does not throw', () {
      final service = AnalyticsService.instance;
      final observer = AnalyticsNavigatorObserver(service);
      // Route with no name set — settings.name will be null.
      final route = _NamelessRoute();
      expect(() => observer.didPush(route, null), returnsNormally);
    });

    test('didPush with non-null route name does not throw', () {
      final service = AnalyticsService.instance;
      final observer = AnalyticsNavigatorObserver(service);
      final route = _NamedRoute('/home');
      expect(() => observer.didPush(route, null), returnsNormally);
    });

    test('didReplace with null newRoute does not throw', () {
      final service = AnalyticsService.instance;
      final observer = AnalyticsNavigatorObserver(service);
      expect(
        () => observer.didReplace(newRoute: null, oldRoute: null),
        returnsNormally,
      );
    });
  });
}

/// A minimal Route stub with no name.
class _NamelessRoute extends Route<void> {
  _NamelessRoute() : super(settings: const RouteSettings());
}

/// A minimal Route stub with a fixed name.
class _NamedRoute extends Route<void> {
  _NamedRoute(String name) : super(settings: RouteSettings(name: name));
}
