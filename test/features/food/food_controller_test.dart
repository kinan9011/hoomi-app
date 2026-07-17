import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/food/data/food_controller.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockFoodRepository extends Mock implements FoodRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(const FoodItemQuery());
  });

  group('FoodState', () {
    test('initial status is initial', () {
      const state = FoodState.initial();
      expect(state.status, FoodStatus.initial);
    });

    test('initial isRefreshing is false', () {
      const state = FoodState.initial();
      expect(state.isRefreshing, isFalse);
    });

    test('initial isLoadingMore is false', () {
      const state = FoodState.initial();
      expect(state.isLoadingMore, isFalse);
    });

    test('initial items is empty', () {
      const state = FoodState.initial();
      expect(state.items, isEmpty);
    });

    test('initial total is 0', () {
      const state = FoodState.initial();
      expect(state.total, 0);
    });
  });

  group('FoodController', () {
    late _MockFoodRepository repository;
    late CancelToken cancelToken;
    late FoodController controller;

    setUp(() {
      cancelToken = CancelToken();
      repository = _MockFoodRepository();
      controller = FoodController(
        repository: repository,
        cancelToken: cancelToken,
      );
    });

    tearDown(() => controller.dispose());

    test('initial state is initial', () {
      expect(controller.state.status, FoodStatus.initial);
    });

    test('isRefreshing starts false', () {
      expect(controller.state.isRefreshing, isFalse);
    });

    test('load sets empty state when no items', () async {
      when(
        () => repository.fetchFoodItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const FoodItemPaginatedResult(items: [], total: 0),
      );
      await controller.load();
      expect(controller.state.status, FoodStatus.empty);
    });

    test('load sets failure state on error', () async {
      when(
        () => repository.fetchFoodItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('network error'));
      await controller.load();
      expect(controller.state.status, FoodStatus.failure);
    });

    test('load clears error on success', () async {
      when(
        () => repository.fetchFoodItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const FoodItemPaginatedResult(items: [], total: 0),
      );
      await controller.load();
      expect(controller.state.error, isNull);
    });
  });
}
