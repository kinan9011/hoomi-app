import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';

/// Proves the no-cross-group-leakage invariant: seeding two groups' data
/// and asserting queries scoped to group A return only group A rows.
void main() {
  group('group_id isolation', () {
    late AppDatabase db;

    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
    });

    tearDown(() async {
      await db.close();
    });

    test('queries scoped to group 1 return only group 1 rows', () async {
      for (var i = 0; i < 10; i++) {
        await db
            .into(db.cachedEntities)
            .insert(
              CachedEntitiesCompanion.insert(
                id: 'g1-row-$i',
                groupId: 1,
                entityType: 'item',
                entityId: 'item-$i',
                payloadJson: '{"i":$i}',
                updatedAt: 1700000000 + i,
              ),
            );
      }
      for (var i = 0; i < 10; i++) {
        await db
            .into(db.cachedEntities)
            .insert(
              CachedEntitiesCompanion.insert(
                id: 'g2-row-$i',
                groupId: 2,
                entityType: 'item',
                entityId: 'item-$i',
                payloadJson: '{"i":$i}',
                updatedAt: 1700000000 + i,
              ),
            );
      }

      final group1Rows = await (db.select(
        db.cachedEntities,
      )..where((t) => t.groupId.equals(1))).get();
      expect(group1Rows, hasLength(10));
      expect(group1Rows.every((r) => r.groupId == 1), isTrue);
      expect(group1Rows.every((r) => r.id.startsWith('g1-')), isTrue);

      final group2Rows = await (db.select(
        db.cachedEntities,
      )..where((t) => t.groupId.equals(2))).get();
      expect(group2Rows, hasLength(10));
      expect(group2Rows.every((r) => r.groupId == 2), isTrue);
      expect(group2Rows.every((r) => r.id.startsWith('g2-')), isTrue);
    });

    test('queries scoped to group_id work on sync_cursors', () async {
      await db
          .into(db.syncCursors)
          .insert(
            SyncCursorsCompanion.insert(
              key: 'items:list:updated_since',
              groupId: 1,
              value: '1700000000',
              updatedAt: 1700000000,
            ),
          );
      await db
          .into(db.syncCursors)
          .insert(
            SyncCursorsCompanion.insert(
              key: 'items:list:updated_since',
              groupId: 2,
              value: '1700000099',
              updatedAt: 1700000099,
            ),
          );

      final group1Cursor = await (db.select(
        db.syncCursors,
      )..where((t) => t.groupId.equals(1))).getSingle();
      expect(group1Cursor.value, '1700000000');

      final group2Cursor = await (db.select(
        db.syncCursors,
      )..where((t) => t.groupId.equals(2))).getSingle();
      expect(group2Cursor.value, '1700000099');
    });

    test('queries scoped to group_id work on outbox_entries', () async {
      for (var i = 0; i < 3; i++) {
        await db
            .into(db.outboxEntries)
            .insert(
              OutboxEntriesCompanion.insert(
                id: 'g1-outbox-$i',
                groupId: 1,
                entityType: 'item',
                operation: 'create',
                payloadJson: '{}',
                createdAt: 1700000000 + i,
              ),
            );
      }
      for (var i = 0; i < 5; i++) {
        await db
            .into(db.outboxEntries)
            .insert(
              OutboxEntriesCompanion.insert(
                id: 'g2-outbox-$i',
                groupId: 2,
                entityType: 'item',
                operation: 'update',
                payloadJson: '{}',
                createdAt: 1700000000 + i,
              ),
            );
      }

      final group1Outbox = await (db.select(
        db.outboxEntries,
      )..where((t) => t.groupId.equals(1))).get();
      expect(group1Outbox, hasLength(3));
      expect(group1Outbox.every((r) => r.groupId == 1), isTrue);

      final group2Outbox = await (db.select(
        db.outboxEntries,
      )..where((t) => t.groupId.equals(2))).get();
      expect(group2Outbox, hasLength(5));
      expect(group2Outbox.every((r) => r.groupId == 2), isTrue);
    });
  });
}
