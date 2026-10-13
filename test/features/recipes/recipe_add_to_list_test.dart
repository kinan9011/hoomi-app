import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/recipes/data/recipe_add_to_list_controller.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements RecipesRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(
      AddToListRequest(
        shoppingListId: '',
        servings: 0,
        mode: 'all',
        ingredientSelections: const [],
      ),
    );
    registerFallbackValue(
      IngredientSelection(ingredientId: '', include: true, quantity: 0),
    );
  });

  test('submit sends mode + ingredient selections', () async {
    final repo = _MockRepo();
    final container = ProviderContainer(
      overrides: [recipesRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    when(
      () => repo.addToShoppingList(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((inv) async {
      final req = inv.positionalArguments[1] as AddToListRequest;
      expect(req.mode, 'missing-only');
      expect(req.servings, 2);
      expect(req.ingredientSelections.length, 2);
      expect(req.ingredientSelections.first.ingredientId, 'i1');
      expect(req.ingredientSelections.first.include, isTrue);
      expect(req.ingredientSelections.last.include, isFalse);
      return const AddToListResponse();
    });

    final controller = container.read(
      recipeAddToListControllerProvider('r1').notifier,
    );
    await controller.submit(
      shoppingListId: 'l1',
      servings: 2,
      mode: 'missing-only',
      selections: [
        IngredientSelection(ingredientId: 'i1', include: true, quantity: 3),
        IngredientSelection(ingredientId: 'i2', include: false, quantity: 1),
      ],
    );

    verify(
      () => repo.addToShoppingList(
        'r1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);

    final state = container.read(recipeAddToListControllerProvider('r1'));
    expect(state.status, RecipeAddToListStatus.success);
    expect(state.response, isNotNull);
  });

  test('submit on failure sets failure status', () async {
    final repo = _MockRepo();
    final container = ProviderContainer(
      overrides: [recipesRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    when(
      () => repo.addToShoppingList(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(Exception('boom'));

    final controller = container.read(
      recipeAddToListControllerProvider('r2').notifier,
    );
    await controller.submit(
      shoppingListId: 'l1',
      servings: 1,
      mode: 'all',
      selections: const [],
    );

    final state = container.read(recipeAddToListControllerProvider('r2'));
    expect(state.status, RecipeAddToListStatus.failure);
    expect(state.error, isNotNull);
  });

  test('invalid input fails fast without a request', () async {
    final repo = _MockRepo();
    final controller = RecipeAddToListController(repo, 'r1', CancelToken());
    addTearDown(controller.dispose);

    await controller.submit(
      shoppingListId: 'l1',
      servings: 2,
      mode: 'selected',
      selections: const [
        IngredientSelection(ingredientId: 'i1', include: false, quantity: 0),
      ],
    );
    expect(controller.state.status, RecipeAddToListStatus.failure);
    expect(controller.state.error, isA<ValidationException>());

    await controller.submit(
      shoppingListId: '',
      servings: 2,
      mode: 'all',
      selections: const [],
    );
    expect(controller.state.error, isA<ValidationException>());
    verifyNever(
      () => repo.addToShoppingList(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    );
  });

  test('a response after the sheet closed does not throw', () async {
    final repo = _MockRepo();
    final completer = Completer<AddToListResponse>();
    when(
      () => repo.addToShoppingList(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) => completer.future);
    final controller = RecipeAddToListController(repo, 'r1', CancelToken());
    final pending = controller.submit(
      shoppingListId: 'l1',
      servings: 2,
      mode: 'all',
      selections: const [],
    );
    controller.dispose();
    completer.complete(const AddToListResponse());
    await expectLater(pending, completes);
  });
}
