import 'dart:convert';

import 'package:drift/drift.dart';

import 'client_id_generator.dart';
import 'conflict_entity_specs.dart';
import 'conflict_record_store.dart';
import 'entity_versions.dart';
import 'hoomi_offline_database.dart';
import 'outbox_controller.dart';
import 'outbox_operation.dart';

/// What the user decided for a conflict the server reported.
enum ConflictChoice {
  /// Send my write again on top of the server's current version.
  keepMine,

  /// Drop my write and take the server's copy.
  keepServer,

  /// Send my write with the fields picked as "server" taken from the server.
  merge,

  /// The server deleted the entity: create it again from my write.
  recreate,

  /// The server deleted the entity: drop my write.
  discard,
}

/// Applies the user's [ConflictChoice] to a parked outbox write.
///
/// The parked row is re-queued **in place** (same position, fresh
/// idempotency key, new baseline version) rather than enqueued anew, so later
/// writes of the same entity — which were held back — still run after it.
/// Those held rows are re-based onto the version the server will have once
/// the resolved write lands.
class ConflictResolutionService {
  ConflictResolutionService({
    required AppDatabase db,
    required OutboxController outbox,
    required ConflictRecordStore store,
    Future<void> Function()? flush,
    DateTime Function()? clock,
  }) : _db = db,
       _outbox = outbox,
       _store = store,
       _flush = flush,
       _clock = clock ?? DateTime.now;

  final AppDatabase _db;
  final OutboxController _outbox;
  final ConflictRecordStore _store;
  final Future<void> Function()? _flush;
  final DateTime Function() _clock;

  /// Resolves [record] (a pending conflict) with [choice]. [picks] only
  /// matters for [ConflictChoice.merge]: fields not listed keep "mine".
  Future<void> resolve(
    ConflictRecordData record,
    ConflictChoice choice, {
    Map<String, ConflictPick> picks = const {},
  }) async {
    final rows = await _outbox.conflictsForActiveGroup();
    final row = rows.where((r) => r.id == record.outboxOpId).firstOrNull;
    final current = _decode(record.serverSnapshotJson);
    final currentVersion = current?['version'] is num
        ? (current!['version'] as num).toInt()
        : null;

    String? resolvedSnapshot;
    String winner;
    if (row == null) {
      // The parked write is gone (e.g. purged on logout): just close it.
      winner = 'server';
      resolvedSnapshot = record.serverSnapshotJson;
    } else {
      switch (choice) {
        case ConflictChoice.keepMine:
          await _requeue(row, row.payload, row.operation, currentVersion);
          winner = 'local';
          resolvedSnapshot = record.localSnapshotJson;
        case ConflictChoice.merge:
          if (current == null || row.operation != OutboxOperation.update) {
            throw StateError('merge needs an update against a live entity');
          }
          final spec = conflictSpecFor(row.entityType);
          final merged = spec.withRequest(
            row.payload,
            mergeConflictRequest(
              entityType: row.entityType,
              request: spec.requestOf(row.payload),
              current: current,
              picks: picks,
            ),
          );
          await _requeue(row, merged, row.operation, currentVersion);
          winner = 'both';
          resolvedSnapshot = jsonEncode(merged);
        case ConflictChoice.keepServer:
          await _outbox.discard(row.id);
          if (current != null) {
            await _writeCache(row, current);
            if (currentVersion != null) {
              await _outbox.rebaseEntity(
                row.entityType,
                row.entityId,
                currentVersion,
              );
            }
          }
          winner = 'server';
          resolvedSnapshot = record.serverSnapshotJson;
        case ConflictChoice.recreate:
          final spec = conflictSpecFor(row.entityType);
          final create = spec.recreateRequest;
          if (create == null) {
            throw StateError('${row.entityType} cannot be recreated');
          }
          final clientId = ClientIdGenerator.generate();
          final payload = {
            'id': clientId,
            'request': create(spec.requestOf(row.payload)),
          };
          // Later writes of the deleted entity have nothing to apply to.
          await _outbox.discardPendingForEntity(row.entityType, row.entityId);
          await _dropCache(row);
          await _outbox.requeueResolved(
            row.id,
            payload: payload,
            operation: OutboxOperation.create,
          );
          winner = 'local';
          resolvedSnapshot = jsonEncode(payload);
        case ConflictChoice.discard:
          await _outbox.discard(row.id);
          await _outbox.discardPendingForEntity(row.entityType, row.entityId);
          await _dropCache(row);
          winner = 'server';
          resolvedSnapshot = null;
      }
    }

    await _store.markResolved(
      id: record.id,
      winner: winner,
      resolvedSnapshotJson: resolvedSnapshot,
      at: _clock(),
    );
    final flush = _flush;
    if (flush != null) await flush();
  }

  Future<void> _requeue(
    OutboxRecord row,
    Map<String, dynamic> payload,
    OutboxOperation operation,
    int? currentVersion,
  ) async {
    if (currentVersion != null) {
      // Held rows run after the resolved write, which bumps the version.
      await _outbox.rebaseEntity(
        row.entityType,
        row.entityId,
        currentVersion + 1,
      );
    }
    await _outbox.requeueResolved(
      row.id,
      payload: payload,
      operation: operation,
      baselineVersion: currentVersion,
    );
  }

  Future<void> _writeCache(
    OutboxRecord row,
    Map<String, dynamic> current,
  ) async {
    final location = cacheLocationFor(row.entityType, row.entityId);
    if (location == null) return;
    await _db
        .into(_db.cachedEntities)
        .insertOnConflictUpdate(
          CachedEntitiesCompanion.insert(
            id: '${row.groupId}:${location.type}:${location.id}',
            groupId: row.groupId,
            entityType: location.type,
            entityId: location.id,
            payloadJson: jsonEncode(current),
            updatedAt: _clock().millisecondsSinceEpoch,
          ),
        );
  }

  Future<void> _dropCache(OutboxRecord row) async {
    final location = cacheLocationFor(row.entityType, row.entityId);
    if (location == null) return;
    await (_db.delete(_db.cachedEntities)
          ..where((t) => t.groupId.equals(row.groupId))
          ..where((t) => t.entityType.equals(location.type))
          ..where((t) => t.entityId.equals(location.id)))
        .go();
  }

  static Map<String, dynamic>? _decode(String? json) {
    if (json == null || json.isEmpty) return null;
    try {
      final decoded = jsonDecode(json);
      return decoded is Map ? Map<String, dynamic>.from(decoded) : null;
    } catch (_) {
      return null;
    }
  }
}
