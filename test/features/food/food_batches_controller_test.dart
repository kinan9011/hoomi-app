import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/food/data/food_batches_controller.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockFoodRepository extends Mock implements FoodRepository {}

void main() {
  late _MockFoodRepository repository;
  late FoodBatchesController controller;
  const itemId = 'item-1';
  const batchId = 'batch-1';

  setUpAll(() {
    registerFallbackValue(
      FoodItemBatchCreate(
        quantity: 1,
        batchNumber: '',
        lotNumber: '',
        manufacturer: '',
        notes: '',
      ),
    );
    registerFallbackValue(
      FoodItemBatchUpdate(
        quantity: 1,
        batchNumber: '',
        lotNumber: '',
        manufacturer: '',
        notes: '',
      ),
    );
  });

  setUp(() {
    repository = _MockFoodRepository();
    controller = FoodBatchesController(
      repository: repository,
      cancelToken: CancelToken(),
      itemId: itemId,
    );
  });

  tearDown(() => controller.dispose());

  group('FoodBatchesState', () {
    test('initial status is initial', () {
      final state = FoodBatchesState.initial(itemId);
      expect(state.status, FoodBatchesStatus.initial);
      expect(state.batches, isEmpty);
      expect(state.isRefreshing, isFalse);
      expect(state.error, isNull);
    });
  });

  group('FoodBatchesController', () {
    test('initial state is initial', () {
      expect(controller.state.status, FoodBatchesStatus.initial);
    });

    test('load sets loaded state when batches returned', () async {
      when(
        () => repository.fetchBatches(
          itemId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => [
          const FoodItemBatchOut(
            id: batchId,
            quantity: 5,
            batchNumber: 'B-001',
            lotNumber: 'L-1',
            manufacturer: 'Acme',
            notes: '',
          ),
        ],
      );
      await controller.load();
      expect(controller.state.status, FoodBatchesStatus.loaded);
      expect(controller.state.batches, hasLength(1));
      expect(controller.state.batches.first.id, batchId);
    });

    test('load sets empty state when no batches', () async {
      when(
        () => repository.fetchBatches(
          itemId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const []);
      await controller.load();
      expect(controller.state.status, FoodBatchesStatus.empty);
    });

    test('load sets failure state on error', () async {
      when(
        () => repository.fetchBatches(
          itemId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('boom'));
      await controller.load();
      expect(controller.state.status, FoodBatchesStatus.failure);
      expect(controller.state.error, isNotNull);
    });

    test('addBatch calls createBatch and reloads', () async {
      when(
        () => repository.createBatch(
          itemId,
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const FoodItemBatchOut(
          id: batchId,
          quantity: 3,
          batchNumber: 'B',
          lotNumber: '',
          manufacturer: '',
          notes: '',
        ),
      );
      when(
        () => repository.fetchBatches(
          itemId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const []);
      await controller.addBatch(
        const FoodItemBatchCreate(
          quantity: 3,
          batchNumber: 'B',
          lotNumber: '',
          manufacturer: '',
          notes: '',
        ),
      );
      verify(
        () => repository.createBatch(
          itemId,
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      expect(
        controller.state.mutationStatus,
        FoodBatchesMutationStatus.success,
      );
    });

    test('updateBatch calls updateBatch and reloads', () async {
      when(
        () => repository.updateBatch(
          itemId,
          batchId,
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const FoodItemBatchOut(
          id: batchId,
          quantity: 7,
          batchNumber: 'B-updated',
          lotNumber: '',
          manufacturer: '',
          notes: '',
        ),
      );
      when(
        () => repository.fetchBatches(
          itemId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const []);
      await controller.updateBatch(
        batchId,
        const FoodItemBatchUpdate(
          quantity: 7,
          batchNumber: 'B-updated',
          lotNumber: '',
          manufacturer: '',
          notes: '',
        ),
      );
      verify(
        () => repository.updateBatch(
          itemId,
          batchId,
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      expect(
        controller.state.mutationStatus,
        FoodBatchesMutationStatus.success,
      );
    });

    test('deleteBatch calls deleteBatch and reloads', () async {
      when(
        () => repository.deleteBatch(
          itemId,
          batchId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      when(
        () => repository.fetchBatches(
          itemId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const []);
      await controller.deleteBatch(batchId);
      verify(
        () => repository.deleteBatch(
          itemId,
          batchId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      expect(
        controller.state.mutationStatus,
        FoodBatchesMutationStatus.success,
      );
    });

    test('clearMutationFeedback resets mutationStatus', () async {
      controller.state = controller.state.copyWith(
        mutationStatus: FoodBatchesMutationStatus.failure,
        mutationError: Exception('x'),
      );
      controller.clearMutationFeedback();
      expect(controller.state.mutationStatus, FoodBatchesMutationStatus.idle);
      expect(controller.state.mutationError, isNull);
    });
  });
}
