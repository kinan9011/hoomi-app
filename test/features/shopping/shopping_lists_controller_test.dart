import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockShoppingRepository extends Mock implements ShoppingRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(const ShoppingListQuery());
  });

  group('ShoppingListsState', () {
    test('initial status is initial', () {
      const state = ShoppingListsState.initial();
      expect(state.status, ShoppingListsStatus.initial);
    });

    test('initial isRefreshing is false', () {
      const state = ShoppingListsState.initial();
      expect(state.isRefreshing, isFalse);
    });

    test('initial isLoadingMore is false', () {
      const state = ShoppingListsState.initial();
      expect(state.isLoadingMore, isFalse);
    });

    test('initial items is empty', () {
      const state = ShoppingListsState.initial();
      expect(state.items, isEmpty);
    });

    test('initial total is 0', () {
      const state = ShoppingListsState.initial();
      expect(state.total, 0);
    });

    test('createStatus starts idle', () {
      const state = ShoppingListsState.initial();
      expect(state.createStatus, ShoppingMutationStatus.idle);
    });
  });

  group('ShoppingListsController', () {
    late _MockShoppingRepository repository;
    late CancelToken cancelToken;
    late ShoppingListsController controller;

    setUp(() {
      cancelToken = CancelToken();
      repository = _MockShoppingRepository();
      controller = ShoppingListsController(repository: repository, cancelToken: cancelToken);
    });

    tearDown(() => controller.dispose());

    test('initial state is initial', () {
      expect(controller.state.status, ShoppingListsStatus.initial);
    });

    test('isRefreshing starts false', () {
      expect(controller.state.isRefreshing, isFalse);
    });

    test('load sets empty state when no items', () async {
      when(() => repository.fetchLists(any(),
              cancelToken: any(named: 'cancelToken'))).thenAnswer(
        (_) async => const ShoppingListPaginatedResult(
          total: 0,
          page: 1,
          pageSize: 25,
        ),
      );
      await controller.load();
      expect(controller.state.status, ShoppingListsStatus.empty);
    });

    test('load sets failure state on error', () async {
      when(() => repository.fetchLists(any(),
              cancelToken: any(named: 'cancelToken')))
          .thenThrow(Exception('network error'));
      await controller.load();
      expect(controller.state.status, ShoppingListsStatus.failure);
    });
  });
}
