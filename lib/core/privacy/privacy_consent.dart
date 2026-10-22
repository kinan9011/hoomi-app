import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../analytics/analytics_service.dart';
import '../api/server_config_provider.dart';
import '../env.dart';
import '../logging/logs.dart';

/// The user's privacy choices (GDPR opt-in). Both toggles are off until the
/// user decides; [decided] flips once they answer the first-run prompt or
/// touch a toggle in Settings.
class PrivacyConsent {
  const PrivacyConsent({
    this.crashReporting = false,
    this.analytics = false,
    this.decided = false,
  });

  final bool crashReporting;
  final bool analytics;
  final bool decided;

  /// Reads the stored choices; absent keys mean "off / undecided".
  factory PrivacyConsent.fromPrefs(SharedPreferences prefs) => PrivacyConsent(
    crashReporting: prefs.getBool(Env.keyPrivacyCrashReporting) ?? false,
    analytics: prefs.getBool(Env.keyPrivacyAnalytics) ?? false,
    decided: prefs.getBool(Env.keyPrivacyDecided) ?? false,
  );

  PrivacyConsent copyWith({
    bool? crashReporting,
    bool? analytics,
    bool? decided,
  }) => PrivacyConsent(
    crashReporting: crashReporting ?? this.crashReporting,
    analytics: analytics ?? this.analytics,
    decided: decided ?? this.decided,
  );

  @override
  bool operator ==(Object other) =>
      other is PrivacyConsent &&
      other.crashReporting == crashReporting &&
      other.analytics == analytics &&
      other.decided == decided;

  @override
  int get hashCode => Object.hash(crashReporting, analytics, decided);
}

/// Process-wide view of the consent, read by code that cannot reach Riverpod
/// (Sentry's `beforeSend`, the global error handlers). Kept in sync by
/// [PrivacyConsentNotifier] and seeded from SharedPreferences in `main`.
abstract final class PrivacyGate {
  static bool _crash = false;
  static bool _analytics = false;

  /// True only when the build allows crash reporting AND the user opted in.
  static bool get crashReportingAllowed => Env.enableCrashReporting && _crash;

  /// True only when the build allows analytics AND the user opted in.
  static bool get analyticsAllowed => Env.enableAnalytics && _analytics;

  static void apply(PrivacyConsent consent) {
    _crash = consent.crashReporting;
    _analytics = consent.analytics;
    AnalyticsService.instance.setCollectionEnabled(analyticsAllowed);
  }
}

/// Persists [PrivacyConsent] in SharedPreferences and mirrors it into
/// [PrivacyGate] (and Firebase Analytics collection).
class PrivacyConsentNotifier extends StateNotifier<PrivacyConsent> {
  PrivacyConsentNotifier(this._prefs)
    : super(
        _prefs == null
            // No storage (not wired in some widget tests): both off, and
            // "decided" so the first-run prompt never covers the UI.
            ? const PrivacyConsent(decided: true)
            : PrivacyConsent.fromPrefs(_prefs),
      ) {
    PrivacyGate.apply(state);
  }

  final SharedPreferences? _prefs;

  Future<void> setCrashReporting(bool value) =>
      _update(state.copyWith(crashReporting: value, decided: true));

  Future<void> setAnalytics(bool value) =>
      _update(state.copyWith(analytics: value, decided: true));

  /// First-run prompt "Accept": opt in to both.
  Future<void> acceptAll() => _update(
    const PrivacyConsent(crashReporting: true, analytics: true, decided: true),
  );

  /// First-run prompt "Decline": both stay off, and the prompt never returns.
  Future<void> declineAll() => _update(const PrivacyConsent(decided: true));

  Future<void> _update(PrivacyConsent next) async {
    state = next;
    PrivacyGate.apply(next);
    final prefs = _prefs;
    if (prefs == null) return;
    try {
      await prefs.setBool(Env.keyPrivacyCrashReporting, next.crashReporting);
      await prefs.setBool(Env.keyPrivacyAnalytics, next.analytics);
      await prefs.setBool(Env.keyPrivacyDecided, next.decided);
    } catch (e) {
      printLog('[PrivacyConsent] persist failed: $e');
    }
  }
}

final privacyConsentProvider =
    StateNotifierProvider<PrivacyConsentNotifier, PrivacyConsent>((ref) {
      SharedPreferences? prefs;
      try {
        prefs = ref.read(sharedPreferencesProvider);
      } catch (_) {
        // Not overridden (some widget tests): both off, no prompt (see notifier).
      }
      return PrivacyConsentNotifier(prefs);
    });
