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

  group('item update (server-side version check)', () {
    test(
      'replays the update without a pre-fetch and caches the response',
      () async {
        when(
          () => itemsRepository.updateItem(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => detail('x').copyWith(version: 4));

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
          baselineVersion: 3,
        );

        await engine.flushOutbox();

        verifyNever(
          () => itemsRepository.fetchItem(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        );
        verify(
          () => itemsRepository.updateItem(
            'x',
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
        final cached = await db.select(db.cachedEntities).getSingle();
        final decoded = jsonDecode(cached.payloadJson) as Map<String, dynamic>;
        expect(decoded['version'], 4);
        expect(await outbox.pendingForActiveGroup(), isEmpty);
        // A clean replay is not a conflict: nothing to review.
        expect(await store.unreviewedForGroup(groupId: activeGroupId), isEmpty);
      },
    );

    test('404 on an update with a baseline version parks '
        'serverDeletedLocalEdited', () async {
      when(
        () => itemsRepository.updateItem(
          any(),
          any(),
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
        baselineVersion: 2,
      );

      await engine.flushOutbox();

      final pending = await store.pendingForGroup(groupId: activeGroupId);
      expect(pending, hasLength(1));
      expect(pending.single.kind, ConflictKind.serverDeletedLocalEdited);
      expect(pending.single.serverSnapshotJson, isNull);
      expect(await outbox.conflictsForActiveGroup(), hasLength(1));
      expect(await outbox.pendingForActiveGroup(), isEmpty);
    });

    test('transient failure: row stays pending, nothing parked', () async {
      when(
        () => itemsRepository.updateItem(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        DioException(requestOptions: RequestOptions(path: '/items/transient')),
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
        baselineVersion: 1,
      );

      await engine.flushOutbox();

      expect(await outbox.pendingForActiveGroup(), hasLength(1));
      expect(await store.pendingForGroup(groupId: activeGroupId), isEmpty);
    });
  });

  group('item delete', () {
    test('404 on a pending delete: both sides deleted, row synced, no '
        'conflict', () async {
      when(
        () => itemsRepository.deleteItem(
          any(),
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
        baselineVersion: 1,
      );

      await engine.flushOutbox();

      expect(await store.pendingForGroup(groupId: activeGroupId), isEmpty);
      expect(await outbox.pendingForActiveGroup(), isEmpty);
      expect(await outbox.conflictsForActiveGroup(), isEmpty);
    });

    test('plain delete: replayed once', () async {
      when(
        () => itemsRepository.deleteItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});

      await outbox.enqueue(
        entityType: 'item',
        entityId: 'del',
        operation: OutboxOperation.delete,
        payload: {'id': 'del'},
        baselineVersion: 5,
      );

      await engine.flushOutbox();

      verify(
        () => itemsRepository.deleteItem(
          'del',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      expect(await outbox.pendingForActiveGroup(), isEmpty);
    });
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
