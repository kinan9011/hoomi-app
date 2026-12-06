import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

import '../api/app_exception.dart';
import 'conflict_record_store.dart';
import 'entity_versions.dart';
import 'hoomi_offline_database.dart';
import 'outbox_headers.dart';
import 'outbox_operation.dart';
import 'version_conflict.dart';

/// Durable outbox controller that records mutations to the local
/// `OutboxEntries` table. Phase 159 only enqueues mutations — Phase 160
/// wires the actual sync engine that processes them.
///
/// The controller:
/// - Generates a stable `idempotency_key` per mutation so retries don't
///   duplicate the network request.
/// - Captures the active `group_id` and `session_id` at enqueue time so
///   group/session switches don't repoint a queued mutation.
/// - Maintains FIFO ordering via `created_at` (+ `id` as tie-breaker).
class OutboxController extends ChangeNotifier {
  OutboxController({
    required AppDatabase db,
    required int? Function() activeGroupId,
    String? Function()? sessionIdProvider,
    ConflictRecordStore? conflictStore,
    DateTime Function()? clock,
    Random? random,
  }) : _db = db,
       _activeGroupId = activeGroupId,
       _conflictStore = conflictStore,
       _sessionIdProvider = sessionIdProvider,
       _clock = clock ?? DateTime.now,
       _random = random ?? Random.secure();

  final AppDatabase _db;
  final int? Function() _activeGroupId;
  final ConflictRecordStore? _conflictStore;
  final String? Function()? _sessionIdProvider;
  final DateTime Function() _clock;
  final Random _random;

  /// Entity IDs whose background dispatch is currently in flight (i.e.
  /// CachedItemsRepository fired the direct network call alongside the
  /// outbox enqueue). SyncEngine.flushOutbox must skip these to avoid a
  /// second POST for the same clientId (F-004 audit).
  final Set<String> _inFlightEntityIds = <String>{};

  /// Mark an entity ID as "currently being dispatched" so [pendingForActiveGroup]
  /// filters it out of the flush queue.
  void markDispatching(String entityId) {
    _inFlightEntityIds.add(entityId);
  }

  /// Clear the dispatching flag once the background call resolves (success or
  /// failure) so SyncEngine can pick up the row if it was not synced.
  void markDispatchComplete(String entityId) {
    _inFlightEntityIds.remove(entityId);
  }

  /// Record a pending mutation in the outbox.
  ///
  /// Throws [StateError] when no active group is selected — the outbox
  /// is group-scoped and there is no neutral default.
  ///
  /// `baselineUpdatedAt` and `baselineDeleted` are the server values
  /// captured at enqueue time (CONFLICT-01, D-01). The resolver compares
  /// them against the live server version to decide LWW / delete-vs-edit
  /// verdicts. New callers that have no server baseline (e.g. `create`
  /// operations) pass `null` / `false` and the resolver falls back to
  /// the deterministic D-04 server path.
  Future<OutboxRecord> enqueue({
    required String entityType,
    required String entityId,
    required OutboxOperation operation,
    required Map<String, dynamic> payload,
    DateTime? baselineUpdatedAt,
    bool baselineDeleted = false,
    int? baselineVersion,
  }) async {
    final groupId = _activeGroupId();
    if (groupId == null) {
      throw StateError('OutboxController.enqueue called without active group');
    }
    final sessionId = _sessionIdProvider?.call();
    final idempotencyKey = _generateIdempotencyKey();
    final id = _generateRowId();
    final createdAt = _clock().millisecondsSinceEpoch;

    await _db
        .into(_db.outboxEntries)
        .insert(
          OutboxEntriesCompanion.insert(
            id: id,
            groupId: groupId,
            entityType: entityType,
            operation: operation.value,
            payloadJson: jsonEncode(payload),
            createdAt: createdAt,
            idempotencyKey: Value(idempotencyKey),
            sessionId: Value(sessionId),
            status: const Value('pending'),
            baselineUpdatedAt: Value(baselineUpdatedAt?.millisecondsSinceEpoch),
            baselineDeleted: Value(baselineDeleted ? 1 : 0),
            baselineVersion: Value(baselineVersion),
          ),
        );
    notifyListeners();

    return OutboxRecord(
      id: id,
      groupId: groupId,
      entityType: entityType,
      entityId: entityId,
      operation: operation,
      payload: payload,
      idempotencyKey: idempotencyKey,
      sessionId: sessionId,
      createdAt: DateTime.fromMillisecondsSinceEpoch(createdAt),
      attempts: 0,
      baselineUpdatedAt: baselineUpdatedAt,
      baselineDeleted: baselineDeleted,
      baselineVersion: baselineVersion,
    );
  }

  /// The entity a row belongs to: `payload.id`, or the location id of a
  /// floor-marker write. Empty for rows that target no existing entity.
  static String entityIdOf(Map<String, dynamic> payload) =>
      payload['id'] as String? ?? payload['locationId'] as String? ?? '';

  static OutboxRecord _toRecord(OutboxEntry r) {
    final payload = jsonDecode(r.payloadJson) as Map<String, dynamic>;
    return OutboxRecord(
      id: r.id,
      groupId: r.groupId,
      entityType: r.entityType,
      entityId: entityIdOf(payload),
      operation:
          OutboxOperation.fromValue(r.operation) ?? OutboxOperation.update,
      payload: payload,
      idempotencyKey: r.idempotencyKey ?? '',
      sessionId: r.sessionId,
      createdAt: DateTime.fromMillisecondsSinceEpoch(r.createdAt),
      attempts: r.attempts,
      baselineUpdatedAt: r.baselineUpdatedAt == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(r.baselineUpdatedAt!),
      baselineDeleted: r.baselineDeleted != 0,
      baselineVersion: r.baselineVersion,
    );
  }

  /// Pending rows for the active group in FIFO order. Rows of an entity that
  /// has a parked `conflict` row are held back: they were written against
  /// the version the server just rejected, so replaying them before the user
  /// resolves the conflict would only conflict again (or silently overwrite
  /// the other side). Other entities keep flushing.
  Future<List<OutboxRecord>> pendingForActiveGroup() async {
    final groupId = _activeGroupId();
    if (groupId == null) return const [];
    final query = _db.select(_db.outboxEntries)
      ..where((t) => t.groupId.equals(groupId))
      ..where((t) => t.status.isIn(const ['pending', 'conflict']))
      ..orderBy([
        (t) => OrderingTerm.asc(t.createdAt),
        (t) => OrderingTerm.asc(t.id),
      ]);
    final rows = await query.get();
    final held = <String>{
      for (final r in rows)
        if (r.status == 'conflict') ..._holdKey(_toRecord(r)),
    };
    return rows
        .where((r) => r.status == 'pending')
        .map(_toRecord)
        .where((r) {
          // F-004 audit: skip rows whose background dispatch is in flight to
          // prevent duplicate POSTs when CachedItemsRepository.createItem
          // fires both the direct network call and the outbox row.
          if (_inFlightEntityIds.contains(r.entityId)) return false;
          return r.entityId.isEmpty ||
              !held.contains('${r.entityType}|${r.entityId}');
        })
        .toList(growable: false);
  }

  static Iterable<String> _holdKey(OutboxRecord r) =>
      r.entityId.isEmpty ? const [] : ['${r.entityType}|${r.entityId}'];

  Future<List<OutboxRecord>> pendingIdsForActiveGroup() async {
    final rows = await pendingForActiveGroup();
    return rows;
  }

  /// All rows in `status='failed'` for the active group, FIFO-ordered by
  /// creation time. Used by the diagnostics screen to render the retry-able
  /// failed changes list (D-08, OFFUX-03).
  Future<List<OutboxRecord>> failedForActiveGroup() async {
    final groupId = _activeGroupId();
    if (groupId == null) return const [];
    final query = _db.select(_db.outboxEntries)
      ..where((t) => t.groupId.equals(groupId))
      ..where((t) => t.status.equals('failed'))
      ..orderBy([
        (t) => OrderingTerm.asc(t.createdAt),
        (t) => OrderingTerm.asc(t.id),
      ]);
    final rows = await query.get();
    return rows.map(_toRecord).toList(growable: false);
  }

  /// Rows parked in `status='conflict'` for the active group (stale writes
  /// the server rejected, waiting for the user), oldest first.
  Future<List<OutboxRecord>> conflictsForActiveGroup() async {
    final groupId = _activeGroupId();
    if (groupId == null) return const [];
    final query = _db.select(_db.outboxEntries)
      ..where((t) => t.groupId.equals(groupId))
      ..where((t) => t.status.equals('conflict'))
      ..orderBy([
        (t) => OrderingTerm.asc(t.createdAt),
        (t) => OrderingTerm.asc(t.id),
      ]);
    return (await query.get()).map(_toRecord).toList(growable: false);
  }

  /// Resets a previously failed outbox row back to `status='pending'` so
  /// the engine picks it up on the next flush. Also clears its
  /// `attempts` counter — a manual retry from diagnostics is a deliberate
  /// user action, not a backoff-scheduled retry. Returns `false` when the
  /// row id is unknown (defensive: never throw to the UI).
  Future<bool> retryOne(String id) async {
    final row = await (_db.select(
      _db.outboxEntries,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (row == null) return false;
    await (_db.update(_db.outboxEntries)..where((t) => t.id.equals(id))).write(
      const OutboxEntriesCompanion(
        status: Value('pending'),
        attempts: Value(0),
      ),
    );
    notifyListeners();
    return true;
  }

  /// Marks the outbox row [id] as `synced`, so it is excluded from a future
  /// [pendingForActiveGroup] read and is never replayed by
  /// `SyncEngine.flushOutbox`. Only the targeted row is updated.
  ///
  /// A synced update/delete that carried a baseline version moved the server
  /// row from `n` to `n + 1`. Later queued writes and the cached copy still
  /// say `n`, which would make the next write conflict with this one, so
  /// they are advanced here (see [_advanceVersions]).
  Future<void> markSynced(String id) async {
    final row = await (_db.select(
      _db.outboxEntries,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    await (_db.update(_db.outboxEntries)..where((t) => t.id.equals(id))).write(
      const OutboxEntriesCompanion(status: Value('synced')),
    );
    if (row != null) await _advanceVersions(row);
    notifyListeners();
  }

  Future<void> _advanceVersions(OutboxEntry row) async {
    final baseline = row.baselineVersion;
    final op = OutboxOperation.fromValue(row.operation);
    if (baseline == null || op != OutboxOperation.update) return;
    final record = _toRecord(row);
    if (record.entityId.isEmpty) return;
    final later =
        await (_db.select(_db.outboxEntries)
              ..where((t) => t.groupId.equals(row.groupId))
              ..where((t) => t.entityType.equals(row.entityType))
              ..where((t) => t.status.isIn(const ['pending', 'conflict']))
              ..where((t) => t.baselineVersion.equals(baseline)))
            .get();
    for (final r in later) {
      if (r.id == row.id) continue;
      if (_toRecord(r).entityId != record.entityId) continue;
      await (_db.update(_db.outboxEntries)..where((t) => t.id.equals(r.id)))
          .write(OutboxEntriesCompanion(baselineVersion: Value(baseline + 1)));
    }
    final location = cacheLocationFor(row.entityType, record.entityId);
    if (location == null) return;
    final cached =
        await (_db.select(_db.cachedEntities)
              ..where((t) => t.groupId.equals(row.groupId))
              ..where((t) => t.entityType.equals(location.type))
              ..where((t) => t.entityId.equals(location.id)))
            .getSingleOrNull();
    if (cached == null) return;
    try {
      final decoded = jsonDecode(cached.payloadJson);
      if (decoded is! Map<String, dynamic> || decoded['version'] != baseline) {
        return;
      }
      decoded['version'] = baseline + 1;
      await (_db.update(
        _db.cachedEntities,
      )..where((t) => t.id.equals(cached.id))).write(
        CachedEntitiesCompanion(payloadJson: Value(jsonEncode(decoded))),
      );
    } catch (_) {
      // An unreadable cache row just means no baseline next time.
    }
  }

  /// Parks outbox row [id] as `status='conflict'`: the server rejected it as
  /// a stale write (or the entity is gone). It is excluded from
  /// [pendingForActiveGroup], and so are later rows of the same entity, until
  /// the user resolves it.
  Future<void> markConflict(String id) async {
    await (_db.update(_db.outboxEntries)..where((t) => t.id.equals(id))).write(
      const OutboxEntriesCompanion(status: Value('conflict')),
    );
    notifyListeners();
  }

  /// Sets the baseline version of every still-pending row of
  /// [entityType]/[entityId], after the user resolved a conflict on it, so
  /// the held rows replay against the version the server now has.
  Future<void> rebaseEntity(
    String entityType,
    String entityId,
    int version,
  ) async {
    final rows =
        await (_db.select(_db.outboxEntries)
              ..where((t) => t.entityType.equals(entityType))
              ..where((t) => t.status.equals('pending'))
              ..where((t) => t.baselineVersion.isNotNull()))
            .get();
    var changed = false;
    for (final r in rows) {
      if (_toRecord(r).entityId != entityId) continue;
      await (_db.update(_db.outboxEntries)..where((t) => t.id.equals(r.id)))
          .write(OutboxEntriesCompanion(baselineVersion: Value(version)));
      changed = true;
    }
    if (changed) notifyListeners();
  }

  /// Puts the parked conflict row [id] back in the queue after the user
  /// decided, keeping its position (later rows of the entity wait behind it).
  /// [payload] / [operation] replace the queued write (a merge, or a recreate
  /// of a deleted entity); [baselineVersion] is the version it now builds on.
  ///
  /// The row gets a fresh idempotency key: the backend stored the rejected
  /// attempt's 409 under the old one and would replay it.
  Future<void> requeueResolved(
    String id, {
    required Map<String, dynamic> payload,
    required OutboxOperation operation,
    int? baselineVersion,
  }) async {
    await (_db.update(_db.outboxEntries)..where((t) => t.id.equals(id))).write(
      OutboxEntriesCompanion(
        payloadJson: Value(jsonEncode(payload)),
        operation: Value(operation.value),
        baselineVersion: Value(baselineVersion),
        idempotencyKey: Value(_generateIdempotencyKey()),
        status: const Value('pending'),
        attempts: const Value(0),
      ),
    );
    notifyListeners();
  }

  /// True when [entityType]/[entityId] still has a queued (pending) write. A
  /// new write must then queue behind it instead of going out directly, or
  /// the older replay could land last and win.
  Future<bool> hasPendingForEntity(String entityType, String entityId) async {
    final rows =
        await (_db.select(_db.outboxEntries)
              ..where((t) => t.entityType.equals(entityType))
              ..where((t) => t.status.equals('pending')))
            .get();
    return rows.any((r) => _toRecord(r).entityId == entityId);
  }

  /// Deletes every still-pending row of [entityType]/[entityId] (writes to
  /// an entity the user decided to drop or that no longer exists). Returns
  /// how many were removed.
  Future<int> discardPendingForEntity(
    String entityType,
    String entityId,
  ) async {
    final rows =
        await (_db.select(_db.outboxEntries)
              ..where((t) => t.entityType.equals(entityType))
              ..where((t) => t.status.equals('pending')))
            .get();
    var removed = 0;
    for (final r in rows) {
      if (_toRecord(r).entityId != entityId) continue;
      await (_db.delete(
        _db.outboxEntries,
      )..where((t) => t.id.equals(r.id))).go();
      removed++;
    }
    if (removed > 0) notifyListeners();
    return removed;
  }

  /// Records [record] as an unresolved conflict (the user's pending choice)
  /// and parks its row. [current] is the server's copy from the 409 body, or
  /// null when [kind] is [ConflictKind.serverDeletedLocalEdited].
  ///
  /// Shared by the sync engine (replays) and [dispatch] (direct online
  /// writes) so both surface in the same global banner.
  Future<void> parkConflict(
    OutboxRecord record, {
    required ConflictKind kind,
    Map<String, dynamic>? current,
  }) async {
    await _conflictStore?.recordConflict(
      record: pendingConflictRecord(
        record,
        kind: kind,
        current: current,
        detectedAt: _clock(),
      ),
    );
    await markConflict(record.id);
  }

  /// Marks the outbox row [id] as `failed` (a permanent 4xx rejection other
  /// than 401), so it is excluded from a future [pendingForActiveGroup] read
  /// and `SyncEngine.flushOutbox` moves on to the next pending entry instead
  /// of retrying forever or blocking the queue. Only the targeted row is
  /// updated.
  Future<void> markFailed(String id) async {
    await (_db.update(_db.outboxEntries)..where((t) => t.id.equals(id))).write(
      const OutboxEntriesCompanion(status: Value('failed')),
    );
    notifyListeners();
  }

  /// Runs the direct network [call] for a mutation already recorded as
  /// outbox row [record]:
  /// - success → row marked `synced`;
  /// - the request never got a response (offline) → row stays `pending`
  ///   for `SyncEngine` to replay, and [QueuedOfflineException] is thrown so
  ///   the UI can say "saved, will sync" instead of "failed";
  /// - anything else (4xx, 5xx, …) → row is discarded and the error
  ///   rethrown: the caller already shows it, a later replay would only
  ///   repeat it.
  ///
  /// The entity is marked dispatching for the duration so a concurrent
  /// `SyncEngine.flushOutbox` never sends the same row twice.
  Future<T> dispatch<T>(OutboxRecord record, Future<T> Function() call) async {
    markDispatching(record.entityId);
    try {
      final result = await runWithOutboxHeaders(record, call);
      await markSynced(record.id);
      return result;
    } catch (e) {
      if (isOfflineError(
        e,
        create: record.operation == OutboxOperation.create,
      )) {
        throw const QueuedOfflineException();
      }
      if (await _parkIfStale(record, e)) rethrow;
      await discard(record.id);
      rethrow;
    } finally {
      markDispatchComplete(record.entityId);
    }
  }

  /// A direct write the server rejected as stale (or on an entity that no
  /// longer exists) is kept as a conflict for the user to resolve instead of
  /// being discarded. The error is still rethrown to the caller.
  Future<bool> _parkIfStale(OutboxRecord record, Object error) async {
    if (!record.operation.mutatesExisting || record.baselineVersion == null) {
      return false;
    }
    final conflict = versionConflictOf(error);
    try {
      if (conflict != null) {
        await parkConflict(
          record,
          kind: ConflictKind.versionConflict,
          current: conflict.current,
        );
        return true;
      }
      if (isEntityGone(error) && record.operation == OutboxOperation.update) {
        await parkConflict(record, kind: ConflictKind.serverDeletedLocalEdited);
        return true;
      }
    } catch (_) {
      // Fall back to the old behaviour (discard) if parking itself failed.
    }
    return false;
  }

  /// True when [error] means the request got no response at all. For a
  /// [create] only a connection that never opened counts: a send/receive
  /// timeout may already have landed server-side, and replaying a
  /// non-idempotent create would duplicate it.
  static bool isOfflineError(Object error, {bool create = false}) {
    final dio = switch (error) {
      DioException() => error,
      NetworkException(:final DioException details) => details,
      _ => null,
    };
    if (dio == null || dio.response != null) return false;
    return switch (dio.type) {
      DioExceptionType.connectionError ||
      DioExceptionType.connectionTimeout => true,
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.unknown => !create,
      _ => false,
    };
  }

  /// Deletes outbox row [id] outright (a mutation the caller already
  /// reported as failed and that must not be replayed).
  Future<void> discard(String id) async {
    await (_db.delete(_db.outboxEntries)..where((t) => t.id.equals(id))).go();
    notifyListeners();
  }

  /// After a queued create for [clientId] lands server-side as [serverId],
  /// repoints every still-pending row (e.g. an offline edit of the
  /// just-created entity) at the server id so its replay hits the real row.
  ///
  /// [baselineUpdatedAt] (the created row's server `updatedAt`) is stamped
  /// on remapped rows that had no baseline — they were queued against a
  /// placeholder — so the resolver sees "server unchanged since baseline"
  /// and replays them instead of discarding them as a server-wins conflict.
  Future<void> remapEntityId(
    String clientId,
    String serverId, {
    DateTime? baselineUpdatedAt,
    int? baselineVersion,
  }) async {
    final rows = await (_db.select(
      _db.outboxEntries,
    )..where((t) => t.status.equals('pending'))).get();
    var changed = false;
    for (final r in rows) {
      final payload = jsonDecode(r.payloadJson) as Map<String, dynamic>;
      if (payload['id'] != clientId) continue;
      payload['id'] = serverId;
      await (_db.update(
        _db.outboxEntries,
      )..where((t) => t.id.equals(r.id))).write(
        OutboxEntriesCompanion(
          payloadJson: Value(jsonEncode(payload)),
          baselineUpdatedAt:
              r.baselineUpdatedAt == null && baselineUpdatedAt != null
              ? Value(baselineUpdatedAt.millisecondsSinceEpoch)
              : const Value.absent(),
          baselineVersion:
              r.baselineVersion == null &&
                  baselineVersion != null &&
                  r.operation != OutboxOperation.create.value
              ? Value(baselineVersion)
              : const Value.absent(),
        ),
      );
      changed = true;
    }
    if (changed) notifyListeners();
  }

  /// Increments the outbox row [id]'s `attempts` counter by exactly 1 —
  /// called on a transient (5xx/network) failure before scheduling a
  /// backoff-delayed retry. Reads the current value first since Drift's
  /// `write` does not support a raw SQL increment expression.
  Future<void> incrementAttempts(String id) async {
    final row = await (_db.select(
      _db.outboxEntries,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    // Discarded / purged (logout) while the dispatch was in flight.
    if (row == null) return;
    await (_db.update(_db.outboxEntries)..where((t) => t.id.equals(id))).write(
      OutboxEntriesCompanion(attempts: Value(row.attempts + 1)),
    );
    notifyListeners();
  }

  String _generateIdempotencyKey() {
    final bytes = List<int>.generate(16, (_) => _random.nextInt(256));
    final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    return 'idem-$hex';
  }

  String _generateRowId() {
    final bytes = List<int>.generate(6, (_) => _random.nextInt(256));
    final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    final micros = _clock().microsecondsSinceEpoch;
    return 'outbox-$micros-$hex';
  }
}

class OutboxRecord {
  const OutboxRecord({
    required this.id,
    required this.groupId,
    required this.entityType,
    required this.entityId,
    required this.operation,
    required this.payload,
    required this.idempotencyKey,
    required this.sessionId,
    required this.createdAt,
    this.attempts = 0,
    this.baselineUpdatedAt,
    this.baselineDeleted = false,
    this.baselineVersion,
  });

  final String id;
  final int groupId;
  final String entityType;
  final String entityId;
  final OutboxOperation operation;
  final Map<String, dynamic> payload;
  final String idempotencyKey;
  final String? sessionId;
  final DateTime createdAt;

  /// Snapshot of `OutboxEntries.attempts` at the time this record was read.
  /// After a transient-failure retry (see `SyncEngine.flushOutbox`), the
  /// persisted column is bumped via [OutboxController.incrementAttempts] —
  /// this field does not auto-refresh.
  final int attempts;

  /// Server `updatedAt` captured at enqueue time. The resolver compares
  /// this against the live server version to decide LWW (CONFLICT-01,
  /// D-01). `null` when the caller had no baseline to record (e.g.
  /// `create` operations or pre-Phase-161 legacy rows).
  final DateTime? baselineUpdatedAt;

  /// `true` when the cached row was already soft-deleted at enqueue time.
  /// The resolver compares this against the live server's presence to
  /// classify delete-vs-edit verdicts (D-06, D-08).
  final bool baselineDeleted;

  /// Server `version` of the entity when the write was queued; sent as
  /// `If-Match`. `null` for creates, entities without a version, and rows
  /// queued before the backend sent versions (those replay last-write-wins).
  final int? baselineVersion;
}
