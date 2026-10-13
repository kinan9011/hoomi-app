import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/recipe_add_to_list_sheet.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:hoomi_app/l10n/app_localizations_en.dart';
import 'package:mocktail/mocktail.dart';

import 'recipe_detail_fixtures.dart';

class _MockShoppingRepository extends Mock implements ShoppingRepository {}

class _FakeListsController extends ShoppingListsController {
  _FakeListsController(List<ShoppingListOut> lists)
    : super(repository: _MockShoppingRepository(), cancelToken: CancelToken()) {
    state = state.copyWith(items: lists, status: ShoppingListsStatus.loaded);
  }

  @override
  Future<void> load() async {}
}

const _list = ShoppingListOut(
  id: 'l1',
  name: 'Weekly',
  status: ShoppingListStatus.active,
);

void main() {
  late MockRecipesRepository repo;
  final l10n = AppLocalizationsEn();

  setUpAll(registerRecipeFallbacks);

  setUp(() {
    repo = MockRecipesRepository();
    when(
      () => repo.addToShoppingList(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const AddToListResponse());
  });

  Future<void> pumpSheet(
    WidgetTester tester,
    RecipeOut value, {
    int? initialServings,
    Locale locale = const Locale('en'),
  }) async {
    when(
      () => repo.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => value);
    tester.view.physicalSize = const Size(500, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          detailOverride(repo),
          recipesRepositoryProvider.overrideWithValue(repo),
          shoppingListsControllerProvider.overrideWith(
            (ref) => _FakeListsController(const [_list]),
          ),
        ],
        child: MaterialApp(
          theme: testTheme(),
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => showRecipeAddToListSheet(
                  context,
                  recipeId: value.id,
                  initialServings: initialServings,
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  AddToListRequest captured() =>
      verify(
            () => repo.addToShoppingList(
              any(),
              captureAny(),
              cancelToken: any(named: 'cancelToken'),
            ),
          ).captured.single
          as AddToListRequest;

  testWidgets('missing preset sends explicit selections with scaled amounts', (
    tester,
  ) async {
    await pumpSheet(tester, recipe(), initialServings: 4);

    // Flour is available, so only Milk is pre-selected.
    expect(find.text(l10n.recipeDetailAddToListSelectedCount(1)), findsOne);
    await tester.tap(find.text(l10n.recipeAddToListAction));
    await tester.pumpAndSettle();

    final request = captured();
    // `selected` is the only mode where the backend honours include flags.
    expect(request.mode, 'selected');
    expect(request.servings, 4);
    expect(request.shoppingListId, 'l1');
    final flour = request.ingredientSelections.firstWhere(
      (s) => s.ingredientId == 'i1',
    );
    final milk = request.ingredientSelections.firstWhere(
      (s) => s.ingredientId == 'i2',
    );
    expect(flour.include, isFalse);
    expect(flour.quantity, 0);
    expect(milk.include, isTrue);
    expect(milk.quantity, 1.0); // 0.5 L for 2 servings, scaled to 4.
    expect(find.text(l10n.recipeAddToListSummary(0, 0)), findsOneWidget);
  });

  testWidgets('servings default to the recipe and rescale untouched fields', (
    tester,
  ) async {
    await pumpSheet(tester, recipe());
    await tester.tap(find.text(l10n.recipeAddToListAll));
    await tester.pump();
    expect(find.text(l10n.recipeDetailAddToListSelectedCount(2)), findsOne);

    await tester.tap(find.byTooltip(l10n.recipeDetailServingsIncrease));
    await tester.pump();
    await tester.tap(find.text(l10n.recipeAddToListAction));
    await tester.pumpAndSettle();

    final request = captured();
    expect(request.servings, 3);
    final flour = request.ingredientSelections.firstWhere(
      (s) => s.ingredientId == 'i1',
    );
    expect(flour.include, isTrue);
    expect(flour.quantity, 3); // 2 kg for 2 servings → 3 kg for 3.
  });

  testWidgets('ingredients with units shopping lists reject are excluded', (
    tester,
  ) async {
    await pumpSheet(
      tester,
      recipe(
        ingredients: [
          ingredient(id: 'a', name: 'Eggs', quantity: 3, unit: 'pieces'),
          ingredient(id: 'b', name: 'Love', quantity: 1, unit: 'handfuls!'),
        ],
      ),
    );
    await tester.tap(find.text(l10n.recipeAddToListAll));
    await tester.pump();

    expect(find.text(l10n.recipeDetailAddToListUnsupportedUnit), findsOne);
    expect(find.text(l10n.recipeDetailAddToListSelectedCount(1)), findsOne);
    await tester.tap(find.text(l10n.recipeAddToListAction));
    await tester.pumpAndSettle();

    final love = captured().ingredientSelections.firstWhere(
      (s) => s.ingredientId == 'b',
    );
    expect(love.include, isFalse);
  });

  testWidgets('submit is disabled when nothing is selected', (tester) async {
    await pumpSheet(
      tester,
      recipe(
        ingredients: [ingredient(id: 'a', name: 'Flour', status: 'available')],
      ),
    );
    // Everything is in stock, so the sheet starts on "All".
    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    expect(find.text(l10n.recipeDetailAddToListSelectedCount(0)), findsOne);
    final button = tester.widget<ButtonStyleButton>(
      find.ancestor(
        of: find.text(l10n.recipeAddToListAction),
        matching: find.bySubtype<ButtonStyleButton>(),
      ),
    );
    expect(button.onPressed, isNull);
  });

  test('parseRecipeQuantity honours the locale decimal separator', () {
    expect(parseRecipeQuantity('1,5', 'de'), 1.5);
    expect(parseRecipeQuantity('1.5', 'de'), 1.5);
    expect(parseRecipeQuantity('1.5', 'en'), 1.5);
    expect(parseRecipeQuantity('1000', 'de'), 1000);
    expect(parseRecipeQuantity('', 'en'), isNull);
    expect(formatRecipeFieldQuantity(1000, 'en'), '1000');
    expect(formatRecipeFieldQuantity(1.5, 'de'), '1,5');
  });
}
