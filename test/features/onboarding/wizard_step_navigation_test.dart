import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/onboarding/ui/onboarding_screen.dart';
import 'package:hoomi_app/features/preferences/data/preferences_api.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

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
      state: const AppearanceState(),
      brightness: Brightness.light,
    ),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('en'),
    home: child,
  );
}

ProviderContainer _container({UserPreferences? initial}) {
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
  when(() => dio.patch<Map<String, dynamic>>(any(), data: any(named: 'data')))
      .thenAnswer(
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
    ],
  );
  addTearDown(c.dispose);
  return c;
}

void main() {
  testWidgets('wizard host cycles through steps on Next taps', (tester) async {
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: _container(),
        child: _wrap(const OnboardingScreen()),
      ),
    );
    await tester.pumpAndSettle();

    // Step 0 — Welcome
    expect(find.byKey(const ValueKey('wizard.welcome')), findsOneWidget);
    expect(find.text('Welcome to Hoomi'), findsOneWidget);

    // Advance to step 1 — Language.
    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('wizard.language')), findsOneWidget);
    expect(find.text('Choose your language'), findsOneWidget);

    // Advance to step 2 — Currency.
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('wizard.currency')), findsOneWidget);
    expect(find.text('Choose your currency'), findsOneWidget);

    // Advance to step 3 — Modules.
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('wizard.modules')), findsOneWidget);
    expect(find.text("Pick what you'll track"), findsOneWidget);

    // Advance to step 4 — Dashboard prompt.
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('wizard.dashboard')), findsOneWidget);
    expect(find.text('Your dashboard'), findsOneWidget);
  });

  testWidgets('Back button returns to the previous step', (tester) async {
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: _container(),
        child: _wrap(const OnboardingScreen()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('wizard.language')), findsOneWidget);

    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('wizard.welcome')), findsOneWidget);
  });
}