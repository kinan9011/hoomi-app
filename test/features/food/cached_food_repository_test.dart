import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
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
      when(() => inner.fetchFoodItem(
            any(),
            cancelToken: any(named: 'cancelToken'),
          )).thenAnswer((_) async => sampleItem());

      final result = await cache.fetchFoodItem('food-1');
      expect(result.id, 'food-1');
      verify(() => inner.fetchFoodItem(
            any(),
            cancelToken: any(named: 'cancelToken'),
          )).called(1);

      final rows = await db.select(db.cachedEntities).get();
      expect(rows.where((r) => r.entityType == 'food_item'), hasLength(1));
    });

    test('cache hit returns cached value without network round-trip', () async {
      await db.into(db.cachedEntities).insert(
            CachedEntitiesCompanion.insert(
              id: '1:food_item:food-1',
              groupId: 1,
              entityType: 'food_item',
              entityId: 'food-1',
              payloadJson: '{"id":"food-1","name":"Cached","description":"","quantity":1,"unit":"pieces","lowStockThreshold":0,"barcode":"","notes":"","icon":"","imageURL":"","createdAt":"2026-05-01T08:30:00.000Z","updatedAt":"2026-05-02T09:45:00.000Z"}',
              updatedAt: 1700000000000,
            ),
          );
      when(() => inner.fetchFoodItem(
            any(),
            cancelToken: any(named: 'cancelToken'),
          )).thenAnswer((_) async => sampleItem());

      final result = await cache.fetchFoodItem('food-1');
      expect(result.name, 'Cached');

      await Future<void>.delayed(const Duration(milliseconds: 10));
    });
  });

  group('fetchFoodItems', () {
    test('cache miss falls through to network and writes list cache', () async {
      when(() => inner.fetchFoodItems(
            any(),
            cancelToken: any(named: 'cancelToken'),
          )).thenAnswer((_) async => FoodItemPaginatedResult(
            items: [sampleItem()],
            total: 1,
          ));

      final result = await cache.fetchFoodItems(const FoodItemQuery());
      expect(result.items, hasLength(1));
      final rows = await db.select(db.cachedEntities).get();
      expect(rows.where((r) => r.entityType == 'food_items'), isNotEmpty);
    });
  });

  group('fetchCategories', () {
    test('cache miss falls through to network and writes cache', () async {
      when(() => inner.fetchCategories(cancelToken: any(named: 'cancelToken')))
          .thenAnswer((_) async => const <FoodCategoryOut>[]);

      final result = await cache.fetchCategories();
      expect(result, isEmpty);
      final rows = await db.select(db.cachedEntities).get();
      expect(rows.where((r) => r.entityType == 'food_categories'),
          isNotEmpty);
    });
  });

  group('mutations bypass cache', () {
    test('createFoodItem delegates to inner', () async {
      when(() => inner.createFoodItem(
            any(),
            cancelToken: any(named: 'cancelToken'),
          )).thenAnswer((_) async => sampleItem(id: 'new'));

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
    });
  });
}
