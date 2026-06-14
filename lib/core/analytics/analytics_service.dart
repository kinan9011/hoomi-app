import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../env.dart';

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

  /// Initialise the underlying [FirebaseAnalytics] instance.
  /// No-op when [Env.enableAnalytics] is false.
  /// Must be called after [Firebase.initializeApp()].
  void init() {
    if (!Env.enableAnalytics) return;
    _analytics = FirebaseAnalytics.instance;
  }

  /// Log a named event with optional parameters.
  /// No-op when analytics is disabled or [init] has not been called.
  Future<void> logEvent(
    String name, {
    Map<String, Object>? parameters,
  }) async {
    if (_analytics == null) return;
    await _analytics!.logEvent(name: name, parameters: parameters);
  }

  /// Log a screen view event.
  /// No-op when analytics is disabled or [init] has not been called.
  Future<void> logScreenView({required String screenName}) async {
    if (_analytics == null) return;
    await _analytics!.logScreenView(screenName: screenName);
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
