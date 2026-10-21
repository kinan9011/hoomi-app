import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/onboarding/data/onboarding_draft_store.dart';
import 'package:hoomi_app/features/onboarding/data/onboarding_flush_service.dart';
import 'package:hoomi_app/features/onboarding/ui/onboarding_screen.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_controller.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_store.dart';
import 'package:hoomi_app/features/shell/models/shell_layout.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MemoryLayoutStore implements ShellLayoutStore {
  ShellLayout? saved;

  @override
  Future<ShellLayout?> read() async => saved;

  @override
  Future<void> write(ShellLayout l) async => saved = l;

  @override
  Future<({List<String> order, Set<String> hidden})?>
  readLegacyDashboard() async => null;
}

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
      final prefs = await SharedPreferences.getInstance();
      final container = ProviderContainer(
        overrides: [
          preferencesRepositoryProvider.overrideWithValue(repo),
          sharedPreferencesProvider.overrideWithValue(prefs),
          // The flush sets up the shell layout; keep it off the auth stack.
          shellLayoutControllerProvider.overrideWith(
            (ref) => ShellLayoutController(_MemoryLayoutStore())..load(),
          ),
        ],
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
      await tester.tap(find.text('Continue')); // language & currency → apps
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continue')); // apps → look
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('wizard.look')), findsOneWidget);

      // Tap the final CTA — saves the draft locally, no backend PATCH. Its
      // spinner runs until the router leaves for /login (not here), so
      // pump instead of settling.
      await tester.tap(find.text('Continue to sign in'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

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
