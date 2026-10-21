// Wave 08 slice 8.4a: recipes list + recipe detail redesign.
//
// The "keep-list" groups pin every user action the screens offered before
// the redesign (DESIGN_HANDOFF.md:1661-1780), so the rewrite can't drop one.

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/recipes/data/recipe_list_controller.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/recipes/ui/recipes_screen.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/recipe_card.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/recipe_ingredient_row.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/l10n/app_localizations_en.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/screen_matrix.dart';
import 'recipe_detail_fixtures.dart';
import '../../helpers/glass_scroll.dart';

class _MockShoppingRepository extends Mock implements ShoppingRepository {}

class _FakeListsController extends ShoppingListsController {
  _FakeListsController(List<ShoppingListOut> lists)
    : super(repository: _MockShoppingRepository(), cancelToken: CancelToken()) {
    state = state.copyWith(items: lists, status: ShoppingListsStatus.loaded);
  }

  @override
  Future<void> load() async {}
}

const _usable = {'food', 'supplies', 'shopping', 'recipes'};

RecipeOutSummary _summary(
  String id,
  String name, {
  RecipeReadinessStatus status = RecipeReadinessStatus.ready,
  int missing = 0,
}) => RecipeOutSummary(
  id: id,
  name: name,
  readiness: RecipeReadiness(
    status: status,
    coveragePercent: missing == 0 ? 100 : 50,
    missingCount: missing,
    requiredCount: 2,
    availableCount: 2 - missing,
    unlinkedCount: 0,
  ),
);

void main() {
  final l10n = AppLocalizationsEn();
  late MockRecipesRepository repo;

  setUpAll(() {
    registerRecipeFallbacks();
    registerFallbackValue(const RecipeQuery());
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    repo = MockRecipesRepository();
  });

  Future<RecipeListController> pumpList(
    WidgetTester tester, {
    required List<RecipeOutSummary> recipes,
    bool hasMore = false,
    Set<String> usable = _usable,
    List<Override> extra = const [],
  }) async {
    final controller = RecipeListController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    controller.state = RecipeListState(
      query: const RecipeQuery(),
      recipes: recipes,
      status: RecipeListStatus.loaded,
      isRefreshing: false,
      hasMore: hasMore,
    );
    await pumpScreenAt(
      tester,
      screenBuilder: () => const RecipesScreen(showAppBar: false),
      overrides: [
        recipeListControllerProvider.overrideWith((ref) => controller),
        usableModulesProvider.overrideWithValue(usable),
        ...extra,
      ],
    );
    return controller;
  }

  List<String> cardNames(WidgetTester tester) => tester
      .widgetList<RecipeCard>(find.byType(RecipeCard))
      .map((card) => card.recipe.name)
      .toList();

  group('keep-list: recipes list', () {
    testWidgets('every list action is still reachable', (tester) async {
      final semantics = tester.ensureSemantics();
      await pumpList(tester, recipes: [_summary('r1', 'Soup')], hasMore: true);

      // Search with clear.
      expect(find.text(l10n.recipeListSearchHint), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'so');
      await tester.pump();
      expect(find.byTooltip(l10n.recipeListClearSearch), findsOneWidget);
      await tester.tap(find.byTooltip(l10n.recipeListClearSearch));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();

      // Grid/list switch, filter sheet, tags, meal plan.
      expect(
        find.bySemanticsLabel(
          RegExp('^(${l10n.recipeListViewList}|${l10n.recipeListViewGrid})'),
        ),
        findsWidgets,
      );
      expect(
        find.bySemanticsLabel(RegExp('^${l10n.recipeListFilterTooltip}')),
        findsOneWidget,
      );
      expect(find.byTooltip(l10n.recipeListTagsTooltip), findsOneWidget);
      expect(find.byTooltip(l10n.recipeListMealPlanTooltip), findsOneWidget);

      // Add recipe, paging.
      expect(
        find.bySemanticsLabel(RegExp(l10n.recipeListEmptyCta)),
        findsWidgets,
      );
      expect(find.text(l10n.recipesListLoadMore), findsOneWidget);
      semantics.dispose();
    });

    testWidgets('tapping a card opens the recipe', (tester) async {
      await pumpList(tester, recipes: [_summary('r1', 'Soup')]);
      await tester.tap(find.byType(RecipeCard));
      await tester.pumpAndSettle();
      expect(find.byType(RecipesScreen), findsNothing);
    });

    testWidgets('list view toggle switches the card layout', (tester) async {
      await pumpList(tester, recipes: [_summary('r1', 'Soup')]);
      final before = tester.widget<RecipeCard>(find.byType(RecipeCard));
      await tester.tap(find.byTooltip(l10n.recipeListViewList).first);
      await tester.pumpAndSettle();
      final after = tester.widget<RecipeCard>(find.byType(RecipeCard));
      expect(after.isListLayout, isNot(before.isListLayout));
    });
  });

  group('recipes list', () {
    testWidgets('ready filter shows recipes with no missing ingredients', (
      tester,
    ) async {
      await pumpList(
        tester,
        recipes: [
          _summary('r1', 'Soup'),
          _summary(
            'r2',
            'Pie',
            status: RecipeReadinessStatus.partial,
            missing: 1,
          ),
        ],
      );
      expect(cardNames(tester), ['Pie', 'Soup']);

      await tester.tap(find.widgetWithText(HChip, l10n.recipeReadinessReady));
      await tester.pumpAndSettle();
      expect(cardNames(tester), ['Soup']);

      await tester.tap(find.widgetWithText(HChip, l10n.recipeListMissingFew));
      await tester.pumpAndSettle();
      expect(cardNames(tester), ['Pie']);

      await tester.tap(find.widgetWithText(HChip, l10n.recipeListFilterAll));
      await tester.pumpAndSettle();
      expect(cardNames(tester), ['Pie', 'Soup']);
    });

    testWidgets('pantry chips and pills are hidden without a pantry module', (
      tester,
    ) async {
      await pumpList(
        tester,
        recipes: [
          _summary('r1', 'Soup'),
          _summary(
            'r2',
            'Pie',
            status: RecipeReadinessStatus.partial,
            missing: 1,
          ),
        ],
        usable: const {'recipes', 'shopping'},
      );
      expect(find.byType(HChip), findsNothing);
      expect(find.text(l10n.recipeListMissingCount(1)), findsNothing);
      expect(find.text(l10n.recipeListAddToList), findsNothing);
    });

    testWidgets('Add to list adds missing ingredients', (tester) async {
      when(
        () => repo.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => recipe(id: 'r2', name: 'Pie'));
      when(
        () => repo.addToShoppingList(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const AddToListResponse());

      await pumpList(
        tester,
        recipes: [
          _summary('r1', 'Soup'),
          _summary(
            'r2',
            'Pie',
            status: RecipeReadinessStatus.partial,
            missing: 1,
          ),
        ],
        extra: [
          detailOverride(repo),
          recipesRepositoryProvider.overrideWithValue(repo),
          shoppingListsControllerProvider.overrideWith(
            (ref) => _FakeListsController(const [
              ShoppingListOut(
                id: 'l1',
                name: 'Weekly',
                status: ShoppingListStatus.active,
              ),
            ]),
          ),
        ],
      );

      // Only the recipe that misses something offers it.
      expect(find.text(l10n.recipeListMissingCount(1)), findsOneWidget);
      expect(find.text(l10n.recipeListAddToList), findsOneWidget);
      await tester.tap(find.text(l10n.recipeListAddToList));
      await tester.pumpAndSettle();

      await tester.tap(find.text(l10n.recipeAddToListAction).last);
      await tester.pumpAndSettle();

      final request =
          verify(
                () => repo.addToShoppingList(
                  'r2',
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as AddToListRequest;
      // Milk is missing, Flour is in the pantry.
      final included = {
        for (final s in request.ingredientSelections) s.ingredientId: s.include,
      };
      expect(included, {'i1': false, 'i2': true});
    });
  });

  group('keep-list: recipe detail', () {
    void stubRecipe(RecipeOut value) {
      when(
        () => repo.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => value);
    }

    testWidgets('every detail action is still reachable', (tester) async {
      final semantics = tester.ensureSemantics();
      stubRecipe(recipe());
      await pumpDetail(tester, repo: repo);

      expect(find.bySemanticsLabel(RegExp('^Back')), findsWidgets);
      expect(find.byTooltip(l10n.recipeDetailFavoriteAdd), findsOneWidget);
      expect(find.byTooltip(l10n.recipeDetailEdit), findsOneWidget);
      expect(find.byTooltip(l10n.recipeDetailAddToPlan), findsOneWidget);
      expect(find.text(l10n.recipeDetailCookStart), findsOneWidget);
      // Add to shopping list (the missing banner's action).
      expect(
        find.bySemanticsLabel(
          RegExp(
            '^(${l10n.recipeListAddToList}|${l10n.recipeAddToShoppingList})',
          ),
        ),
        findsWidgets,
      );
      expect(find.byTooltip(l10n.recipeDetailServingsIncrease), findsOneWidget);
      expect(find.byTooltip(l10n.recipeDetailServingsDecrease), findsOneWidget);
      expect(find.byTooltip(l10n.recipeDetailItemActions('Flour')), findsOne);
      expect(find.text(l10n.recipeDetailAdd), findsNWidgets(2));
      expect(
        find.byTooltip(
          l10n.recipeDetailItemActions(l10n.recipeDetailStepNumber(1)),
        ),
        findsOneWidget,
      );
      expect(find.byTooltip(l10n.recipeDetailDragStep(1)), findsOneWidget);
      expect(find.text(l10n.recipeDetailEditNotes), findsOneWidget);
      expect(find.text(l10n.recipeLinksAdd), findsOneWidget);

      // Overflow: share, duplicate, delete and in-page tick-off mode.
      await tester.tap(find.byTooltip(l10n.commonMore));
      await tester.pumpAndSettle();
      expect(find.text(l10n.recipeDetailShare), findsOneWidget);
      expect(find.text(l10n.recipesDuplicateAction), findsOneWidget);
      expect(find.text(l10n.recipeDetailDelete), findsOneWidget);
      expect(find.text(l10n.recipeDetailTickOff), findsOneWidget);
      semantics.dispose();
    });

    testWidgets('Start cooking opens cook mode', (tester) async {
      stubRecipe(recipe());
      final router = await pumpDetail(tester, repo: repo);
      await tester.tap(find.text(l10n.recipeDetailCookStart));
      await tester.pumpAndSettle();
      expect(
        router.routerDelegate.currentConfiguration.last.matchedLocation,
        '/recipes/r1/cook',
      );
    });

    testWidgets('missing banner names the missing ingredients', (tester) async {
      stubRecipe(recipe());
      await pumpDetail(tester, repo: repo);
      expect(find.text(l10n.recipeDetailMissingTitle(1)), findsOneWidget);
      expect(find.text('Milk'), findsWidgets);
      expect(find.text(l10n.recipeDetailNotAtHome), findsOneWidget);
      expect(find.text(l10n.recipeDetailInPantry), findsOneWidget);
    });
  });

  group('recipe detail', () {
    testWidgets('without a pantry module rows show no pantry status', (
      tester,
    ) async {
      when(
        () => repo.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => recipe());
      await pumpDetail(
        tester,
        repo: repo,
        usableModules: const {'recipes', 'shopping'},
      );
      expect(find.text(l10n.recipeDetailInPantry), findsNothing);
      expect(find.text(l10n.recipeDetailNotAtHome), findsNothing);
      expect(find.text('Wheat flour · 5 kg'), findsNothing);
      expect(find.text(l10n.recipeDetailMissingTitle(1)), findsNothing);
      // Shopping is on, so the add action stays.
      expect(find.text(l10n.recipeAddToShoppingList), findsOneWidget);
    });

    testWidgets('without the shopping module there is no add-to-list', (
      tester,
    ) async {
      when(
        () => repo.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => recipe());
      await pumpDetail(
        tester,
        repo: repo,
        usableModules: const {'recipes', 'food'},
      );
      expect(find.text(l10n.recipeDetailMissingTitle(1)), findsOneWidget);
      expect(find.text(l10n.recipeListAddToList), findsNothing);
      expect(find.text(l10n.recipeAddToShoppingList), findsNothing);
    });

    testWidgets('servings stepper scales numeric quantities', (tester) async {
      when(
        () => repo.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => recipe(
          ingredients: [
            ingredient(id: 'a', name: 'Flour', quantity: 2, unit: 'kg'),
            ingredient(id: 'b', name: 'Milk', quantity: 0.5, unit: 'liters'),
            ingredient(id: 'c', name: 'Basil', quantity: 0, unit: 'handful'),
          ],
        ),
      );
      await pumpDetail(tester, repo: repo);
      expect(find.text('2 kg'), findsOneWidget);
      expect(find.text('handful'), findsOneWidget);

      await tester.ensureCentered(
        find.byTooltip(l10n.recipeDetailServingsIncrease),
      );
      await tester.pump();
      await tester.tap(find.byTooltip(l10n.recipeDetailServingsIncrease));
      await tester.pump();

      expect(find.text('3 kg'), findsOneWidget);
      expect(find.text('0.75 L'), findsOneWidget);
      // Not a number: the factor is shown instead, never NaN.
      expect(find.text('handful ×1.5'), findsOneWidget);
      expect(find.textContaining('NaN'), findsNothing);
      expect(find.text(l10n.recipeDetailPeopleCount(3)), findsOneWidget);
    });
  });

  group('scaledRecipeAmount', () {
    test('scales numbers and suffixes the factor otherwise', () {
      expect(scaledRecipeAmount(l10n, 'en', 2, 'kg', 1.5), '3 kg');
      expect(scaledRecipeAmount(l10n, 'en', 0, 'handful', 1.5), 'handful ×1.5');
      expect(scaledRecipeAmount(l10n, 'en', 0, 'handful', 1), 'handful');
      expect(scaledRecipeAmount(l10n, 'de', 0, 'Prise', 4 / 3), 'Prise ×1,3');
      expect(scaledRecipeAmount(l10n, 'en', 0, '', 2), '');
    });
  });
}
