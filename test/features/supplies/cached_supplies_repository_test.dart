import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/supplies/data/cached_supplies_repository.dart';
import 'package:hoomi_app/features/supplies/data/supplies_repository.dart';
import 'package:hoomi_app/features/supplies/models/supplies_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockSuppliesRepository extends Mock implements SuppliesRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(const SupplyItemQuery());
    registerFallbackValue(
      const SupplyItemCreate(
        name: 'fb',
        description: 'd',
        unit: PantryUnit.piece,
        lowStockThreshold: 0,
        notes: '',
        icon: '',
      ),
    );
  });

  late _MockSuppliesRepository inner;
  late AppDatabase db;
  late CachedSuppliesRepository cache;
  late int activeGroupId;

  setUp(() {
    inner = _MockSuppliesRepository();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    activeGroupId = 1;
    cache = CachedSuppliesRepository(
      inner: inner,
      db: db,
      activeGroupId: () => activeGroupId,
      clock: () => DateTime(2026, 7, 25, 12, 0, 0),
    );
  });

  tearDown(() async {
    await db.close();
  });

  SupplyItemOut sampleItem({String id = 'sup-1'}) {
    return SupplyItemOut(
      id: id,
      name: 'Batteries',
      description: 'AA batteries',
      unit: PantryUnit.piece,
      lowStockThreshold: 2,
      barcode: '',
      notes: '',
      icon: '',
      createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
      updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
    );
  }

  group('fetchSupplyItem', () {
    test('cache miss falls through to network and writes cache', () async {
      when(
        () => inner.fetchSupplyItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => sampleItem());

      final result = await cache.fetchSupplyItem('sup-1');
      expect(result.id, 'sup-1');
      verify(
        () => inner.fetchSupplyItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);

      final rows = await db.select(db.cachedEntities).get();
      expect(rows.where((r) => r.entityType == 'supplies_item'), hasLength(1));
      expect(rows.single.entityId, 'sup-1');
    });

    Future<void> seedCachedItem() => db
        .into(db.cachedEntities)
        .insert(
          CachedEntitiesCompanion.insert(
            id: '1:supplies_item:sup-1',
            groupId: 1,
            entityType: 'supplies_item',
            entityId: 'sup-1',
            payloadJson:
                '{"id":"sup-1","name":"Cached","description":"","quantity":1,"unit":"pieces","lowStockThreshold":0,"barcode":"","notes":"","icon":"","createdAt":"2026-05-01T08:30:00.000Z","updatedAt":"2026-05-02T09:45:00.000Z"}',
            updatedAt: 1700000000000,
          ),
        );

    test('online read is network-first: a cached row never hides fresh '
        'data (stale after every write before)', () async {
      await seedCachedItem();
      when(
        () => inner.fetchSupplyItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => sampleItem());

      final result = await cache.fetchSupplyItem('sup-1');
      expect(result.name, 'Batteries');
      final row = await db.select(db.cachedEntities).getSingle();
      expect(row.payloadJson, contains('Batteries'));
    });

    test('serves the cache when the server is unreachable', () async {
      await seedCachedItem();
      when(
        () => inner.fetchSupplyItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const NetworkException(message: 'offline'));

      final result = await cache.fetchSupplyItem('sup-1');
      expect(result.name, 'Cached');
    });

    test('offline device reads the cache without a request', () async {
      await seedCachedItem();
      final offline = CachedSuppliesRepository(
        inner: inner,
        db: db,
        activeGroupId: () => activeGroupId,
        isOnline: () => false,
      );

      final result = await offline.fetchSupplyItem('sup-1');
      expect(result.name, 'Cached');
      verifyNever(
        () => inner.fetchSupplyItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    test('a 404 surfaces instead of resurrecting a deleted item', () async {
      await seedCachedItem();
      when(
        () => inner.fetchSupplyItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const NotFoundException(message: 'gone'));

      expect(
        () => cache.fetchSupplyItem('sup-1'),
        throwsA(isA<NotFoundException>()),
      );
    });
  });

  group('fetchSupplyItems', () {
    test('cache miss falls through to network and writes list cache', () async {
      when(
        () => inner.fetchSupplyItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => SupplyItemPaginatedResult(items: [sampleItem()], total: 1),
      );

      final result = await cache.fetchSupplyItems(const SupplyItemQuery());
      expect(result.items, hasLength(1));
      // The cancel token used to be part of the key: every call wrote a new
      // row that was never read again.
      await cache.fetchSupplyItems(
        const SupplyItemQuery(),
        cancelToken: CancelToken(),
      );
      final rows = await db.select(db.cachedEntities).get();
      expect(rows.where((r) => r.entityType == 'supplies_items'), hasLength(1));
    });
  });

  group('fetchCategories', () {
    test('cache miss falls through to network and writes cache', () async {
      when(
        () => inner.fetchCategories(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <SupplyCategoryOut>[]);

      final result = await cache.fetchCategories();
      expect(result, isEmpty);
      final rows = await db.select(db.cachedEntities).get();
      expect(
        rows.where((r) => r.entityType == 'supplies_categories'),
        isNotEmpty,
      );
    });
  });

  group('mutations bypass cache', () {
    test('createSupplyItem delegates to inner', () async {
      when(
        () => inner.createSupplyItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => sampleItem(id: 'new'));

      final result = await cache.createSupplyItem(
        const SupplyItemCreate(
          name: 'New',
          description: 'd',
          unit: PantryUnit.piece,
          lowStockThreshold: 0,
          notes: '',
          icon: '',
        ),
      );
      expect(result.id, 'new');
    });
  });
}
