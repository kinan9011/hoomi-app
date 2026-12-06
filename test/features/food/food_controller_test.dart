import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/food/data/food_controller.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockFoodRepository extends Mock implements FoodRepository {}

FoodItemOut _item(String id, {num quantity = 1}) => FoodItemOut(
  id: id,
  name: 'Item $id',
  description: '',
  quantity: quantity,
  unit: PantryUnit.piece,
  lowStockThreshold: 0,
  barcode: '',
  notes: '',
  icon: '',
  imageURL: '',
);

FoodItemPaginatedResult _page(List<String> ids, int total) =>
    FoodItemPaginatedResult(items: ids.map(_item).toList(), total: total);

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

    test(
      'first page asks for kFoodPageSize items (server default 12)',
      () async {
        when(
          () => repository.fetchFoodItems(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => _page(['a'], 1));
        await controller.load();
        final sent =
            verify(
                  () => repository.fetchFoodItems(
                    captureAny(),
                    cancelToken: any(named: 'cancelToken'),
                  ),
                ).captured.single
                as FoodItemQuery;
        expect(sent.limit, kFoodPageSize);
      },
    );

    test('markConsumed replaces the row and rethrows failures', () async {
      var mutations = 0;
      controller.dispose();
      controller = FoodController(
        repository: repository,
        cancelToken: cancelToken,
        onMutated: () => mutations++,
      );
      when(
        () => repository.fetchFoodItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _page(['a', 'b'], 2));
      await controller.load();

      when(
        () => repository.markConsumed(
          'a',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _item('a', quantity: 0));
      await controller.markConsumed('a');
      // The server keeps fully consumed items, so the row stays (updated).
      expect(controller.state.items.map((i) => i.id), containsAll(['a', 'b']));
      expect(controller.state.items.firstWhere((i) => i.id == 'a').quantity, 0);
      expect(mutations, 1);

      when(
        () => repository.markConsumed(
          'b',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ServerException(message: 'all consumed'));
      await expectLater(
        controller.markConsumed('b'),
        throwsA(isA<ServerException>()),
      );
      expect(mutations, 1);
    });

    test('deleteItem removes the row and rethrows failures', () async {
      when(
        () => repository.fetchFoodItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _page(['a', 'b'], 2));
      await controller.load();

      when(
        () => repository.deleteFoodItem(
          'a',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      await controller.deleteItem('a');
      expect(controller.state.items.map((i) => i.id), ['b']);
      expect(controller.state.total, 1);

      when(
        () => repository.deleteFoodItem(
          'b',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const NetworkException(message: 'offline'));
      await expectLater(
        controller.deleteItem('b'),
        throwsA(isA<NetworkException>()),
      );
      expect(controller.state.items.map((i) => i.id), ['b']);
    });

    test('refresh reloads every loaded page, not just the first', () async {
      final pages = <FoodItemQuery>[];
      when(
        () => repository.fetchFoodItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        final q = invocation.positionalArguments.first as FoodItemQuery;
        pages.add(q);
        final start = q.offset ?? 0;
        final count = q.limit ?? 12;
        final ids = [
          for (var i = start; i < start + count && i < 60; i++) '$i',
        ];
        return _page(ids, 60);
      });
      await controller.load();
      await controller.loadMore();
      expect(controller.state.items, hasLength(50));

      await controller.refresh();
      expect(pages.last.offset, 0);
      expect(pages.last.limit, 50);
      expect(controller.state.items, hasLength(50));
      expect(controller.state.query.limit, kFoodPageSize);
    });

    test('loadMore drops items already shown (offset shift)', () async {
      when(
        () => repository.fetchFoodItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        final q = invocation.positionalArguments.first as FoodItemQuery;
        return (q.offset ?? 0) == 0
            ? _page(['a', 'b'], 4)
            : _page(['b', 'c'], 4);
      });
      await controller.load();
      await controller.loadMore();
      expect(controller.state.items.map((i) => i.id), ['a', 'b', 'c']);
    });

    test('clearFilters keeps sort and page size', () async {
      when(
        () => repository.fetchFoodItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _page(['a'], 1));
      await controller.setSort(FoodItemQuery.sortByCreatedAt);
      await controller.applyFilters(lowStock: true);
      await controller.clearFilters();
      expect(controller.state.query.lowStock, isNull);
      expect(controller.state.query.sort, FoodItemQuery.sortByCreatedAt);
      expect(controller.state.query.limit, kFoodPageSize);
    });
  });
}
