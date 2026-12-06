import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/prompts/support_nudge.dart';
import 'package:hoomi_app/core/prompts/support_nudge_gate.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../widgets/glass/glass_test_app.dart';

final _t0 = DateTime(2026, 1, 1);

void main() {
  group('supportCycleVersion', () {
    test('keeps major.minor only', () {
      expect(supportCycleVersion('1.2.3'), '1.2');
      expect(supportCycleVersion('1.2.3+45'), '1.2');
      expect(supportCycleVersion('2.0.0-beta.1'), '2.0');
      expect(supportCycleVersion('1.2'), '1.2');
    });
  });

  group('supportNudgeDue', () {
    late SharedPreferences prefs;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      prefs = await SharedPreferences.getInstance();
    });

    test('first run starts the cycle, not due', () async {
      expect(await supportNudgeDue(prefs, version: '1.0.0', now: _t0), isFalse);
    });

    test('due on day 30, not on day 29', () async {
      await supportNudgeDue(prefs, version: '1.0.0', now: _t0);
      expect(
        await supportNudgeDue(
          prefs,
          version: '1.0.0',
          now: _t0.add(const Duration(days: 29, hours: 23)),
        ),
        isFalse,
      );
      expect(
        await supportNudgeDue(
          prefs,
          version: '1.0.0',
          now: _t0.add(const Duration(days: 30)),
        ),
        isTrue,
      );
    });

    test('done stays quiet, even much later', () async {
      await supportNudgeDue(prefs, version: '1.0.0', now: _t0);
      await markSupportNudgeDone(prefs, version: '1.0.0', now: _t0);
      expect(
        await supportNudgeDue(
          prefs,
          version: '1.0.0',
          now: _t0.add(const Duration(days: 400)),
        ),
        isFalse,
      );
    });

    test('a patch release does not reset the cycle', () async {
      await supportNudgeDue(prefs, version: '1.0.0', now: _t0);
      await markSupportNudgeDone(prefs, version: '1.0.0', now: _t0);
      expect(
        await supportNudgeDue(
          prefs,
          version: '1.0.1',
          now: _t0.add(const Duration(days: 60)),
        ),
        isFalse,
      );
    });

    test('a minor or major release starts a new 30 days', () async {
      await supportNudgeDue(prefs, version: '1.0.0', now: _t0);
      await markSupportNudgeDone(prefs, version: '1.0.0', now: _t0);
      final release = _t0.add(const Duration(days: 100));

      // New minor: reset, quiet for 30 days, then due again.
      expect(
        await supportNudgeDue(prefs, version: '1.1.0', now: release),
        isFalse,
      );
      expect(
        await supportNudgeDue(
          prefs,
          version: '1.1.0',
          now: release.add(const Duration(days: 29)),
        ),
        isFalse,
      );
      expect(
        await supportNudgeDue(
          prefs,
          version: '1.1.0',
          now: release.add(const Duration(days: 30)),
        ),
        isTrue,
      );

      // New major: same again.
      final major = release.add(const Duration(days: 200));
      expect(await supportNudgeDue(prefs, version: '2.0.0', now: major), false);
      expect(
        await supportNudgeDue(
          prefs,
          version: '2.0.0',
          now: major.add(const Duration(days: 30)),
        ),
        isTrue,
      );
    });
  });

  group('SupportNudgeGate', () {
    Future<void> pumpGate(
      WidgetTester tester,
      SharedPreferences prefs, {
      String version = '1.0.0',
    }) async {
      PackageInfo.setMockInitialValues(
        appName: 'Hoomi',
        packageName: 'com.swovo.hoomi',
        version: version,
        buildNumber: '1',
        buildSignature: '',
      );
      tester.view.physicalSize = const Size(390, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (_, _) => const SupportNudgeGate(child: Text('home')),
          ),
          GoRoute(
            path: '/settings/support',
            builder: (_, _) => const Text('support page'),
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
          child: MaterialApp.router(
            theme: glassTheme(),
            routerConfig: router,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    Future<SharedPreferences> prefsAtCycleAge(Duration age) async {
      SharedPreferences.setMockInitialValues({
        'support_nudge_cycle_start': DateTime.now()
            .subtract(age)
            .millisecondsSinceEpoch,
        'support_nudge_cycle_version': '1.0',
        'support_nudge_done': false,
      });
      return SharedPreferences.getInstance();
    }

    testWidgets('not shown before 30 days', (tester) async {
      await pumpGate(tester, await prefsAtCycleAge(const Duration(days: 5)));
      expect(find.byKey(const ValueKey('support-nudge-later')), findsNothing);
    });

    testWidgets('shown after 30 days, once: "Not now" answers it', (
      tester,
    ) async {
      final prefs = await prefsAtCycleAge(const Duration(days: 31));
      await pumpGate(tester, prefs);
      expect(find.byKey(const ValueKey('support-nudge-later')), findsOneWidget);
      expect(prefs.getBool('support_nudge_done'), isTrue);

      await tester.tap(find.byKey(const ValueKey('support-nudge-later')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('support-nudge-later')), findsNothing);
      expect(find.text('support page'), findsNothing);

      // A second launch in the same cycle: quiet.
      await tester.pumpWidget(const SizedBox());
      await pumpGate(tester, prefs);
      expect(find.byKey(const ValueKey('support-nudge-later')), findsNothing);
    });

    testWidgets('the action opens the Support page', (tester) async {
      await pumpGate(tester, await prefsAtCycleAge(const Duration(days: 31)));
      await tester.tap(find.byKey(const ValueKey('support-nudge-open')));
      await tester.pumpAndSettle();
      expect(find.text('support page'), findsOneWidget);
    });

    testWidgets('a new minor release resets it', (tester) async {
      final prefs = await prefsAtCycleAge(const Duration(days: 90));
      await pumpGate(tester, prefs, version: '1.1.0');
      expect(find.byKey(const ValueKey('support-nudge-later')), findsNothing);
      expect(prefs.getString('support_nudge_cycle_version'), '1.1');
    });
  });
}
