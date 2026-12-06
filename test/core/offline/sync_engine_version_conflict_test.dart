import 'dart:convert';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show OrderingTerm, Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/offline/conflict_record_store.dart';
import 'package:hoomi_app/core/offline/conflict_resolver.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/outbox_operation.dart';
import 'package:hoomi_app/core/offline/sync_engine.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/templates/data/templates_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

class _MockTemplatesRepository extends Mock implements TemplatesRepository {}

class _FakeItemUpdateRequest extends Fake implements ItemUpdateRequest {}

class _FakeTemplateUpdateBody extends Fake implements TemplateUpdateBody {}

/// The backend's stale-write rejection, as the Dio error interceptor maps it.
ConflictException versionConflict(Map<String, dynamic> current) =>
    ConflictException(
      message: 'version conflict',
      code: 'version_conflict',
      details: {
        'error': 'version conflict',
        'code': 'version_conflict',
        'current': current,
      },
    );

ItemDetail detail(String id, {int? version}) => ItemDetail(
  id: id,
  assetId: 'A-$id',
  name: 'Item $id',
  quantity: 1,
  createdAt: DateTime(2026, 7, 1),
  updatedAt: DateTime(2026, 7, 1),
  version: version,
);

Map<String, dynamic> updatePayload(String id, String name) => {
  'id': id,
  'kind': 'put',
  'request': ItemUpdateRequest(name: name, locationId: 'l').toJson(),
};

void main() {
  setUpAll(() {
    registerFallbackValue(_FakeItemUpdateRequest());
    registerFallbackValue(_FakeTemplateUpdateBody());
  });

  const groupId = 1;
  late AppDatabase db;
  late OutboxController outbox;
  late _MockItemsRepository items;
  late _MockTemplatesRepository templates;
  late ConflictRecordStore store;
  late SyncEngine engine;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    items = _MockItemsRepository();
    templates = _MockTemplatesRepository();
    store = ConflictRecordStore(db: db);
    outbox = OutboxController(
      db: db,
      activeGroupId: () => groupId,
      random: Random(3),
    );
    engine = SyncEngine(
      itemsRepository: items,
      templatesRepository: templates,
      outbox: outbox,
      activeGroupId: () => groupId,
      db: db,
      resolver: ConflictResolver(),
      conflictStore: store,
    );
  });

  tearDown(() async {
    engine.dispose();
    await db.close();
  });

  void stubUpdate(String id, Future<ItemDetail> Function() answer) {
    when(
      () => items.updateItem(id, any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) => answer());
  }

  group('409 version_conflict', () {
    test('parks only that row, records the conflict with the server copy, '
        'keeps flushing other entities and holds the same entity', () async {
      final current = detail('a', version: 7).toJson();
      stubUpdate('a', () async => throw versionConflict(current));
      stubUpdate('b', () async => detail('b', version: 2));

      final first = await outbox.enqueue(
        entityType: 'item',
        entityId: 'a',
        operation: OutboxOperation.update,
        payload: updatePayload('a', 'A mine'),
        baselineVersion: 5,
      );
      // Same entity, queued behind the conflicting row: must be held.
      await outbox.enqueue(
        entityType: 'item',
        entityId: 'a',
        operation: OutboxOperation.update,
        payload: updatePayload('a', 'A mine 2'),
        baselineVersion: 5,
      );
      // Another entity: must still go out.
      await outbox.enqueue(
        entityType: 'item',
        entityId: 'b',
        operation: OutboxOperation.update,
        payload: updatePayload('b', 'B mine'),
        baselineVersion: 1,
      );

      await engine.flushOutbox();

      // Row parked as conflict (not failed), with a pending record.
      final parked = await outbox.conflictsForActiveGroup();
      expect(parked.map((r) => r.id), [first.id]);
      expect(await outbox.failedForActiveGroup(), isEmpty);
      final records = await store.pendingForGroup(groupId: groupId);
      expect(records, hasLength(1));
      expect(records.single.kind, ConflictKind.versionConflict);
      expect(records.single.isPending, isTrue);
      expect(records.single.entityId, 'a');
      expect(records.single.outboxOpId, first.id);
      expect(
        (jsonDecode(records.single.serverSnapshotJson!)
            as Map<String, dynamic>)['version'],
        7,
      );
      final local =
          jsonDecode(records.single.localSnapshotJson!) as Map<String, dynamic>;
      expect(local['operation'], 'update');
      expect((local['request'] as Map)['name'], 'A mine');

      // 'b' flushed; the second 'a' write is still waiting, never sent.
      verify(
        () => items.updateItem(
          'b',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      verify(
        () => items.updateItem(
          'a',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      final pending = await outbox.pendingForActiveGroup();
      expect(pending, isEmpty, reason: 'held rows are not offered to a flush');
      final rows = await db.select(db.outboxEntries).get();
      expect(rows.where((r) => r.status == 'pending'), hasLength(1));
      expect(rows.where((r) => r.status == 'conflict'), hasLength(1));
      expect(rows.where((r) => r.status == 'synced'), hasLength(1));
      // The error banner must not show: it is a conflict, not a failure.
      expect(engine.lastError.value, isNull);
    });

    test('a raw DioException 409 is recognised too', () async {
      stubUpdate('a', () async {
        throw DioException(
          requestOptions: RequestOptions(path: '/items/a'),
          response: Response<dynamic>(
            requestOptions: RequestOptions(path: '/items/a'),
            statusCode: 409,
            data: {
              'code': 'version_conflict',
              'current': detail('a', version: 9).toJson(),
            },
          ),
        );
      });
      await outbox.enqueue(
        entityType: 'item',
        entityId: 'a',
        operation: OutboxOperation.update,
        payload: updatePayload('a', 'Mine'),
        baselineVersion: 1,
      );

      await engine.flushOutbox();

      expect(await store.pendingForGroup(groupId: groupId), hasLength(1));
      expect(await outbox.conflictsForActiveGroup(), hasLength(1));
    });

    test('a delete that hits a version conflict is parked too', () async {
      when(
        () => items.deleteItem('a', cancelToken: any(named: 'cancelToken')),
      ).thenThrow(versionConflict(detail('a', version: 3).toJson()));
      await outbox.enqueue(
        entityType: 'item',
        entityId: 'a',
        operation: OutboxOperation.delete,
        payload: {'id': 'a'},
        baselineVersion: 2,
      );

      await engine.flushOutbox();

      final record = (await store.pendingForGroup(groupId: groupId)).single;
      expect(record.kind, ConflictKind.versionConflict);
      expect(
        (jsonDecode(record.localSnapshotJson!) as Map)['operation'],
        'delete',
      );
    });

    test('works for other entity types (templates)', () async {
      when(
        () => templates.updateTemplate(
          'tpl',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        versionConflict({'id': 'tpl', 'name': 'Server', 'version': 4}),
      );
      await outbox.enqueue(
        entityType: 'template',
        entityId: 'tpl',
        operation: OutboxOperation.update,
        payload: {
          'id': 'tpl',
          'request': const TemplateUpdateBody(name: 'Mine').toJson(),
        },
        baselineVersion: 3,
      );

      await engine.flushOutbox();

      final record = (await store.pendingForGroup(groupId: groupId)).single;
      expect(record.entityType, 'template');
      expect(record.kind, ConflictKind.versionConflict);
    });

    test('a 409 that is not a version conflict still fails the row', () async {
      stubUpdate(
        'a',
        () async => throw const ConflictException(
          message: 'duplicate',
          code: 'duplicate_item',
        ),
      );
      await outbox.enqueue(
        entityType: 'item',
        entityId: 'a',
        operation: OutboxOperation.update,
        payload: updatePayload('a', 'Mine'),
        baselineVersion: 1,
      );

      await engine.flushOutbox();

      expect(await outbox.failedForActiveGroup(), hasLength(1));
      expect(await store.pendingForGroup(groupId: groupId), isEmpty);
    });
  });

  group('sequential own writes', () {
    test(
      'a synced update advances the next queued write and the cached '
      'version, so two offline edits do not conflict with each other',
      () async {
        await db
            .into(db.cachedEntities)
            .insert(
              CachedEntitiesCompanion.insert(
                id: '$groupId:item:a',
                groupId: groupId,
                entityType: 'item',
                entityId: 'a',
                payloadJson: jsonEncode({'id': 'a', 'version': 5}),
                updatedAt: 1,
              ),
            );
        // Both edits were queued against version 5.
        for (final name in ['first', 'second']) {
          await outbox.enqueue(
            entityType: 'item',
            entityId: 'a',
            operation: OutboxOperation.update,
            payload: updatePayload('a', name),
            baselineVersion: 5,
          );
        }

        var call = 0;
        stubUpdate('a', () async => detail('a', version: 5 + ++call));

        await engine.flushOutbox();

        expect(call, 2);
        // The second write ran against version 6, the one the first produced.
        final synced =
            await (db.select(db.outboxEntries)
                  ..where((t) => t.status.equals('synced'))
                  ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
                .get();
        expect(synced.map((r) => r.baselineVersion), [5, 6]);
        final cached = await db.select(db.cachedEntities).getSingle();
        expect((jsonDecode(cached.payloadJson) as Map)['version'], 7);
        expect(await store.pendingForGroup(groupId: groupId), isEmpty);
      },
    );

    test('markSynced bumps a matching cached version only', () async {
      await db
          .into(db.cachedEntities)
          .insert(
            CachedEntitiesCompanion.insert(
              id: '$groupId:item:a',
              groupId: groupId,
              entityType: 'item',
              entityId: 'a',
              payloadJson: jsonEncode({'id': 'a', 'version': 9}),
              updatedAt: 1,
            ),
          );
      final stale = await outbox.enqueue(
        entityType: 'item',
        entityId: 'a',
        operation: OutboxOperation.update,
        payload: updatePayload('a', 'x'),
        baselineVersion: 5,
      );
      await outbox.markSynced(stale.id);
      final cached = await db.select(db.cachedEntities).getSingle();
      expect((jsonDecode(cached.payloadJson) as Map)['version'], 9);
    });
  });

  group('direct (online) dispatch', () {
    test('a version conflict is parked, not discarded, and rethrown', () async {
      final guarded = OutboxController(
        db: db,
        activeGroupId: () => groupId,
        conflictStore: store,
        random: Random(5),
      );
      final record = await guarded.enqueue(
        entityType: 'item',
        entityId: 'a',
        operation: OutboxOperation.update,
        payload: updatePayload('a', 'Mine'),
        baselineVersion: 1,
      );

      await expectLater(
        guarded.dispatch<void>(
          record,
          () async => throw versionConflict(detail('a', version: 2).toJson()),
        ),
        throwsA(isA<ConflictException>()),
      );

      expect(await guarded.conflictsForActiveGroup(), hasLength(1));
      expect(await store.pendingForGroup(groupId: groupId), hasLength(1));
    });

    test('any other rejection is still discarded', () async {
      final record = await outbox.enqueue(
        entityType: 'item',
        entityId: 'a',
        operation: OutboxOperation.update,
        payload: updatePayload('a', 'Mine'),
        baselineVersion: 1,
      );
      await expectLater(
        outbox.dispatch<void>(
          record,
          () async => throw const ValidationException(message: 'bad'),
        ),
        throwsA(isA<ValidationException>()),
      );
      expect(await db.select(db.outboxEntries).get(), isEmpty);
    });
  });

  test('rows queued before this build (no baseline) keep the old '
      'permanent-failure handling for a 404', () async {
    stubUpdate('a', () async => throw const NotFoundException(message: 'x'));
    await db
        .into(db.outboxEntries)
        .insert(
          OutboxEntriesCompanion.insert(
            id: 'legacy',
            groupId: groupId,
            entityType: 'item',
            operation: 'update',
            payloadJson: jsonEncode(updatePayload('a', 'Mine')),
            createdAt: 1,
            idempotencyKey: const Value('idem-legacy'),
          ),
        );

    await engine.flushOutbox();

    expect(await outbox.failedForActiveGroup(), hasLength(1));
  });
}
