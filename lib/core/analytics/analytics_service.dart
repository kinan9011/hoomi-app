import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../env.dart';
import '../firebase/firebase_status.dart';
import '../logging/logs.dart';

/// Analytics abstraction — wraps FirebaseAnalytics behind an [Env.enableAnalytics]
/// guard. All methods are no-ops when analytics is disabled (default in dev/test).
///
/// Usage:
///   AnalyticsService.instance.init();          // call once in main()
///   AnalyticsService.instance.logEvent('login');
class AnalyticsService {
  AnalyticsService._();

  static final AnalyticsService instance = AnalyticsService._();

  FirebaseAnalytics? _analytics;
  bool _collectionEnabled = false;

  /// Initialise the underlying [FirebaseAnalytics] instance.
  /// No-op when [Env.enableAnalytics] is false or Firebase is not ready.
  /// Collection stays off until the user opts in ([setCollectionEnabled]).
  void init({bool consented = false}) {
    if (!Env.enableAnalytics || !isFirebaseReady) return;
    try {
      _analytics = FirebaseAnalytics.instance;
    } catch (e) {
      printLog('[Analytics] init failed: $e');
      return;
    }
    setCollectionEnabled(consented);
  }

  /// Turns collection on or off (user consent). Events are dropped while off.
  void setCollectionEnabled(bool enabled) {
    _collectionEnabled = enabled;
    final analytics = _analytics;
    if (analytics == null) return;
    analytics.setAnalyticsCollectionEnabled(enabled).catchError((Object e) {
      printLog('[Analytics] setAnalyticsCollectionEnabled failed: $e');
    });
  }

  /// Log a named event with optional parameters.
  /// No-op when analytics is disabled or [init] has not been called.
  Future<void> logEvent(String name, {Map<String, Object>? parameters}) async {
    final analytics = _analytics;
    if (analytics == null || !_collectionEnabled) return;
    // Callers fire-and-forget; analytics must never surface an error.
    try {
      await analytics.logEvent(name: name, parameters: parameters);
    } catch (e, st) {
      printError(e, st, '[Analytics] logEvent($name) failed');
    }
  }

  /// Log a screen view event.
  /// No-op when analytics is disabled or [init] has not been called.
  Future<void> logScreenView({required String screenName}) async {
    final analytics = _analytics;
    if (analytics == null || !_collectionEnabled) return;
    try {
      await analytics.logScreenView(screenName: screenName);
    } catch (e, st) {
      printError(e, st, '[Analytics] logScreenView($screenName) failed');
    }
  }
}

/// Riverpod provider exposing the [AnalyticsService] singleton.
final analyticsServiceProvider = Provider<AnalyticsService>(
  (ref) => AnalyticsService.instance,
);

/// GoRouter [NavigatorObserver] that logs screen views to [AnalyticsService].
///
/// Known limitation: [NavigatorObserver.didPush] is NOT triggered for
/// [ShellRoute] tab switches in GoRouter. Tab-level screen views are therefore
/// not tracked. This is acceptable per RESEARCH.md Pattern 7 — screen-level
/// route transitions (push/replace) are still captured for the primary
/// navigation flow.
class AnalyticsNavigatorObserver extends NavigatorObserver {
  AnalyticsNavigatorObserver(this._analytics);

  final AnalyticsService _analytics;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final name = route.settings.name;
    if (name != null) {
      _analytics.logScreenView(screenName: name);
    }
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    final name = newRoute?.settings.name;
    if (name != null) {
      _analytics.logScreenView(screenName: name);
    }
  }
}
