import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/supplies/data/supplies_batches_controller.dart';
import 'package:hoomi_app/features/supplies/data/supplies_repository.dart';
import 'package:hoomi_app/features/supplies/models/supplies_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockSuppliesRepository extends Mock implements SuppliesRepository {}

void main() {
  late _MockSuppliesRepository repository;
  late SuppliesBatchesController controller;
  const itemId = 'item-1';
  const batchId = 'batch-1';

  setUpAll(() {
    registerFallbackValue(
      SupplyItemBatchCreate(
        quantity: 1,
        batchNumber: '',
        lotNumber: '',
        manufacturer: '',
        notes: '',
      ),
    );
    registerFallbackValue(
      SupplyItemBatchUpdate(
        quantity: 1,
        batchNumber: '',
        lotNumber: '',
        manufacturer: '',
        notes: '',
      ),
    );
  });

  setUp(() {
    repository = _MockSuppliesRepository();
    controller = SuppliesBatchesController(
      repository: repository,
      cancelToken: CancelToken(),
      itemId: itemId,
    );
  });

  tearDown(() => controller.dispose());

  group('SuppliesBatchesState', () {
    test('initial status is initial', () {
      final state = SuppliesBatchesState.initial(itemId);
      expect(state.status, SuppliesBatchesStatus.initial);
      expect(state.batches, isEmpty);
      expect(state.isRefreshing, isFalse);
    });
  });

  group('SuppliesBatchesController', () {
    test('initial state is initial', () {
      expect(controller.state.status, SuppliesBatchesStatus.initial);
    });

    test('load sets loaded state when batches returned', () async {
      when(
        () => repository.fetchSupplyItemBatches(
          itemId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => [
          const SupplyItemBatchOut(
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
      expect(controller.state.status, SuppliesBatchesStatus.loaded);
      expect(controller.state.batches, hasLength(1));
      expect(controller.state.batches.first.id, batchId);
    });

    test('load sets empty state when no batches', () async {
      when(
        () => repository.fetchSupplyItemBatches(
          itemId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const []);
      await controller.load();
      expect(controller.state.status, SuppliesBatchesStatus.empty);
    });

    test('load sets failure state on error', () async {
      when(
        () => repository.fetchSupplyItemBatches(
          itemId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('boom'));
      await controller.load();
      expect(controller.state.status, SuppliesBatchesStatus.failure);
      expect(controller.state.error, isNotNull);
    });

    test('addBatch calls createSupplyItemBatch and reloads', () async {
      when(
        () => repository.createSupplyItemBatch(
          itemId,
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const SupplyItemBatchOut(
          id: batchId,
          quantity: 3,
          batchNumber: 'B',
          lotNumber: '',
          manufacturer: '',
          notes: '',
        ),
      );
      when(
        () => repository.fetchSupplyItemBatches(
          itemId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const []);
      await controller.addBatch(
        const SupplyItemBatchCreate(
          quantity: 3,
          batchNumber: 'B',
          lotNumber: '',
          manufacturer: '',
          notes: '',
        ),
      );
      verify(
        () => repository.createSupplyItemBatch(
          itemId,
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      expect(
        controller.state.mutationStatus,
        SuppliesBatchesMutationStatus.success,
      );
    });

    test('updateBatch calls updateSupplyItemBatch and reloads', () async {
      when(
        () => repository.updateSupplyItemBatch(
          itemId,
          batchId,
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const SupplyItemBatchOut(
          id: batchId,
          quantity: 7,
          batchNumber: 'B-updated',
          lotNumber: '',
          manufacturer: '',
          notes: '',
        ),
      );
      when(
        () => repository.fetchSupplyItemBatches(
          itemId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const []);
      await controller.updateBatch(
        batchId,
        const SupplyItemBatchUpdate(
          quantity: 7,
          batchNumber: 'B-updated',
          lotNumber: '',
          manufacturer: '',
          notes: '',
        ),
      );
      verify(
        () => repository.updateSupplyItemBatch(
          itemId,
          batchId,
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      expect(
        controller.state.mutationStatus,
        SuppliesBatchesMutationStatus.success,
      );
    });

    test('deleteBatch calls deleteSupplyItemBatch and reloads', () async {
      when(
        () => repository.deleteSupplyItemBatch(
          itemId,
          batchId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      when(
        () => repository.fetchSupplyItemBatches(
          itemId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const []);
      await controller.deleteBatch(batchId);
      verify(
        () => repository.deleteSupplyItemBatch(
          itemId,
          batchId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      expect(
        controller.state.mutationStatus,
        SuppliesBatchesMutationStatus.success,
      );
    });

    test('clearMutationFeedback resets mutationStatus', () {
      controller.state = controller.state.copyWith(
        mutationStatus: SuppliesBatchesMutationStatus.failure,
        mutationError: Exception('x'),
      );
      controller.clearMutationFeedback();
      expect(
        controller.state.mutationStatus,
        SuppliesBatchesMutationStatus.idle,
      );
      expect(controller.state.mutationError, isNull);
    });
  });
}
