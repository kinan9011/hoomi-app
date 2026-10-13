import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/supplies/data/supplies_detail_controller.dart';
import 'package:hoomi_app/features/supplies/data/supplies_repository.dart';
import 'package:hoomi_app/features/supplies/models/supplies_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockSuppliesRepository extends Mock implements SuppliesRepository {}

SupplyItemOut _stubItem({num quantity = 10}) => SupplyItemOut(
  id: 'item-1',
  name: 'Olive oil',
  description: '',
  quantity: quantity,
  unit: PantryUnit.liter,
  lowStockThreshold: 1,
  barcode: '',
  notes: '',
  icon: '',
);

void main() {
  late _MockSuppliesRepository repository;
  late SuppliesDetailController controller;
  const itemId = 'item-1';

  setUpAll(() {
    registerFallbackValue(SupplyConsumeRequest(quantity: 1));
  });

  setUp(() {
    repository = _MockSuppliesRepository();
    controller = SuppliesDetailController(
      itemId: itemId,
      repository: repository,
      cancelToken: CancelToken(),
    );
  });

  tearDown(() => controller.dispose());

  group('SuppliesDetailController.consumeItem', () {
    test('initial state has consumeStatus idle', () {
      expect(controller.state.consumeStatus, SuppliesMutationStatus.idle);
    });

    test('successful consume sets success and reloads detail', () async {
      final updated = _stubItem(quantity: 7);
      when(
        () => repository.consumeSupplyItem(
          itemId,
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => updated);
      when(
        () => repository.fetchSupplyItem(
          itemId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => updated);

      await controller.consumeItem(SupplyConsumeRequest(quantity: 3));

      expect(controller.state.consumeStatus, SuppliesMutationStatus.success);
      expect(controller.state.detail?.quantity, 7);
    });

    test(
      'a failed reload after a successful consume still reports success (a retry would consume twice)',
      () async {
        var fetchCount = 0;
        when(
          () => repository.consumeSupplyItem(
            itemId,
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => _stubItem(quantity: 9));
        when(
          () => repository.fetchSupplyItem(
            itemId,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {
          fetchCount++;
          if (fetchCount == 1) return _stubItem();
          throw Exception('reload failed');
        });
        await controller.load();

        await expectLater(
          controller.consumeItem(SupplyConsumeRequest(quantity: 1)),
          completion(isTrue),
        );

        expect(controller.state.consumeStatus, SuppliesMutationStatus.success);
      },
    );

    test('failed consume sets failure without crashing', () async {
      when(
        () => repository.consumeSupplyItem(
          itemId,
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('boom'));
      when(
        () => repository.fetchSupplyItem(
          itemId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('boom'));

      await controller.consumeItem(SupplyConsumeRequest(quantity: 1));

      expect(controller.state.consumeStatus, SuppliesMutationStatus.failure);
    });

    test('clearConsumeFeedback resets consumeStatus to idle', () async {
      controller.clearConsumeFeedback();
      expect(controller.state.consumeStatus, SuppliesMutationStatus.idle);
    });
  });
}
