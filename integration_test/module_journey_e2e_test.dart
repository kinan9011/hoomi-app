import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:hoomi_app/app.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/offline_database_provider.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/_shared/providers.dart';

import 'helpers/pantry_test_config.dart';

/// Live UI journey: onboarding → enable every module → sign in → visit
/// every reachable module root → create one item → clean up.
///
/// This is a UI-driven counterpart to the Dio-only `*_e2e_test.dart` files
/// in this directory (they prove the wire contract; this proves navigation
/// actually works end to end). It boots the real `HoomiApp` — real
/// providers, real network, no mocked repositories — against whatever
/// backend `PANTRY_TEST_BASE_URL` points at.
///
/// Environmental caveats (same pattern as the sibling `pantry_*_e2e_test.dart`
/// files):
///   - Requires a live backend reachable at `PANTRY_TEST_BASE_URL` (defaults
///     to https://hoomi-backend.kinan.me).
///   - Requires valid creds via `PANTRY_TEST_EMAIL` / `PANTRY_TEST_PASSWORD`.
///     The account's onboarding/module state gets reset by this test (clean
///     local prefs + a re-run of onboarding), but *server-side* state (the
///     item this test creates) is only cleaned up on a best-effort basis —
///     see the teardown note below.
///   - Without explicit dart-defines this test short-circuits with
///     `expect(true, isTrue)`, so `flutter test` stays green in a sandboxed
///     CI that can't reach the backend. This is the only mode this branch's
///     own CI/agent runs verify — the real device run below is for a human
///     to execute and read the result of.
///
/// Run live with:
/// ```
/// flutter test integration_test/module_journey_e2e_test.dart -d <device> \
///   --dart-define=PANTRY_TEST_BASE_URL=https://... \
///   --dart-define=PANTRY_TEST_EMAIL=... \
///   --dart-define=PANTRY_TEST_PASSWORD=...
/// ```
///
/// Known risk: the item-creation step (§4) locates the name field and save
/// button by widget type (`TextFormField`/`FilledButton`, first-of-kind) on
/// `ItemFormScreen` rather than by key, since that screen has no test keys
/// yet. This is the one step most likely to need a small adjustment if the
/// form's structure has moved by the time this runs — everything upstream
/// of it (onboarding, login, visiting every module root) does not depend on
/// that screen and is unaffected.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('onboarding → sign in → every module root → create one item', (
    tester,
  ) async {
    if (!PantryTestConfig.hasExplicitCredentials) {
      // ponytail: skip live backend call when no creds are wired in —
      // mirrors the other pantry_*_e2e_test.dart files.
      expect(true, isTrue);
      return;
    }

    // GlassBackground's blobs drift forever; reduce-motion lets
    // pumpAndSettle settle.
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);

    // --- Boot: clean local state so onboarding shows, real plugins/network ---
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    const tokenStore = AuthTokenStore(FlutterSecureStorage());
    await tokenStore.clearToken();
    final appDatabase = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(appDatabase.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          appDatabaseProvider.overrideWithValue(appDatabase),
          dioProvider.overrideWithValue(
            Dio(BaseOptions(baseUrl: PantryTestConfig.baseUrl)),
          ),
        ],
        child: const HoomiApp(),
      ),
    );
    await tester.pumpAndSettle(const Duration(seconds: 2));

    final container = ProviderScope.containerOf(
      tester.element(find.byType(HoomiApp)),
    );

    Future<void> tapPrimaryWizardButton() async {
      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle(const Duration(seconds: 1));
    }

    // --- 1. Onboarding ---
    // welcome (intro)
    expect(find.byKey(const ValueKey('wizard.welcome')), findsOneWidget);
    await tapPrimaryWizardButton();

    // language — pick English explicitly (the rest of this journey assumes
    // English copy for its ElevatedButton/text-based lookups).
    expect(find.byKey(const ValueKey('wizard.language')), findsOneWidget);
    await tester.tap(find.byKey(const Key('language.tile.en')));
    await tester.pumpAndSettle();
    await tapPrimaryWizardButton();

    // currency — accept the default.
    expect(find.byKey(const ValueKey('wizard.currency')), findsOneWidget);
    await tapPrimaryWizardButton();

    // modules — enable every module.
    expect(find.byKey(const ValueKey('wizard.modules')), findsOneWidget);
    await tester.tap(find.byKey(const Key('wizard.modules.selectAll')));
    await tester.pumpAndSettle();
    await tapPrimaryWizardButton();

    // dashboard prompt — "Sign In" finishes onboarding and redirects to /login.
    expect(find.byKey(const ValueKey('wizard.dashboard')), findsOneWidget);
    await tapPrimaryWizardButton();
    await tester.pumpAndSettle(const Duration(seconds: 1));

    // --- 2. Login ---
    expect(find.byKey(const Key('login.server')), findsOneWidget);
    await tester.enterText(
      find.byKey(const Key('login.server')),
      PantryTestConfig.baseUrl,
    );
    await tester.enterText(
      find.byKey(const Key('login.email')),
      PantryTestConfig.email,
    );
    await tester.enterText(
      find.byKey(const Key('login.password')),
      PantryTestConfig.password,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('login.submit')));

    // Bounded settle: a straight pumpAndSettle can hang forever if a retry
    // timer or snackbar animation never quiesces.
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 500));
      if (container
          .read(goRouterProvider)
          .state
          .uri
          .path
          .startsWith('/dashboard')) {
        break;
      }
    }
    expect(
      container.read(goRouterProvider).state.uri.path,
      startsWith('/dashboard'),
      reason: 'login did not land on the dashboard',
    );

    // --- 3. Visit every usable module root, plus the shell utility routes ---
    final router = container.read(goRouterProvider);
    final usable = container.read(usableModulesProvider);
    final roots = <String>{
      '/dashboard',
      '/more',
      '/settings',
      for (final module in HoomiModule.values)
        if (usable.contains(module.id)) module.rootRoute,
    };

    for (final route in roots) {
      router.go(route);
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(tester.takeException(), isNull, reason: 'visiting $route threw');
    }

    // --- 4. Create one item ---
    router.go('/items/new');
    await tester.pumpAndSettle(const Duration(seconds: 1));

    final journeyName = 'journey-${DateTime.now().millisecondsSinceEpoch}';
    await tester.enterText(find.byType(TextFormField).first, journeyName);
    await tester.pumpAndSettle();
    await tester.tap(find.byType(FilledButton).first);
    await tester.pumpAndSettle(const Duration(seconds: 2));

    router.go('/items');
    await tester.pumpAndSettle(const Duration(seconds: 1));
    expect(find.text(journeyName), findsWidgets);

    // --- 5. Best-effort cleanup ---
    // Delete through the UI (tap the created item, delete it) rather than a
    // raw Dio call, so cleanup exercises the same code path as the rest of
    // this journey and doesn't need to know the item-delete REST contract
    // separately. If this step doesn't find what it expects, it's a
    // best-effort cleanup, not a correctness assertion — don't fail the
    // whole journey over it.
    try {
      await tester.tap(find.text(journeyName).first);
      await tester.pumpAndSettle(const Duration(seconds: 1));
      final deleteIcon = find.byIcon(Icons.delete_outline);
      if (deleteIcon.evaluate().isNotEmpty) {
        await tester.tap(deleteIcon.first);
        await tester.pumpAndSettle();
        final confirm = find.byIcon(Icons.delete_forever);
        if (confirm.evaluate().isNotEmpty) {
          await tester.tap(confirm.first);
          await tester.pumpAndSettle();
        }
      }
    } catch (_) {
      // Best-effort only — leaving one stray "journey-*" item behind on a
      // failed cleanup is acceptable; the account is a dedicated test
      // account, and each run's item is uniquely timestamped.
    }
  });
}
