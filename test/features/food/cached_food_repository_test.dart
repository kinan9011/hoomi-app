import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/food/data/cached_food_repository.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockFoodRepository extends Mock implements FoodRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(const FoodItemQuery());
    registerFallbackValue(
      const FoodItemCreate(
        name: 'fb',
        description: 'd',
        unit: PantryUnit.piece,
        lowStockThreshold: 0,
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
      ),
    );
  });

  late _MockFoodRepository inner;
  late AppDatabase db;
  late CachedFoodRepository cache;
  late int activeGroupId;

  setUp(() {
    inner = _MockFoodRepository();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    activeGroupId = 1;
    cache = CachedFoodRepository(
      inner: inner,
      db: db,
      activeGroupId: () => activeGroupId,
      clock: () => DateTime(2026, 7, 25, 12, 0, 0),
    );
  });

  tearDown(() async {
    await db.close();
  });

  FoodItemOut sampleItem({String id = 'food-1'}) {
    return FoodItemOut(
      id: id,
      name: 'Apples',
      description: 'Fresh',
      unit: PantryUnit.piece,
      lowStockThreshold: 1,
      barcode: '',
      notes: '',
      icon: '',
      imageURL: '',
      createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
      updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
    );
  }

  group('fetchFoodItem', () {
    test('cache miss falls through to network and writes cache', () async {
      when(
        () =>
            inner.fetchFoodItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleItem());

      final result = await cache.fetchFoodItem('food-1');
      expect(result.id, 'food-1');
      verify(
        () =>
            inner.fetchFoodItem(any(), cancelToken: any(named: 'cancelToken')),
      ).called(1);

      final rows = await db.select(db.cachedEntities).get();
      expect(rows.where((r) => r.entityType == 'food_item'), hasLength(1));
    });

    Future<void> seedCachedDetail() async {
      await db
          .into(db.cachedEntities)
          .insert(
            CachedEntitiesCompanion.insert(
              id: '1:food_item:food-1',
              groupId: 1,
              entityType: 'food_item',
              entityId: 'food-1',
              payloadJson:
                  '{"id":"food-1","name":"Cached","description":"","quantity":1,"unit":"pieces","lowStockThreshold":0,"barcode":"","notes":"","icon":"","imageURL":"","createdAt":"2026-05-01T08:30:00.000Z","updatedAt":"2026-05-02T09:45:00.000Z"}',
              updatedAt: 1700000000000,
            ),
          );
    }

    test('online: network wins over a cached row and refreshes it', () async {
      // Cache-first reads returned the pre-write snapshot after every
      // consume/batch edit; reads must hit the network when online.
      await seedCachedDetail();
      when(
        () =>
            inner.fetchFoodItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleItem());

      final result = await cache.fetchFoodItem('food-1');
      expect(result.name, 'Apples');
      final row = await (db.select(
        db.cachedEntities,
      )..where((t) => t.entityId.equals('food-1'))).getSingle();
      expect(row.payloadJson, contains('Apples'));
    });

    test('offline: cached row is served without a request', () async {
      await seedCachedDetail();
      final offline = CachedFoodRepository(
        inner: inner,
        db: db,
        activeGroupId: () => 1,
        isOnline: () => false,
      );

      final result = await offline.fetchFoodItem('food-1');
      expect(result.name, 'Cached');
      verifyNever(
        () =>
            inner.fetchFoodItem(any(), cancelToken: any(named: 'cancelToken')),
      );
    });

    test('network failure falls back to the cached row', () async {
      await seedCachedDetail();
      when(
        () =>
            inner.fetchFoodItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NetworkException(message: 'offline'));

      final result = await cache.fetchFoodItem('food-1');
      expect(result.name, 'Cached');
    });

    test('404 is not masked by the cache', () async {
      await seedCachedDetail();
      when(
        () =>
            inner.fetchFoodItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NotFoundException(message: 'gone'));

      expect(
        () => cache.fetchFoodItem('food-1'),
        throwsA(isA<NotFoundException>()),
      );
    });
  });

  group('fetchFoodItems', () {
    test('cache miss falls through to network and writes list cache', () async {
      when(
        () =>
            inner.fetchFoodItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => FoodItemPaginatedResult(items: [sampleItem()], total: 1),
      );

      final result = await cache.fetchFoodItems(const FoodItemQuery());
      expect(result.items, hasLength(1));
      final rows = await db.select(db.cachedEntities).get();
      expect(rows.where((r) => r.entityType == 'food_items'), isNotEmpty);
    });

    test('list key ignores the cancel token (one row per query)', () async {
      when(
        () =>
            inner.fetchFoodItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => FoodItemPaginatedResult(items: [sampleItem()], total: 1),
      );

      for (var i = 0; i < 3; i++) {
        await cache.fetchFoodItems(
          const FoodItemQuery(limit: 25, offset: 0),
          cancelToken: CancelToken(),
        );
      }
      final rows = await db.select(db.cachedEntities).get();
      expect(rows.where((r) => r.entityType == 'food_items'), hasLength(1));
    });

    test('offline search mirrors server filters: expiringSoon <= tomorrow, '
        'lowStock needs a threshold, name sort', () async {
      // Clock: 2026-07-25.
      FoodItemOut item(
        String id,
        String name, {
        DateTime? expiry,
        num quantity = 5,
        int threshold = 0,
      }) => sampleItem(id: id).copyWith(
        name: name,
        expiryDate: expiry,
        quantity: quantity,
        lowStockThreshold: threshold,
      );
      when(
        () =>
            inner.fetchFoodItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => FoodItemPaginatedResult(
          items: [
            item('a', 'Yoghurt', expiry: DateTime(2026, 7, 24)),
            item('b', 'Bread', expiry: DateTime(2026, 7, 26)),
            item('c', 'Cheese', expiry: DateTime(2026, 7, 30)),
            item('d', 'Rice', quantity: 0, threshold: 0),
            item('e', 'Eggs', quantity: 1, threshold: 2),
          ],
          total: 5,
        ),
      );
      await cache.fetchFoodItems(const FoodItemQuery());

      when(
        () =>
            inner.fetchFoodItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NetworkException(message: 'offline'));

      final soon = await cache.fetchFoodItems(
        const FoodItemQuery(expiringSoon: true),
      );
      expect(soon.items.map((i) => i.name), ['Bread', 'Yoghurt']);

      final within = await cache.fetchFoodItems(
        const FoodItemQuery(expiresWithinDays: 7),
      );
      expect(within.items.map((i) => i.name), ['Bread', 'Cheese']);

      final low = await cache.fetchFoodItems(
        const FoodItemQuery(lowStock: true),
      );
      expect(low.items.map((i) => i.name), ['Eggs']);

      final notExpired = await cache.fetchFoodItems(
        const FoodItemQuery(expired: false),
      );
      expect(notExpired.total, 5, reason: 'false = no filter, as server');
    });

    test('a deleted item disappears from the offline list', () async {
      when(
        () =>
            inner.fetchFoodItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => FoodItemPaginatedResult(
          items: [
            sampleItem(id: 'keep'),
            sampleItem(id: 'gone'),
          ],
          total: 2,
        ),
      );
      when(
        () =>
            inner.deleteFoodItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {});
      await cache.fetchFoodItems(const FoodItemQuery());
      await cache.deleteFoodItem('gone');

      final offline = CachedFoodRepository(
        inner: inner,
        db: db,
        activeGroupId: () => 1,
        isOnline: () => false,
      );
      final result = await offline.fetchFoodItems(const FoodItemQuery());
      expect(result.items.map((i) => i.id), ['keep']);
      expect(result.total, 1);
    });
  });

  group('fetchCategories', () {
    test('cache miss falls through to network and writes cache', () async {
      when(
        () => inner.fetchCategories(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <FoodCategoryOut>[]);

      final result = await cache.fetchCategories();
      expect(result, isEmpty);
      final rows = await db.select(db.cachedEntities).get();
      expect(rows.where((r) => r.entityType == 'food_categories'), isNotEmpty);
    });
  });

  group('mutations go to the network', () {
    test('createFoodItem delegates to inner', () async {
      when(
        () =>
            inner.createFoodItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleItem(id: 'new'));

      final result = await cache.createFoodItem(
        const FoodItemCreate(
          name: 'New',
          description: 'd',
          unit: PantryUnit.piece,
          lowStockThreshold: 0,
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
        ),
      );
      expect(result.id, 'new');
      final rows = await db.select(db.cachedEntities).get();
      expect(
        rows.where((r) => r.entityType == 'food_item' && r.entityId == 'new'),
        hasLength(1),
        reason: 'the created item is mirrored for offline reads',
      );
    });
  });
}
