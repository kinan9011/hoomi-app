import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/food/data/food_detail_controller.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockFoodRepository extends Mock implements FoodRepository {}

const _item = FoodItemOut(
  id: 'item-1',
  name: 'Milk',
  description: '',
  quantity: 4,
  unit: PantryUnit.liter,
  lowStockThreshold: 1,
  barcode: '',
  notes: '',
  icon: '',
  imageURL: '',
);

void main() {
  late _MockFoodRepository repository;
  late FoodDetailController controller;

  setUpAll(() {
    registerFallbackValue(const ConsumeRequest(quantity: 1));
    registerFallbackValue(
      const FoodItemBatchCreate(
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
    controller = FoodDetailController(
      itemId: _item.id,
      repository: repository,
      cancelToken: CancelToken(),
    );
    controller.state = controller.state.copyWith(
      status: FoodDetailStatus.loaded,
      detail: _item,
    );
  });

  tearDown(() => controller.dispose());

  test(
    'consumeItem returns true after mutation and authoritative reload',
    () async {
      when(
        () => repository.consumeFoodItem(
          _item.id,
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _item.copyWith(quantity: 3));
      when(
        () => repository.fetchFoodItem(
          _item.id,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _item.copyWith(quantity: 3));

      final result = await controller.consumeItem(
        const ConsumeRequest(quantity: 1),
      );

      expect(result, isTrue);
      expect(controller.state.consumeStatus, FoodMutationStatus.success);
      expect(controller.state.detail?.quantity, 3);
    },
  );

  test('consumeItem returns false when authoritative reload fails', () async {
    when(
      () => repository.consumeFoodItem(
        _item.id,
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => _item.copyWith(quantity: 3));
    when(
      () => repository.fetchFoodItem(
        _item.id,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(Exception('reload'));

    final result = await controller.consumeItem(
      const ConsumeRequest(quantity: 1),
    );

    expect(result, isFalse);
    expect(controller.state.consumeStatus, FoodMutationStatus.failure);
    expect(controller.state.detail?.quantity, 4);
  });

  test(
    'batch mutation reports failure when authoritative reload fails',
    () async {
      when(
        () => repository.createBatch(
          _item.id,
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const FoodItemBatchOut(
          id: 'batch-1',
          quantity: 1,
          batchNumber: '',
          lotNumber: '',
          manufacturer: '',
          notes: '',
        ),
      );
      when(
        () => repository.fetchFoodItem(
          _item.id,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('reload'));

      await controller.addBatch(
        const FoodItemBatchCreate(
          quantity: 1,
          batchNumber: '',
          lotNumber: '',
          manufacturer: '',
          notes: '',
        ),
      );

      expect(controller.state.batchStatus, FoodMutationStatus.failure);
      expect(controller.state.detail?.batches, isEmpty);
    },
  );

  test('consumeItem returns false and exposes failure', () async {
    when(
      () => repository.consumeFoodItem(
        _item.id,
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(Exception('network'));

    final result = await controller.consumeItem(
      const ConsumeRequest(quantity: 1),
    );

    expect(result, isFalse);
    expect(controller.state.consumeStatus, FoodMutationStatus.failure);
    expect(controller.state.consumeError, isNotNull);
  });
}
