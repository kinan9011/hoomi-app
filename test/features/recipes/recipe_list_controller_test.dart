import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/recipes/data/recipe_list_controller.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRecipesRepository extends Mock implements RecipesRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(const RecipeQuery());
  });

  group('RecipeListState', () {
    test('initial status is initial', () {
      const state = RecipeListState.initial();
      expect(state.status, RecipeListStatus.initial);
    });

    test('initial isRefreshing is false', () {
      const state = RecipeListState.initial();
      expect(state.isRefreshing, isFalse);
    });

    test('initial recipes is empty', () {
      const state = RecipeListState.initial();
      expect(state.recipes, isEmpty);
    });

    test('initial error is null', () {
      const state = RecipeListState.initial();
      expect(state.error, isNull);
    });
  });

  group('RecipeListController', () {
    late _MockRecipesRepository repository;
    late CancelToken cancelToken;
    late RecipeListController controller;

    setUp(() {
      cancelToken = CancelToken();
      repository = _MockRecipesRepository();
      controller = RecipeListController(
        repository: repository,
        cancelToken: cancelToken,
      );
    });

    tearDown(() => controller.dispose());

    test('initial state is initial', () {
      expect(controller.state.status, RecipeListStatus.initial);
    });

    test('isRefreshing starts false', () {
      expect(controller.state.isRefreshing, isFalse);
    });

    test('load sets empty state when no recipes', () async {
      when(
        () => repository.fetchRecipes(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const <RecipeOutSummary>[]);
      await controller.load();
      expect(controller.state.status, RecipeListStatus.empty);
    });

    test('load sets failure state on error', () async {
      when(
        () => repository.fetchRecipes(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('network error'));
      await controller.load();
      expect(controller.state.status, RecipeListStatus.failure);
    });

    test('load clears error on success', () async {
      when(
        () => repository.fetchRecipes(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const <RecipeOutSummary>[]);
      await controller.load();
      expect(controller.state.error, isNull);
    });
  });
}
