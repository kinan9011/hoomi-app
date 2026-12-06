import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/features/food/data/food_audit_controller.dart';
import 'package:hoomi_app/features/food/data/food_controller.dart';
import 'package:hoomi_app/features/food/data/food_overview_data.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/data/food_stats_provider.dart';
import 'package:hoomi_app/features/food/data/food_sync.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:mocktail/mocktail.dart';

class _MockFoodRepository extends Mock implements FoodRepository {}

/// Wire contract of `modules/pantry/backend` food handlers: Go decodes
/// request bodies strictly (unknown fields → 400) into `int` quantities and
/// `int64` cent prices.
void main() {
  group('request bodies', () {
    test('batch create sends whole quantities as ints and price in cents', () {
      final body = jsonEncode(
        FoodItemBatchCreate(
          quantity: 2.0,
          expiryDate: DateTime(2026, 3, 9, 23, 30),
          price: 2.49,
          batchNumber: 'B1',
          lotNumber: '',
          manufacturer: '',
          notes: '',
        ).toJson(),
      );
      final json = jsonDecode(body) as Map<String, dynamic>;
      // `2.0` is rejected by Go's int decoder.
      expect(body, contains('"quantity":2,'));
      expect(json['price'], 249);
      // Calendar date, never shifted to UTC.
      expect(json['expiryDate'], '2026-03-09');
      expect(json.containsKey('purchaseDate'), isFalse);
      expect(
        json.keys.toSet(),
        everyElement(
          isIn(const {
            'quantity',
            'expiryDate',
            'price',
            'batchNumber',
            'lotNumber',
            'manufacturer',
            'purchaseDate',
            'notes',
          }),
        ),
      );
    });

    test('item create/update send only fields the server knows', () {
      const create = FoodItemCreate(
        name: 'Milk',
        description: '',
        unit: PantryUnit.liter,
        lowStockThreshold: 1,
        barcode: '',
        notes: '',
        icon: '',
        imageURL: '',
        firstBatch: FoodItemBatchCreate(
          quantity: 1,
          batchNumber: '',
          lotNumber: '',
          manufacturer: '',
          notes: '',
        ),
      );
      final json =
          jsonDecode(jsonEncode(create.toJson())) as Map<String, dynamic>;
      expect(json['unit'], 'liters');
      expect(json.keys.toSet(), {
        'name',
        'description',
        'categoryId',
        'locationId',
        'unit',
        'lowStockThreshold',
        'barcode',
        'notes',
        'icon',
        'imageURL',
        'firstBatch',
        'brand',
        'packageSize',
        'allergens',
        'nutriScore',
      });

      const update = FoodItemUpdate(
        name: 'Milk',
        description: '',
        unit: PantryUnit.liter,
        lowStockThreshold: 1,
        barcode: '',
        notes: '',
        icon: '',
        imageURL: '',
      );
      expect(update.toJson().containsKey('firstBatch'), isFalse);
      // FB3: omitted product facts keep the stored values.
      expect(
        update.toJson().keys,
        isNot(
          anyOf(
            contains('brand'),
            contains('packageSize'),
            contains('allergens'),
            contains('nutriScore'),
            contains('nutrimentsPer100g'),
          ),
        ),
      );
    });

    test('item update sends set or cleared product facts (FB3)', () {
      const update = FoodItemUpdate(
        name: 'Milk',
        description: '',
        unit: PantryUnit.liter,
        lowStockThreshold: 1,
        barcode: '',
        notes: '',
        icon: '',
        imageURL: '',
        brand: '',
        packageSize: '1 l',
        allergens: [],
        nutriScore: 'b',
        nutrimentsPer100g: FoodNutriments(fat: 3.5),
      );
      final json =
          jsonDecode(jsonEncode(update.toJson())) as Map<String, dynamic>;
      expect(json['brand'], '');
      expect(json['packageSize'], '1 l');
      expect(json['allergens'], isEmpty);
      expect(json['nutriScore'], 'b');
      expect((json['nutrimentsPer100g'] as Map)['fat'], 3.5);
    });

    test('consume quantity goes out as an int', () {
      expect(
        jsonEncode(const ConsumeRequest(quantity: 3.0).toJson()),
        '{"quantity":3}',
      );
    });
  });

  group('responses', () {
    test('prices arrive in cents and are exposed in currency units', () {
      final item = FoodItemOut.fromJson({
        'id': 'i',
        'name': 'Milk',
        'description': '',
        'quantity': 3,
        'unit': 'liters',
        'expiryDate': '2026-03-09',
        'lowStockThreshold': 0,
        'price': 249,
        'barcode': '',
        'notes': '',
        'icon': '',
        'imageURL': '',
        'firedReminders': <int>[],
        'createdAt': '2026-01-01T10:00:00Z',
        'updatedAt': '2026-01-01T10:00:00Z',
        'batches': [
          {
            'id': 'b',
            'quantity': 3,
            'expiryDate': '',
            'price': 0,
            'batchNumber': '',
            'lotNumber': '',
            'manufacturer': '',
            'purchaseDate': '',
            'notes': '',
            'createdAt': '2026-01-01T10:00:00Z',
            'updatedAt': '2026-01-01T10:00:00Z',
          },
        ],
      });
      expect(item.price, 2.49);
      expect(item.expiryDate, DateTime(2026, 3, 9));
      expect(item.batches.single.price, isNull, reason: '0 = no price');
      expect(item.batches.single.expiryDate, isNull);
      // Cache round trip keeps the value.
      expect(
        FoodItemOut.fromJson(
          jsonDecode(jsonEncode(item.toJson())) as Map<String, dynamic>,
        ).price,
        2.49,
      );

      final stats = FoodStats.fromJson({
        'totalItems': 2,
        'expiringSoon': 1,
        'stockValue': 1050,
        'healthScore': 50,
      });
      expect(stats.stockValue, 10.5);
      expect(FoodStats.fromJson(stats.toJson()).stockValue, 10.5);
    });
  });

  group('FoodItemQuery', () {
    test('sends only keys the server reads; false booleans omitted', () {
      const query = FoodItemQuery(
        q: '  milk ',
        expired: false,
        lowStock: true,
        expiresWithinDays: 7,
        sort: FoodItemQuery.sortByCreatedAt,
        limit: 25,
        offset: 0,
      );
      expect(query.toQueryParameters(), {
        'q': 'milk',
        'lowStock': true,
        'expiresWithinDays': 7,
        'sort': 'createdAt',
        'limit': 25,
        'offset': 0,
      });
    });
  });

  group('barcode', () {
    test('lookup maps the FB2 product facts', () {
      final result = FoodBarcodeResult.fromJson({
        'barcode': '3017620422003',
        'name': 'Nutella',
        'description': 'Hazelnut spread',
        'brand': 'Ferrero',
        'quantity': '400 g',
        'imageURL': 'https://images.openfoodfacts.org/x.jpg',
        'categories': 'Spreads',
        'ingredients': 'Sugar, palm oil',
        'allergens': ['milk', 'nuts', 'soybeans'],
        'labels': '',
        'nutriScore': 'e',
        'novaGroup': 4,
        'servingSize': '15 g',
        'nutrimentsPer100g': {
          'energyKcal': 539,
          'fat': 30.9,
          'saturatedFat': 10.6,
          'carbohydrates': 57.5,
          'sugars': 56.3,
          'fiber': null,
          'proteins': 6.3,
          'salt': 0.107,
        },
      });
      expect(result.allergens, ['milk', 'nuts', 'soybeans']);
      expect(result.nutriScore, 'e');
      expect(result.novaGroup, 4);
      expect(result.servingSize, '15 g');
      expect(result.nutrimentsPer100g.energyKcal, 539);
      expect(result.nutrimentsPer100g.fiber, isNull);
      expect(result.nutrimentsPer100g.isEmpty, isFalse);
    });

    test('a lookup without the FB2 keys still parses', () {
      final result = FoodBarcodeResult.fromJson({
        'barcode': '1',
        'name': 'n',
        'description': '',
        'brand': '',
        'quantity': '',
        'imageURL': '',
      });
      expect(result.allergens, isEmpty);
      expect(result.novaGroup, 0);
      expect(result.nutrimentsPer100g.isEmpty, isTrue);
    });

    test('item product facts survive the JSON cache round trip (FB3)', () {
      final item = FoodItemOut.fromJson({
        'id': 'i',
        'name': 'Nutella',
        'description': '',
        'unit': 'pieces',
        'lowStockThreshold': 0,
        'barcode': '',
        'notes': '',
        'icon': '',
        'imageURL': '',
        'brand': 'Ferrero',
        'packageSize': '400 g',
        'allergens': ['milk'],
        'nutriScore': 'e',
        'nutrimentsPer100g': {'energyKcal': 539, 'salt': null},
      });
      final cached = FoodItemOut.fromJson(
        jsonDecode(jsonEncode(item.toJson())) as Map<String, dynamic>,
      );
      expect(cached, item);
      expect(cached.brand, 'Ferrero');
      expect(cached.packageSize, '400 g');
      expect(cached.allergens, ['milk']);
      expect(cached.nutrimentsPer100g.energyKcal, 539);

      // A row cached before FB3 reads as "no facts".
      final old = FoodItemOut.fromJson(
        Map.of(item.toJson())..removeWhere(
          (key, _) => const {
            'brand',
            'packageSize',
            'allergens',
            'nutriScore',
            'nutrimentsPer100g',
          }.contains(key),
        ),
      );
      expect(old.brand, '');
      expect(old.nutrimentsPer100g.isEmpty, isTrue);
    });

    test('invalid EANs are rejected without a request', () async {
      final repo = FoodRepository(Dio());
      expect(isLookupableBarcode('4006381333931'), isTrue);
      expect(isLookupableBarcode('1234567'), isFalse);
      expect(isLookupableBarcode('ABC12345'), isFalse);
      await expectLater(
        repo.lookupBarcode('12ab'),
        throwsA(isA<ValidationException>()),
      );
    });
  });

  group('cross-provider sync', () {
    late _MockFoodRepository repo;
    late ProviderContainer container;
    late int statsCalls;
    late List<FoodItemQuery> listQueries;

    setUpAll(() => registerFallbackValue(const FoodItemQuery()));

    setUp(() {
      repo = _MockFoodRepository();
      statsCalls = 0;
      listQueries = [];
      when(
        () => repo.fetchStats(
          days: any(named: 'days'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        statsCalls++;
        return const FoodStats(totalItems: 1, expiringSoon: 0);
      });
      when(
        () =>
            repo.fetchFoodItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((invocation) async {
        listQueries.add(invocation.positionalArguments.first as FoodItemQuery);
        return const FoodItemPaginatedResult(items: [], total: 0);
      });
      container = ProviderContainer(
        overrides: [
          foodRepositoryProvider.overrideWithValue(repo),
          wsEventStreamProvider.overrideWith(
            (ref) => const Stream<WsEvent>.empty(),
          ),
        ],
      );
    });

    tearDown(() => container.dispose());

    test('a food write reloads stats', () async {
      final sub = container.listen(foodStatsProvider, (_, _) {});
      await container.read(foodStatsProvider.future);
      expect(statsCalls, 1);

      container.read(foodDataRevisionProvider.notifier).bump();
      await container.read(foodStatsProvider.future);
      expect(statsCalls, 2);
      sub.close();
    });

    test('a write elsewhere refreshes the list keeping the filters', () async {
      container.listen(foodControllerProvider, (_, _) {});
      await Future<void>.delayed(Duration.zero);
      await container
          .read(foodControllerProvider.notifier)
          .applyFilters(lowStock: true);

      container.read(foodDataRevisionProvider.notifier).bump();
      await Future<void>.delayed(Duration.zero);

      expect(listQueries.last.lowStock, isTrue);
      expect(listQueries.length, greaterThanOrEqualTo(3));
    });

    test('a collection switch rebuilds the list from scratch', () async {
      container.listen(foodControllerProvider, (_, _) {});
      await Future<void>.delayed(Duration.zero);
      await container
          .read(foodControllerProvider.notifier)
          .applyFilters(lowStock: true);

      container.read(activeGroupIdProvider.notifier).state = 'group-2';
      await Future<void>.delayed(Duration.zero);

      expect(container.read(foodControllerProvider).query.lowStock, isNull);
    });
  });

  group('backend fixes (F3, F4, F6, F10-F12)', () {
    test('fractional quantities go out as-is (F3)', () {
      expect(
        jsonEncode(const ConsumeRequest(quantity: 1.5).toJson()),
        '{"quantity":1.5}',
      );
      final batch = const FoodItemBatchCreate(
        quantity: 0.25,
        batchNumber: '',
        lotNumber: '',
        manufacturer: '',
        notes: '',
      ).toJson();
      expect(batch['quantity'], 0.25);
    });

    test('batch PUT sends every field; null date "" and null price 0 '
        'clear them (F4)', () {
      final json =
          jsonDecode(
                jsonEncode(
                  const FoodItemBatchUpdate(
                    quantity: 2,
                    batchNumber: '',
                    lotNumber: '',
                    manufacturer: '',
                    notes: '',
                  ).toJson(),
                ),
              )
              as Map<String, dynamic>;
      expect(json['expiryDate'], '');
      expect(json['purchaseDate'], '');
      expect(json['price'], 0);
      expect(json['batchNumber'], '');
      expect(json['quantity'], 2);
    });

    test('list query sends includeConsumed, sort/order and locationId=none '
        '(F10, F11)', () {
      const query = FoodItemQuery(
        includeConsumed: true,
        sort: 'quantity',
        order: 'desc',
        locationId: kFoodNoLocationId,
      );
      expect(query.toQueryParameters(), {
        'includeConsumed': true,
        'sort': 'quantity',
        'order': 'desc',
        'locationId': 'none',
      });
      expect(
        const FoodItemQuery(includeConsumed: false).toQueryParameters(),
        isEmpty,
      );
    });

    test('audit log query filters on the server (F12)', () {
      expect(
        const FoodAuditLogQuery(
          foodItemId: 'item-1',
          action: 'consumed',
          limit: 20,
          offset: 0,
        ).toQueryParameters(),
        {
          'foodItemId': 'item-1',
          'action': 'consumed',
          'limit': 20,
          'offset': 0,
        },
      );
    });

    test('an item history controller sends foodItemId (F12)', () async {
      final repo = _MockFoodRepository();
      registerFallbackValue(const FoodAuditLogQuery());
      when(
        () => repo.fetchAuditLog(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const FoodAuditLogPaginatedResult(entries: [], total: 0),
      );
      final controller = FoodAuditController(repo, itemId: 'item-1');
      addTearDown(controller.dispose);
      await Future<void>.delayed(Duration.zero);
      await controller.setFilters(action: 'added');

      final queries = verify(
        () => repo.fetchAuditLog(
          captureAny(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).captured.cast<FoodAuditLogQuery>();
      expect(queries.map((q) => q.foodItemId), everyElement('item-1'));
      expect(queries.last.action, 'added');
    });

    test(
      'price history: GET /food/items/{id}/price-history in cents (F6)',
      () async {
        final dio = Dio();
        String? path;
        dio.interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) {
              path = options.path;
              handler.resolve(
                Response<List<dynamic>>(
                  requestOptions: options,
                  statusCode: 200,
                  data: [
                    {
                      'id': 'h1',
                      'createdAt': '2026-03-05T10:00:00Z',
                      'price': 349,
                      'previousPrice': 0,
                    },
                  ],
                ),
              );
            },
          ),
        );
        final history = await FoodRepository(dio).fetchPriceHistory('item-1');
        expect(path, '/api/v1/food/items/item-1/price-history');
        expect(history.single.price, 3.49);
        expect(history.single.previousPrice, isNull, reason: '0 = no price');
      },
    );

    test('the food dashboard reads server-filtered pages (F8, F10)', () async {
      final repo = _MockFoodRepository();
      registerFallbackValue(const FoodItemQuery());
      final queries = <FoodItemQuery>[];
      when(
        () =>
            repo.fetchFoodItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((invocation) async {
        queries.add(invocation.positionalArguments.first as FoodItemQuery);
        return const FoodItemPaginatedResult(items: [], total: 0);
      });
      when(
        () => repo.fetchSafetyAlerts(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const [
          FoodWarningOut(
            id: 'w',
            warningId: 'w',
            title: 'Recall',
            detailUrl: '',
          ),
        ],
      );
      final container = ProviderContainer(
        overrides: [
          foodRepositoryProvider.overrideWithValue(repo),
          wsEventStreamProvider.overrideWith(
            (ref) => const Stream<WsEvent>.empty(),
          ),
        ],
      );
      addTearDown(container.dispose);
      final sub = container.listen(foodOverviewProvider, (_, _) {});
      addTearDown(sub.close);

      final overview = await container.read(foodOverviewProvider.future);

      expect(overview.isEmpty, isTrue);
      expect(overview.warnings.single.title, 'Recall');
      expect(
        queries.map((q) => q.toQueryParameters()),
        unorderedEquals([
          {'sort': 'createdAt', 'order': 'desc', 'limit': 5},
          {'expired': true, 'sort': 'expiryDate', 'limit': 6},
          {'expiresWithinDays': 7, 'sort': 'expiryDate', 'limit': 6},
          // Pantry per-location sections: every active item, by name.
          {'limit': 200},
        ]),
      );
    });
  });
}
