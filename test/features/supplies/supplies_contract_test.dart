import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/supplies/data/supplies_categories_controller.dart';
import 'package:hoomi_app/features/supplies/data/supplies_controller.dart';
import 'package:hoomi_app/features/supplies/data/supplies_detail_controller.dart';
import 'package:hoomi_app/features/supplies/data/supplies_repository.dart';
import 'package:hoomi_app/features/supplies/models/supplies_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockSuppliesRepository extends Mock implements SuppliesRepository {}

SupplyItemOut _item(String id, {num quantity = 3}) => SupplyItemOut(
  id: id,
  name: 'Item $id',
  description: '',
  quantity: quantity,
  unit: PantryUnit.piece,
  lowStockThreshold: 1,
  barcode: '',
  notes: '',
  icon: '',
);

/// Wire contract of the backend (modules/pantry/backend repo + handlers).
void main() {
  setUpAll(() {
    registerFallbackValue(const SupplyItemQuery());
    registerFallbackValue(const SupplyRestockRequest(quantity: 1));
  });

  group('wire contract', () {
    test('prices are integer cents on the wire, currency units in the app', () {
      final item = SupplyItemOut.fromJson({
        'id': 'a',
        'name': 'Soap',
        'description': '',
        'quantity': 2,
        'unit': 'pieces',
        'lowStockThreshold': 0,
        'price': 1250,
        'barcode': '',
        'notes': '',
        'icon': '',
        'batches': [
          {
            'id': 'b',
            'quantity': 2,
            'price': 0,
            'expiryDate': '2027-01-31',
            'batchNumber': '',
            'lotNumber': '',
            'manufacturer': '',
            'purchaseDate': '',
            'notes': '',
            'consumedAt': '2026-10-01T10:00:00Z',
          },
        ],
      });
      expect(item.price, 12.5);
      // 0 is the backend's "no price".
      expect(item.batches.single.price, isNull);
      expect(item.batches.single.expiryDate, DateTime(2027, 1, 31));
      expect(item.batches.single.consumedAt, isNotNull);

      final create = const SupplyItemBatchCreate(
        quantity: 2.0,
        price: 2.49,
        batchNumber: '',
        lotNumber: '',
        manufacturer: '',
        notes: '',
      ).toJson();
      expect(create['price'], 249);
      // Go `int` rejects 2.0.
      expect(create['quantity'], isA<int>());
      expect(create.containsKey('expiryDate'), isFalse);
    });

    test('batch expiry is sent as a date-only string', () {
      final json = SupplyItemBatchCreate(
        quantity: 1,
        expiryDate: DateTime(2027, 3, 4),
        batchNumber: '',
        lotNumber: '',
        manufacturer: '',
        notes: '',
      ).toJson();
      expect(json['expiryDate'], '2027-03-04');
    });

    test('restock and consume send only {quantity} (strict decode)', () {
      expect(const SupplyRestockRequest(quantity: 3.0).toJson(), {
        'quantity': 3,
      });
      expect(const SupplyConsumeRequest(quantity: 1).toJson(), {'quantity': 1});
    });

    test('update keeps the barcode (PUT replaces every field)', () {
      final json = const SupplyItemUpdate(
        name: 'Soap',
        description: '',
        unit: PantryUnit.piece,
        lowStockThreshold: 0,
        barcode: '4006381333931',
        notes: '',
        icon: '',
      ).toJson();
      expect(json['barcode'], '4006381333931');
    });

    test('create sends the opening stock as firstBatch, omitted when null', () {
      const base = SupplyItemCreate(
        name: 'Soap',
        description: '',
        unit: PantryUnit.piece,
        lowStockThreshold: 0,
        notes: '',
        icon: '',
      );
      expect(base.toJson().containsKey('firstBatch'), isFalse);
      final withStock = base
          .copyWith(
            firstBatch: const SupplyItemBatchCreate(
              quantity: 4,
              batchNumber: '',
              lotNumber: '',
              manufacturer: '',
              notes: '',
            ),
          )
          .toJson();
      expect((withStock['firstBatch'] as Map)['quantity'], 4);
    });

    test('batch PUT sends every field; "" and 0 clear dates/price (SUP4)', () {
      final json = const SupplyItemBatchUpdate(
        quantity: 2,
        batchNumber: '',
        lotNumber: '',
        manufacturer: '',
        notes: '',
      ).toJson();
      expect(json['expiryDate'], '');
      expect(json['purchaseDate'], '');
      expect(json['price'], 0);
      expect(json['quantity'], 2);
    });

    test('search goes out as `search` only; lowStock only when on', () {
      final params = const SupplyItemQuery(
        search: '  soap ',
        lowStock: false,
      ).toQueryParameters();
      expect(params['search'], 'soap');
      // `name` is ANDed with `search` and hid description matches.
      expect(params.containsKey('name'), isFalse);
      expect(params.containsKey('lowStock'), isFalse);
      expect(params['limit'], 25);
      expect(params['offset'], 0);
    });
  });

  group('SuppliesController', () {
    late _MockSuppliesRepository repository;
    late SuppliesController controller;
    var writes = 0;

    setUp(() {
      writes = 0;
      repository = _MockSuppliesRepository();
      controller = SuppliesController(
        repository: repository,
        cancelToken: CancelToken(),
        onWrite: () => writes++,
      );
    });

    tearDown(() => controller.dispose());

    List<SupplyItemQuery> capturedQueries() => verify(
      () => repository.fetchSupplyItems(
        captureAny(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).captured.cast<SupplyItemQuery>();

    test(
      'null filters clear them ("All categories", "Clear filters")',
      () async {
        when(
          () => repository.fetchSupplyItems(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => const SupplyItemPaginatedResult(items: [], total: 0),
        );

        await controller.applyFilters(
          categoryId: 'c1',
          locationId: 'l1',
          lowStock: true,
        );
        await controller.applyFilters(
          categoryId: null,
          locationId: null,
          lowStock: false,
        );

        final last = capturedQueries().last;
        expect(last.categoryId, isNull);
        expect(last.locationId, isNull);
        expect(last.lowStock, isNull);
      },
    );

    test('sort is applied on the server with sort/order (SUP5)', () async {
      when(
        () => repository.fetchSupplyItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const SupplyItemPaginatedResult(items: [], total: 0),
      );

      await controller.applySort(SuppliesSortKey.expiry, false);

      final params = capturedQueries().last.toQueryParameters();
      expect(params['sort'], 'expiry');
      expect(params['order'], 'desc');
      expect(params['offset'], 0);
      expect(controller.state.sortKey, SuppliesSortKey.expiry);
    });

    test('search reloads from the server with the term', () async {
      when(
        () => repository.fetchSupplyItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const SupplyItemPaginatedResult(items: [], total: 0),
      );

      await controller.search('tape');
      expect(capturedQueries().last.search, 'tape');
      await controller.search('tape'); // unchanged → no request
      verifyNever(
        () => repository.fetchSupplyItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    test('load more skips rows already shown after a delete', () async {
      final firstPage = [for (var i = 0; i < 25; i++) _item('$i')];
      when(
        () => repository.fetchSupplyItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => SupplyItemPaginatedResult(items: firstPage, total: 30),
      );
      when(
        () => repository.deleteSupplyItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      await controller.load();
      await controller.deleteItem('0');
      expect(writes, 1);

      // The server window shifted: page 1 now starts at item 1.
      when(
        () => repository.fetchSupplyItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => SupplyItemPaginatedResult(
          items: [...firstPage.skip(1), _item('25')],
          total: 29,
        ),
      );
      await controller.loadMore();

      final ids = controller.state.items.map((i) => i.id).toList();
      expect(ids.toSet().length, ids.length);
      expect(ids.last, '25');
    });

    test('restock reports the write and swaps in the server item', () async {
      when(
        () => repository.fetchSupplyItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => SupplyItemPaginatedResult(
          items: [_item('a', quantity: 1)],
          total: 1,
        ),
      );
      when(
        () => repository.restockSupplyItem(
          'a',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _item('a', quantity: 6));
      await controller.load();

      expect(await controller.restockItem('a', 5), isTrue);
      expect(controller.state.items.single.quantity, 6);
      expect(writes, 1);
    });
  });

  group('SuppliesDetailController', () {
    test('a successful write is reported even when the reload fails', () async {
      final repository = _MockSuppliesRepository();
      var writes = 0;
      final controller = SuppliesDetailController(
        itemId: 'a',
        repository: repository,
        cancelToken: CancelToken(),
        onWrite: () => writes++,
      );
      addTearDown(controller.dispose);
      when(
        () => repository.restockSupplyItem(
          'a',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _item('a'));
      when(
        () => repository.fetchSupplyItem(
          'a',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('reload failed'));

      await controller.restockItem(const SupplyRestockRequest(quantity: 2));

      expect(controller.state.restockStatus, SuppliesMutationStatus.success);
      expect(writes, 1);
    });
  });

  group('SuppliesCategoriesController.isNameTaken', () {
    test('case-insensitive, ignores the category being edited', () async {
      final repository = _MockSuppliesRepository();
      when(
        () =>
            repository.fetchCategories(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const [
          SupplyCategoryOut(
            id: 'c1',
            name: 'Cleaning',
            description: '',
            itemCount: 0,
          ),
        ],
      );
      final controller = SuppliesCategoriesController(
        repository: repository,
        cancelToken: CancelToken(),
      );
      addTearDown(controller.dispose);
      await controller.load();

      expect(controller.isNameTaken(' cleaning '), isTrue);
      expect(controller.isNameTaken('Cleaning', exceptId: 'c1'), isFalse);
      expect(controller.isNameTaken('Garden'), isFalse);
    });
  });
}
