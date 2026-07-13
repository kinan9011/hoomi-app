import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/supplies/data/supplies_controller.dart';
import 'package:hoomi_app/features/supplies/data/supplies_detail_controller.dart';
import 'package:hoomi_app/features/supplies/data/supplies_repository.dart';
import 'package:hoomi_app/features/supplies/models/supplies_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockSuppliesRepository extends Mock implements SuppliesRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(const SupplyItemQuery());
  });

  group('SuppliesState', () {
    test('initial status is initial', () {
      const state = SuppliesState.initial();
      expect(state.status, SuppliesStatus.initial);
    });

    test('initial isRefreshing is false', () {
      const state = SuppliesState.initial();
      expect(state.isRefreshing, isFalse);
    });

    test('initial isLoadingMore is false', () {
      const state = SuppliesState.initial();
      expect(state.isLoadingMore, isFalse);
    });

    test('initial items is empty', () {
      const state = SuppliesState.initial();
      expect(state.items, isEmpty);
    });

    test('initial total is 0', () {
      const state = SuppliesState.initial();
      expect(state.total, 0);
    });

    test('createStatus starts idle', () {
      const state = SuppliesState.initial();
      expect(state.createStatus, SuppliesMutationStatus.idle);
    });
  });

  group('SuppliesController', () {
    late _MockSuppliesRepository repository;
    late CancelToken cancelToken;
    late SuppliesController controller;

    setUp(() {
      cancelToken = CancelToken();
      repository = _MockSuppliesRepository();
      controller = SuppliesController(repository: repository, cancelToken: cancelToken);
    });

    tearDown(() => controller.dispose());

    test('initial state is initial', () {
      expect(controller.state.status, SuppliesStatus.initial);
    });

    test('isRefreshing starts false', () {
      expect(controller.state.isRefreshing, isFalse);
    });

    test('load sets empty state when no items', () async {
      when(() => repository.fetchSupplyItems(any(),
              cancelToken: any(named: 'cancelToken'))).thenAnswer(
        (_) async => const SupplyItemPaginatedResult(
          items: [],
          total: 0,
          page: 1,
          pageSize: 25,
        ),
      );
      await controller.load();
      expect(controller.state.status, SuppliesStatus.empty);
    });

    test('load sets failure state on error', () async {
      when(() => repository.fetchSupplyItems(any(),
              cancelToken: any(named: 'cancelToken')))
          .thenThrow(Exception('network error'));
      await controller.load();
      expect(controller.state.status, SuppliesStatus.failure);
    });

    test('load clears error on success', () async {
      when(() => repository.fetchSupplyItems(any(),
              cancelToken: any(named: 'cancelToken'))).thenAnswer(
        (_) async => const SupplyItemPaginatedResult(
          items: [],
          total: 0,
          page: 1,
          pageSize: 25,
        ),
      );
      await controller.load();
      expect(controller.state.error, isNull);
    });
  });
}
