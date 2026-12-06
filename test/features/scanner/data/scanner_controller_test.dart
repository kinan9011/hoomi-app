import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/scanner/data/scanner_controller.dart';
import 'package:hoomi_app/features/scanner/models/scan_result.dart';
import 'package:hoomi_app/features/items/models/item_collection_match.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

void main() {
  const uuid = '12345678-1234-1234-1234-123456789abc';
  late _MockItemsRepository repository;
  late ScannerController controller;

  setUpAll(() {
    registerFallbackValue(const ItemsQuery());
  });

  setUp(() {
    repository = _MockItemsRepository();
    controller = ScannerController(repository, CancelToken());
  });

  ItemDetail detail(String id) => ItemDetail(
    id: id,
    assetId: '000-001',
    name: 'Lamp',
    quantity: 1,
    createdAt: DateTime.utc(2026, 5, 1),
    updatedAt: DateTime.utc(2026, 5, 1),
    location: const ItemLocationSummary(id: 'l1', name: 'Garage'),
  );

  ItemSummary summary(String id, {String? barcode}) => ItemSummary(
    id: id,
    assetId: '000-002',
    name: 'Toaster',
    quantity: 1,
    createdAt: DateTime.utc(2026, 5, 1),
    updatedAt: DateTime.utc(2026, 5, 1),
    barcode: barcode,
    location: const ItemLocationSummary(id: 'l2', name: 'Kitchen'),
  );

  void stubFetchItem(Future<ItemDetail> Function() answer) {
    when(
      () => repository.fetchItem(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) => answer());
  }

  group('item labels', () {
    for (final raw in [
      'hoomi://item/$uuid',
      'hoomi://items/$uuid',
      uuid,
      'https://hoomi.example/item/$uuid',
    ]) {
      test('resolves $raw', () async {
        stubFetchItem(() async => detail(uuid));

        final result = await controller.processRawValue(raw);

        expect(result.type, ScanResultType.hoomiMatch);
        expect(result.itemId, uuid);
        // Carried for the "Found it" card (no second GET /items/{id}).
        expect(result.itemName, 'Lamp');
        expect(result.locationName, 'Garage');
        verify(
          () => repository.fetchItem(
            uuid,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      });
    }

    test(
      '404 (deleted / other collection) is unavailable, not "add item"',
      () async {
        stubFetchItem(
          () async => throw const NotFoundException(message: 'not found'),
        );

        final result = await controller.processRawValue('hoomi://item/$uuid');

        expect(result.type, ScanResultType.unavailable);
      },
    );

    test('an item in another of my collections offers a switch', () async {
      stubFetchItem(
        () async => throw const NotFoundException(message: 'not found'),
      );
      when(
        () =>
            repository.locateItem(uuid, cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const [
          ItemCollectionMatch(
            groupId: 'g2',
            groupName: 'Cabin',
            itemId: 'i9',
            itemName: 'Drill',
          ),
        ],
      );

      final result = await controller.processRawValue(uuid);

      expect(result.type, ScanResultType.otherCollection);
      expect(result.matches.single.groupName, 'Cabin');
    });

    test('nothing found anywhere stays unavailable', () async {
      stubFetchItem(
        () async => throw const NotFoundException(message: 'not found'),
      );
      when(
        () =>
            repository.locateItem(uuid, cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const []);

      final result = await controller.processRawValue(uuid);

      expect(result.type, ScanResultType.unavailable);
    });

    test('offline is a retryable lookup failure, not "not found"', () async {
      stubFetchItem(
        () async => throw const NetworkException(message: 'offline'),
      );

      final result = await controller.processRawValue(uuid);

      expect(result.type, ScanResultType.lookupFailed);
    });

    test('cancellation propagates', () async {
      stubFetchItem(
        () async => throw DioException(
          requestOptions: RequestOptions(),
          type: DioExceptionType.cancel,
        ),
      );

      expect(
        () => controller.processRawValue(uuid),
        throwsA(isA<DioException>()),
      );
    });
  });

  group('asset IDs', () {
    test('resolves via GET /assets/{id} with digits only', () async {
      when(
        () => repository.fetchItemsByAssetId(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => ItemsPage(
          page: 1,
          pageSize: 1,
          total: 1,
          items: [summary('item-7')],
        ),
      );

      final result = await controller.processRawValue('000-007');

      expect(result.type, ScanResultType.hoomiMatch);
      expect(result.itemId, 'item-7');
      expect(result.itemName, 'Toaster');
      expect(result.locationName, 'Kitchen');
      verify(
        () => repository.fetchItemsByAssetId(
          '000007',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('an asset id in another collection offers a switch', () async {
      when(
        () => repository.fetchItemsByAssetId(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const ItemsPage(page: 1, pageSize: 1, total: 0, items: []),
      );
      when(
        () => repository.locateAsset(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const [
          ItemCollectionMatch(
            groupId: 'g2',
            groupName: 'Cabin',
            itemId: 'i9',
            itemName: 'Drill',
          ),
        ],
      );

      final result = await controller.processRawValue('42');

      expect(result.type, ScanResultType.otherCollection);
    });

    test('empty page is unavailable', () async {
      when(
        () => repository.fetchItemsByAssetId(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const ItemsPage(page: 1, pageSize: 1, total: 0, items: []),
      );

      final result = await controller.processRawValue('42');

      expect(result.type, ScanResultType.unavailable);
    });
  });

  group('barcodes', () {
    test('exact barcode match (ignoring dashes/spaces/case)', () async {
      when(
        () => repository.fetchItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => ItemsPage(
          page: 1,
          pageSize: 25,
          total: 2,
          items: [
            summary('decoy', barcode: '99999999'),
            summary('item-2', barcode: '1234-5678'),
          ],
        ),
      );

      final result = await controller.processRawValue('12345678');

      expect(result.type, ScanResultType.barcodeMatch);
      expect(result.itemId, 'item-2');
      expect(result.rawValue, '12345678');
      expect(result.itemName, 'Toaster');
      expect(result.locationName, 'Kitchen');
    });

    test('no exact match is notFound (offer to add)', () async {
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
          items: [summary('other')],
        ),
      );

      final result = await controller.processRawValue('4006381333931');

      expect(result.type, ScanResultType.notFound);
      expect(result.rawValue, '4006381333931');
    });

    test('lookup error no longer escapes as an unhandled exception', () async {
      when(
        () => repository.fetchItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ServerException(message: 'boom'));

      final result = await controller.processRawValue('4006381333931');

      expect(result.type, ScanResultType.lookupFailed);
    });
  });

  test('location and spool labels resolve without a request', () async {
    final location = await controller.processRawValue('hoomi://location/$uuid');
    final spool = await controller.processRawValue('web+hoomi:S-$uuid');

    expect(location.type, ScanResultType.locationMatch);
    expect(location.targetId, uuid);
    expect(spool.type, ScanResultType.spoolMatch);
    expect(spool.targetId, uuid);
    verifyZeroInteractions(repository);
  });

  test('returns unknown for invalid short code', () async {
    final result = await controller.processRawValue('abc');

    expect(result.type, ScanResultType.unknown);
    verifyZeroInteractions(repository);
  });
}
