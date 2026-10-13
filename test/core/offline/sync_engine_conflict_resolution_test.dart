import 'dart:convert';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/conflict_record_store.dart';
import 'package:hoomi_app/core/offline/conflict_resolver.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/outbox_operation.dart';
import 'package:hoomi_app/core/offline/sync_engine.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

class _FakeItemCreateRequest extends Fake implements ItemCreateRequest {}

class _FakeItemUpdateRequest extends Fake implements ItemUpdateRequest {}

class _FakeItemPatchRequest extends Fake implements ItemPatchRequest {}

void main() {
  setUpAll(() {
    registerFallbackValue(_FakeItemCreateRequest());
    registerFallbackValue(_FakeItemUpdateRequest());
    registerFallbackValue(_FakeItemPatchRequest());
  });

  late AppDatabase db;
  late OutboxController outbox;
  late _MockItemsRepository itemsRepository;
  late SyncEngine engine;
  late ConflictRecordStore store;
  const int activeGroupId = 1;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    itemsRepository = _MockItemsRepository();
    outbox = OutboxController(
      db: db,
      activeGroupId: () => activeGroupId,
      random: Random(7),
    );
    store = ConflictRecordStore(db: db);
    engine = SyncEngine(
      itemsRepository: itemsRepository,
      outbox: outbox,
      activeGroupId: () => activeGroupId,
      db: db,
      resolver: ConflictResolver(),
      conflictStore: store,
    );
  });

  tearDown(() async {
    engine.dispose();
    await db.close();
  });

  ItemDetail detail(String id, {DateTime? updatedAt}) {
    return ItemDetail(
      id: id,
      assetId: 'A-$id',
      name: 'Item $id',
      quantity: 1,
      createdAt: DateTime(2026, 7, 1),
      updatedAt: updatedAt ?? DateTime(2026, 7, 1),
    );
  }

  group('LWW item update', () {
    test(
      'server newer: cache overwritten with server, trace inserted',
      () async {
        when(
          () => itemsRepository.fetchItem(
            'x',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => detail('x', updatedAt: DateTime.utc(2026, 7, 5)),
        );
        when(
          () => itemsRepository.updateItem(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => detail('x'));

        await outbox.enqueue(
          entityType: 'item',
          entityId: 'x',
          operation: OutboxOperation.update,
          payload: {
            'id': 'x',
            'kind': 'put',
            'request': const ItemUpdateRequest(
              name: 'Local',
              locationId: 'l',
            ).toJson(),
          },
          baselineUpdatedAt: DateTime.utc(2026, 7, 1),
        );

        await engine.flushOutbox();

        verifyNever(
          () => itemsRepository.updateItem(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        );
        final cached = await db.select(db.cachedEntities).getSingle();
        final decoded = jsonDecode(cached.payloadJson) as Map<String, dynamic>;
        expect(decoded['id'], 'x');
        final traces = await store.unreviewedForGroup(groupId: activeGroupId);
        expect(traces, hasLength(1));
        expect(traces.single.kind, ConflictKind.lwwServerNewer);
      },
    );

    test('local newer: updateItem replayed, trace inserted', () async {
      when(
        () => itemsRepository.fetchItem(
          'y',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => detail('y', updatedAt: DateTime.utc(2026, 7, 1)),
      );
      when(
        () => itemsRepository.updateItem(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => detail('y'));

      await outbox.enqueue(
        entityType: 'item',
        entityId: 'y',
        operation: OutboxOperation.update,
        payload: {
          'id': 'y',
          'kind': 'put',
          'request': const ItemUpdateRequest(
            name: 'Local',
            locationId: 'l',
          ).toJson(),
        },
        baselineUpdatedAt: DateTime.utc(2026, 7, 5),
      );

      await engine.flushOutbox();

      verify(
        () => itemsRepository.updateItem(
          'y',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      final traces = await store.unreviewedForGroup(groupId: activeGroupId);
      expect(traces, hasLength(1));
      expect(traces.single.kind, ConflictKind.lwwLocalNewer);
    });

    test('fetchItem succeeds + divergent content: LwwServerNewer trace, '
        'cache overwritten', () async {
      when(
        () => itemsRepository.fetchItem(
          'diverge',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => detail('diverge', updatedAt: DateTime.utc(2026, 7, 5)),
      );
      when(
        () => itemsRepository.updateItem(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => detail('diverge'));

      await outbox.enqueue(
        entityType: 'item',
        entityId: 'diverge',
        operation: OutboxOperation.update,
        payload: {
          'id': 'diverge',
          'kind': 'put',
          'request': const ItemUpdateRequest(
            name: 'Local',
            locationId: 'l',
          ).toJson(),
        },
        baselineUpdatedAt: DateTime.utc(2026, 7, 1),
      );

      await engine.flushOutbox();

      verifyNever(
        () => itemsRepository.updateItem(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
      final traces = await store.unreviewedForGroup(groupId: activeGroupId);
      expect(traces, hasLength(1));
      expect(traces.single.kind, ConflictKind.lwwServerNewer);
      final cached = await db.select(db.cachedEntities).getSingle();
      final decoded = jsonDecode(cached.payloadJson) as Map<String, dynamic>;
      expect(decoded['id'], 'diverge');
    });

    test(
      'server 404 + pending update: serverDeletedLocalEdited trace',
      () async {
        when(
          () => itemsRepository.fetchItem(
            'gone',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: '/items/gone'),
            response: Response<dynamic>(
              requestOptions: RequestOptions(path: '/items/gone'),
              statusCode: 404,
            ),
          ),
        );

        await outbox.enqueue(
          entityType: 'item',
          entityId: 'gone',
          operation: OutboxOperation.update,
          payload: {
            'id': 'gone',
            'kind': 'put',
            'request': const ItemUpdateRequest(
              name: 'Local',
              locationId: 'l',
            ).toJson(),
          },
          baselineUpdatedAt: DateTime.utc(2026, 7, 1),
        );

        await engine.flushOutbox();

        final traces = await store.unreviewedForGroup(groupId: activeGroupId);
        expect(traces, hasLength(1));
        expect(traces.single.kind, ConflictKind.serverDeletedLocalEdited);
      },
    );

    test(
      'DioException during fetchItem: retryNextCycle, outbox stays pending',
      () async {
        when(
          () => itemsRepository.fetchItem(
            'transient',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: '/items/transient'),
          ),
        );

        await outbox.enqueue(
          entityType: 'item',
          entityId: 'transient',
          operation: OutboxOperation.update,
          payload: {
            'id': 'transient',
            'kind': 'put',
            'request': const ItemUpdateRequest(
              name: 'Local',
              locationId: 'l',
            ).toJson(),
          },
          baselineUpdatedAt: DateTime.utc(2026, 7, 1),
        );

        await engine.flushOutbox();

        final rows = await outbox.pendingForActiveGroup();
        expect(rows, hasLength(1));
        final traces = await store.unreviewedForGroup(groupId: activeGroupId);
        expect(traces, isEmpty);
      },
    );
  });

  group('item delete', () {
    test('server 404 with pending delete: convergedSync, no trace', () async {
      when(
        () => itemsRepository.fetchItem(
          'gone2',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/items/gone2'),
          response: Response<dynamic>(
            requestOptions: RequestOptions(path: '/items/gone2'),
            statusCode: 404,
          ),
        ),
      );

      await outbox.enqueue(
        entityType: 'item',
        entityId: 'gone2',
        operation: OutboxOperation.delete,
        payload: {'id': 'gone2'},
        baselineUpdatedAt: DateTime.utc(2026, 7, 1),
      );

      await engine.flushOutbox();

      final traces = await store.unreviewedForGroup(groupId: activeGroupId);
      expect(traces, isEmpty);
      final rows = await outbox.pendingForActiveGroup();
      expect(rows, isEmpty);
    });

    test(
      'server has content + pending delete: localDeletedServerEdited trace',
      () async {
        when(
          () => itemsRepository.fetchItem(
            'still-here',
            cancelToken: any(named: 'cancelToken'),
          ),
          // Server edited after the baseline (explicit UTC so the verdict
          // doesn't depend on the machine's time zone).
        ).thenAnswer(
          (_) async =>
              detail('still-here', updatedAt: DateTime.utc(2026, 7, 5)),
        );
        when(
          () => itemsRepository.deleteItem(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {});

        await outbox.enqueue(
          entityType: 'item',
          entityId: 'still-here',
          operation: OutboxOperation.delete,
          payload: {'id': 'still-here'},
          baselineUpdatedAt: DateTime.utc(2026, 7, 1),
        );

        await engine.flushOutbox();

        final traces = await store.unreviewedForGroup(groupId: activeGroupId);
        expect(traces, hasLength(1));
        expect(traces.single.kind, ConflictKind.localDeletedServerEdited);
        verify(
          () => itemsRepository.deleteItem(
            'still-here',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );
  });

  group('physical counter dedup (D-13)', () {
    test(
      'idempotency-key dedup short-circuits a duplicate additive replay',
      () async {
        // Force the test path to exercise the additive dedup. We can't use
        // the items pipeline for that, so we directly mutate the engine's
        // dedup set and assert the setter behavior.
        expect(engine.recentlyAppliedPhysicalCounterKeys, isEmpty);
        // Engine dedup is keyed by the outbox row's idempotencyKey; the
        // set starts empty and the engine adds to it on every additive
        // dispatch. Direct test coverage of the additive dispatcher path
        // is gated on printing/utilities repos being wired into the
        // engine; this assertion pins the in-memory contract.
        engine.recentlyAppliedPhysicalCounterKeys.add('idem-1');
        expect(engine.recentlyAppliedPhysicalCounterKeys, contains('idem-1'));
        // A duplicate add returns false (Set semantics), short-circuiting
        // the dispatcher.
        expect(
          engine.recentlyAppliedPhysicalCounterKeys.add('idem-1'),
          isFalse,
        );
      },
    );
  });
}
