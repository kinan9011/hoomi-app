import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import 'recipes_repository.dart';
import '../models/recipe_models.dart';

enum RecipeAddToListStatus { idle, submitting, success, failure }

class RecipeAddToListState {
  const RecipeAddToListState({
    this.status = RecipeAddToListStatus.idle,
    this.error,
    this.response,
  });

  final RecipeAddToListStatus status;
  final Object? error;
  final AddToListResponse? response;

  RecipeAddToListState copyWith({
    RecipeAddToListStatus? status,
    Object? error,
    bool clearError = false,
    AddToListResponse? response,
    bool clearResponse = false,
  }) {
    return RecipeAddToListState(
      status: status ?? this.status,
      error: clearError ? null : (error ?? this.error),
      response: clearResponse ? null : (response ?? this.response),
    );
  }
}

final recipeAddToListControllerProvider = StateNotifierProvider.autoDispose
    .family<RecipeAddToListController, RecipeAddToListState, String>((
      ref,
      recipeId,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return RecipeAddToListController(
        ref.read(recipesRepositoryProvider),
        recipeId,
        cancelToken,
      );
    });

class RecipeAddToListController extends StateNotifier<RecipeAddToListState> {
  RecipeAddToListController(this._repository, this._recipeId, this._cancelToken)
    : super(const RecipeAddToListState());

  final RecipesRepository _repository;
  final String _recipeId;
  // ponytail: per-controller token; cancelled on dispose, defends against
  // double-submit when sheet rebuilds quickly.
  final CancelToken _cancelToken;

  Future<void> submit({
    required String shoppingListId,
    required int servings,
    required String mode,
    required List<IngredientSelection> selections,
  }) async {
    if (state.status == RecipeAddToListStatus.submitting) return;
    state = const RecipeAddToListState(
      status: RecipeAddToListStatus.submitting,
    );
    try {
      final response = await _repository.addToShoppingList(
        _recipeId,
        AddToListRequest(
          shoppingListId: shoppingListId,
          servings: servings,
          mode: mode,
          ingredientSelections: selections,
        ),
        cancelToken: _cancelToken,
      );
      state = RecipeAddToListState(
        status: RecipeAddToListStatus.success,
        response: response,
      );
    } catch (e) {
      printError(e, null, '[RecipeAddToListController] submit failed');
      state = RecipeAddToListState(
        status: RecipeAddToListStatus.failure,
        error: e,
      );
    }
  }
}
