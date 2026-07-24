import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'hoomi_offline_database.g.dart';

/// Persisted cache row: a single JSON-encoded entity for any feature module.
///
/// `group_id` is the cross-cutting tenancy key — every row carries one, and
/// every query path is scoped to a `group_id`. This is the foundation for the
/// v8.0 offline-mode workstream (Phases 158-163).
class CachedEntities extends Table {
  TextColumn get id => text()();
  IntColumn get groupId => integer().named('group_id')();
  TextColumn get entityType => text().named('entity_type')();
  TextColumn get entityId => text().named('entity_id')();
  TextColumn get payloadJson => text().named('payload_json')();
  IntColumn get updatedAt => integer().named('updated_at')();
  IntColumn get deleted =>
      integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Key-value sync cursor store: per-group last-known `updated_since` /
/// last-seen remote id. The `key` column is the cursor name
/// (e.g. `items:list:updated_since`); `group_id` scopes it.
class SyncCursors extends Table {
  TextColumn get key => text()();
  IntColumn get groupId => integer().named('group_id')();
  TextColumn get value => text()();
  IntColumn get updatedAt => integer().named('updated_at')();

  @override
  Set<Column<Object>> get primaryKey => {key, groupId};
}

/// Outbox table. Phase 159 wires the outbox controller and queue semantics
/// on top of the v2 placeholder. Columns `idempotency_key`, `session_id`,
/// and `status` were added in v3.
class OutboxEntries extends Table {
  TextColumn get id => text()();
  IntColumn get groupId => integer().named('group_id')();
  TextColumn get entityType => text().named('entity_type')();
  TextColumn get operation => text()();
  TextColumn get payloadJson => text().named('payload_json')();
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  IntColumn get createdAt => integer().named('created_at')();
  TextColumn get idempotencyKey => text().named('idempotency_key').nullable()();
  TextColumn get sessionId => text().named('session_id').nullable()();
  TextColumn get status => text().withDefault(const Constant('pending'))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

LazyDatabase _openConnection(String filename) {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, filename));
    return NativeDatabase.createInBackground(file);
  });
}

@DriftDatabase(tables: [CachedEntities, SyncCursors, OutboxEntries])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection('hoomi_offline.db'));

  /// Test-only constructor. Allows injecting an in-memory connection.
  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await customStatement(
        'CREATE INDEX IF NOT EXISTS idx_outbox_group_id '
        'ON outbox_entries (group_id)',
      );
      await customStatement(
        'CREATE UNIQUE INDEX IF NOT EXISTS idx_outbox_idempotency_key '
        'ON outbox_entries (idempotency_key)',
      );
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.createTable(outboxEntries);
        await customStatement(
          'CREATE INDEX IF NOT EXISTS idx_outbox_group_id '
          'ON outbox_entries (group_id)',
        );
      }
      if (from < 3) {
        await m.addColumn(outboxEntries, outboxEntries.idempotencyKey);
        await m.addColumn(outboxEntries, outboxEntries.sessionId);
        await m.addColumn(outboxEntries, outboxEntries.status);
        await customStatement(
          'CREATE UNIQUE INDEX IF NOT EXISTS idx_outbox_idempotency_key '
          'ON outbox_entries (idempotency_key)',
        );
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA journal_mode = WAL');
      await customStatement('PRAGMA foreign_keys = ON');
      if (details.wasCreated) {
        await customStatement(
          'CREATE INDEX IF NOT EXISTS idx_cached_group_type_entity '
          'ON cached_entities (group_id, entity_type, entity_id)',
        );
        await customStatement(
          'CREATE INDEX IF NOT EXISTS idx_sync_cursors_group_id '
          'ON sync_cursors (group_id)',
        );
      }
    },
  );
}
