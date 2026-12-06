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
  IntColumn get deleted => integer().withDefault(const Constant(0))();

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

/// Feature-agnostic, group-scoped trace of every conflict resolution the
/// sync engine records. Phase 161 introduces this table; one-way migration
/// (CONFLICT-04, D-15).
class ConflictRecords extends Table {
  TextColumn get id => text()();
  IntColumn get groupId => integer().named('group_id')();
  TextColumn get entityType => text().named('entity_type')();
  TextColumn get entityId => text().named('entity_id')();
  TextColumn get kind => text()();
  TextColumn get winner => text()();
  TextColumn get localSnapshotJson =>
      text().named('local_snapshot_json').nullable()();
  TextColumn get serverSnapshotJson =>
      text().named('server_snapshot_json').nullable()();
  TextColumn get resolvedSnapshotJson =>
      text().named('resolved_snapshot_json').nullable()();
  IntColumn get resolvedAt => integer().named('resolved_at')();
  TextColumn get outboxOpId => text().named('outbox_op_id').nullable()();
  TextColumn get outboxIdempotencyKey =>
      text().named('outbox_idempotency_key').nullable()();
  IntColumn get reviewedAt => integer().named('reviewed_at').nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Durable queue for attachment uploads. This table deliberately does not
/// share [OutboxEntries]: attachment retries and progress must never acquire
/// the JSON mutation flush lock or change JSON ordering.
class AttachmentUploadEntries extends Table {
  TextColumn get uploadId => text().named('upload_id')();
  IntColumn get groupId => integer().named('group_id')();
  TextColumn get sessionId => text().named('session_id').nullable()();
  TextColumn get localFilePath => text().named('local_file_path')();
  TextColumn get targetEntityType => text().named('target_entity_type')();
  TextColumn get targetEntityId => text().named('target_entity_id')();
  IntColumn get byteSize => integer().named('byte_size')();
  IntColumn get uploadedOffset =>
      integer().named('uploaded_offset').withDefault(const Constant(0))();
  TextColumn get completedChunksJson =>
      text().named('completed_chunks_json').withDefault(const Constant('[]'))();
  IntColumn get retryCount =>
      integer().named('retry_count').withDefault(const Constant(0))();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  IntColumn get nextAttemptAt =>
      integer().named('next_attempt_at').nullable()();
  TextColumn get lastError => text().named('last_error').nullable()();
  IntColumn get createdAt => integer().named('created_at')();
  IntColumn get updatedAt => integer().named('updated_at')();

  @override
  Set<Column<Object>> get primaryKey => {uploadId};
}

/// Outbox table. Phase 159 wires the outbox controller and queue semantics
/// on top of the v2 placeholder. Columns `idempotency_key`, `session_id`,
/// and `status` were added in v3. Phase 161 adds `baseline_updated_at`
/// and `baseline_deleted` (CONFLICT-01, D-01) so the resolver can compare
/// the queued mutation against the server version captured at enqueue
/// time.
///
/// v7 adds `baseline_version` (the entity `version` the queued write was
/// based on, sent as `If-Match`) and the `conflict` status: a row the
/// server rejected as a stale write, parked until the user resolves it.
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
  IntColumn get baselineUpdatedAt =>
      integer().named('baseline_updated_at').nullable()();
  IntColumn get baselineDeleted =>
      integer().named('baseline_deleted').withDefault(const Constant(0))();

  /// Server `version` of the entity when the write was queued; null for
  /// creates and for entities without a version.
  IntColumn get baselineVersion =>
      integer().named('baseline_version').nullable()();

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

@DriftDatabase(
  tables: [
    CachedEntities,
    SyncCursors,
    OutboxEntries,
    ConflictRecords,
    AttachmentUploadEntries,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection('hoomi_offline.db'));

  /// Test-only constructor. Allows injecting an in-memory connection.
  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 7;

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
      await customStatement(
        'CREATE INDEX IF NOT EXISTS idx_conflict_group_id '
        'ON conflict_records (group_id)',
      );
      await customStatement(
        'CREATE INDEX IF NOT EXISTS idx_conflict_group_entity '
        'ON conflict_records (group_id, entity_type, entity_id)',
      );
      await customStatement(
        'CREATE INDEX IF NOT EXISTS idx_attachment_group_status '
        'ON attachment_upload_entries (group_id, status, next_attempt_at)',
      );
    },
    onUpgrade: (m, from, to) async {
      // `createTable` always builds the *current* schema, so a table it
      // creates must skip the later `addColumn` steps for that table —
      // re-adding an existing column aborts the whole upgrade.
      if (from < 2) {
        await m.createTable(outboxEntries);
        await customStatement(
          'CREATE INDEX IF NOT EXISTS idx_outbox_group_id '
          'ON outbox_entries (group_id)',
        );
      }
      if (from < 3) {
        if (from >= 2) {
          await m.addColumn(outboxEntries, outboxEntries.idempotencyKey);
          await m.addColumn(outboxEntries, outboxEntries.sessionId);
          await m.addColumn(outboxEntries, outboxEntries.status);
        }
        await customStatement(
          'CREATE UNIQUE INDEX IF NOT EXISTS idx_outbox_idempotency_key '
          'ON outbox_entries (idempotency_key)',
        );
      }
      if (from < 4) {
        await m.createTable(conflictRecords);
        await customStatement(
          'CREATE INDEX IF NOT EXISTS idx_conflict_group_id '
          'ON conflict_records (group_id)',
        );
        await customStatement(
          'CREATE INDEX IF NOT EXISTS idx_conflict_group_entity '
          'ON conflict_records (group_id, entity_type, entity_id)',
        );
      }
      if (from >= 2 && from < 5) {
        await m.addColumn(outboxEntries, outboxEntries.baselineUpdatedAt);
        await m.addColumn(outboxEntries, outboxEntries.baselineDeleted);
      }
      if (from < 6) {
        await m.createTable(attachmentUploadEntries);
        await customStatement(
          'CREATE INDEX IF NOT EXISTS idx_attachment_group_status '
          'ON attachment_upload_entries (group_id, status, next_attempt_at)',
        );
      }
      // A DB created at v1 gets the current outbox table from createTable
      // above (already including this column), so only v2+ add it.
      if (from >= 2 && from < 7) {
        await m.addColumn(outboxEntries, outboxEntries.baselineVersion);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA journal_mode = WAL');
      await customStatement('PRAGMA foreign_keys = ON');
      // Idempotent, so run on every open: databases created before these
      // indexes existed get them too, not only fresh installs.
      await customStatement(
        'CREATE INDEX IF NOT EXISTS idx_cached_group_type_entity '
        'ON cached_entities (group_id, entity_type, entity_id)',
      );
      await customStatement(
        'CREATE INDEX IF NOT EXISTS idx_sync_cursors_group_id '
        'ON sync_cursors (group_id)',
      );
    },
  );
}
