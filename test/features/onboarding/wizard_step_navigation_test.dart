import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/onboarding/ui/onboarding_screen.dart';
import 'package:hoomi_app/features/preferences/data/preferences_api.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockDio extends Mock implements Dio {}

class _StubApi extends PreferencesApi {
  _StubApi(super.dio);
}

class _StubRepo extends PreferencesRepository {
  _StubRepo(super.api);
}

Widget _wrap(Widget child) {
  return MaterialApp(
    theme: AppTheme.buildTheme(
      state: AppearanceState(),
      brightness: Brightness.light,
    ),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('en'),
    home: child,
  );
}

Future<ProviderContainer> _container({UserPreferences? initial}) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final dio = _MockDio();
  const init = UserPreferences(
    locale: 'en',
    currency: 'USD',
    enabledModules: <String>[],
  );
  when(() => dio.get<Map<String, dynamic>>(any())).thenAnswer(
    (_) async => Response<Map<String, dynamic>>(
      requestOptions: RequestOptions(path: '/prefs'),
      statusCode: 200,
      data: (initial ?? init).toJson(),
    ),
  );
  when(
    () => dio.patch<Map<String, dynamic>>(any(), data: any(named: 'data')),
  ).thenAnswer(
    (inv) async => Response<Map<String, dynamic>>(
      requestOptions: RequestOptions(path: '/prefs'),
      statusCode: 200,
      data: inv.namedArguments[#data] as Map<String, dynamic>,
    ),
  );
  final repo = _StubRepo(_StubApi(dio));
  final c = ProviderContainer(
    overrides: [
      preferencesRepositoryProvider.overrideWith((ref) => repo),
      // The language step lists the device's cached currencies.
      sharedPreferencesProvider.overrideWithValue(prefs),
    ],
  );
  addTearDown(c.dispose);
  return c;
}

void main() {
  testWidgets('wizard host cycles through steps on Continue taps', (
    tester,
  ) async {
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: await _container(),
        child: _wrap(const OnboardingScreen()),
      ),
    );
    await tester.pumpAndSettle();

    // Step 0 — Welcome
    expect(find.byKey(const ValueKey('wizard.welcome')), findsOneWidget);
    expect(find.text('Welcome to Hoomi'), findsOneWidget);

    // Advance to step 1 — Language & currency.
    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('wizard.language')), findsOneWidget);
    expect(find.text('Language & currency'), findsOneWidget);

    // Advance to step 2 — Apps (the old currency step is part of step 1).
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('wizard.modules')), findsOneWidget);
    expect(find.text('What do you want to keep track of?'), findsOneWidget);

    // Advance to step 3 — Look (replaces the old dashboard prompt).
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('wizard.look')), findsOneWidget);
    expect(find.text('Pick a look'), findsOneWidget);
  });

  testWidgets('Back button returns to the previous step', (tester) async {
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: await _container(),
        child: _wrap(const OnboardingScreen()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('wizard.language')), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('wizard.welcome')), findsOneWidget);
  });
}
