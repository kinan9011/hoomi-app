import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_bootstrap_screen.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_models.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockRepo extends Mock implements SettingsRepository {}

Widget _harness(WidgetRef ref) {
  final router = GoRouter(
    initialLocation: '/currencies-bootstrap',
    routes: [
      GoRoute(
        path: '/currencies-bootstrap',
        builder: (c, s) => const CurrenciesBootstrapScreen(),
      ),
      GoRoute(
        path: Routes.dashboard_,
        builder: (c, s) => const Scaffold(body: Text('DASH')),
      ),
    ],
  );
  return MaterialApp.router(
    routerConfig: router,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
  );
}

void main() {
  late _MockRepo repo;
  late SharedPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    repo = _MockRepo();
  });

  testWidgets('refresh success navigates to dashboard', (tester) async {
    when(() => repo.fetchCurrencies()).thenAnswer(
      (_) async => const [
        CurrencyDto(code: 'USD', name: 'US Dollar', symbol: r'$'),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          settingsRepositoryProvider.overrideWithValue(repo),
        ],
        child: Consumer(builder: (c, ref, _) => _harness(ref)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('DASH'), findsOneWidget);
    verify(() => repo.fetchCurrencies()).called(1);
  });

  testWidgets(
    'refresh failure shows retry; tapping retry calls refresh again',
    (tester) async {
      when(() => repo.fetchCurrencies()).thenThrow(Exception('offline'));

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            settingsRepositoryProvider.overrideWithValue(repo),
          ],
          child: Consumer(builder: (c, ref, _) => _harness(ref)),
        ),
      );
      await tester.pumpAndSettle();

      // ErrorView's Retry (it has no key of its own).
      final retry = find.widgetWithText(HButton, 'Retry');
      expect(retry, findsOneWidget);
      expect(find.textContaining('Could not load currencies'), findsOneWidget);
      // A dead server must not trap the user: sign out reaches the login
      // screen's server URL field.
      expect(
        find.byKey(const Key('currencies.bootstrap.signOut')),
        findsOneWidget,
      );

      when(() => repo.fetchCurrencies()).thenAnswer(
        (_) async => const [
          CurrencyDto(code: 'EUR', name: 'Euro', symbol: '€'),
        ],
      );
      await tester.tap(retry);
      await tester.pumpAndSettle();

      expect(find.text('DASH'), findsOneWidget);
      verify(() => repo.fetchCurrencies()).called(2);
    },
  );
}
