import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/privacy/privacy_consent.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<(ProviderContainer, SharedPreferences)> _container([
  Map<String, Object> initial = const {},
]) async {
  SharedPreferences.setMockInitialValues(initial);
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
  );
  addTearDown(container.dispose);
  return (container, prefs);
}

void main() {
  test('defaults: both off, undecided', () async {
    final (c, _) = await _container();
    final s = c.read(privacyConsentProvider);
    expect(s.crashReporting, isFalse);
    expect(s.analytics, isFalse);
    expect(s.decided, isFalse);
    expect(PrivacyGate.crashReportingAllowed, isFalse);
    expect(PrivacyGate.analyticsAllowed, isFalse);
  });

  test('acceptAll persists both on and marks decided', () async {
    final (c, prefs) = await _container();
    await c.read(privacyConsentProvider.notifier).acceptAll();
    final s = c.read(privacyConsentProvider);
    expect(s.crashReporting && s.analytics && s.decided, isTrue);
    expect(prefs.getBool(Env.keyPrivacyCrashReporting), isTrue);
    expect(prefs.getBool(Env.keyPrivacyAnalytics), isTrue);
    expect(prefs.getBool(Env.keyPrivacyDecided), isTrue);
    // The build flag is also required (analytics is off by default builds).
    expect(PrivacyGate.crashReportingAllowed, Env.enableCrashReporting);
    expect(PrivacyGate.analyticsAllowed, Env.enableAnalytics);
  });

  test('declineAll keeps both off but marks decided', () async {
    final (c, prefs) = await _container();
    await c.read(privacyConsentProvider.notifier).declineAll();
    final s = c.read(privacyConsentProvider);
    expect(s.crashReporting, isFalse);
    expect(s.analytics, isFalse);
    expect(s.decided, isTrue);
    expect(prefs.getBool(Env.keyPrivacyDecided), isTrue);
    expect(PrivacyGate.crashReportingAllowed, isFalse);
  });

  test('a single toggle only changes its own field', () async {
    final (c, prefs) = await _container();
    final n = c.read(privacyConsentProvider.notifier);
    await n.setCrashReporting(true);
    expect(c.read(privacyConsentProvider).crashReporting, isTrue);
    expect(c.read(privacyConsentProvider).analytics, isFalse);
    expect(c.read(privacyConsentProvider).decided, isTrue);
    await n.setAnalytics(true);
    await n.setCrashReporting(false);
    expect(prefs.getBool(Env.keyPrivacyCrashReporting), isFalse);
    expect(prefs.getBool(Env.keyPrivacyAnalytics), isTrue);
  });

  test('restores stored choices on a fresh container', () async {
    final (c, _) = await _container({
      Env.keyPrivacyCrashReporting: true,
      Env.keyPrivacyAnalytics: false,
      Env.keyPrivacyDecided: true,
    });
    final s = c.read(privacyConsentProvider);
    expect(s.crashReporting, isTrue);
    expect(s.analytics, isFalse);
    expect(s.decided, isTrue);
  });

  test('without storage: both off, no first-run prompt', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    final s = c.read(privacyConsentProvider);
    expect(s.crashReporting || s.analytics, isFalse);
    expect(s.decided, isTrue);
  });
}
