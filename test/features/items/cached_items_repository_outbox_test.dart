import 'dart:async';

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/events/local_mutation_event.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/outbox_operation.dart';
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

  group('createItem with outbox', () {
    test('returns a client- prefixed id and enqueues create', () async {
      when(
        () => inner.createItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleSummary(id: 'client-aaa'));

      final result = await cache.createItem(
        const ItemCreateRequest(name: 'New', locationId: 'loc-1'),
      );

      expect(result.id, startsWith('client-'));
      expect(result.name, 'New');

      final rows = await db.select(db.outboxEntries).get();
      expect(rows, hasLength(1));
      expect(rows.single.operation, 'create');
      expect(rows.single.entityType, 'item');
      expect(rows.single.groupId, 1);
      expect(rows.single.sessionId, 'session-test');
      expect(rows.single.idempotencyKey, startsWith('idem-'));

      // Pending registry marks the new id.
      expect(registry.isPending(result.id), isTrue);
    });

    test('writes a placeholder cache row for the client- id', () async {
      when(
        () => inner.createItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleSummary(id: 'client-zzz'));

      final result = await cache.createItem(
        const ItemCreateRequest(name: 'Cached', locationId: 'loc-1'),
      );

      final cacheRows = await db.select(db.cachedEntities).get();
      expect(cacheRows, hasLength(1));
      expect(cacheRows.single.entityId, result.id);
      expect(cacheRows.single.payloadJson, contains('"name":"Cached"'));
    });

    test('emits a LocalMutationEvent for create', () async {
      when(
        () => inner.createItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleSummary(id: 'client-bbb'));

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
      expect(events.single.entityId, startsWith('client-'));
    });

    test('marks the outbox row synced once the direct-dispatch network call '
        'succeeds', () async {
      when(
        () => inner.createItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleSummary(id: 'client-synced'));

      await cache.createItem(
        const ItemCreateRequest(name: 'New', locationId: 'loc-1'),
      );

      // createItem's direct network dispatch is unawaited — give the
      // microtask/then chain a turn to complete before asserting.
      await Future<void>.delayed(const Duration(milliseconds: 20));

      final rows = await db.select(db.outboxEntries).get();
      expect(rows, hasLength(1));
      expect(rows.single.status, 'synced');
    });

    test('leaves the outbox row pending when the direct-dispatch network '
        'call throws', () async {
      when(
        () => inner.createItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => throw Exception('offline'));

      await cache.createItem(
        const ItemCreateRequest(name: 'New', locationId: 'loc-1'),
      );

      await Future<void>.delayed(const Duration(milliseconds: 20));

      final rows = await db.select(db.outboxEntries).get();
      expect(rows, hasLength(1));
      expect(rows.single.status, 'pending');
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

  // F-004 audit: cached_items_repository.dart fires both the background POST
  // and an outbox row; without a guard the SyncEngine flush loop will POST
  // the same clientId a second time and collide on the backend primary key.
  group('F-004 in-flight dispatch guard', () {
    test(
      'createItem fires exactly one POST and ends with the row removed '
      'from the flush queue',
      () async {
        when(
          () =>
              inner.createItem(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => sampleSummary(id: 'server-id'));

        final result = await cache.createItem(
          const ItemCreateRequest(name: 'New Item', locationId: 'loc-1'),
        );

        // Drain microtasks so the unawaited background .then() callback runs
        // (markSynced + markDispatchComplete fire in the next microtask).
        await Future<void>.delayed(Duration.zero);

        // The background call ran exactly once.
        verify(
          () => inner.createItem(any(), cancelToken: any(named: 'cancelToken')),
        ).called(1);

        // After the background call resolved and called markSynced, the row
        // is excluded from the pending queue (status='synced').
        final pendingAfter = await outbox.pendingForActiveGroup();
        expect(pendingAfter, isEmpty,
            reason: 'background call success path marks the row synced');

        // The optimistic placeholder is returned to the caller.
        expect(result.id, isNot('server-id'),
            reason: 'caller sees the clientId optimistic row immediately');

        // The cache write-through updated the cached row with the server
        // snapshot.
        final cached = await db
            .select(db.cachedEntities)
            .get()
            .then((rows) => rows.firstWhere((r) => r.entityType == 'item'));
        expect(cached.payloadJson.contains('server-id'), isTrue,
            reason: 'background call wrote the server snapshot through');
      },
    );

    test(
      'outbox.pendingForActiveGroup skips rows whose background dispatch '
      'is still in flight',
      () async {
        // Use a Completer so the background call does NOT resolve before the
        // flush loop runs. This simulates the race window.
        final pendingCall = Completer<ItemSummary>();
        when(
          () => inner.createItem(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) => pendingCall.future);

        // Trigger the create; the background POST is now in flight.
        await cache.createItem(
          const ItemCreateRequest(name: 'Race Item', locationId: 'loc-1'),
        );

        // While the background call is in flight, the outbox row must be
        // marked dispatching and therefore excluded from the flush queue.
        final pendingDuringRace = await outbox.pendingForActiveGroup();
        expect(pendingDuringRace, isEmpty,
            reason: 'in-flight rows are filtered out of the flush queue');

        // The full unfiltered queue still contains the row (sanity: the
        // row exists, it's just hidden from flush).
        final allRows = await db.select(db.outboxEntries).get();
        expect(allRows.where((r) => r.status == 'pending'), hasLength(1));

        // Now resolve the background call and verify markDispatchComplete
        // clears the flag.
        pendingCall.complete(sampleSummary(id: 'server-id'));
        await Future<void>.delayed(Duration.zero);

        // Background success marks the row synced, so it stays out of the
        // pending queue.
        final pendingAfterResolve = await outbox.pendingForActiveGroup();
        expect(pendingAfterResolve, isEmpty);
        verify(
          () => inner.createItem(any(), cancelToken: any(named: 'cancelToken')),
        ).called(1);
      },
    );
  });
}
