import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/conflict_record_store.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';

void main() {
  group('ConflictRecordStore', () {
    late AppDatabase db;
    late ConflictRecordStore store;

    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      store = ConflictRecordStore(db: db);
    });

    tearDown(() async {
      await db.close();
    });

    ConflictRecordData makeRecord({
      required String id,
      required int groupId,
      required String entityId,
      ConflictKind kind = ConflictKind.lwwServerNewer,
    }) {
      return ConflictRecordData(
        id: id,
        groupId: groupId,
        entityType: 'item',
        entityId: entityId,
        kind: kind,
        winner: 'server',
        localSnapshotJson: '{"name":"Local"}',
        serverSnapshotJson: '{"name":"Server"}',
        resolvedSnapshotJson: '{"name":"Server"}',
        resolvedAt: DateTime.utc(2026, 7, 25, 12),
        outboxOpId: 'outbox-$id',
        outboxIdempotencyKey: 'idem-$id',
      );
    }

    test('recordConflict persists a row round-trip', () async {
      await store.recordConflict(
        record: makeRecord(id: 'cr-1', groupId: 1, entityId: 'item-1'),
      );

      final rows = await store.unreviewedForGroup(groupId: 1);
      expect(rows, hasLength(1));
      final row = rows.single;
      expect(row.id, 'cr-1');
      expect(row.kind, ConflictKind.lwwServerNewer);
      expect(row.winner, 'server');
      expect(row.serverSnapshotJson, '{"name":"Server"}');
      expect(row.reviewedAt, isNull);
    });

    test('recordConflict is idempotent on duplicate id', () async {
      await store.recordConflict(
        record: makeRecord(id: 'cr-dup', groupId: 1, entityId: 'item-1'),
      );
      await store.recordConflict(
        record: makeRecord(id: 'cr-dup', groupId: 1, entityId: 'item-1'),
      );

      final rows = await db.select(db.conflictRecords).get();
      expect(rows, hasLength(1));
    });

    test('markReviewed sets reviewedAt without deleting the row', () async {
      await store.recordConflict(
        record: makeRecord(id: 'cr-mark', groupId: 1, entityId: 'item-1'),
      );
      final reviewedAt = DateTime.utc(2026, 7, 25, 13);
      await store.markReviewed(id: 'cr-mark', reviewedAt: reviewedAt);

      final all = await db.select(db.conflictRecords).get();
      expect(all, hasLength(1));
      expect(all.single.reviewedAt, reviewedAt.millisecondsSinceEpoch);
      expect(
        await store.unreviewedForGroup(groupId: 1),
        isEmpty,
      );
    });

    test('unreviewedForGroup scopes by group and reviewedAt', () async {
      await store.recordConflict(
        record: makeRecord(id: 'cr-g1', groupId: 1, entityId: 'item-1'),
      );
      await store.recordConflict(
        record: makeRecord(id: 'cr-g2', groupId: 2, entityId: 'item-2'),
      );
      await store.markReviewed(
        id: 'cr-g1',
        reviewedAt: DateTime.utc(2026, 7, 25, 14),
      );

      final group1 = await store.unreviewedForGroup(groupId: 1);
      expect(group1, isEmpty);
      final group2 = await store.unreviewedForGroup(groupId: 2);
      expect(group2, hasLength(1));
      expect(group2.single.id, 'cr-g2');
    });

    test('unreviewedForEntity scopes by group and entity tuple', () async {
      await store.recordConflict(
        record: makeRecord(id: 'cr-entity-1', groupId: 1, entityId: 'item-7'),
      );
      await store.recordConflict(
        record: makeRecord(id: 'cr-entity-2', groupId: 1, entityId: 'item-8'),
      );

      final rows = await store.unreviewedForEntity(
        groupId: 1,
        entityType: 'item',
        entityId: 'item-7',
      );
      expect(rows, hasLength(1));
      expect(rows.single.id, 'cr-entity-1');
    });

    test('ConflictRecordData.fromRow round-trips every snapshot field', () {
      final row = ConflictRecord(
        id: 'cr-rt',
        groupId: 1,
        entityType: 'item',
        entityId: 'item-1',
        kind: 'additiveMerge',
        winner: 'both',
        localSnapshotJson: '{"value":80}',
        serverSnapshotJson: '{"value":100}',
        resolvedSnapshotJson: '{"value":85}',
        resolvedAt: 1700000200,
        outboxOpId: 'outbox-rt',
        outboxIdempotencyKey: 'idem-rt',
        reviewedAt: null,
      );
      final record = ConflictRecordData.fromRow(row);
      expect(record.kind, ConflictKind.additiveMerge);
      expect(record.winner, 'both');
      expect(record.localSnapshotJson, '{"value":80}');
      expect(record.serverSnapshotJson, '{"value":100}');
      expect(record.resolvedSnapshotJson, '{"value":85}');
      expect(record.outboxOpId, 'outbox-rt');
      expect(record.outboxIdempotencyKey, 'idem-rt');
      expect(record.reviewedAt, isNull);
    });
  });
}
