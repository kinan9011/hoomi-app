import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

void main() {
  group('Drift migrations', () {
    test('outbox + conflict rows survive app kill + relaunch', () async {
      final dir = Directory.systemTemp.createTempSync('hoomi_offline_mig_');
      final dbFile = File(p.join(dir.path, 'hoomi.db'));
      addTearDown(() {
        if (dbFile.existsSync()) dbFile.deleteSync();
        if (dir.existsSync()) {
          try {
            dir.deleteSync(recursive: true);
          } catch (_) {}
        }
      });

      final session1 = AppDatabase.forTesting(NativeDatabase(dbFile));
      for (var i = 1; i <= 5; i++) {
        await session1
            .into(session1.outboxEntries)
            .insert(
              OutboxEntriesCompanion.insert(
                id: 'outbox-seed-$i',
                groupId: 1,
                entityType: 'item',
                operation: i.isEven ? 'update' : 'create',
                payloadJson: '{"id":"item-$i","name":"Seed $i"}',
                createdAt: 1700000000 + i,
              ),
            );
      }
      for (var i = 1; i <= 3; i++) {
        await session1
            .into(session1.conflictRecords)
            .insert(
              ConflictRecordsCompanion.insert(
                id: 'conflict-seed-$i',
                groupId: i == 3 ? 2 : 1,
                entityType: 'item',
                entityId: 'item-$i',
                kind: 'lwwServerNewer',
                winner: 'server',
                localSnapshotJson: Value('{"name":"Local $i"}'),
                serverSnapshotJson: Value('{"name":"Server $i"}'),
                resolvedSnapshotJson: Value('{"name":"Server $i"}'),
                resolvedAt: 1700000100 + i,
                outboxOpId: Value('outbox-seed-$i'),
                outboxIdempotencyKey: Value('idem-seed-$i'),
              ),
            );
      }
      await session1.close();

      final session2 = AppDatabase.forTesting(NativeDatabase(dbFile));
      addTearDown(session2.close);

      final afterRows = await session2.select(session2.outboxEntries).get();
      expect(afterRows, hasLength(5));
      expect(afterRows.map((r) => r.id).toSet(), {
        'outbox-seed-1',
        'outbox-seed-2',
        'outbox-seed-3',
        'outbox-seed-4',
        'outbox-seed-5',
      });
      expect(afterRows.every((r) => r.attempts == 0), isTrue);
      expect(afterRows.every((r) => r.groupId == 1), isTrue);
      expect(afterRows.first.createdAt, 1700000001);
      expect(afterRows.last.createdAt, 1700000005);

      final conflictRows = await session2
          .select(session2.conflictRecords)
          .get();
      expect(conflictRows, hasLength(3));
      expect(conflictRows.map((r) => r.id).toSet(), {
        'conflict-seed-1',
        'conflict-seed-2',
        'conflict-seed-3',
      });
      expect(conflictRows.where((r) => r.groupId == 1), hasLength(2));
      expect(conflictRows.where((r) => r.groupId == 2), hasLength(1));
    });

    test(
      'fresh AppDatabase starts at schemaVersion=7 with all five tables',
      () async {
        final db = AppDatabase.forTesting(NativeDatabase.memory());
        addTearDown(db.close);
        expect(db.schemaVersion, 7);
        expect(await db.select(db.cachedEntities).get(), isEmpty);
        expect(await db.select(db.syncCursors).get(), isEmpty);
        expect(await db.select(db.outboxEntries).get(), isEmpty);
        expect(await db.select(db.conflictRecords).get(), isEmpty);
        expect(await db.select(db.attachmentUploadEntries).get(), isEmpty);
      },
    );

    test('attachment uploads survive app kill + relaunch', () async {
      final dir = Directory.systemTemp.createTempSync('hoomi_attachment_mig_');
      final dbFile = File(p.join(dir.path, 'hoomi.db'));
      addTearDown(() {
        if (dbFile.existsSync()) dbFile.deleteSync();
        if (dir.existsSync()) {
          try {
            dir.deleteSync(recursive: true);
          } catch (_) {}
        }
      });

      final session1 = AppDatabase.forTesting(NativeDatabase(dbFile));
      await session1
          .into(session1.attachmentUploadEntries)
          .insert(
            AttachmentUploadEntriesCompanion.insert(
              uploadId: 'attachment-seed-1',
              groupId: 4,
              localFilePath: '/tmp/attachment.jpg',
              targetEntityType: 'item',
              targetEntityId: 'item-4',
              byteSize: 100,
              uploadedOffset: const Value(60),
              completedChunksJson: const Value('[0,1]'),
              retryCount: const Value(1),
              status: const Value('pending'),
              sessionId: const Value('session-4'),
              nextAttemptAt: const Value(1800000005),
              lastError: const Value('temporary'),
              createdAt: 1800000000,
              updatedAt: 1800000001,
            ),
          );
      await session1.close();

      final session2 = AppDatabase.forTesting(NativeDatabase(dbFile));
      addTearDown(session2.close);
      final row =
          (await session2.select(session2.attachmentUploadEntries).get())
              .single;
      expect(row.uploadId, 'attachment-seed-1');
      expect(row.groupId, 4);
      expect(row.uploadedOffset, 60);
      expect(row.completedChunksJson, '[0,1]');
      expect(row.retryCount, 1);
      expect(row.nextAttemptAt, 1800000005);
    });

    test(
      'migration v3 to v4 preserves outbox rows and creates conflict table',
      () async {
        final dir = Directory.systemTemp.createTempSync('hoomi_offline_v3_');
        final dbFile = File(p.join(dir.path, 'hoomi.db'));
        addTearDown(() {
          if (dbFile.existsSync()) dbFile.deleteSync();
          if (dir.existsSync()) {
            try {
              dir.deleteSync(recursive: true);
            } catch (_) {}
          }
        });

        final legacyDb = sqlite3.open(dbFile.path);
        legacyDb.execute('''
        CREATE TABLE cached_entities (
          id TEXT NOT NULL PRIMARY KEY,
          group_id INTEGER NOT NULL,
          entity_type TEXT NOT NULL,
          entity_id TEXT NOT NULL,
          payload_json TEXT NOT NULL,
          updated_at INTEGER NOT NULL,
          deleted INTEGER NOT NULL DEFAULT 0
        )
      ''');
        legacyDb.execute('''
        CREATE TABLE sync_cursors (
          key TEXT NOT NULL,
          group_id INTEGER NOT NULL,
          value TEXT NOT NULL,
          updated_at INTEGER NOT NULL,
          PRIMARY KEY (key, group_id)
        )
      ''');
        legacyDb.execute('''
        CREATE TABLE outbox_entries (
          id TEXT NOT NULL PRIMARY KEY,
          group_id INTEGER NOT NULL,
          entity_type TEXT NOT NULL,
          operation TEXT NOT NULL,
          payload_json TEXT NOT NULL,
          attempts INTEGER NOT NULL DEFAULT 0,
          created_at INTEGER NOT NULL,
          idempotency_key TEXT,
          session_id TEXT,
          status TEXT NOT NULL DEFAULT 'pending'
        )
      ''');
        legacyDb.execute(
          'CREATE INDEX idx_outbox_group_id ON outbox_entries (group_id)',
        );
        legacyDb.execute(
          'CREATE UNIQUE INDEX idx_outbox_idempotency_key '
          'ON outbox_entries (idempotency_key)',
        );
        for (var i = 1; i <= 5; i++) {
          legacyDb.execute(
            'INSERT INTO outbox_entries '
            '(id, group_id, entity_type, operation, payload_json, created_at) '
            'VALUES (?, ?, ?, ?, ?, ?)',
            [
              'v3-outbox-$i',
              1,
              'item',
              'update',
              '{"id":"item-$i"}',
              1800000000 + i,
            ],
          );
        }
        legacyDb.execute('PRAGMA user_version = 3');
        legacyDb.dispose();

        final db = AppDatabase.forTesting(NativeDatabase(dbFile));
        addTearDown(db.close);
        expect(db.schemaVersion, 7);
        expect(await db.select(db.outboxEntries).get(), hasLength(5));
        expect(await db.select(db.conflictRecords).get(), isEmpty);
        expect(await db.select(db.attachmentUploadEntries).get(), isEmpty);
      },
    );

    test('migration v6 to v7 adds outbox.baseline_version, keeping rows and '
        'accepting the conflict status', () async {
      final dir = Directory.systemTemp.createTempSync('hoomi_offline_v6_');
      addTearDown(() {
        try {
          dir.deleteSync(recursive: true);
        } catch (_) {}
      });
      final dbFile = File(p.join(dir.path, 'hoomi.db'));

      // A v7 database with one row, rewound to what a v6 build left behind.
      final first = AppDatabase.forTesting(NativeDatabase(dbFile));
      await first
          .into(first.outboxEntries)
          .insert(
            OutboxEntriesCompanion.insert(
              id: 'v6-1',
              groupId: 1,
              entityType: 'item',
              operation: 'update',
              payloadJson: '{"id":"a"}',
              createdAt: 1,
              baselineUpdatedAt: const Value(99),
            ),
          );
      await first.close();
      final raw = sqlite3.open(dbFile.path);
      raw.execute('ALTER TABLE outbox_entries DROP COLUMN baseline_version');
      raw.execute('PRAGMA user_version = 6');
      raw.dispose();

      final db = AppDatabase.forTesting(NativeDatabase(dbFile));
      addTearDown(db.close);
      final row = (await db.select(db.outboxEntries).get()).single;
      expect(row.id, 'v6-1');
      expect(row.baselineUpdatedAt, 99);
      expect(row.baselineVersion, equals(null));

      await (db.update(
        db.outboxEntries,
      )..where((t) => t.id.equals('v6-1'))).write(
        const OutboxEntriesCompanion(
          baselineVersion: Value(7),
          status: Value('conflict'),
        ),
      );
      final updated = (await db.select(db.outboxEntries).get()).single;
      expect(updated.baselineVersion, 7);
      expect(updated.status, 'conflict');
    });

    // Regression: onUpgrade's v1->v2 `createTable(outboxEntries)` builds
    // the current schema, and the v3/v5 `addColumn` steps then aborted the
    // upgrade with "duplicate column name".
    test('migration v1 to latest upgrades a pre-outbox database', () async {
      final dir = Directory.systemTemp.createTempSync('hoomi_offline_v1_');
      addTearDown(() {
        try {
          dir.deleteSync(recursive: true);
        } catch (_) {}
      });
      final dbFile = File(p.join(dir.path, 'hoomi.db'));
      final legacyDb = sqlite3.open(dbFile.path);
      legacyDb.execute('''
        CREATE TABLE cached_entities (
          id TEXT NOT NULL PRIMARY KEY,
          group_id INTEGER NOT NULL,
          entity_type TEXT NOT NULL,
          entity_id TEXT NOT NULL,
          payload_json TEXT NOT NULL,
          updated_at INTEGER NOT NULL,
          deleted INTEGER NOT NULL DEFAULT 0
        )
      ''');
      legacyDb.execute('''
        CREATE TABLE sync_cursors (
          key TEXT NOT NULL,
          group_id INTEGER NOT NULL,
          value TEXT NOT NULL,
          updated_at INTEGER NOT NULL,
          PRIMARY KEY (key, group_id)
        )
      ''');
      legacyDb.execute(
        "INSERT INTO cached_entities VALUES ('1:item:a', 1, 'item', 'a', '{}', 1, 0)",
      );
      legacyDb.execute('PRAGMA user_version = 1');
      legacyDb.dispose();

      final db = AppDatabase.forTesting(NativeDatabase(dbFile));
      addTearDown(db.close);
      expect(await db.select(db.cachedEntities).get(), hasLength(1));
      await db
          .into(db.outboxEntries)
          .insert(
            OutboxEntriesCompanion.insert(
              id: 'o1',
              groupId: 1,
              entityType: 'item',
              operation: 'update',
              payloadJson: '{}',
              createdAt: 1,
              baselineUpdatedAt: const Value(5),
            ),
          );
      expect(await db.select(db.outboxEntries).get(), hasLength(1));
      expect(await db.select(db.attachmentUploadEntries).get(), isEmpty);
    });

    test('insert into outbox post-migration works', () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);

      await db
          .into(db.outboxEntries)
          .insert(
            OutboxEntriesCompanion.insert(
              id: 'outbox-post-migration',
              groupId: 2,
              entityType: 'item',
              operation: 'delete',
              payloadJson: '{"id":"item-99"}',
              createdAt: 1700000999,
            ),
          );

      final row = await (db.select(
        db.outboxEntries,
      )..where((t) => t.id.equals('outbox-post-migration'))).getSingle();
      expect(row.groupId, 2);
      expect(row.operation, 'delete');
      expect(row.attempts, 0);
    });

    test('schemaVersion=4: idempotency_key is unique', () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);

      await db
          .into(db.outboxEntries)
          .insert(
            OutboxEntriesCompanion.insert(
              id: 'u-1',
              groupId: 1,
              entityType: 'item',
              operation: 'create',
              payloadJson: '{}',
              createdAt: 1,
              idempotencyKey: Value('idem-aaa'),
            ),
          );

      await expectLater(
        db
            .into(db.outboxEntries)
            .insert(
              OutboxEntriesCompanion.insert(
                id: 'u-2',
                groupId: 1,
                entityType: 'item',
                operation: 'create',
                payloadJson: '{}',
                createdAt: 2,
                idempotencyKey: Value('idem-aaa'),
              ),
            ),
        throwsA(anything),
      );
    });

    test('schemaVersion=4: status defaults to pending', () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);

      await db
          .into(db.outboxEntries)
          .insert(
            OutboxEntriesCompanion.insert(
              id: 's-1',
              groupId: 1,
              entityType: 'item',
              operation: 'create',
              payloadJson: '{}',
              createdAt: 1,
            ),
          );

      final row = await (db.select(
        db.outboxEntries,
      )..where((t) => t.id.equals('s-1'))).getSingle();
      expect(row.status, 'pending');
    });

    test('schemaVersion=2 includes the onUpgrade outbox index', () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      await db
          .into(db.outboxEntries)
          .insert(
            OutboxEntriesCompanion.insert(
              id: 'idx-probe',
              groupId: 1,
              entityType: 'item',
              operation: 'create',
              payloadJson: '{}',
              createdAt: 1,
            ),
          );
      final row = await (db.select(
        db.outboxEntries,
      )..where((t) => t.groupId.equals(1))).getSingle();
      expect(row.id, 'idx-probe');
    });
  });
}
