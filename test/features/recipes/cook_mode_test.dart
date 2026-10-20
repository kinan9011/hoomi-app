// Wave 08 slice 8.4a: cook mode (`hoomi-details1.jsx:248-273`).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/routing/screen_factories.dart';
import 'package:hoomi_app/core/routing/shell_factory.dart';
import 'package:hoomi_app/core/routing/standalone_routes.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/recipes/ui/cook_mode_screen.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/recipe_cook_session.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:hoomi_app/l10n/app_localizations_en.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/screen_matrix.dart' show kHoomiTapTargetGuideline;
import 'recipe_detail_fixtures.dart';

void main() {
  final l10n = AppLocalizationsEn();
  late MockRecipesRepository repo;

  setUpAll(registerRecipeFallbacks);

  late List<bool> wakelockCalls;

  setUp(() {
    repo = MockRecipesRepository();
    wakelockCalls = [];
    RecipeWakelock.reset();
    recipeWakelockToggle = (enable) async => wakelockCalls.add(enable);
  });

  Future<void> pumpCook(
    WidgetTester tester,
    RecipeOut value, {
    Locale locale = const Locale('en'),
    double width = 400,
    double textScale = 1,
  }) async {
    when(
      () => repo.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => value);
    tester.view.physicalSize = Size(width, 860);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final router = GoRouter(
      initialLocation: '/home',
      routes: [
        GoRoute(
          path: '/home',
          builder: (context, _) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => context.push('/cook/${value.id}'),
                child: const Text('cook'),
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/cook/:id',
          builder: (_, state) =>
              CookModeScreen(recipeId: state.pathParameters['id']!),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [detailOverride(repo)],
        child: MaterialApp.router(
          theme: testTheme(),
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('cook'));
    await tester.pumpAndSettle();
  }

  testWidgets('cook mode Next advances and Finished pops', (tester) async {
    await pumpCook(tester, recipe());

    expect(find.text('1 / 2'), findsOneWidget);
    expect(find.text('Mix everything'), findsOneWidget);
    expect(find.text(l10n.recipeDetailStepNumber(1)), findsOneWidget);

    await tester.tap(find.text(l10n.cookNextStep));
    await tester.pumpAndSettle();
    expect(find.text('2 / 2'), findsOneWidget);
    expect(find.text('Fry'), findsOneWidget);

    await tester.tap(find.text(l10n.commonBack));
    await tester.pumpAndSettle();
    expect(find.text('1 / 2'), findsOneWidget);

    await tester.tap(find.text(l10n.cookNextStep));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.cookFinished));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(CookModeScreen), findsNothing);
    expect(find.text('cook'), findsOneWidget);
    expect(find.text(l10n.cookEnjoyMeal), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 5));
  });

  testWidgets('leaving and returning keeps the step', (tester) async {
    await pumpCook(tester, recipe());
    await tester.tap(find.text(l10n.cookNextStep));
    await tester.pumpAndSettle();
    expect(find.text('2 / 2'), findsOneWidget);

    await tester.tap(find.text(l10n.cookStop));
    await tester.pumpAndSettle();
    expect(find.byType(CookModeScreen), findsNothing);

    await tester.tap(find.text('cook'));
    await tester.pumpAndSettle();
    expect(find.text('2 / 2'), findsOneWidget);
  });

  testWidgets('timer button appears for "Cook for 10 minutes"', (tester) async {
    await pumpCook(
      tester,
      recipe(
        steps: [
          step(id: 's1', position: 1, body: 'Cook for 10 minutes'),
          step(id: 's2', position: 2, body: 'Serve'),
        ],
      ),
    );

    expect(find.text(l10n.cookStartTimer(10)), findsOneWidget);
    await tester.tap(find.text(l10n.cookStartTimer(10)));
    await tester.pump();
    expect(find.text('10:00'), findsOneWidget);
    await tester.tap(find.byTooltip(l10n.recipeDetailTimerCancel));
    await tester.pump();
    expect(find.text(l10n.cookStartTimer(10)), findsOneWidget);

    // No duration in the text and none stored: no timer.
    await tester.tap(find.text(l10n.cookNextStep));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.timer_rounded), findsNothing);
  });

  testWidgets('"10 دقيقةً" (with tashkeel) shows the timer', (tester) async {
    await pumpCook(
      tester,
      recipe(
        steps: [step(id: 's1', position: 1, body: 'اطبخ 10 دقيقةً')],
      ),
    );
    expect(find.text(l10n.cookStartTimer(10)), findsOneWidget);
  });

  testWidgets('cook mode fits a phone in Arabic at 2x text', (tester) async {
    await pumpCook(
      tester,
      recipe(
        steps: [
          step(
            id: 's1',
            position: 1,
            body: List.filled(30, 'Stir the sauce slowly').join(' '),
          ),
          step(id: 's2', position: 2, body: 'اطبخ لمدة ١٠ دقائق'),
        ],
      ),
      locale: const Locale('ar'),
      width: 360,
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Stop and the step buttons meet the 44 px tap target', (
    tester,
  ) async {
    await pumpCook(tester, recipe());
    expect(
      tester.getSize(find.widgetWithText(HButton, l10n.cookStop)).height,
      greaterThanOrEqualTo(44),
    );
    await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  });

  testWidgets('cook mode holds the wakelock and releases only its own', (
    tester,
  ) async {
    await pumpCook(tester, recipe());
    expect(wakelockCalls, [true]);
    await tester.tap(find.text(l10n.cookStop));
    await tester.pumpAndSettle();
    expect(wakelockCalls, [true, false]);

    // The detail's tick-off session already holds it: leaving cook mode
    // keeps the screen awake.
    wakelockCalls.clear();
    RecipeWakelock.acquire();
    await tester.tap(find.text('cook'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.cookStop));
    await tester.pumpAndSettle();
    expect(wakelockCalls, [true]);
    RecipeWakelock.release();
    expect(wakelockCalls, [true, false]);
  });

  group('cookStepMinutes', () {
    test('parses EN, DE and AR durations', () {
      expect(cookStepMinutes('Cook for 10 minutes'), 10);
      expect(cookStepMinutes('Simmer 5 min'), 5);
      expect(cookStepMinutes('20 Minuten backen'), 20);
      expect(cookStepMinutes('اطبخ لمدة ١٠ دقائق'), 10);
      expect(cookStepMinutes('اترك 3 دقيقة'), 3);
      expect(cookStepMinutes('اطبخ 10 دقيقةً'), 10);
      expect(cookStepMinutes('Serve hot'), isNull);
      expect(cookStepMinutes('Use 2 eggs'), isNull);
      expect(cookStepMinutes('Bake 10 Min.'), 10);
      expect(cookStepMinutes('Rest 15 MINUTES'), 15);
      expect(cookStepMinutes('Add 10 mint leaves'), isNull);
      expect(cookStepMinutes('Fry 5 minced cloves'), isNull);
    });
  });

  test('route /recipes/:id/cook resolves', () {
    final router = GoRouter(
      initialLocation: '/dashboard',
      routes: [
        buildShell(() => false, routeManifest),
        ...standaloneTopLevelRoutes,
        scanRoute,
        foodBarcodeRoute,
        appearanceRoute,
        adminShellRoute,
        sharedViewRoute,
      ],
    );
    addTearDown(router.dispose);

    const id = '0b8f6c1e-8a51-4d55-9a8e-6f7d2a4b9c10';
    final match = router.configuration.findMatch(
      Uri.parse('/recipes/$id/cook'),
    );
    expect(match.fullPath, '/recipes/:id/cook');
    expect(match.pathParameters['id'], id);
    expect(Routes.recipesCook_(id: id), '/recipes/$id/cook');
    expect(screenFactories['recipesCook'], isNotNull);
    // The detail route still resolves to itself.
    expect(
      router.configuration.findMatch(Uri.parse('/recipes/$id')).fullPath,
      '/recipes/:id',
    );
  });
}
