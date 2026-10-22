import 'dart:convert';

import 'package:drift/drift.dart';

import 'hoomi_offline_database.dart';
import 'outbox_controller.dart';

/// The conflict categories recorded in `conflict_records` (CONFLICT-01..03).
///
/// [versionConflict] and a *pending* [serverDeletedLocalEdited] are the live
/// ones: the server rejected a stale write and the user picks the outcome.
/// The other kinds are historic auto-resolution traces (and additive merges).
enum ConflictKind {
  lwwServerNewer,
  lwwLocalNewer,
  serverDeletedLocalEdited,
  localDeletedServerEdited,
  additiveMerge,
  idempotencyConflict,
  versionConflict;

  /// Wire form stored in `ConflictRecords.kind`. The resolver and the
  /// sync engine compare this string against the canonical spellings —
  /// any change to the canonical strings is a schema change.
  String get storageValue => switch (this) {
    ConflictKind.lwwServerNewer => 'lwwServerNewer',
    ConflictKind.lwwLocalNewer => 'lwwLocalNewer',
    ConflictKind.serverDeletedLocalEdited => 'serverDeletedLocalEdited',
    ConflictKind.localDeletedServerEdited => 'localDeletedServerEdited',
    ConflictKind.additiveMerge => 'additiveMerge',
    // Wave 7: `POST /outbox/ack` returned 409 (outbox.md) — the same
    // idempotency key was previously acked with a different payload
    // hash. The mutation itself already succeeded server-side by the
    // time this fires; this only flags that the client's own bookkeeping
    // disagrees with a prior ack, for manual review.
    ConflictKind.idempotencyConflict => 'idempotencyConflict',
    // The server rejected an `If-Match` write as stale and returned its
    // current copy; the outbox row is parked until the user resolves it.
    ConflictKind.versionConflict => 'versionConflict',
  };

  static ConflictKind? fromStorageValue(String value) {
    for (final kind in ConflictKind.values) {
      if (kind.storageValue == value) return kind;
    }
    return null;
  }
}

/// Immutable view of a `conflict_records` row, as the engine and the
/// UI consume it. JSON snapshot fields are passed through verbatim — the
/// store does not interpret them (CONFLICT-04, D-15).
class ConflictRecordData {
  const ConflictRecordData({
    required this.id,
    required this.groupId,
    required this.entityType,
    required this.entityId,
    required this.kind,
    required this.winner,
    required this.localSnapshotJson,
    required this.serverSnapshotJson,
    required this.resolvedSnapshotJson,
    required this.resolvedAt,
    required this.outboxOpId,
    required this.outboxIdempotencyKey,
    this.reviewedAt,
  });

  final String id;
  final int groupId;
  final String entityType;
  final String entityId;
  final ConflictKind kind;
  final String winner;
  final String? localSnapshotJson;
  final String? serverSnapshotJson;
  final String? resolvedSnapshotJson;
  final DateTime resolvedAt;
  final String? outboxOpId;
  final String? outboxIdempotencyKey;
  final DateTime? reviewedAt;

  /// True while the conflict still waits for the user's choice.
  bool get isPending => winner == ConflictRecordStore.pendingWinner;

  factory ConflictRecordData.fromRow(ConflictRecord row) {
    return ConflictRecordData(
      id: row.id,
      groupId: row.groupId,
      entityType: row.entityType,
      entityId: row.entityId,
      kind:
          ConflictKind.fromStorageValue(row.kind) ??
          ConflictKind.lwwServerNewer,
      winner: row.winner,
      localSnapshotJson: row.localSnapshotJson,
      serverSnapshotJson: row.serverSnapshotJson,
      resolvedSnapshotJson: row.resolvedSnapshotJson,
      resolvedAt: DateTime.fromMillisecondsSinceEpoch(row.resolvedAt),
      outboxOpId: row.outboxOpId,
      outboxIdempotencyKey: row.outboxIdempotencyKey,
      reviewedAt: row.reviewedAt == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(row.reviewedAt!),
    );
  }
}

/// Feature-agnostic, group-scoped persistent trace of every conflict
/// resolution. The single read/write API the resolver, sync engine, and
/// UI all use. Phase 161 plan 01.
class ConflictRecordStore {
  ConflictRecordStore({required AppDatabase db}) : _db = db;

  /// `winner` of a conflict the user has not resolved yet.
  static const pendingWinner = 'pending';

  final AppDatabase _db;

  /// Persist a conflict resolution. `insertOnConflictUpdate` makes a
  /// re-recording of the same `id` idempotent (the first write stands),
  /// which is the desired semantics for "this trace still applies".
  Future<void> recordConflict({required ConflictRecordData record}) async {
    await _db
        .into(_db.conflictRecords)
        .insertOnConflictUpdate(
          ConflictRecordsCompanion.insert(
            id: record.id,
            groupId: record.groupId,
            entityType: record.entityType,
            entityId: record.entityId,
            kind: record.kind.storageValue,
            winner: record.winner,
            localSnapshotJson: Value(record.localSnapshotJson),
            serverSnapshotJson: Value(record.serverSnapshotJson),
            resolvedSnapshotJson: Value(record.resolvedSnapshotJson),
            resolvedAt: record.resolvedAt.millisecondsSinceEpoch,
            outboxOpId: Value(record.outboxOpId),
            outboxIdempotencyKey: Value(record.outboxIdempotencyKey),
            reviewedAt: Value(record.reviewedAt?.millisecondsSinceEpoch),
          ),
        );
  }

  /// Mark [id] as reviewed without deleting the row (D-18, CONFLICT-04).
  Future<void> markReviewed({
    required String id,
    required DateTime reviewedAt,
  }) async {
    await (_db.update(
      _db.conflictRecords,
    )..where((t) => t.id.equals(id))).write(
      ConflictRecordsCompanion(
        reviewedAt: Value(reviewedAt.millisecondsSinceEpoch),
      ),
    );
  }

  /// All unreviewed, already-resolved conflict records for [groupId] (those
  /// still waiting for the user are in [pendingForGroup]). Group scoping is
  /// enforced in the query — never relax it without a security review
  /// (T-161-01).
  Future<List<ConflictRecordData>> unreviewedForGroup({
    required int groupId,
  }) async {
    final query = _db.select(_db.conflictRecords)
      ..where((t) => t.groupId.equals(groupId))
      ..where((t) => t.reviewedAt.isNull())
      ..where((t) => t.winner.equals(pendingWinner).not())
      ..orderBy([(t) => OrderingTerm.asc(t.resolvedAt)]);
    final rows = await query.get();
    return rows.map(ConflictRecordData.fromRow).toList(growable: false);
  }

  /// All unreviewed conflict records for the given group + entity tuple
  /// (e.g. used by the item-detail badge to show a "conflict resolved"
  /// marker for a specific item).
  Future<List<ConflictRecordData>> unreviewedForEntity({
    required int groupId,
    required String entityType,
    required String entityId,
  }) async {
    final query = _db.select(_db.conflictRecords)
      ..where((t) => t.groupId.equals(groupId))
      ..where((t) => t.entityType.equals(entityType))
      ..where((t) => t.entityId.equals(entityId))
      ..where((t) => t.reviewedAt.isNull())
      ..where((t) => t.winner.equals(pendingWinner).not())
      ..orderBy([(t) => OrderingTerm.asc(t.resolvedAt)]);
    final rows = await query.get();
    return rows.map(ConflictRecordData.fromRow).toList(growable: false);
  }

  /// A single record by id, or null.
  Future<ConflictRecordData?> byId(String id) async {
    final row = await (_db.select(
      _db.conflictRecords,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row == null ? null : ConflictRecordData.fromRow(row);
  }

  /// Conflicts of [groupId] still waiting for the user's choice (a parked
  /// outbox write), oldest first.
  Future<List<ConflictRecordData>> pendingForGroup({
    required int groupId,
  }) async {
    final query = _db.select(_db.conflictRecords)
      ..where((t) => t.groupId.equals(groupId))
      ..where((t) => t.winner.equals(pendingWinner))
      ..orderBy([(t) => OrderingTerm.asc(t.resolvedAt)]);
    final rows = await query.get();
    return rows.map(ConflictRecordData.fromRow).toList(growable: false);
  }

  /// Closes the pending conflict [id] with the user's choice: [winner]
  /// (`local`, `server` or `both`), the entity state it left behind, and the
  /// time. It is also marked reviewed — the user just looked at it — so it
  /// does not reappear in the "resolved, please review" list.
  Future<void> markResolved({
    required String id,
    required String winner,
    String? resolvedSnapshotJson,
    required DateTime at,
  }) async {
    await (_db.update(
      _db.conflictRecords,
    )..where((t) => t.id.equals(id))).write(
      ConflictRecordsCompanion(
        winner: Value(winner),
        resolvedSnapshotJson: Value(resolvedSnapshotJson),
        resolvedAt: Value(at.millisecondsSinceEpoch),
        reviewedAt: Value(at.millisecondsSinceEpoch),
      ),
    );
  }
}

/// The unresolved-conflict record for a parked outbox write. `winner` is
/// [ConflictRecordStore.pendingWinner] until the user decides. The local
/// snapshot is the queued write (`{id, kind?, operation, request…}`); the
/// server snapshot is the `current` entity from the 409 body, or null when
/// the entity was deleted.
ConflictRecordData pendingConflictRecord(
  OutboxRecord record, {
  required ConflictKind kind,
  Map<String, dynamic>? current,
  required DateTime detectedAt,
}) => ConflictRecordData(
  id: 'cr-${record.id}',
  groupId: record.groupId,
  entityType: record.entityType,
  entityId: record.entityId,
  kind: kind,
  winner: ConflictRecordStore.pendingWinner,
  localSnapshotJson: jsonEncode({
    ...record.payload,
    'operation': record.operation.value,
  }),
  serverSnapshotJson: current == null ? null : jsonEncode(current),
  resolvedSnapshotJson: null,
  resolvedAt: detectedAt,
  outboxOpId: record.id,
  outboxIdempotencyKey: record.idempotencyKey,
);
