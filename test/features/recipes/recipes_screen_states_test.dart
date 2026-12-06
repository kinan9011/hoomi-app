import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/widgets/empty_state_view.dart';
import 'package:hoomi_app/core/widgets/error_view.dart';
import 'package:hoomi_app/core/widgets/inline_error_banner.dart';
import 'package:hoomi_app/features/recipes/data/recipe_list_controller.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/recipes/ui/recipes_screen.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/recipe_card.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/screen_matrix.dart';

class _MockRecipesRepository extends Mock implements RecipesRepository {}

RecipeOutSummary _recipe(String id, String name, {num coverage = 0}) =>
    RecipeOutSummary(
      id: id,
      name: name,
      readiness: RecipeReadiness(
        status: coverage >= 100
            ? RecipeReadinessStatus.ready
            : RecipeReadinessStatus.partial,
        coveragePercent: coverage,
        missingCount: 1,
        requiredCount: 2,
        availableCount: 1,
        unlinkedCount: 0,
      ),
    );

void main() {
  late _MockRecipesRepository repo;

  setUpAll(() {
    registerFallbackValue(const RecipeQuery());
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({'recipe-view-mode': 'list'});
    repo = _MockRecipesRepository();
  });

  RecipeListController controllerWith(RecipeListState state) {
    final controller = RecipeListController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    controller.state = state;
    return controller;
  }

  Future<void> pump(
    WidgetTester tester,
    RecipeListController controller, {
    bool settle = true,
  }) async {
    await pumpScreenAt(
      tester,
      screenBuilder: () => const RecipesScreen(showAppBar: false),
      overrides: [
        recipeListControllerProvider.overrideWith((ref) => controller),
      ],
      settle: settle,
    );
  }

  List<String> visibleCardNames(WidgetTester tester) => tester
      .widgetList<RecipeCard>(find.byType(RecipeCard))
      .map((card) => card.recipe.name)
      .toList();

  testWidgets('first load shows a skeleton, not the empty state', (
    tester,
  ) async {
    final pending = Completer<List<RecipeOutSummary>>();
    when(
      () => repo.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) => pending.future);
    final controller = controllerWith(const RecipeListState.initial());
    unawaited(controller.load());

    await pump(tester, controller, settle: false);

    expect(find.byKey(const ValueKey('recipe-list-skeleton')), findsOneWidget);
    expect(find.byType(EmptyStateView), findsNothing);

    pending.complete(const []);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    expect(find.byKey(const ValueKey('recipe-list-skeleton')), findsNothing);
    expect(find.text('No recipes yet'), findsOneWidget);
    // First-time guidance: the empty state carries a clear CTA.
    expect(
      find.descendant(
        of: find.byType(EmptyStateView),
        matching: find.text('Add recipe'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('initial failure shows error view and retry refetches', (
    tester,
  ) async {
    when(
      () => repo.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => [_recipe('r1', 'Soup')]);
    final controller = controllerWith(
      const RecipeListState(
        query: RecipeQuery(),
        recipes: [],
        status: RecipeListStatus.failure,
        isRefreshing: false,
        error: 'boom',
      ),
    );

    await pump(tester, controller);
    expect(find.byType(ErrorView), findsOneWidget);
    // The shell AppBar is not part of this screen; the header stays visible.
    expect(find.text('Recipes'), findsWidgets);

    await tester.tap(find.text('Try Loading Again'));
    await tester.pumpAndSettle();

    verify(
      () => repo.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
    ).called(1);
    expect(find.byType(ErrorView), findsNothing);
    expect(visibleCardNames(tester), ['Soup']);
  });

  testWidgets(
    'failed reload with previous results shows the stale-results banner',
    (tester) async {
      // Regression: the controller keeps status=loaded on a failed reload,
      // so the banner must key off `error`, not `status == failure`.
      final controller = controllerWith(
        RecipeListState(
          query: const RecipeQuery(),
          recipes: [_recipe('r1', 'Soup')],
          status: RecipeListStatus.loaded,
          isRefreshing: false,
          error: DioException(requestOptions: RequestOptions()),
        ),
      );

      await pump(tester, controller);

      expect(
        find.byKey(const ValueKey('recipe-list-stale-error')),
        findsOneWidget,
      );
      expect(find.byType(HoomiInlineErrorBanner), findsOneWidget);
      expect(visibleCardNames(tester), ['Soup']);
    },
  );

  testWidgets('recipes are sorted by name regardless of server order', (
    tester,
  ) async {
    final controller = controllerWith(
      RecipeListState(
        query: const RecipeQuery(),
        recipes: [
          _recipe('r1', 'zucchini bake'),
          _recipe('r2', 'Apple pie'),
          _recipe('r3', 'banana bread'),
        ],
        status: RecipeListStatus.loaded,
        isRefreshing: false,
      ),
    );

    await pump(tester, controller);

    expect(visibleCardNames(tester), [
      'Apple pie',
      'banana bread',
      'zucchini bake',
    ]);
  });

  testWidgets('active filter chips render and removing a tag re-queries', (
    tester,
  ) async {
    final queries = <RecipeQuery>[];
    when(
      () => repo.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((invocation) async {
      queries.add(invocation.positionalArguments.first as RecipeQuery);
      return [_recipe('r1', 'Soup')];
    });
    final controller = controllerWith(
      RecipeListState(
        query: const RecipeQuery(tag: ['Dinner', 'Quick'], favorites: true),
        recipes: [_recipe('r1', 'Soup')],
        status: RecipeListStatus.loaded,
        isRefreshing: false,
      ),
    );

    await pump(tester, controller);

    expect(
      find.byKey(const ValueKey('recipe-active-filter-favorites')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('recipe-active-filter-tag-Dinner')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('recipe-filter-clear-all')),
      findsOneWidget,
    );

    await tester.tap(find.byTooltip('Remove filter: Dinner'));
    await tester.pumpAndSettle();

    expect(queries, hasLength(1));
    expect(queries.single.tag, ['Quick']);
    expect(queries.single.favorites, isTrue);
    expect(
      find.byKey(const ValueKey('recipe-active-filter-tag-Dinner')),
      findsNothing,
    );
  });

  testWidgets('search is debounced into a single query', (tester) async {
    final queries = <RecipeQuery>[];
    when(
      () => repo.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((invocation) async {
      queries.add(invocation.positionalArguments.first as RecipeQuery);
      return [_recipe('r2', 'Pasta')];
    });
    final controller = controllerWith(
      RecipeListState(
        query: const RecipeQuery(),
        recipes: [_recipe('r1', 'Soup')],
        status: RecipeListStatus.loaded,
        isRefreshing: false,
      ),
    );

    await pump(tester, controller);

    await tester.enterText(find.byType(TextField), 'pa');
    await tester.pump(const Duration(milliseconds: 100));
    await tester.enterText(find.byType(TextField), 'pasta');
    await tester.pump(const Duration(milliseconds: 100));
    expect(queries, isEmpty);

    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    expect(queries, hasLength(1));
    expect(queries.single.q, 'pasta');
    expect(visibleCardNames(tester), ['Pasta']);
  });

  testWidgets('filtered empty state offers to clear filters', (tester) async {
    final queries = <RecipeQuery>[];
    when(
      () => repo.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((invocation) async {
      final query = invocation.positionalArguments.first as RecipeQuery;
      queries.add(query);
      return query.q == null ? [_recipe('r1', 'Soup')] : const [];
    });
    final controller = controllerWith(
      const RecipeListState(
        query: RecipeQuery(q: 'nothing'),
        recipes: [],
        status: RecipeListStatus.empty,
        isRefreshing: false,
      ),
    );

    await pump(tester, controller);
    expect(find.text('No matches'), findsOneWidget);

    await tester.tap(find.text('Clear search and filters'));
    await tester.pumpAndSettle();

    expect(queries.last.q, isNull);
    expect(visibleCardNames(tester), ['Soup']);
  });
}
