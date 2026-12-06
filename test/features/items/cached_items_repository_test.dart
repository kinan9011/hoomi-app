import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/offline/group_id_hash.dart';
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

  const cachedDetailJson =
      '{"id":"item-1","assetId":"A-101","name":"Cached Lamp","description":"Bench light","quantity":2,"createdAt":"2026-05-01T08:30:00.000Z","updatedAt":"2026-05-02T09:45:00.000Z","location":{"id":"location-1","name":"Garage"},"tags":[{"id":"tag-1","name":"Lighting"}],"attachments":[],"fields":[],"archived":false,"syncChildItemsLocations":false}';

  Future<void> seedDetail({int groupId = 1, String json = cachedDetailJson}) {
    return db
        .into(db.cachedEntities)
        .insert(
          CachedEntitiesCompanion.insert(
            id: '$groupId:item:item-1',
            groupId: groupId,
            entityType: 'item',
            entityId: 'item-1',
            payloadJson: json,
            updatedAt: 1700000000000,
          ),
        );
  }

  group('fetchItem (network-first)', () {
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

    test('online: a cached row never hides the fresh server item', () async {
      await seedDetail();
      when(
        () => inner.fetchItem('item-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleDetail());

      final result = await cache.fetchItem('item-1');

      expect(result.name, 'Workshop Lamp');
      final row = await db.select(db.cachedEntities).getSingle();
      expect(row.payloadJson, contains('"name":"Workshop Lamp"'));
    });

    test('no response (network error) serves the cached row', () async {
      await seedDetail();
      when(
        () => inner.fetchItem('item-1', cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NetworkException(message: 'offline'));

      final result = await cache.fetchItem('item-1');

      expect(result.name, 'Cached Lamp');
    });

    test('a 404 is rethrown even when a cached row exists', () async {
      await seedDetail();
      when(
        () => inner.fetchItem('item-1', cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NotFoundException(message: 'gone'));

      expect(cache.fetchItem('item-1'), throwsA(isA<NotFoundException>()));
    });

    test('known offline: serves the cache without a request', () async {
      await seedDetail();
      final offline = CachedItemsRepository(
        inner: inner,
        db: db,
        activeGroupId: () => activeGroupId,
        isOnline: () => false,
      );

      final result = await offline.fetchItem('item-1');

      expect(result.name, 'Cached Lamp');
      verifyNever(
        () => inner.fetchItem(any(), cancelToken: any(named: 'cancelToken')),
      );
    });

    test('an unreadable cache row does not fail the offline read', () async {
      await seedDetail(json: '{"id":"item-1"}');
      when(
        () => inner.fetchItem('item-1', cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NetworkException(message: 'offline'));

      expect(cache.fetchItem('item-1'), throwsA(isA<NetworkException>()));
    });

    test(
      'group isolation: row for group 2 is invisible when activeGroupId=1',
      () async {
        await seedDetail(
          groupId: 2,
          json:
              '{"id":"item-1","assetId":"DIFFERENT","name":"OtherGroup","description":"","quantity":1,"createdAt":"2026-05-01T08:30:00.000Z","updatedAt":"2026-05-02T09:45:00.000Z","tags":[],"attachments":[],"fields":[],"archived":false,"syncChildItemsLocations":false}',
        );
        when(
          () =>
              inner.fetchItem('item-1', cancelToken: any(named: 'cancelToken')),
        ).thenThrow(const NetworkException(message: 'offline'));

        expect(cache.fetchItem('item-1'), throwsA(isA<NetworkException>()));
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

    test('list key is stable across runs (persisted FNV hash)', () async {
      when(
        () => inner.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => samplePage());

      await cache.fetchItems(const ItemsQuery(search: 'lamp'));

      final row = await db.select(db.cachedEntities).getSingle();
      expect(
        row.entityId,
        'items:list:1:${groupIdHash('page=1&pageSize=25&q=lamp&orderBy=createdAt')}',
      );
    });

    test('re-fetches after a write instead of serving the old page', () async {
      var calls = 0;
      when(
        () => inner.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {
        calls++;
        final page = samplePage();
        return page.copyWith(
          items: [page.items.single.copyWith(name: 'Lamp v$calls')],
        );
      });

      await cache.fetchItems(const ItemsQuery());
      final second = await cache.fetchItems(const ItemsQuery());

      expect(second.items.single.name, 'Lamp v2');
    });

    test('offline with no list row falls back to a local search', () async {
      await seedDetail();
      when(
        () => inner.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NetworkException(message: 'offline'));

      final result = await cache.fetchItems(const ItemsQuery(search: 'cached'));

      expect(result.items.single.name, 'Cached Lamp');
    });
  });

  group('mutations', () {
    test('createItem without outbox goes straight to the network', () async {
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
