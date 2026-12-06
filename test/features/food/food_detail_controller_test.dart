import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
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
    'consumeItem applies the server response without a second GET',
    () async {
      var mutations = 0;
      controller.dispose();
      controller = FoodDetailController(
        itemId: _item.id,
        repository: repository,
        cancelToken: CancelToken(),
        onMutated: () => mutations++,
      );
      controller.state = controller.state.copyWith(
        status: FoodDetailStatus.loaded,
        detail: _item,
      );
      when(
        () => repository.consumeFoodItem(
          _item.id,
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _item.copyWith(quantity: 3));

      final result = await controller.consumeItem(
        const ConsumeRequest(quantity: 1),
      );

      expect(result, isTrue);
      expect(controller.state.consumeStatus, FoodMutationStatus.success);
      expect(controller.state.detail?.quantity, 3);
      expect(mutations, 1);
      verifyNever(
        () => repository.fetchFoodItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    },
  );

  test(
    'batch write that succeeded stays a success when the reload fails',
    () async {
      // Reporting failure here made users re-submit and duplicate batches.
      when(
        () => repository.createBatch(
          _item.id,
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => FoodItemBatchOut(
          id: 'batch-1',
          quantity: 2,
          expiryDate: DateTime(2026, 8, 1),
          price: 1.5,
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
          quantity: 2,
          batchNumber: '',
          lotNumber: '',
          manufacturer: '',
          notes: '',
        ),
      );

      expect(controller.state.batchStatus, FoodMutationStatus.success);
      final detail = controller.state.detail!;
      expect(detail.batches.map((b) => b.id), ['batch-1']);
      // Aggregates recomputed like the server: sum / earliest / newest price.
      expect(detail.quantity, 2);
      expect(detail.expiryDate, DateTime(2026, 8, 1));
      expect(detail.price, 1.5);
    },
  );

  test('batch write failure is reported', () async {
    when(
      () => repository.deleteBatch(
        _item.id,
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(const ServerException(message: 'boom'));

    await controller.deleteBatch('b1');

    expect(controller.state.batchStatus, FoodMutationStatus.failure);
    expect(controller.state.batchError, isA<ServerException>());
  });

  test('updateItem stores the server copy and reports the write', () async {
    var mutations = 0;
    controller.dispose();
    controller = FoodDetailController(
      itemId: _item.id,
      repository: repository,
      cancelToken: CancelToken(),
      onMutated: () => mutations++,
    );
    registerFallbackValue(
      const FoodItemUpdate(
        name: '',
        description: '',
        unit: PantryUnit.piece,
        lowStockThreshold: 0,
        barcode: '',
        notes: '',
        icon: '',
        imageURL: '',
      ),
    );
    when(
      () => repository.updateFoodItem(
        _item.id,
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => _item.copyWith(name: 'Oat milk'));

    final updated = await controller.updateItem(
      const FoodItemUpdate(
        name: 'Oat milk',
        description: '',
        unit: PantryUnit.liter,
        lowStockThreshold: 1,
        barcode: '',
        notes: '',
        icon: '',
        imageURL: '',
      ),
    );

    expect(updated.name, 'Oat milk');
    expect(controller.state.detail?.name, 'Oat milk');
    expect(mutations, 1);
  });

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

  test('consume shows the warnings the response carries (F14)', () async {
    const stale = FoodWarningOut(
      id: 'w',
      warningId: 'w1',
      title: 'Old recall',
      detailUrl: 'https://example.org',
    );
    const fresh = FoodWarningOut(
      id: 'w2',
      warningId: 'w2',
      title: 'New recall',
      detailUrl: 'https://example.org',
    );
    controller.state = controller.state.copyWith(
      detail: _item.copyWith(warnings: const [stale]),
    );
    when(
      () => repository.consumeFoodItem(
        _item.id,
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => _item.copyWith(quantity: 3, warnings: const [fresh]),
    );

    await controller.consumeItem(const ConsumeRequest(quantity: 1));

    expect(controller.state.detail?.warnings, [fresh]);
    expect(controller.state.detail?.quantity, 3);
  });
}
