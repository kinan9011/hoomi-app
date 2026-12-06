import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/shopping/data/cached_shopping_repository.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockShoppingRepository extends Mock implements ShoppingRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(const ShoppingListQuery());
    registerFallbackValue(const ShoppingListCreate(name: 'fb'));
  });

  late _MockShoppingRepository inner;
  late AppDatabase db;
  late CachedShoppingRepository cache;
  late int activeGroupId;

  setUp(() {
    inner = _MockShoppingRepository();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    activeGroupId = 1;
    cache = CachedShoppingRepository(
      inner: inner,
      db: db,
      activeGroupId: () => activeGroupId,
      clock: () => DateTime(2026, 7, 25, 12, 0, 0),
    );
  });

  tearDown(() async {
    await db.close();
  });

  ShoppingListOut sampleList({String id = 'list-1'}) {
    return ShoppingListOut(
      id: id,
      name: 'Weekly',
      status: ShoppingListStatus.active,
      createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
      updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
    );
  }

  StoreOut sampleStore({String id = 'store-1'}) {
    return StoreOut(id: id, name: 'Walmart');
  }

  group('fetchList', () {
    test('cache miss falls through to network and writes cache', () async {
      when(
        () => inner.fetchList(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleList());

      final result = await cache.fetchList('list-1');
      expect(result.id, 'list-1');
      verify(
        () => inner.fetchList(any(), cancelToken: any(named: 'cancelToken')),
      ).called(1);

      final rows = await db.select(db.cachedEntities).get();
      expect(rows.where((r) => r.entityType == 'shopping_list'), hasLength(1));
    });

    test(
      'network-first: a cached row never hides a fresher server copy',
      () async {
        await db
            .into(db.cachedEntities)
            .insert(
              CachedEntitiesCompanion.insert(
                id: '1:shopping_list:list-1',
                groupId: 1,
                entityType: 'shopping_list',
                entityId: 'list-1',
                payloadJson:
                    '{"id":"list-1","name":"Cached","status":"active","createdAt":"2026-05-01T08:30:00.000Z","updatedAt":"2026-05-02T09:45:00.000Z"}',
                updatedAt: 1700000000000,
              ),
            );
        when(
          () => inner.fetchList(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => sampleList());

        final result = await cache.fetchList('list-1');
        expect(result.name, 'Weekly');
      },
    );

    test('offline falls back to the cached copy', () async {
      when(
        () => inner.fetchList(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleList());
      await cache.fetchList('list-1');

      when(
        () => inner.fetchList(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NetworkException(message: 'offline'));

      final result = await cache.fetchList('list-1');
      expect(result.name, 'Weekly');
    });

    test('a 404 is not masked by the cache', () async {
      when(
        () => inner.fetchList(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleList());
      await cache.fetchList('list-1');

      when(
        () => inner.fetchList(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NotFoundException(message: 'gone'));

      expect(
        () => cache.fetchList('list-1'),
        throwsA(isA<NotFoundException>()),
      );
    });
  });

  group('fetchLists', () {
    test('cache miss falls through to network and writes list cache', () async {
      when(
        () => inner.fetchLists(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [sampleList()]);

      final result = await cache.fetchLists(const ShoppingListQuery());
      expect(result, hasLength(1));
      final rows = await db.select(db.cachedEntities).get();
      expect(rows.where((r) => r.entityType == 'shopping_lists'), isNotEmpty);
    });

    test(
      'pull-to-refresh returns the server copy, not the first cached answer',
      () async {
        when(
          () => inner.fetchLists(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [sampleList()]);
        await cache.fetchLists(const ShoppingListQuery());

        when(
          () => inner.fetchLists(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [sampleList(), sampleList(id: 'list-2')]);
        final result = await cache.fetchLists(const ShoppingListQuery());

        expect(result.map((l) => l.id), ['list-1', 'list-2']);
      },
    );

    test('the cancel token is not part of the cache key', () async {
      when(
        () => inner.fetchLists(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [sampleList()]);

      await cache.fetchLists(
        const ShoppingListQuery(),
        cancelToken: CancelToken(),
      );
      await cache.fetchLists(
        const ShoppingListQuery(),
        cancelToken: CancelToken(),
      );

      final rows = await db.select(db.cachedEntities).get();
      expect(rows.where((r) => r.entityType == 'shopping_lists'), hasLength(1));
    });

    test('offline serves the cached list for the same query', () async {
      when(
        () => inner.fetchLists(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [sampleList()]);
      await cache.fetchLists(
        const ShoppingListQuery(status: ShoppingListStatus.active),
      );

      when(
        () => inner.fetchLists(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NetworkException(message: 'offline'));
      final result = await cache.fetchLists(
        const ShoppingListQuery(status: ShoppingListStatus.active),
      );

      expect(result.single.id, 'list-1');
    });

    test('a response that lands after a group switch is not cached', () async {
      when(
        () => inner.fetchLists(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {
        activeGroupId = 2;
        return [sampleList()];
      });

      await cache.fetchLists(const ShoppingListQuery());

      expect(await db.select(db.cachedEntities).get(), isEmpty);
    });
  });

  group('fetchStores', () {
    test('cache miss falls through to network and writes cache', () async {
      when(
        () => inner.fetchStores(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [sampleStore()]);

      final result = await cache.fetchStores();
      expect(result, hasLength(1));
      final rows = await db.select(db.cachedEntities).get();
      expect(rows.where((r) => r.entityType == 'shopping_stores'), isNotEmpty);
    });

    test('a store added elsewhere shows up on the next load', () async {
      when(
        () => inner.fetchStores(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [sampleStore()]);
      await cache.fetchStores();

      when(
        () => inner.fetchStores(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [sampleStore(), sampleStore(id: 'store-2')]);

      expect(await cache.fetchStores(), hasLength(2));
    });

    test('offline falls back to the cached stores', () async {
      when(
        () => inner.fetchStores(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [sampleStore()]);
      await cache.fetchStores();

      when(
        () => inner.fetchStores(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NetworkException(message: 'offline'));

      expect((await cache.fetchStores()).single.id, 'store-1');
    });
  });

  group('mutations invalidate stale cache', () {
    test(
      'createList delegates to inner and clears cached shopping data',
      () async {
        await db
            .into(db.cachedEntities)
            .insert(
              CachedEntitiesCompanion.insert(
                id: '1:shopping_lists:cached',
                groupId: 1,
                entityType: 'shopping_lists',
                entityId: 'cached',
                payloadJson: '{"items":[]}',
                updatedAt: 1700000000000,
              ),
            );
        when(
          () => inner.createList(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => sampleList(id: 'new'));

        final result = await cache.createList(
          const ShoppingListCreate(name: 'New'),
        );
        expect(result.id, 'new');
        verify(
          () => inner.createList(any(), cancelToken: any(named: 'cancelToken')),
        ).called(1);
        expect(await db.select(db.cachedEntities).get(), isEmpty);
      },
    );
  });
}
