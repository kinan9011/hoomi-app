import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart';

import 'hoomi_offline_database.dart';
import 'outbox_operation.dart';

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
class OutboxController {
  OutboxController({
    required AppDatabase db,
    required int? Function() activeGroupId,
    String? Function()? sessionIdProvider,
    DateTime Function()? clock,
    Random? random,
  }) : _db = db,
       _activeGroupId = activeGroupId,
       _sessionIdProvider = sessionIdProvider,
       _clock = clock ?? DateTime.now,
       _random = random ?? Random.secure();

  final AppDatabase _db;
  final int? Function() _activeGroupId;
  final String? Function()? _sessionIdProvider;
  final DateTime Function() _clock;
  final Random _random;

  /// Record a pending mutation in the outbox.
  ///
  /// Throws [StateError] when no active group is selected — the outbox
  /// is group-scoped and there is no neutral default.
  Future<OutboxRecord> enqueue({
    required String entityType,
    required String entityId,
    required OutboxOperation operation,
    required Map<String, dynamic> payload,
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
          ),
        );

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
    );
  }

  Future<List<OutboxRecord>> pendingForActiveGroup() async {
    final groupId = _activeGroupId();
    if (groupId == null) return const [];
    final query = _db.select(_db.outboxEntries)
      ..where((t) => t.groupId.equals(groupId))
      ..where((t) => t.status.equals('pending'))
      ..orderBy([
        (t) => OrderingTerm.asc(t.createdAt),
        (t) => OrderingTerm.asc(t.id),
      ]);
    final rows = await query.get();
    return rows
        .map((r) {
          final payload = jsonDecode(r.payloadJson) as Map<String, dynamic>;
          final entityId = payload['id'] as String? ?? '';
          return OutboxRecord(
            id: r.id,
            groupId: r.groupId,
            entityType: r.entityType,
            entityId: entityId,
            operation:
                OutboxOperation.fromValue(r.operation) ??
                OutboxOperation.update,
            payload: payload,
            idempotencyKey: r.idempotencyKey ?? '',
            sessionId: r.sessionId,
            createdAt: DateTime.fromMillisecondsSinceEpoch(r.createdAt),
            attempts: r.attempts,
          );
        })
        .toList(growable: false);
  }

  Future<List<OutboxRecord>> pendingIdsForActiveGroup() async {
    final rows = await pendingForActiveGroup();
    return rows;
  }

  /// Marks the outbox row [id] as `synced`, so it is excluded from a future
  /// [pendingForActiveGroup] read and is never replayed by
  /// `SyncEngine.flushOutbox`. Only the targeted row is updated.
  Future<void> markSynced(String id) async {
    await (_db.update(_db.outboxEntries)..where((t) => t.id.equals(id))).write(
      const OutboxEntriesCompanion(status: Value('synced')),
    );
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
  }

  /// Increments the outbox row [id]'s `attempts` counter by exactly 1 —
  /// called on a transient (5xx/network) failure before scheduling a
  /// backoff-delayed retry. Reads the current value first since Drift's
  /// `write` does not support a raw SQL increment expression.
  Future<void> incrementAttempts(String id) async {
    final row = await (_db.select(
      _db.outboxEntries,
    )..where((t) => t.id.equals(id))).getSingle();
    await (_db.update(_db.outboxEntries)..where((t) => t.id.equals(id))).write(
      OutboxEntriesCompanion(attempts: Value(row.attempts + 1)),
    );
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
}
