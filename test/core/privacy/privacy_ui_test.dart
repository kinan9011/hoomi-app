import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/privacy/privacy_consent_prompt.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/settings/ui/widgets/privacy_toggle_tiles.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<SharedPreferences> _pump(WidgetTester tester, Widget body) async {
  tester.view.physicalSize = const Size(600, 1200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      child: MaterialApp(
        theme: AppTheme.buildTheme(
          state: AppearanceState(),
          brightness: Brightness.light,
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: body),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return prefs;
}

void main() {
  testWidgets('settings toggles start off and persist when flipped', (
    tester,
  ) async {
    final prefs = await _pump(tester, const PrivacyToggleTiles());
    expect(prefs.getBool(Env.keyPrivacyCrashReporting), isNull);

    await tester.tap(find.byKey(const Key('privacy.crashToggle')));
    await tester.pumpAndSettle();
    expect(prefs.getBool(Env.keyPrivacyCrashReporting), isTrue);
    expect(prefs.getBool(Env.keyPrivacyAnalytics), isFalse);
    expect(prefs.getBool(Env.keyPrivacyDecided), isTrue);
  });

  testWidgets('first-run prompt: Decline stores both off and closes', (
    tester,
  ) async {
    late WidgetRef widgetRef;
    final prefs = await _pump(
      tester,
      Consumer(
        builder: (context, ref, _) {
          widgetRef = ref;
          return TextButton(
            onPressed: () => showPrivacyConsentPrompt(context, widgetRef),
            child: const Text('open'),
          );
        },
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Help improve Hoomi?'), findsWidgets);

    await tester.tap(find.byKey(const Key('privacy.decline')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('privacy.decline')), findsNothing);
    expect(prefs.getBool(Env.keyPrivacyCrashReporting), isFalse);
    expect(prefs.getBool(Env.keyPrivacyAnalytics), isFalse);
    expect(prefs.getBool(Env.keyPrivacyDecided), isTrue);
  });

  testWidgets('first-run prompt: Accept stores both on', (tester) async {
    late WidgetRef widgetRef;
    final prefs = await _pump(
      tester,
      Consumer(
        builder: (context, ref, _) {
          widgetRef = ref;
          return TextButton(
            onPressed: () => showPrivacyConsentPrompt(context, widgetRef),
            child: const Text('open'),
          );
        },
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('privacy.accept')));
    await tester.pumpAndSettle();
    expect(prefs.getBool(Env.keyPrivacyCrashReporting), isTrue);
    expect(prefs.getBool(Env.keyPrivacyAnalytics), isTrue);
  });
}
