// ignore_for_file: prefer_initializing_formals

import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/events/local_mutation_event.dart';
import '../../../core/logging/logs.dart';
import '../../../core/offline/entity_versions.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import '../../../core/offline/outbox_controller.dart';
import '../../../core/offline/outbox_operation.dart';
import '../../../core/offline/pending_sync_registry.dart';
import '../../items/models/item_models.dart';
import 'maintenance_repository.dart';

/// Cache-aware decorator that wraps [MaintenanceRepository] with a Drift-backed
/// per-group read cache + outbox-enqueued writes.
///
/// - Reads are network-first: the list is fetched from the server and written
///   through; on a transport or 5xx failure the cached page is served. (The
///   earlier cache-first read never refreshed, so the screen kept showing the
///   first page it ever saw — no recurring follow-up entries, no edits made
///   from the item sheet or other devices.)
/// - Writes enqueue to the outbox, patch the cached entry and every cached
///   list page optimistically (so an offline "mark complete" moves the entry
///   out of the Scheduled page), then dispatch the network call.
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

  /// Filters go last, sorted, as a query string (`:f=dueBefore=…&q=…`), so
  /// unfiltered keys stay as they were.
  String _listKey(
    int groupId,
    String status,
    int page,
    int pageSize,
    Map<String, String> filters,
  ) {
    final key =
        'maintenance:list:$groupId:status=$status:page=$page:size=$pageSize';
    if (filters.isEmpty) return key;
    final sorted = {
      for (final k in filters.keys.toList()..sort()) k: filters[k]!,
    };
    return '$key:f=${Uri(queryParameters: sorted).query}';
  }

  String _cacheRowId(int groupId, String entityId) =>
      '$groupId:$_entityType:$entityId';

  // The key itself is the entity id: `String.hashCode` is not guaranteed to
  // be stable across app runs, so a hashed id could miss its own row.
  String _listCacheRowId(int groupId, String key) =>
      '$groupId:$_listEntityType:$key';

  static final _listKeyPattern = RegExp(
    r'^maintenance:list:(\d+):status=(\w+):page=(\d+):size=(\d+)(?::f=(.*))?$',
  );

  Future<MaintenancePage?> _readList(int groupId, String key) async {
    final query = db.select(db.cachedEntities)
      ..where((t) => t.groupId.equals(groupId))
      ..where((t) => t.entityType.equals(_listEntityType))
      ..where((t) => t.entityId.equals(key));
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

  Future<void> _writeList(int groupId, String key, MaintenancePage page) async {
    await db
        .into(db.cachedEntities)
        .insertOnConflictUpdate(
          CachedEntitiesCompanion.insert(
            id: _listCacheRowId(groupId, key),
            groupId: groupId,
            entityType: _listEntityType,
            entityId: key,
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

  Future<void> _writeEntry(int groupId, MaintenanceEntrySummary entry) async {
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

    final match = _listKeyPattern.firstMatch(key);
    if (match != null) {
      final status = match.group(2)!;
      final page = int.parse(match.group(3)!);
      final pageSize = int.parse(match.group(4)!);
      final filters = match.group(5);
      final result = await _inner.fetchMaintenance(
        status: status,
        page: page,
        pageSize: pageSize,
        filters: filters == null ? const {} : Uri.splitQueryString(filters),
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
    Map<String, String> filters = const {},
    CancelToken? cancelToken,
  }) async {
    final groupId = _groupId();
    if (groupId == null) {
      return _inner.fetchMaintenance(
        status: status,
        page: page,
        pageSize: pageSize,
        filters: filters,
        cancelToken: cancelToken,
      );
    }
    final key = _listKey(groupId, status, page, pageSize, filters);
    _track(key);

    try {
      final result = await _inner.fetchMaintenance(
        status: status,
        page: page,
        pageSize: pageSize,
        filters: filters,
        cancelToken: cancelToken,
      );
      // A group switch mid-flight must not file this page under the new group.
      if (_groupId() == groupId) {
        try {
          await _writeList(groupId, key, result);
        } catch (e) {
          printLog('[CachedMaintenanceRepository] cache write failed: $e');
        }
      }
      return result;
    } catch (error, stackTrace) {
      // Only transport / server failures fall back to the cache: auth and
      // permission errors must surface, and cancellation is not a failure.
      if (error is! NetworkException && error is! ServerException) rethrow;
      final hit = await _readList(groupId, key);
      if (hit != null) {
        printLog(
          '[CachedMaintenanceRepository] network read failed, serving cache: '
          '$error',
        );
        return hit;
      }
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  // ─── Write methods (outbox + optimistic) ─────────────────────────────

  @override
  Future<MaintenanceEntrySummary> updateEntry(
    String entryId,
    MaintenanceEntryUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final outbox = _outbox;
    if (outbox == null) {
      return _inner.updateEntry(entryId, request, cancelToken: cancelToken);
    }
    final groupId = _groupId();
    final baselineVersion = await readCachedEntityVersion(
      db,
      groupId,
      _entityType,
      entryId,
    );
    await _applyOptimistic(
      groupId,
      entryId,
      (existing) => existing.copyWith(
        name: request.name,
        scheduledDate: request.scheduledDate,
        completedDate: request.completedDate,
        cost: request.cost,
        description: request.description,
        recurringIntervalDays: request.recurringIntervalDays,
      ),
    );

    final record = await outbox.enqueue(
      entityType: _entityType,
      entityId: entryId,
      operation: OutboxOperation.update,
      payload: {
        'id': entryId,
        'kind': 'put',
        'name': request.name,
        'request': request.toJson(),
      },
      baselineVersion: baselineVersion,
    );
    _pendingSyncRegistry?.markPending(entryId);
    _fireLocalMutation(groupId, OutboxOperation.update, entryId);

    return outbox.dispatch(
      record,
      () => _inner.updateEntry(entryId, request, cancelToken: cancelToken),
    );
  }

  @override
  Future<void> patchEntry(
    String entryId,
    Map<String, Object?> fields, {
    CancelToken? cancelToken,
  }) async {
    final outbox = _outbox;
    if (outbox == null) {
      return _inner.patchEntry(entryId, fields, cancelToken: cancelToken);
    }
    final groupId = _groupId();
    final baselineVersion = await readCachedEntityVersion(
      db,
      groupId,
      _entityType,
      entryId,
    );
    // The fields are JSON-shaped (`YYYY-MM-DD` dates), so merge on JSON.
    await _applyOptimistic(
      groupId,
      entryId,
      (existing) =>
          MaintenanceEntrySummary.fromJson({...existing.toJson(), ...fields}),
    );

    final record = await outbox.enqueue(
      entityType: _entityType,
      entityId: entryId,
      operation: OutboxOperation.update,
      payload: {'id': entryId, 'kind': 'patch', 'request': fields},
      baselineVersion: baselineVersion,
    );
    _pendingSyncRegistry?.markPending(entryId);
    _fireLocalMutation(groupId, OutboxOperation.update, entryId);

    await outbox.dispatch(
      record,
      () => _inner.patchEntry(entryId, fields, cancelToken: cancelToken),
    );
  }

  /// Patches the cached entry and every cached list page that holds it.
  Future<void> _applyOptimistic(
    int? groupId,
    String entryId,
    MaintenanceEntrySummary Function(MaintenanceEntrySummary existing) change,
  ) async {
    if (groupId == null) return;
    final existing = await _readEntry(groupId, entryId);
    if (existing == null) return;
    final updated = change(existing);
    await _writeEntry(groupId, updated);
    await _patchCachedLists(groupId, entryId, updated);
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
      baselineVersion: await readCachedEntityVersion(
        db,
        groupId,
        _entityType,
        entryId,
      ),
    );

    if (groupId != null) {
      await _deleteEntry(groupId, entryId);
      await _patchCachedLists(groupId, entryId, null);
    }
    _pendingSyncRegistry?.clear(entryId);
    _fireLocalMutation(groupId, OutboxOperation.delete, entryId);

    await outbox.dispatch(
      record,
      () => _inner.deleteEntry(entryId, cancelToken: cancelToken),
    );
  }

  /// Applies an optimistic change to every cached list page of [groupId]:
  /// [updated] replaces the entry, or removes it when null (delete) or when
  /// it no longer matches the page's status filter (completed / reopened).
  Future<void> _patchCachedLists(
    int groupId,
    String entryId,
    MaintenanceEntrySummary? updated,
  ) async {
    final rows =
        await (db.select(db.cachedEntities)
              ..where((t) => t.groupId.equals(groupId))
              ..where((t) => t.entityType.equals(_listEntityType)))
            .get();
    for (final row in rows) {
      final status = _listKeyPattern.firstMatch(row.entityId)?.group(2);
      final MaintenancePage page;
      try {
        final decoded = jsonDecode(row.payloadJson);
        if (decoded is! Map<String, dynamic>) continue;
        page = MaintenancePage.fromJson(decoded);
      } catch (_) {
        continue;
      }
      final index = page.items.indexWhere((e) => e.id == entryId);
      if (index < 0) continue;
      final keep =
          updated != null &&
          switch (status) {
            'scheduled' => updated.completedDate == null,
            'completed' => updated.completedDate != null,
            _ => true,
          };
      final items = [...page.items];
      if (keep) {
        items[index] = updated;
      } else {
        items.removeAt(index);
      }
      await _writeList(
        groupId,
        row.entityId,
        page.copyWith(
          items: items,
          total: keep ? page.total : (page.total - 1).clamp(0, page.total),
        ),
      );
    }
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
