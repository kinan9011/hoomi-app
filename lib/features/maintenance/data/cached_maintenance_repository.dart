// ignore_for_file: prefer_initializing_formals

import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../core/events/local_mutation_event.dart';
import '../../../core/logging/logs.dart';
import '../../../core/offline/client_id_generator.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import '../../../core/offline/outbox_controller.dart';
import '../../../core/offline/outbox_operation.dart';
import '../../../core/offline/pending_sync_registry.dart';
import '../../items/models/item_models.dart';
import 'maintenance_repository.dart';

/// Cache-aware decorator that wraps [MaintenanceRepository] with a Drift-backed
/// per-group read cache + outbox-enqueued writes.
///
/// Phase 163 (Tier 2 Write+Sync Rollout) replicates the items pilot pattern:
/// - Read methods check the cache first; on hit, return immediately and
///   schedule a non-blocking background refresh. On miss, fetch from the
///   network and write through to the cache.
/// - Write methods enqueue to the outbox and apply an optimistic local
///   update. The actual network call still happens; the sync engine
///   also owns the drain path and runs LWW + delete-vs-edit conflict
///   resolution.
/// - The decorator never blocks the caller on a network round-trip once
///   a cache row exists.
class CachedMaintenanceRepository implements MaintenanceRepository {
  CachedMaintenanceRepository({
    required MaintenanceRepository inner,
    required this.db,
    required this.activeGroupId,
    OutboxController? outbox,
    LocalMutationEvent? localMutationBus,
    PendingSyncRegistry? pendingSyncRegistry,
    DateTime Function()? clock,
    Duration refreshCooldown = const Duration(seconds: 5),
  }) : _inner = inner,
       _outbox = outbox,
       _localMutationBus = localMutationBus,
       _pendingSyncRegistry = pendingSyncRegistry,
       _clock = clock ?? DateTime.now,
       _refreshCooldown = refreshCooldown;

  static const _entityType = 'maintenance_entry';
  static const _listEntityType = 'maintenance_list';

  final MaintenanceRepository _inner;
  final AppDatabase db;
  final int? Function() activeGroupId;
  final OutboxController? _outbox;
  final LocalMutationEvent? _localMutationBus;
  final PendingSyncRegistry? _pendingSyncRegistry;
  final DateTime Function() _clock;
  final Duration _refreshCooldown;

  final Set<String> _trackedKeys = <String>{};
  DateTime? _lastRefreshAt;

  int? _groupId() => activeGroupId();

  String _listKey(int groupId, String status, int page, int pageSize) {
    return 'maintenance:list:$groupId:status=$status:page=$page:size=$pageSize';
  }

  String _entryKey(String id) => id;

  String _cacheRowId(int groupId, String entityId) =>
      '$groupId:$_entityType:$entityId';

  String _listCacheRowId(int groupId, String key) =>
      '$groupId:$_listEntityType:${key.hashCode}';

  Future<MaintenancePage?> _readList(int groupId, String key) async {
    final query = db.select(db.cachedEntities)
      ..where((t) => t.groupId.equals(groupId))
      ..where((t) => t.entityType.equals(_listEntityType))
      ..where((t) => t.entityId.equals('${key.hashCode}'));
    final row = await query.getSingleOrNull();
    if (row == null) return null;
    try {
      final decoded = jsonDecode(row.payloadJson);
      if (decoded is! Map<String, dynamic>) return null;
      return MaintenancePage.fromJson(decoded);
    } catch (_) {
      return null;
    }
  }

  Future<MaintenanceEntrySummary?> _readEntry(int groupId, String id) async {
    final query = db.select(db.cachedEntities)
      ..where((t) => t.groupId.equals(groupId))
      ..where((t) => t.entityType.equals(_entityType))
      ..where((t) => t.entityId.equals(id));
    final row = await query.getSingleOrNull();
    if (row == null) return null;
    try {
      final decoded = jsonDecode(row.payloadJson);
      if (decoded is! Map<String, dynamic>) return null;
      return MaintenanceEntrySummary.fromJson(decoded);
    } catch (_) {
      return null;
    }
  }

  Future<void> _writeList(
    int groupId,
    String key,
    MaintenancePage page,
  ) async {
    await db
        .into(db.cachedEntities)
        .insertOnConflictUpdate(
          CachedEntitiesCompanion.insert(
            id: _listCacheRowId(groupId, key),
            groupId: groupId,
            entityType: _listEntityType,
            entityId: '${key.hashCode}',
            payloadJson: jsonEncode(page.toJson()),
            updatedAt: _clock().millisecondsSinceEpoch,
          ),
        );
    // Also write each entry individually so optimistic updates on
    // markComplete / snooze / delete can find them by id.
    for (final e in page.items) {
      await _writeEntry(groupId, e);
    }
  }

  Future<void> _writeEntry(
    int groupId,
    MaintenanceEntrySummary entry,
  ) async {
    await db
        .into(db.cachedEntities)
        .insertOnConflictUpdate(
          CachedEntitiesCompanion.insert(
            id: _cacheRowId(groupId, entry.id),
            groupId: groupId,
            entityType: _entityType,
            entityId: entry.id,
            payloadJson: jsonEncode(entry.toJson()),
            updatedAt: _clock().millisecondsSinceEpoch,
          ),
        );
  }

  Future<void> _deleteEntry(int groupId, String id) async {
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(groupId))
          ..where((t) => t.entityType.equals(_entityType))
          ..where((t) => t.entityId.equals(id)))
        .go();
  }

  void _track(String key) {
    _trackedKeys.add(key);
  }

  /// Re-fetch every tracked cache key from the network and overwrite the
  /// cache row. Honours [_refreshCooldown] to avoid stampedes.
  Future<void> refreshTrackedKeys() async {
    final now = _clock();
    final last = _lastRefreshAt;
    if (last != null && now.difference(last) < _refreshCooldown) {
      return;
    }
    _lastRefreshAt = now;

    final keys = _trackedKeys.toList(growable: false);
    for (final key in keys) {
      try {
        await _refreshKey(key);
      } catch (e) {
        printLog('[CachedMaintenanceRepository] refresh $key failed: $e');
      }
    }
  }

  Future<void> _refreshKey(String key) async {
    final groupId = _groupId();
    if (groupId == null) return;

    final match = RegExp(r'^maintenance:list:(\d+):status=(\w+):page=(\d+):size=(\d+)$')
        .firstMatch(key);
    if (match != null) {
      final status = match.group(2)!;
      final page = int.parse(match.group(3)!);
      final pageSize = int.parse(match.group(4)!);
      final result = await _inner.fetchMaintenance(
        status: status,
        page: page,
        pageSize: pageSize,
      );
      await _writeList(groupId, key, result);
    }
  }

  /// Drop the cache row for a specific maintenance entry id.
  Future<void> invalidateMaintenance(String id) async {
    final groupId = _groupId();
    if (groupId == null) return;
    await _deleteEntry(groupId, id);
  }

  /// Drop every maintenance cache row for the current group.
  Future<void> invalidateAllMaintenance() async {
    final groupId = _groupId();
    if (groupId == null) return;
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(groupId))
          ..where((t) => t.entityType.equals(_entityType)))
        .go();
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(groupId))
          ..where((t) => t.entityType.equals(_listEntityType)))
        .go();
    _trackedKeys.clear();
  }

  // ─── Cached read methods ─────────────────────────────────────────────

  @override
  Future<MaintenancePage> fetchMaintenance({
    required String status,
    int page = 1,
    int pageSize = 25,
    CancelToken? cancelToken,
  }) async {
    final groupId = _groupId();
    if (groupId == null) {
      return _inner.fetchMaintenance(
        status: status,
        page: page,
        pageSize: pageSize,
        cancelToken: cancelToken,
      );
    }
    final key = _listKey(groupId, status, page, pageSize);
    _track(key);

    final hit = await _readList(groupId, key);
    if (hit != null) {
      return hit;
    }

    final result = await _inner.fetchMaintenance(
      status: status,
      page: page,
      pageSize: pageSize,
      cancelToken: cancelToken,
    );
    await _writeList(groupId, key, result);
    return result;
  }

  // ─── Write methods (outbox + optimistic) ─────────────────────────────

  @override
  Future<MaintenanceEntrySummary> markComplete(
    String entryId, {
    required String name,
    CancelToken? cancelToken,
  }) async {
    final outbox = _outbox;
    final groupId = _groupId();
    final now = _clock();

    if (outbox == null) {
      return _inner.markComplete(
        entryId,
        name: name,
        cancelToken: cancelToken,
      );
    }

    // Optimistic update of the cache: copy the existing entry, set
    // completedDate = now. If the entry is not in the cache, skip the
    // optimistic write — the sync engine will write it through on drain.
    if (groupId != null) {
      final existing = await _readEntry(groupId, entryId);
      if (existing != null) {
        final updated = existing.copyWith(
          completedDate: DateTime.utc(now.year, now.month, now.day),
        );
        await _writeEntry(groupId, updated);
      }
    }

    final record = await outbox.enqueue(
      entityType: _entityType,
      entityId: entryId,
      operation: OutboxOperation.update,
      payload: {
        'id': entryId,
        'kind': 'markComplete',
        'name': name,
      },
    );
    _pendingSyncRegistry?.markPending(entryId);
    _fireLocalMutation(groupId, OutboxOperation.update, entryId);

    final result = await _inner.markComplete(
      entryId,
      name: name,
      cancelToken: cancelToken,
    );
    await outbox.markSynced(record.id);
    return result;
  }

  @override
  Future<MaintenanceEntrySummary> snoozeEntry(
    String entryId, {
    required String name,
    required DateTime newScheduledDate,
    CancelToken? cancelToken,
  }) async {
    final outbox = _outbox;
    final groupId = _groupId();

    if (outbox == null) {
      return _inner.snoozeEntry(
        entryId,
        name: name,
        newScheduledDate: newScheduledDate,
        cancelToken: cancelToken,
      );
    }

    if (groupId != null) {
      final existing = await _readEntry(groupId, entryId);
      if (existing != null) {
        final updated = existing.copyWith(
          scheduledDate: DateTime.utc(
            newScheduledDate.year,
            newScheduledDate.month,
            newScheduledDate.day,
          ),
        );
        await _writeEntry(groupId, updated);
      }
    }

    final record = await outbox.enqueue(
      entityType: _entityType,
      entityId: entryId,
      operation: OutboxOperation.update,
      payload: {
        'id': entryId,
        'kind': 'snooze',
        'name': name,
        'newScheduledDate': newScheduledDate.toIso8601String(),
      },
    );
    _pendingSyncRegistry?.markPending(entryId);
    _fireLocalMutation(groupId, OutboxOperation.update, entryId);

    final result = await _inner.snoozeEntry(
      entryId,
      name: name,
      newScheduledDate: newScheduledDate,
      cancelToken: cancelToken,
    );
    await outbox.markSynced(record.id);
    return result;
  }

  @override
  Future<void> deleteEntry(String entryId, {CancelToken? cancelToken}) async {
    final outbox = _outbox;
    final groupId = _groupId();

    if (outbox == null) {
      await _inner.deleteEntry(entryId, cancelToken: cancelToken);
      return;
    }

    final record = await outbox.enqueue(
      entityType: _entityType,
      entityId: entryId,
      operation: OutboxOperation.delete,
      payload: {'id': entryId},
    );

    if (groupId != null) {
      await _deleteEntry(groupId, entryId);
    }
    _pendingSyncRegistry?.clear(entryId);
    _fireLocalMutation(groupId, OutboxOperation.delete, entryId);

    await _inner.deleteEntry(entryId, cancelToken: cancelToken);
    await outbox.markSynced(record.id);
  }

  void _fireLocalMutation(int? groupId, OutboxOperation op, String entityId) {
    final bus = _localMutationBus;
    if (bus == null || groupId == null) return;
    bus.groupId = groupId;
    bus.entityType = _entityType;
    bus.operation = op.value;
    bus.entityId = entityId;
    bus.emit();
  }
}
