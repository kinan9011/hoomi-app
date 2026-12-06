import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/features/recipes/data/recipe_list_controller.dart';
import 'package:hoomi_app/features/recipes/data/recipes_changed_provider.dart';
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

  group('RecipeListController — audit fixes', () {
    test('refresh finishing after dispose does not throw', () async {
      final repository = _MockRecipesRepository();
      final completer = Completer<List<RecipeOutSummary>>();
      when(
        () => repository.fetchRecipes(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) => completer.future);
      final controller = RecipeListController(
        repository: repository,
        cancelToken: CancelToken(),
      );
      final pending = controller.refresh();
      controller.dispose();
      completer.complete(const [RecipeOutSummary(id: 'r1', name: 'A')]);
      await expectLater(pending, completes);
    });

    test('a recipe mutation refreshes the list and keeps the query', () async {
      final repository = _MockRecipesRepository();
      final queries = <RecipeQuery>[];
      when(
        () => repository.fetchRecipes(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        queries.add(inv.positionalArguments.first as RecipeQuery);
        return const [RecipeOutSummary(id: 'r1', name: 'A')];
      });
      final container = ProviderContainer(
        overrides: [
          recipesRepositoryProvider.overrideWithValue(repository),
          wsEventStreamProvider.overrideWith((ref) => const Stream.empty()),
        ],
      );
      addTearDown(container.dispose);

      final controller = container.read(recipeListControllerProvider.notifier);
      await controller.applyQuery(const RecipeQuery(q: 'soup'));
      queries.clear();

      container.read(recipesChangedProvider.notifier).state++;
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      // The main list is paged; a refresh re-reads the first page.
      expect(queries, [
        const RecipeQuery(q: 'soup').withPage(1, RecipeQuery.defaultPageSize),
      ]);
      expect(queries.single.page, 1);
      expect(
        container.read(recipeListControllerProvider).query,
        const RecipeQuery(q: 'soup'),
      );
    });
  });

  test('a WS food/recipe event refreshes in place, keeping filters', () async {
    final repository = _MockRecipesRepository();
    final queries = <RecipeQuery>[];
    when(
      () => repository.fetchRecipes(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((inv) async {
      queries.add(inv.positionalArguments.first as RecipeQuery);
      return const [RecipeOutSummary(id: 'r1', name: 'A')];
    });
    final events = StreamController<WsEvent>.broadcast();
    addTearDown(events.close);
    final container = ProviderContainer(
      overrides: [
        recipesRepositoryProvider.overrideWithValue(repository),
        wsEventStreamProvider.overrideWith((ref) => events.stream),
      ],
    );
    addTearDown(container.dispose);
    final controller = container.read(recipeListControllerProvider.notifier);
    const query = RecipeQuery(q: 'soup', tag: ['Quick', 'Thai']);
    await controller.applyQuery(query);
    queries.clear();

    events.add(const WsEvent.foodMutated());
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);

    // Same controller instance (not rebuilt) and the same query.
    final firstPage = query.withPage(1, RecipeQuery.defaultPageSize);
    expect(container.read(recipeListControllerProvider.notifier), controller);
    expect(queries, [firstPage]);
    expect(container.read(recipeListControllerProvider).query, query);

    queries.clear();
    events.add(const WsEvent.recipeMutated());
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);
    expect(queries, [firstPage]);
  });
}
