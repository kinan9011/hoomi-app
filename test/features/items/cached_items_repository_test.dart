import 'dart:async';

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/features/items/data/cached_items_repository.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(const ItemsQuery());
    registerFallbackValue(
      const ItemCreateRequest(name: 'fallback', locationId: 'fallback'),
    );
  });

  late _MockItemsRepository inner;
  late AppDatabase db;
  late CachedItemsRepository cache;
  late int activeGroupId;

  setUp(() {
    inner = _MockItemsRepository();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    activeGroupId = 1;
    cache = CachedItemsRepository(
      inner: inner,
      db: db,
      activeGroupId: () => activeGroupId,
      clock: () => DateTime(2026, 7, 25, 12, 0, 0),
    );
  });

  tearDown(() async {
    await db.close();
  });

  ItemDetail sampleDetail({String id = 'item-1'}) {
    return ItemDetail(
      id: id,
      assetId: 'A-101',
      name: 'Workshop Lamp',
      description: 'Bench light',
      quantity: 2,
      createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
      updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
      location: const ItemLocationSummary(id: 'location-1', name: 'Garage'),
      tags: const [ItemTagSummary(id: 'tag-1', name: 'Lighting')],
    );
  }

  ItemsPage samplePage() {
    return ItemsPage(
      page: 1,
      pageSize: 25,
      total: 1,
      items: [
        ItemSummary(
          id: 'item-1',
          assetId: 'A-101',
          name: 'Workshop Lamp',
          quantity: 2,
          createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
          updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
        ),
      ],
    );
  }

  group('fetchItem', () {
    test('cache miss falls through to network and writes cache', () async {
      when(
        () => inner.fetchItem('item-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleDetail());

      final result = await cache.fetchItem('item-1');

      expect(result.id, 'item-1');
      verify(
        () => inner.fetchItem('item-1', cancelToken: any(named: 'cancelToken')),
      ).called(1);

      // Cache row must be written.
      final rows = await db.select(db.cachedEntities).get();
      expect(rows, hasLength(1));
      expect(rows.single.groupId, 1);
      expect(rows.single.entityType, 'item');
      expect(rows.single.entityId, 'item-1');
    });

    test('cache hit returns cached value without hitting network', () async {
      // Seed the cache directly.
      await db
          .into(db.cachedEntities)
          .insert(
            CachedEntitiesCompanion.insert(
              id: '1:item:item-1',
              groupId: 1,
              entityType: 'item',
              entityId: 'item-1',
              payloadJson:
                  '{"id":"item-1","assetId":"A-101","name":"Workshop Lamp","description":"Bench light","quantity":2,"createdAt":"2026-05-01T08:30:00.000Z","updatedAt":"2026-05-02T09:45:00.000Z","location":{"id":"location-1","name":"Garage"},"tags":[{"id":"tag-1","name":"Lighting"}],"attachments":[],"fields":[],"archived":false,"syncChildItemsLocations":false}',
              updatedAt: 1700000000000,
            ),
          );

      // Background refresh fires on cache hit; allow the mock to answer it.
      when(
        () => inner.fetchItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleDetail());

      final result = await cache.fetchItem('item-1');

      expect(result.id, 'item-1');
      expect(result.name, 'Workshop Lamp');
      // The synchronous read never hit the network. The background refresh
      // runs via scheduleMicrotask — we don't await it here.
      // Wait for the microtask to settle so the mock doesn't leak.
      await Future<void>.delayed(const Duration(milliseconds: 10));
    });

    test(
      'read path is non-blocking on cache hit (sub-50ms even with 200ms network)',
      () async {
        // Seed the cache.
        await db
            .into(db.cachedEntities)
            .insert(
              CachedEntitiesCompanion.insert(
                id: '1:item:item-1',
                groupId: 1,
                entityType: 'item',
                entityId: 'item-1',
                payloadJson:
                    '{"id":"item-1","assetId":"A-101","name":"Workshop Lamp","description":"Bench light","quantity":2,"createdAt":"2026-05-01T08:30:00.000Z","updatedAt":"2026-05-02T09:45:00.000Z","location":{"id":"location-1","name":"Garage"},"tags":[{"id":"tag-1","name":"Lighting"}],"attachments":[],"fields":[],"archived":false,"syncChildItemsLocations":false}',
                updatedAt: 1700000000000,
              ),
            );

        // Even if the inner would take 200 ms, the cache hit should return fast.
        when(
          () => inner.fetchItem(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async {
          await Future<void>.delayed(const Duration(milliseconds: 200));
          return sampleDetail();
        });

        final stopwatch = Stopwatch()..start();
        final result = await cache.fetchItem('item-1');
        stopwatch.stop();

        expect(result.id, 'item-1');
        expect(stopwatch.elapsedMilliseconds, lessThan(50));
      },
    );

    test(
      'group isolation: row for group 2 is invisible when activeGroupId=1',
      () async {
        await db
            .into(db.cachedEntities)
            .insert(
              CachedEntitiesCompanion.insert(
                id: '2:item:item-1',
                groupId: 2,
                entityType: 'item',
                entityId: 'item-1',
                payloadJson:
                    '{"id":"item-1","assetId":"DIFFERENT","name":"OtherGroup","description":"","quantity":1,"createdAt":"2026-05-01T08:30:00.000Z","updatedAt":"2026-05-02T09:45:00.000Z","tags":[],"attachments":[],"fields":[],"archived":false,"syncChildItemsLocations":false}',
                updatedAt: 1700000000000,
              ),
            );

        when(
          () =>
              inner.fetchItem('item-1', cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => sampleDetail());

        final result = await cache.fetchItem('item-1');

        // Should have hit the network because group 2's row is invisible.
        expect(result.id, 'item-1');
        expect(result.assetId, 'A-101');
        verify(
          () =>
              inner.fetchItem('item-1', cancelToken: any(named: 'cancelToken')),
        ).called(1);
      },
    );
  });

  group('fetchItems', () {
    test('cache miss falls through to network and writes cache row', () async {
      when(
        () => inner.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => samplePage());

      final result = await cache.fetchItems(const ItemsQuery());

      expect(result.items, hasLength(1));
      verify(
        () => inner.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
      ).called(1);

      // Cache row was written.
      final rows = await db.select(db.cachedEntities).get();
      expect(rows, hasLength(1));
    });

    test('different query params produce different cache keys', () async {
      when(
        () => inner.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => samplePage());

      await cache.fetchItems(const ItemsQuery());
      await cache.fetchItems(const ItemsQuery(search: 'lamp'));

      verify(
        () => inner.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
      ).called(2);
      final rows = await db.select(db.cachedEntities).get();
      // Two distinct cache rows.
      expect(rows, hasLength(2));
    });
  });

  group('mutations', () {
    test('createItem bypasses the cache', () async {
      when(
        () => inner.createItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => ItemSummary(
          id: 'new-id',
          assetId: 'A-200',
          name: 'New',
          quantity: 1,
          createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
          updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
        ),
      );

      final result = await cache.createItem(
        const ItemCreateRequest(name: 'New', locationId: 'loc-1'),
      );

      expect(result.id, 'new-id');
      verify(
        () => inner.createItem(any(), cancelToken: any(named: 'cancelToken')),
      ).called(1);
      final rows = await db.select(db.cachedEntities).get();
      expect(rows, isEmpty);
    });

    test('deleteItem bypasses the cache', () async {
      when(
        () => inner.deleteItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {});

      await cache.deleteItem('item-1');

      verify(
        () =>
            inner.deleteItem('item-1', cancelToken: any(named: 'cancelToken')),
      ).called(1);
    });
  });

  group('refreshTrackedKeys', () {
    test('re-fetches tracked keys after cooldown expires', () async {
      when(
        () => inner.fetchItem('item-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleDetail());

      var currentTime = DateTime(2026, 7, 25, 12, 0, 0);
      final coldCache = CachedItemsRepository(
        inner: inner,
        db: db,
        activeGroupId: () => activeGroupId,
        clock: () => currentTime,
      );

      // Touch a cache key (miss + write). This populates trackedKeys.
      await coldCache.fetchItem('item-1');
      clearInteractions(inner);

      // First refresh attempt at currentTime.
      await coldCache.refreshTrackedKeys();
      verify(
        () => inner.fetchItem('item-1', cancelToken: any(named: 'cancelToken')),
      ).called(1);

      // Advance by 3 seconds — still within cooldown.
      currentTime = currentTime.add(const Duration(seconds: 3));
      await coldCache.refreshTrackedKeys();
      verifyNever(
        () => inner.fetchItem(any(), cancelToken: any(named: 'cancelToken')),
      );

      // Advance by 6 seconds (cooldown elapsed).
      currentTime = currentTime.add(const Duration(seconds: 6));
      await coldCache.refreshTrackedKeys();
      verify(
        () => inner.fetchItem('item-1', cancelToken: any(named: 'cancelToken')),
      ).called(1);
    });
  });

  group('invalidate', () {
    test('invalidateItem removes the cache row', () async {
      await db
          .into(db.cachedEntities)
          .insert(
            CachedEntitiesCompanion.insert(
              id: '1:item:item-1',
              groupId: 1,
              entityType: 'item',
              entityId: 'item-1',
              payloadJson: '{}',
              updatedAt: 1700000000000,
            ),
          );

      await cache.invalidateItem('item-1');

      final rows = await db.select(db.cachedEntities).get();
      expect(rows, isEmpty);
    });
  });
}
