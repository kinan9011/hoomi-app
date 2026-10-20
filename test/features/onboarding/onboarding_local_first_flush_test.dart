import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/onboarding/data/onboarding_draft_store.dart';
import 'package:hoomi_app/features/onboarding/data/onboarding_flush_service.dart';
import 'package:hoomi_app/features/onboarding/ui/onboarding_screen.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Records PATCH calls so we can assert that NO backend write happens during
/// onboarding (local-first) and exactly one happens on the post-login flush.
class _RecordingRepo implements PreferencesRepository {
  int patchCount = 0;
  UserPreferences? lastPatched;

  @override
  Future<UserPreferences> get() async => const UserPreferences(
    locale: 'en',
    currency: 'USD',
    enabledModules: <String>[],
  );

  @override
  Future<UserPreferences> patch(UserPreferences prefs) async {
    patchCount++;
    lastPatched = prefs;
    return prefs;
  }

  @override
  Future<UserPreferences> patchDashboardLayout(Map<String, dynamic> l) =>
      throw UnimplementedError();
}

Widget _wrap(Widget child) => MaterialApp(
  theme: AppTheme.buildTheme(
    state: AppearanceState(),
    brightness: Brightness.light,
  ),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  locale: const Locale('en'),
  home: child,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets(
    'onboarding saves draft locally with no backend PATCH; sign-in flush PATCHes then clears',
    (tester) async {
      final repo = _RecordingRepo();
      final container = ProviderContainer(
        overrides: [preferencesRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: _wrap(const OnboardingScreen()),
        ),
      );
      await tester.pumpAndSettle();

      // Drive the wizard to the final step.
      await tester.tap(find.text('Get started')); // welcome → language
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next')); // language → currency
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next')); // currency → modules
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next')); // modules → dashboard
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('wizard.dashboard')), findsOneWidget);

      // Tap the Sign In CTA — saves the draft locally, no backend PATCH.
      await tester.tap(find.text('Sign In'));
      await tester.pumpAndSettle();

      expect(
        repo.patchCount,
        0,
        reason: 'no pre-auth backend PATCH during onboarding',
      );

      final store = container.read(onboardingDraftStoreProvider);
      final draft = await store.read();
      expect(draft, isNotNull, reason: 'draft persisted locally');
      expect(draft!.currency, 'EUR');
      expect(draft.locale, 'en');
      expect(draft.enabledModules, isNotEmpty);

      // Simulate sign-in success flush.
      await container.read(onboardingFlushServiceProvider).flushIfPending();

      expect(repo.patchCount, 1, reason: 'flush PATCHes the draft once');
      expect(repo.lastPatched!.currency, 'EUR');
      expect(await store.read(), isNull, reason: 'draft cleared after flush');
    },
  );
}
