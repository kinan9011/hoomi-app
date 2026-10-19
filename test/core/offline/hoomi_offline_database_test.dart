import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:path/path.dart' as p;

void main() {
  group('AppDatabase (in-memory)', () {
    late AppDatabase db;

    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
    });

    tearDown(() async {
      await db.close();
    });

    test('opens and exposes all five tables', () {
      expect(db.cachedEntities, isNotNull);
      expect(db.syncCursors, isNotNull);
      expect(db.outboxEntries, isNotNull);
      expect(db.conflictRecords, isNotNull);
      expect(db.attachmentUploadEntries, isNotNull);
      expect(db.schemaVersion, 6);
    });

    test('insert + read back a cached entity row', () async {
      await db
          .into(db.cachedEntities)
          .insert(
            CachedEntitiesCompanion.insert(
              id: 'row-1',
              groupId: 1,
              entityType: 'item',
              entityId: 'item-1',
              payloadJson: '{"id":"item-1","name":"Drill"}',
              updatedAt: 1700000000,
            ),
          );

      final rows = await db.select(db.cachedEntities).get();
      expect(rows, hasLength(1));
      expect(rows.single.id, 'row-1');
      expect(rows.single.groupId, 1);
      expect(rows.single.entityType, 'item');
      expect(rows.single.entityId, 'item-1');
      expect(rows.single.payloadJson, '{"id":"item-1","name":"Drill"}');
      expect(rows.single.deleted, 0);
    });

    test('insert + read back a sync cursor row', () async {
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

      final row = await (db.select(
        db.syncCursors,
      )..where((t) => t.key.equals('items:list:updated_since'))).getSingle();
      expect(row.groupId, 1);
      expect(row.value, '1700000000');
    });

    test(
      'insert + read back an outbox placeholder row (schemaVersion=2)',
      () async {
        await db
            .into(db.outboxEntries)
            .insert(
              OutboxEntriesCompanion.insert(
                id: 'outbox-1',
                groupId: 1,
                entityType: 'item',
                operation: 'create',
                payloadJson: '{"id":"item-1","name":"Drill"}',
                createdAt: 1700000000,
              ),
            );

        final row = await (db.select(
          db.outboxEntries,
        )..where((t) => t.id.equals('outbox-1'))).getSingle();
        expect(row.groupId, 1);
        expect(row.entityType, 'item');
        expect(row.operation, 'create');
        expect(row.attempts, 0);
      },
    );
  });

  group('AppDatabase (file-backed)', () {
    late AppDatabase db;
    late File dbFile;

    setUp(() {
      final dir = Directory.systemTemp.createTempSync('hoomi_offline_test_');
      dbFile = File(p.join(dir.path, 'hoomi.db'));
      db = AppDatabase.forTesting(NativeDatabase(dbFile));
    });

    tearDown(() async {
      await db.close();
      if (dbFile.existsSync()) dbFile.deleteSync();
    });

    test('WAL mode is enabled by the beforeOpen pragma', () async {
      final row = await db.customSelect('PRAGMA journal_mode').getSingle();
      expect(row.data.values.first, 'wal');
    });
  });
}
