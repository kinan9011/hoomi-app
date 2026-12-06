// Shared fakes for the meal-plan widget tests (not a test file itself).
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/recipes/data/meal_plan_repository.dart';
import 'package:hoomi_app/features/recipes/data/recipe_list_controller.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

/// In-memory meal-plan backend: filters by the inclusive `from..to` range
/// exactly like `GET /v1/meal-plans`.
class FakeMealPlanRepository implements MealPlanRepository {
  FakeMealPlanRepository({
    List<MealPlanOut> entries = const [],
    this.recipeNames = const {'r1': 'Pancakes', 'r2': 'Lentil soup'},
  }) : entries = [...entries];

  final List<MealPlanOut> entries;
  final Map<String, String> recipeNames;
  final List<MealPlanQuery> queries = [];
  final List<MealPlanCreate> created = [];
  final List<String> deleted = [];
  final List<(String, MealPlanUpdate)> updated = [];
  bool failFetch = false;
  bool failCreate = false;
  bool failUpdate = false;
  bool failDelete = false;
  int _seq = 0;

  @override
  Future<List<MealPlanOut>> fetchMealPlans(
    MealPlanQuery query, {
    CancelToken? cancelToken,
  }) async {
    queries.add(query);
    if (failFetch) throw Exception('fetch failed');
    return entries
        .where(
          (e) =>
              e.plannedDate.compareTo(query.from) >= 0 &&
              e.plannedDate.compareTo(query.to) <= 0,
        )
        .toList(growable: false);
  }

  @override
  Future<MealPlanOut> createMealPlan(
    MealPlanCreate request, {
    CancelToken? cancelToken,
  }) async {
    created.add(request);
    if (failCreate) throw Exception('create failed');
    final out = MealPlanOut(
      id: 'new-${_seq++}',
      recipeId: request.recipeId,
      recipeName: recipeNames[request.recipeId] ?? request.recipeId,
      plannedDate: request.plannedDate,
      mealSlot: request.mealSlot,
      notes: request.notes,
    );
    entries.add(out);
    return out;
  }

  @override
  Future<MealPlanOut> updateMealPlan(
    String id,
    MealPlanUpdate request, {
    CancelToken? cancelToken,
  }) async {
    updated.add((id, request));
    if (failUpdate) throw Exception('update failed');
    final index = entries.indexWhere((e) => e.id == id);
    final out = entries[index].copyWith(
      plannedDate: request.plannedDate,
      mealSlot: request.mealSlot,
      notes: request.notes,
      servings: request.servings,
    );
    entries[index] = out;
    return out;
  }

  @override
  Future<void> deleteMealPlan(String id, {CancelToken? cancelToken}) async {
    deleted.add(id);
    if (failDelete) throw Exception('delete failed');
    entries.removeWhere((e) => e.id == id);
  }
}

class MockRecipesRepository extends Mock implements RecipesRepository {}

class MockShoppingRepository extends Mock implements ShoppingRepository {}

class MockRecipeOut extends Mock implements RecipeOut {}

/// Recipe list already loaded with [recipes]; never hits the network.
class FakeRecipeListController extends RecipeListController {
  FakeRecipeListController(List<RecipeOutSummary> recipes)
    : super(repository: MockRecipesRepository(), cancelToken: CancelToken()) {
    state = state.copyWith(
      recipes: recipes,
      status: recipes.isEmpty
          ? RecipeListStatus.empty
          : RecipeListStatus.loaded,
    );
  }

  @override
  Future<void> load() async {}
}

/// Shopping lists already loaded with [lists]; never hits the network.
class FakeShoppingListsController extends ShoppingListsController {
  FakeShoppingListsController(List<ShoppingListOut> lists)
    : super(repository: MockShoppingRepository(), cancelToken: CancelToken()) {
    state = state.copyWith(items: lists, status: ShoppingListsStatus.loaded);
  }

  @override
  Future<void> load() async {}
}

String dateKey(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';

MealPlanOut mealPlanEntry({
  required String id,
  required String date,
  String recipeId = 'r1',
  String recipeName = 'Pancakes',
  MealSlot slot = MealSlot.breakfast,
  String? notes,
}) => MealPlanOut(
  id: id,
  recipeId: recipeId,
  recipeName: recipeName,
  plannedDate: date,
  mealSlot: slot,
  notes: notes,
);

ShoppingListOut shoppingList({
  required String id,
  required String name,
  ShoppingListStatus status = ShoppingListStatus.active,
  bool isTemplate = false,
}) =>
    ShoppingListOut(id: id, name: name, status: status, isTemplate: isTemplate);

const testRecipes = [
  RecipeOutSummary(id: 'r1', name: 'Pancakes'),
  RecipeOutSummary(id: 'r2', name: 'Lentil soup'),
];

List<Override> mealPlanOverrides({
  required FakeMealPlanRepository mealPlans,
  List<RecipeOutSummary> recipes = testRecipes,
  List<ShoppingListOut> lists = const [],
  RecipesRepository? recipesRepository,
}) => [
  mealPlanRepositoryProvider.overrideWithValue(mealPlans),
  recipeListControllerProvider.overrideWith(
    (ref) => FakeRecipeListController(recipes),
  ),
  recipePickerControllerProvider.overrideWith(
    (ref) => FakeRecipeListController(recipes),
  ),
  shoppingListsControllerProvider.overrideWith(
    (ref) => FakeShoppingListsController(lists),
  ),
  recipesRepositoryProvider.overrideWithValue(
    recipesRepository ?? MockRecipesRepository(),
  ),
];

Widget wrapMealPlan(
  Widget child, {
  required List<Override> overrides,
  Locale locale = const Locale('en'),
  Brightness brightness = Brightness.light,
}) {
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.buildTheme(
        state: AppearanceState(),
        brightness: brightness,
      ),
      home: child,
    ),
  );
}

void usePhoneSurface(WidgetTester tester) {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}
