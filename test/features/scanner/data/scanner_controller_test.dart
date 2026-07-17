import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/scanner/data/scanner_controller.dart';
import 'package:hoomi_app/features/scanner/models/scan_result.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

void main() {
  late _MockItemsRepository repository;
  late ScannerController controller;

  setUpAll(() {
    registerFallbackValue(const ItemsQuery());
  });

  setUp(() {
    repository = _MockItemsRepository();
    controller = ScannerController(repository, CancelToken());
  });

  test('returns hoomi match when item URI resolves directly', () async {
    when(
      () => repository.fetchItem(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => ItemDetail(
        id: 'item-1',
        assetId: 'A-1',
        name: 'Lamp',
        quantity: 1,
        createdAt: DateTime.utc(2026, 5, 1),
        updatedAt: DateTime.utc(2026, 5, 1),
      ),
    );

    final result = await controller.processRawValue('hoomi://item/item-1');

    expect(result.type, ScanResultType.hoomiMatch);
    expect(result.itemId, 'item-1');
  });

  test(
    'returns barcode match when search result contains exact barcode',
    () async {
      when(
        () => repository.fetchItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => ItemsPage(
          page: 1,
          pageSize: 25,
          total: 1,
          items: [
            ItemSummary(
              id: 'item-2',
              assetId: 'A-2',
              name: 'Toaster',
              quantity: 1,
              createdAt: DateTime.utc(2026, 5, 1),
              updatedAt: DateTime.utc(2026, 5, 1),
              barcode: '12345678',
            ),
          ],
        ),
      );

      final result = await controller.processRawValue('12345678');

      expect(result.type, ScanResultType.barcodeMatch);
      expect(result.itemId, 'item-2');
      expect(result.rawValue, '12345678');
    },
  );

  test('returns unknown for invalid short code', () async {
    final result = await controller.processRawValue('abc');

    expect(result.type, ScanResultType.unknown);
  });
}
