import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/meal_plan_date_range_picker.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

import 'meal_plan_fakes.dart';

void main() {
  setUpAll(() {
    registerFallbackValue(
      const AddToListRequest(
        shoppingListId: '',
        servings: 1,
        mode: 'all',
        ingredientSelections: [],
      ),
    );
  });

  Future<void> pumpPicker(
    WidgetTester tester, {
    required FakeMealPlanRepository repo,
    required MockRecipesRepository recipes,
    required List<ShoppingListOut> lists,
    required DateTimeRange range,
  }) async {
    usePhoneSurface(tester);
    await tester.pumpWidget(
      wrapMealPlan(
        Scaffold(
          body: SingleChildScrollView(
            child: MealPlanDateRangePicker(initialRange: range),
          ),
        ),
        overrides: mealPlanOverrides(
          mealPlans: repo,
          lists: lists,
          recipesRepository: recipes,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets(
    'loads its own inclusive range and scales servings by occurrences',
    (tester) async {
      final repo = FakeMealPlanRepository(
        entries: [
          mealPlanEntry(id: 'a', date: '2026-03-02'),
          mealPlanEntry(id: 'b', date: '2026-03-08', slot: MealSlot.lunch),
          mealPlanEntry(id: 'c', date: '2026-03-09'), // outside the range
          mealPlanEntry(
            id: 'd',
            date: '2026-03-05',
            recipeId: 'r2',
            recipeName: 'Lentil soup',
          ),
        ],
      );
      final recipes = MockRecipesRepository();
      final pancakes = MockRecipeOut();
      final soup = MockRecipeOut();
      when(() => pancakes.servings).thenReturn(4);
      when(() => soup.servings).thenReturn(2);
      when(
        () => recipes.fetchRecipe('r1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => pancakes);
      when(
        () => recipes.fetchRecipe('r2', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => soup);
      final sent = <String, AddToListRequest>{};
      when(
        () => recipes.addToShoppingList(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        sent[inv.positionalArguments[0] as String] =
            inv.positionalArguments[1] as AddToListRequest;
        return const AddToListResponse();
      });

      await pumpPicker(
        tester,
        repo: repo,
        recipes: recipes,
        lists: [
          shoppingList(
            id: 'done',
            name: 'Old list',
            status: ShoppingListStatus.completed,
          ),
          shoppingList(id: 'tpl', name: 'Template', isTemplate: true),
          shoppingList(id: 'l1', name: 'Weekly shop'),
        ],
        range: DateTimeRange(
          start: DateTime(2026, 3, 2),
          end: DateTime(2026, 3, 8),
        ),
      );

      expect(repo.queries.single.from, '2026-03-02');
      expect(repo.queries.single.to, '2026-03-08');
      expect(find.text('2 recipes in this range'), findsOneWidget);
      // Only active, non-template lists are offered.
      expect(find.text('Weekly shop'), findsOneWidget);
      expect(find.text('Old list'), findsNothing);

      await tester.tap(find.text('Add 2 recipes to shopping list'));
      await tester.pumpAndSettle();

      expect(sent['r1']!.shoppingListId, 'l1');
      expect(sent['r1']!.servings, 8); // 4 servings × planned twice
      expect(sent['r2']!.servings, 2); // 2 servings × planned once
      expect(
        find.text('2 recipes added: 0 items added, 0 skipped.'),
        findsOneWidget,
      );
    },
  );

  testWidgets('all requests failing reports a failure', (tester) async {
    final repo = FakeMealPlanRepository(
      entries: [mealPlanEntry(id: 'a', date: '2026-03-02')],
    );
    final recipes = MockRecipesRepository();
    when(
      () => recipes.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('offline'));
    when(
      () => recipes.addToShoppingList(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(Exception('offline'));

    await pumpPicker(
      tester,
      repo: repo,
      recipes: recipes,
      lists: [shoppingList(id: 'l1', name: 'Weekly shop')],
      range: DateTimeRange(
        start: DateTime(2026, 3, 1),
        end: DateTime(2026, 3, 31),
      ),
    );

    await tester.tap(find.text('Add 1 recipe to shopping list'));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't add the recipes. Try again."), findsOneWidget);
  });

  testWidgets('no active list disables the action', (tester) async {
    final repo = FakeMealPlanRepository(
      entries: [mealPlanEntry(id: 'a', date: '2026-03-02')],
    );
    await pumpPicker(
      tester,
      repo: repo,
      recipes: MockRecipesRepository(),
      lists: const [],
      range: DateTimeRange(
        start: DateTime(2026, 3, 1),
        end: DateTime(2026, 3, 31),
      ),
    );

    expect(find.text('Create a shopping list first.'), findsOneWidget);
    final button = tester.widget<HButton>(
      find.ancestor(
        of: find.text('Add 1 recipe to shopping list'),
        matching: find.byType(HButton),
      ),
    );
    expect(button.onPressed, isNull);
  });
}
