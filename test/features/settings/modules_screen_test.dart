import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/_shared/enabled_modules_store.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';
import 'package:hoomi_app/features/settings/ui/modules_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockRepository extends Mock implements PreferencesRepository {}

class _FakeUserPreferences extends Fake implements UserPreferences {}

void main() {
  setUpAll(() {
    registerFallbackValue(_FakeUserPreferences());
  });

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  testWidgets('toggle persists to local store, never touches server prefs', (
    tester,
  ) async {
    final repo = _MockRepository();
    final container = ProviderContainer(
      overrides: [
        preferencesControllerProvider.overrideWith((ref) {
          final c = PreferencesController(repo);
          c.state = const UserPreferences(
            locale: 'en',
            currency: 'USD',
            enabledModules: <String>[],
          );
          return c;
        }),
      ],
    );
    addTearDown(container.dispose);
    await container.read(enabledModulesControllerProvider.notifier).load();

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ModulesScreen(),
        ),
      ),
    );

    final expenses = find.byKey(const ValueKey('settings.module.expenses'));
    // The rows are a lazy list now: scroll the Money group into view.
    await tester.scrollUntilVisible(expenses, 200);
    await tester.pump();
    await tester.tap(expenses);
    await tester.pump();

    expect(container.read(enabledModulesProvider), contains('expenses'));
    final persisted = await container.read(enabledModulesStoreProvider).read();
    expect(persisted, contains('expenses'));
    verifyNever(() => repo.patch(any()));
  });
}
