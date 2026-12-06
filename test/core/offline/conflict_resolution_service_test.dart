import 'dart:convert';
import 'dart:math';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/conflict_entity_specs.dart';
import 'package:hoomi_app/core/offline/conflict_record_store.dart';
import 'package:hoomi_app/core/offline/conflict_resolution_service.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/outbox_operation.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';

void main() {
  const groupId = 1;
  late AppDatabase db;
  late OutboxController outbox;
  late ConflictRecordStore store;
  late ConflictResolutionService service;
  var flushes = 0;

  setUp(() {
    flushes = 0;
    db = AppDatabase.forTesting(NativeDatabase.memory());
    store = ConflictRecordStore(db: db);
    outbox = OutboxController(
      db: db,
      activeGroupId: () => groupId,
      conflictStore: store,
      random: Random(11),
    );
    service = ConflictResolutionService(
      db: db,
      outbox: outbox,
      store: store,
      flush: () async => flushes++,
      clock: () => DateTime.utc(2026, 10, 21, 12),
    );
  });

  tearDown(() => db.close());

  Map<String, dynamic> serverItem({String name = 'Server name', int v = 7}) => {
    'id': 'a',
    'assetId': 'A-1',
    'name': name,
    'description': 'server desc',
    'quantity': 1,
    'location': {'id': 'loc-server', 'name': 'Garage'},
    'tags': <Object>[],
    'version': v,
  };

  Map<String, dynamic> myPayload() => {
    'id': 'a',
    'kind': 'put',
    'request': const ItemUpdateRequest(
      name: 'My name',
      description: 'my desc',
      locationId: 'loc-mine',
    ).toJson(),
  };

  /// Parks a conflicting update of item `a` (baseline 5, server now at 7)
  /// and returns its pending record.
  Future<ConflictRecordData> park({
    Map<String, dynamic>? current,
    OutboxOperation operation = OutboxOperation.update,
    ConflictKind kind = ConflictKind.versionConflict,
  }) async {
    final row = await outbox.enqueue(
      entityType: 'item',
      entityId: 'a',
      operation: operation,
      payload: operation == OutboxOperation.delete ? {'id': 'a'} : myPayload(),
      baselineVersion: 5,
    );
    await outbox.parkConflict(row, kind: kind, current: current);
    return (await store.pendingForGroup(groupId: groupId)).single;
  }

  Future<OutboxEntry> onlyRow() async =>
      (await db.select(db.outboxEntries).get()).single;

  Future<void> cache(String id, Map<String, dynamic> json) => db
      .into(db.cachedEntities)
      .insertOnConflictUpdate(
        CachedEntitiesCompanion.insert(
          id: '$groupId:item:$id',
          groupId: groupId,
          entityType: 'item',
          entityId: id,
          payloadJson: jsonEncode(json),
          updatedAt: 1,
        ),
      );

  test('keep mine: the parked row goes back in the queue on the server '
      'version, with a fresh idempotency key', () async {
    final record = await park(current: serverItem());
    final before = await onlyRow();

    await service.resolve(record, ConflictChoice.keepMine);

    final after = await onlyRow();
    expect(after.id, before.id, reason: 'same row, so ordering is kept');
    expect(after.status, 'pending');
    expect(after.baselineVersion, 7);
    expect(after.idempotencyKey, isNot(before.idempotencyKey));
    expect(jsonDecode(after.payloadJson), jsonDecode(before.payloadJson));
    final closed = (await store.byId(record.id))!;
    expect(closed.winner, 'local');
    expect(closed.isPending, isFalse);
    expect(closed.reviewedAt, isNotNull);
    expect(await store.pendingForGroup(groupId: groupId), isEmpty);
    expect(flushes, 1);
    expect(await outbox.pendingForActiveGroup(), hasLength(1));
  });

  test(
    'later writes of the entity are re-based past the resolved write',
    () async {
      final record = await park(current: serverItem());
      final later = await outbox.enqueue(
        entityType: 'item',
        entityId: 'a',
        operation: OutboxOperation.update,
        payload: myPayload(),
        baselineVersion: 5,
      );

      await service.resolve(record, ConflictChoice.keepMine);

      final rows = await db.select(db.outboxEntries).get();
      final laterRow = rows.firstWhere((r) => r.id == later.id);
      expect(laterRow.baselineVersion, 8, reason: 'server 7 + the kept write');
      expect(rows.firstWhere((r) => r.id != later.id).baselineVersion, 7);
      // FIFO order is unchanged: the resolved write is still first.
      final pending = await outbox.pendingForActiveGroup();
      expect(pending.map((r) => r.baselineVersion), [7, 8]);
    },
  );

  test('merge: fields picked as server come from the server copy, the rest '
      'stay mine', () async {
    final record = await park(current: serverItem());

    await service.resolve(
      record,
      ConflictChoice.merge,
      picks: {
        'name': ConflictPick.server,
        'description': ConflictPick.mine,
        'locationId': ConflictPick.server,
      },
    );

    final row = await onlyRow();
    expect(row.baselineVersion, 7);
    expect(row.status, 'pending');
    final request =
        (jsonDecode(row.payloadJson) as Map)['request'] as Map<String, dynamic>;
    expect(request['name'], 'Server name');
    expect(request['description'], 'my desc');
    expect(request['locationId'], 'loc-server');
    final closed = (await store.byId(record.id))!;
    expect(closed.winner, 'both');
  });

  test(
    'keep server: my write is dropped and the server copy is cached',
    () async {
      await cache('a', {'id': 'a', 'name': 'stale cache', 'version': 5});
      final record = await park(current: serverItem());

      await service.resolve(record, ConflictChoice.keepServer);

      expect(await db.select(db.outboxEntries).get(), isEmpty);
      final cached = await db.select(db.cachedEntities).getSingle();
      final json = jsonDecode(cached.payloadJson) as Map<String, dynamic>;
      expect(json['name'], 'Server name');
      expect(json['version'], 7);
      expect((await store.byId(record.id))!.winner, 'server');
    },
  );

  test('keep server re-bases the entity\'s later writes on the server '
      'version', () async {
    final record = await park(current: serverItem());
    final later = await outbox.enqueue(
      entityType: 'item',
      entityId: 'a',
      operation: OutboxOperation.update,
      payload: myPayload(),
      baselineVersion: 5,
    );

    await service.resolve(record, ConflictChoice.keepServer);

    final row = await onlyRow();
    expect(row.id, later.id);
    expect(row.baselineVersion, 7);
  });

  test('delete conflict, keep mine: the delete is re-queued on the server '
      'version', () async {
    final record = await park(
      current: serverItem(),
      operation: OutboxOperation.delete,
    );

    await service.resolve(record, ConflictChoice.keepMine);

    final row = await onlyRow();
    expect(row.operation, 'delete');
    expect(row.baselineVersion, 7);
    expect(row.status, 'pending');
  });

  test('deleted on server, recreate: the row becomes a create with a '
      'client id', () async {
    await cache('a', {'id': 'a', 'version': 5});
    final record = await park(kind: ConflictKind.serverDeletedLocalEdited);

    await service.resolve(record, ConflictChoice.recreate);

    final row = await onlyRow();
    expect(row.operation, 'create');
    expect(row.baselineVersion, isNull);
    expect(row.status, 'pending');
    final payload = jsonDecode(row.payloadJson) as Map<String, dynamic>;
    expect(payload['id'], startsWith('client-'));
    final request = payload['request'] as Map<String, dynamic>;
    expect(request['name'], 'My name');
    expect(request['locationId'], 'loc-mine');
    expect(request.containsKey('version'), isFalse);
    expect((await store.byId(record.id))!.winner, 'local');
    expect(await db.select(db.cachedEntities).get(), isEmpty);
  });

  test('deleted on server, discard: the write, its held followers and the '
      'cached row are dropped', () async {
    await cache('a', {'id': 'a', 'version': 5});
    final record = await park(kind: ConflictKind.serverDeletedLocalEdited);
    await outbox.enqueue(
      entityType: 'item',
      entityId: 'a',
      operation: OutboxOperation.update,
      payload: myPayload(),
      baselineVersion: 5,
    );

    await service.resolve(record, ConflictChoice.discard);

    expect(await db.select(db.outboxEntries).get(), isEmpty);
    expect(await db.select(db.cachedEntities).get(), isEmpty);
    expect((await store.byId(record.id))!.winner, 'server');
  });

  test('merge needs a live entity and an update', () async {
    final record = await park(kind: ConflictKind.serverDeletedLocalEdited);
    expect(
      () => service.resolve(record, ConflictChoice.merge),
      throwsStateError,
    );
  });

  test(
    'a conflict whose row vanished (purged) just closes the record',
    () async {
      final record = await park(current: serverItem());
      await db.delete(db.outboxEntries).go();

      await service.resolve(record, ConflictChoice.keepMine);

      expect((await store.byId(record.id))!.isPending, isFalse);
    },
  );
}
