import 'dart:async';

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/events/local_mutation_event.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/pending_sync_registry.dart';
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
    registerFallbackValue(
      const ItemUpdateRequest(name: 'fallback', locationId: 'fallback'),
    );
    registerFallbackValue(const ItemPatchRequest());
    registerFallbackValue(const MaintenanceEntryUpdate(name: 'fallback'));
    registerFallbackValue(const MaintenanceEntryCreate(name: 'fallback'));
  });

  late _MockItemsRepository inner;
  late AppDatabase db;
  late OutboxController outbox;
  late PendingSyncRegistry registry;
  late LocalMutationEvent bus;
  late int activeGroupId;
  late CachedItemsRepository cache;

  setUp(() {
    inner = _MockItemsRepository();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    outbox = OutboxController(
      db: db,
      activeGroupId: () => activeGroupId,
      sessionIdProvider: () => 'session-test',
    );
    registry = PendingSyncRegistry();
    bus = LocalMutationEvent(0, '', '', '');
    activeGroupId = 1;
    cache = CachedItemsRepository(
      inner: inner,
      db: db,
      activeGroupId: () => activeGroupId,
      outbox: outbox,
      localMutationBus: bus,
      pendingSyncRegistry: registry,
      clock: () => DateTime(2026, 7, 25, 12, 0, 0),
    );
  });

  tearDown(() async {
    await db.close();
    await registry.dispose();
    await bus.close();
  });

  ItemSummary sampleSummary({String id = 'item-1'}) {
    return ItemSummary(
      id: id,
      assetId: 'A-101',
      name: 'Workshop Lamp',
      quantity: 2,
      createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
      updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
    );
  }

  ItemDetail sampleDetail({String id = 'item-1'}) {
    return ItemDetail(
      id: id,
      assetId: 'A-101',
      name: 'Workshop Lamp',
      quantity: 2,
      createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
      updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
    );
  }

  DioException connectionError() => DioException.connectionError(
    requestOptions: RequestOptions(path: '/api/v1/items'),
    reason: 'offline',
  );

  group('createItem with outbox (online)', () {
    test('returns the server item and marks the outbox row synced', () async {
      when(
        () => inner.createItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleSummary(id: 'server-id'));

      final result = await cache.createItem(
        const ItemCreateRequest(name: 'New', locationId: 'loc-1'),
      );

      // The caller (item form) uploads media and PUTs against this id, so
      // it must be the server's — never a client- placeholder.
      expect(result.id, 'server-id');

      final rows = await db.select(db.outboxEntries).get();
      expect(rows, hasLength(1));
      expect(rows.single.operation, 'create');
      expect(rows.single.entityType, 'item');
      expect(rows.single.groupId, 1);
      expect(rows.single.sessionId, 'session-test');
      expect(rows.single.idempotencyKey, startsWith('idem-'));
      expect(rows.single.status, 'synced');
      expect(await outbox.pendingForActiveGroup(), isEmpty);
      expect(registry.isPending(result.id), isFalse);
    });

    test('writes the server row through to the cache', () async {
      when(
        () => inner.createItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleSummary(id: 'server-id'));

      await cache.createItem(
        const ItemCreateRequest(name: 'New', locationId: 'loc-1'),
      );

      final cacheRows = await db.select(db.cachedEntities).get();
      expect(cacheRows.single.entityId, 'server-id');
      expect(cacheRows.single.payloadJson, contains('"name":"Workshop Lamp"'));
    });

    test('emits a LocalMutationEvent with the server id', () async {
      when(
        () => inner.createItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleSummary(id: 'server-id'));

      final events = <LocalMutationEvent>[];
      final sub = bus.events.listen(events.add);

      await cache.createItem(
        const ItemCreateRequest(name: 'New', locationId: 'loc-1'),
      );

      await Future<void>.delayed(const Duration(milliseconds: 5));
      await sub.cancel();

      expect(events, hasLength(1));
      expect(events.single.operation, 'create');
      expect(events.single.entityType, 'item');
      expect(events.single.entityId, 'server-id');
    });

    test('a 409 duplicate warning reaches the caller and is not queued '
        'for replay', () async {
      when(
        () => inner.createItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(
        const ConflictException(
          message: 'conflict',
          details: {
            'matches': [
              {'id': 'item-9', 'name': 'Workshop Lamps'},
            ],
          },
        ),
      );

      Object? error;
      try {
        await cache.createItem(
          const ItemCreateRequest(name: 'Workshop Lamp', locationId: 'loc-1'),
        );
      } catch (e) {
        error = e;
      }

      expect(ItemDuplicateMatch.fromError(error!), hasLength(1));
      expect(await db.select(db.outboxEntries).get(), isEmpty);
      expect(await db.select(db.cachedEntities).get(), isEmpty);
    });
  });

  group('createItem with outbox (offline)', () {
    test('returns a client- placeholder and keeps the row pending', () async {
      when(
        () => inner.createItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(connectionError());

      final result = await cache.createItem(
        const ItemCreateRequest(name: 'Cached', locationId: 'loc-1'),
      );

      expect(result.id, startsWith('client-'));
      expect(result.name, 'Cached');
      expect(registry.isPending(result.id), isTrue);

      final rows = await db.select(db.outboxEntries).get();
      expect(rows.single.status, 'pending');
      expect(rows.single.payloadJson, contains(result.id));

      final cacheRows = await db.select(db.cachedEntities).get();
      expect(cacheRows.single.entityId, result.id);
      expect(cacheRows.single.payloadJson, contains('"name":"Cached"'));
      expect(cacheRows.single.payloadJson, contains('"locationId":"loc-1"'));
    });

    test('emits a LocalMutationEvent for the placeholder', () async {
      when(
        () => inner.createItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(connectionError());

      final events = <LocalMutationEvent>[];
      final sub = bus.events.listen(events.add);

      await cache.createItem(
        const ItemCreateRequest(name: 'New', locationId: 'loc-1'),
      );

      await Future<void>.delayed(const Duration(milliseconds: 5));
      await sub.cancel();

      expect(events.single.entityId, startsWith('client-'));
    });
  });

  group('updateItem / patchItem with outbox', () {
    test('updateItem enqueues an update row', () async {
      when(
        () => inner.updateItem(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => sampleDetail());

      await cache.updateItem(
        'item-1',
        const ItemUpdateRequest(name: 'Renamed', locationId: 'loc-1'),
      );

      final rows = await db.select(db.outboxEntries).get();
      expect(rows, hasLength(1));
      expect(rows.single.operation, 'update');
      expect(rows.single.payloadJson, contains('"name":"Renamed"'));
    });

    test('updateItem writes the server response through to the detail '
        'cache', () async {
      await db
          .into(db.cachedEntities)
          .insert(
            CachedEntitiesCompanion.insert(
              id: '1:item:item-1',
              groupId: 1,
              entityType: 'item',
              entityId: 'item-1',
              payloadJson: '{"id":"item-1","name":"Old name"}',
              updatedAt: 1700000000000,
            ),
          );
      when(
        () => inner.updateItem(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => sampleDetail());

      await cache.updateItem(
        'item-1',
        const ItemUpdateRequest(name: 'Workshop Lamp', locationId: 'loc-1'),
      );

      final row = await db.select(db.cachedEntities).getSingle();
      expect(row.payloadJson, contains('"name":"Workshop Lamp"'));
      final outboxRow = await db.select(db.outboxEntries).getSingle();
      expect(outboxRow.status, 'synced');
    });

    test('updateItem notifies listeners only after the server applied '
        'the change', () async {
      final pending = Completer<ItemDetail>();
      when(
        () => inner.updateItem(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) => pending.future);
      final events = <LocalMutationEvent>[];
      final sub = bus.events.listen(events.add);

      final done = cache.updateItem(
        'item-1',
        const ItemUpdateRequest(name: 'Renamed', locationId: 'loc-1'),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(events, isEmpty);

      pending.complete(sampleDetail());
      await done;
      await Future<void>.delayed(const Duration(milliseconds: 5));
      await sub.cancel();
      expect(events.single.operation, 'update');
    });

    test('patchItem enqueues an update row', () async {
      when(
        () => inner.patchItem(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => sampleDetail());

      await cache.patchItem('item-1', const ItemPatchRequest(quantity: 5));

      final rows = await db.select(db.outboxEntries).get();
      expect(rows.single.operation, 'update');
    });
  });

  group('deleteItem with outbox', () {
    test('deleteItem enqueues a delete row and drops the cache row', () async {
      // Seed a cache row.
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

      when(
        () => inner.deleteItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {});

      await cache.deleteItem('item-1');

      final rows = await db.select(db.outboxEntries).get();
      expect(rows, hasLength(1));
      expect(rows.single.operation, 'delete');

      final cacheRows = await db.select(db.cachedEntities).get();
      expect(cacheRows, isEmpty);
    });

    test('clear() removes the id from the pending registry', () async {
      when(
        () => inner.deleteItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {});

      registry.markPending('item-1');
      await cache.deleteItem('item-1');
      expect(registry.isPending('item-1'), isFalse);
    });
  });

  group('snapshot isolation', () {
    test('mutations capture group at enqueue time', () async {
      when(
        () => inner.updateItem(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => sampleDetail());

      activeGroupId = 1;
      await cache.updateItem(
        'item-1',
        const ItemUpdateRequest(name: 'A', locationId: 'loc-1'),
      );

      activeGroupId = 2;
      await cache.updateItem(
        'item-2',
        const ItemUpdateRequest(name: 'B', locationId: 'loc-2'),
      );

      final rows = await db.select(db.outboxEntries).get();
      expect(rows.map((r) => r.groupId).toSet(), {1, 2});
    });
  });

  group('without outbox (no provider wired)', () {
    test('createItem delegates to inner when no outbox', () async {
      final emptyCache = CachedItemsRepository(
        inner: inner,
        db: db,
        activeGroupId: () => activeGroupId,
      );
      when(
        () => inner.createItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleSummary(id: 'server-id'));

      final result = await emptyCache.createItem(
        const ItemCreateRequest(name: 'Old', locationId: 'loc-1'),
      );

      expect(result.id, 'server-id');
      final rows = await db.select(db.outboxEntries).get();
      expect(rows, isEmpty);
    });
  });

  // F-004 audit: SyncEngine.flushOutbox must never POST the same clientId
  // while createItem's own dispatch is still in flight.
  group('F-004 in-flight dispatch guard', () {
    test('the create row is hidden from the flush queue while in flight, '
        'and exactly one POST is sent', () async {
      final pendingCall = Completer<ItemSummary>();
      when(
        () => inner.createItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) => pendingCall.future);

      final created = cache.createItem(
        const ItemCreateRequest(name: 'Race Item', locationId: 'loc-1'),
      );
      // Let enqueue + dispatch start.
      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(
        await outbox.pendingForActiveGroup(),
        isEmpty,
        reason: 'in-flight rows are filtered out of the flush queue',
      );
      final allRows = await db.select(db.outboxEntries).get();
      expect(allRows.where((r) => r.status == 'pending'), hasLength(1));

      pendingCall.complete(sampleSummary(id: 'server-id'));
      expect((await created).id, 'server-id');

      expect(await outbox.pendingForActiveGroup(), isEmpty);
      verify(
        () => inner.createItem(any(), cancelToken: any(named: 'cancelToken')),
      ).called(1);
    });
  });

  group('item maintenance with outbox (offline)', () {
    MaintenanceEntrySummary entry({String name = 'Oil'}) =>
        MaintenanceEntrySummary(id: 'm-1', itemId: 'item-1', name: name);

    Future<void> seedList() async {
      when(
        () => inner.fetchItemMaintenance(
          'item-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => [entry()]);
      await cache.fetchItemMaintenance('item-1');
      when(
        () => inner.fetchItemMaintenance(
          'item-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(connectionError());
    }

    test('an offline edit is queued and shows in the cached list', () async {
      await seedList();
      when(
        () => inner.updateMaintenanceEntry(
          'm-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(connectionError());

      await expectLater(
        cache.updateMaintenanceEntry(
          'm-1',
          const MaintenanceEntryUpdate(name: 'Oil change'),
        ),
        throwsA(isA<QueuedOfflineException>()),
      );

      final row = (await db.select(db.outboxEntries).get()).single;
      expect(row.entityType, 'maintenance_entry');
      expect(row.status, 'pending');
      final cached = await cache.fetchItemMaintenance('item-1');
      expect(cached.single.name, 'Oil change');
    });

    test('an offline delete removes the entry from the cached list', () async {
      await seedList();
      when(
        () => inner.deleteMaintenanceEntry(
          'm-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(connectionError());

      await expectLater(
        cache.deleteMaintenanceEntry('m-1'),
        throwsA(isA<QueuedOfflineException>()),
      );
      expect(await cache.fetchItemMaintenance('item-1'), isEmpty);
    });

    test('an offline create is queued with the item id', () async {
      when(
        () => inner.createMaintenanceEntry(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(connectionError());

      await expectLater(
        cache.createMaintenanceEntry(
          'item-1',
          const MaintenanceEntryCreate(name: 'Filter'),
        ),
        throwsA(isA<QueuedOfflineException>()),
      );
      final row = (await db.select(db.outboxEntries).get()).single;
      expect(row.operation, 'create');
      expect(row.payloadJson, contains('"itemId":"item-1"'));
    });
  });
}
