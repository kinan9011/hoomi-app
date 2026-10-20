import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/recipes/ui/meal_plan_calendar_screen.dart';
import 'package:hoomi_app/features/recipes/ui/recipe_create_screen.dart';
import 'package:hoomi_app/features/recipes/ui/recipe_tags_screen.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/meal_plan_day_sheet.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/recipe_form_kit.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/screen_matrix.dart';
import 'meal_plan_fakes.dart';
import 'recipe_form_test_harness.dart';

/// Wave 08 slice 8.4b: keep-list expectations (one per user action that the
/// screen offered before the glass redesign) for the recipe create/edit form,
/// the recipe tags screen and the meal plan calendar, plus one render smoke
/// each. Deeper behaviour stays covered by the per-screen tests.

class _MockRecipesRepository extends Mock implements RecipesRepository {}

TagOut _tag(String id, String name, {int count = 0}) =>
    TagOut(id: id, name: name, recipeCount: count);

DateTime get _today {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day);
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('create / edit form keep-list', () {
    late _MockRecipesRepository repo;

    setUp(() {
      repo = _MockRecipesRepository();
      when(
        () => repo.fetchCategories(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const []);
      when(
        () => repo.fetchRecipe('r1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => testRecipe(id: 'r1'));
    });

    Future<void> pumpCreate(
      WidgetTester tester, {
      String? recipeId,
      double width = 390,
      MatrixLocale locale = kMatrixLocaleEn,
    }) async {
      setRecipeTestSize(tester, Size(width, 900));
      final router = GoRouter(
        initialLocation: '/root',
        routes: [
          GoRoute(
            path: '/root',
            builder: (context, state) =>
                RecipeCreateScreen(recipeId: recipeId, showAppBar: true),
          ),
          GoRoute(
            path: '/:rest(.*)',
            builder: (context, state) => const SizedBox.shrink(),
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [recipesRepositoryProvider.overrideWithValue(repo)],
          child: MaterialApp.router(
            theme: AppTheme.buildTheme(
              state: AppearanceState(),
              brightness: Brightness.light,
            ),
            locale: locale.locale,
            localizationsDelegates: const [
              ...AppLocalizations.localizationsDelegates,
              FlutterQuillLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(locale.textScale)),
              child: child!,
            ),
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('title, Cancel close button and the three create paths', (
      tester,
    ) async {
      await pumpCreate(tester);

      expect(find.text('New Recipe'), findsOneWidget);
      expect(find.byTooltip('Cancel'), findsOneWidget);
      expect(find.text('Manual'), findsOneWidget);
      expect(find.text('Import URL'), findsOneWidget);
      expect(find.text('Import JSON'), findsOneWidget);
      expect(find.text('Save Recipe'), findsOneWidget);
      // Manual form sections.
      expect(find.text('Recipe details'), findsOneWidget);
      expect(find.text('Servings and timing'), findsOneWidget);
      expect(find.text('Nutrition (per serving)'), findsOneWidget);
    });

    testWidgets('Import URL tab keeps the paste action and Preview', (
      tester,
    ) async {
      await pumpCreate(tester);
      await tester.tap(find.text('Import URL'));
      await tester.pumpAndSettle();

      expect(find.byTooltip('Paste'), findsOneWidget);
      expect(find.text('Preview'), findsOneWidget);
      expect(find.text('Recipe URL'), findsWidgets);
      // No preview yet, so no import action.
      expect(find.text('Import Recipe'), findsNothing);
    });

    testWidgets('Import JSON tab keeps the JSON field and Import', (
      tester,
    ) async {
      await pumpCreate(tester);
      await tester.tap(find.text('Import JSON'));
      await tester.pumpAndSettle();

      expect(find.text('Recipe JSON'), findsWidgets);
      expect(find.text('Import'), findsOneWidget);
    });

    testWidgets('edit mode keeps ingredient, step and photo management', (
      tester,
    ) async {
      await pumpCreate(tester, recipeId: 'r1');

      expect(find.text('Edit Recipe'), findsOneWidget);
      expect(find.text('Save changes'), findsOneWidget);
      // No create tabs while editing.
      expect(find.text('Import URL'), findsNothing);
      expect(
        find.text(
          'Changes to ingredients, steps and photos are saved right '
          'away.',
        ),
        findsOneWidget,
      );
      await tester.scrollUntilVisible(
        find.text('Ingredients'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Add'), findsWidgets);
      expect(find.text('Steps'), findsOneWidget);
      expect(find.text('Gallery'), findsOneWidget);
    });

    testWidgets('renders create and edit at 320 px in ar@2x', (tester) async {
      await pumpCreate(tester, width: 320, locale: kMatrixLocaleArScaled);
      expect(tester.takeException(), isNull);
      await pumpCreate(
        tester,
        recipeId: 'r1',
        width: 320,
        locale: kMatrixLocaleArScaled,
      );
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets('drag proxy of the edit-mode rows is opaque', (tester) async {
    late Widget proxy;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildTheme(
          state: AppearanceState(),
          brightness: Brightness.dark,
        ),
        home: Builder(
          builder: (context) {
            proxy = recipeDragProxy(context, const SizedBox(height: 10));
            return proxy;
          },
        ),
      ),
    );
    final material = tester.widget<Material>(find.byWidget(proxy));
    expect(material.color!.a, 1);
    expect(material.elevation, greaterThan(0));
  });

  group('recipe tags keep-list', () {
    late _MockRecipesRepository repo;

    setUpAll(() {
      registerFallbackValue(const TagCreate(name: 'x'));
      registerFallbackValue(const TagUpdate(name: 'x'));
    });

    setUp(() {
      repo = _MockRecipesRepository();
      when(
        () => repo.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => [_tag('1', 'Breakfast', count: 2), _tag('2', 'Dinner')],
      );
    });

    Future<GoRouter> pumpTags(
      WidgetTester tester, {
      double width = 390,
      MatrixLocale locale = kMatrixLocaleEn,
    }) => pumpScreenAt(
      tester,
      screenBuilder: () => const RecipeTagsScreen(showAppBar: true),
      overrides: [recipesRepositoryProvider.overrideWithValue(repo)],
      width: width,
      locale: locale,
    );

    testWidgets('title, count, Add tag and one row per tag', (tester) async {
      await pumpTags(tester);

      expect(find.text('Recipe Tags'), findsWidgets);
      expect(find.text('2 tags'), findsOneWidget);
      expect(find.text('Add tag'), findsWidgets);
      expect(find.text('Breakfast'), findsOneWidget);
      expect(find.text('Used by 2 recipes'), findsOneWidget);
      expect(find.text('Not used by any recipes'), findsOneWidget);
    });

    testWidgets('row menu offers Show recipes, Rename and Delete', (
      tester,
    ) async {
      await pumpTags(tester);

      await tester.tap(find.byTooltip('More actions for Breakfast'));
      await tester.pumpAndSettle();
      expect(find.text('Show recipes'), findsOneWidget);
      expect(find.text('Rename'), findsOneWidget);
      expect(find.text('Delete'), findsOneWidget);
      await tester.tap(find.text('Show recipes'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });

    testWidgets('an unused tag has no Show recipes entry', (tester) async {
      await pumpTags(tester);

      await tester.tap(find.byTooltip('More actions for Dinner'));
      await tester.pumpAndSettle();
      expect(find.text('Show recipes'), findsNothing);
      expect(find.text('Rename'), findsOneWidget);
    });

    testWidgets('tapping a row opens the rename editor with the name', (
      tester,
    ) async {
      await pumpTags(tester);

      await tester.tap(find.text('Breakfast'));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(TextFormField, 'Breakfast'), findsOneWidget);
      expect(find.text('Cancel'), findsWidgets);
    });

    testWidgets('Add tag opens the create editor; empty name is rejected', (
      tester,
    ) async {
      await pumpTags(tester);

      await tester.tap(find.text('Add tag').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Create'));
      await tester.pumpAndSettle();
      expect(find.text('Enter a tag name.'), findsOneWidget);
      verifyNever(
        () => repo.createTag(any(), cancelToken: any(named: 'cancelToken')),
      );
    });

    testWidgets(
      'submit shows a spinner and the barrier is inert while saving',
      (tester) async {
        final pending = Completer<TagOut>();
        when(
          () => repo.createTag(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) => pending.future);
        await pumpTags(tester);

        await tester.tap(find.text('Add tag').first);
        await tester.pumpAndSettle();
        await tester.enterText(find.byType(TextFormField), 'Lunch');
        await tester.tap(find.text('Create'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 100));

        expect(
          find.descendant(
            of: find.widgetWithText(HButton, 'Create'),
            matching: find.byType(CircularProgressIndicator),
          ),
          findsOneWidget,
        );
        // The barrier is inert while the request is in flight (PopScope).
        await tester.tapAt(const Offset(195, 30));
        await tester.pump(const Duration(seconds: 1));
        expect(find.byType(TextFormField), findsOneWidget);

        pending.complete(_tag('3', 'Lunch'));
        await tester.pumpAndSettle();
        expect(find.byType(TextFormField), findsNothing);
        expect(find.text('“Lunch” created.'), findsOneWidget);
      },
    );

    testWidgets('a failed save is always seen, then the sheet closes again', (
      tester,
    ) async {
      final pending = Completer<TagOut>();
      when(
        () => repo.createTag(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) => pending.future);
      await pumpTags(tester);

      await tester.tap(find.text('Add tag').first);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField), 'Lunch');
      await tester.tap(find.text('Create'));
      await tester.pump();
      await tester.tap(find.byTooltip('Close'));
      await tester.pump(const Duration(seconds: 1));
      expect(find.byType(TextFormField), findsOneWidget);

      pending.completeError(Exception('down'));
      await tester.pumpAndSettle();
      expect(find.text('Could not create the tag. Try again.'), findsOneWidget);
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();
      expect(find.byType(TextFormField), findsNothing);
    });

    testWidgets('error state keeps Retry and reloads', (tester) async {
      when(
        () => repo.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(Exception('down'));
      await pumpTags(tester);
      expect(find.text('Could not load recipe tags. Try again.'), findsWidgets);

      when(
        () => repo.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [_tag('1', 'Breakfast')]);
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(find.text('Breakfast'), findsOneWidget);
    });

    testWidgets('renders at 320 px in ar@2x and at 1024 px', (tester) async {
      await pumpTags(tester, width: 320, locale: kMatrixLocaleArScaled);
      expect(tester.takeException(), isNull);
      await pumpTags(tester, width: 1024);
      expect(tester.takeException(), isNull);
      expect(find.text('Breakfast'), findsOneWidget);
    });
  });

  group('meal plan keep-list', () {
    Future<GoRouter> pumpPlan(
      WidgetTester tester,
      FakeMealPlanRepository repo, {
      double width = 390,
      MatrixLocale locale = kMatrixLocaleEn,
    }) => pumpScreenAt(
      tester,
      screenBuilder: () => const MealPlanCalendarScreen(showAppBar: true),
      overrides: mealPlanOverrides(mealPlans: repo),
      width: width,
      height: 900,
      locale: locale,
    );

    testWidgets('title, view toggle, Today, month arrows and Plan a meal', (
      tester,
    ) async {
      await pumpPlan(tester, FakeMealPlanRepository());

      expect(find.text('Meal Plan'), findsWidgets);
      expect(find.byTooltip('Show week'), findsOneWidget);
      expect(find.byTooltip('Today'), findsOneWidget);
      expect(find.byTooltip('Previous month'), findsOneWidget);
      expect(find.byTooltip('Next month'), findsOneWidget);
      expect(find.text('Plan a meal'), findsWidgets);
    });

    testWidgets('week toggle swaps the arrows and back', (tester) async {
      await pumpPlan(tester, FakeMealPlanRepository());

      await tester.tap(find.byTooltip('Show week'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Next week'), findsOneWidget);
      expect(find.byTooltip('Show month'), findsOneWidget);
      await tester.tap(find.byTooltip('Show month'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Next month'), findsOneWidget);
    });

    testWidgets('Today re-focuses the current month', (tester) async {
      final repo = FakeMealPlanRepository();
      await pumpPlan(tester, repo);

      await tester.tap(find.byTooltip('Next month'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Today'));
      await tester.pumpAndSettle();
      final monthStart = DateTime(_today.year, _today.month, 1);
      expect(repo.queries.last.from, dateKey(monthStart));
    });

    testWidgets('legend lists the four meal types', (tester) async {
      await pumpPlan(tester, FakeMealPlanRepository());

      for (final slot in ['Breakfast', 'Lunch', 'Dinner', 'Snack']) {
        expect(find.text(slot), findsWidgets);
      }
    });

    testWidgets('agenda: day add button, entry tap opens the recipe, bulk '
        'shopping stays', (tester) async {
      final repo = FakeMealPlanRepository(
        entries: [mealPlanEntry(id: 'a', date: dateKey(_today))],
      );
      final router = await pumpPlan(tester, repo);

      expect(find.text('Planned meals'), findsOneWidget);
      expect(find.text('Add planned recipes to a list'), findsOneWidget);
      expect(find.text('1 recipe in this range'), findsOneWidget);
      expect(find.text('Date range'), findsOneWidget);

      // Per-day quick add opens the day sheet.
      await tester.tap(find.byTooltip('Plan a meal').first);
      await tester.pumpAndSettle();
      expect(find.byType(MealPlanDaySheet), findsOneWidget);
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();

      final entry = find.text('Pancakes').last;
      await tester.ensureVisible(entry);
      await tester.pumpAndSettle();
      await tester.tap(entry);
      await tester.pumpAndSettle();
      expect(
        router.routerDelegate.currentConfiguration.last.matchedLocation,
        '/recipes/r1',
      );
    });

    testWidgets('empty month keeps the empty panel and its action', (
      tester,
    ) async {
      await pumpPlan(tester, FakeMealPlanRepository());
      expect(find.text('No meals planned this month'), findsOneWidget);
    });

    testWidgets('load failure keeps Try again', (tester) async {
      final repo = FakeMealPlanRepository()..failFetch = true;
      await pumpPlan(tester, repo);
      expect(find.text("Couldn't load this month"), findsOneWidget);
      expect(find.text('Try again'), findsOneWidget);
    });

    testWidgets('renders at 320 px in ar@2x and at 1024 px with meals', (
      tester,
    ) async {
      final repo = FakeMealPlanRepository(
        entries: [mealPlanEntry(id: 'a', date: dateKey(_today))],
      );
      await pumpPlan(tester, repo, width: 320, locale: kMatrixLocaleArScaled);
      expect(tester.takeException(), isNull);
      await pumpPlan(tester, repo, width: 1024);
      expect(tester.takeException(), isNull);
    });
  });
}
