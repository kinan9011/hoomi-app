import 'dart:async';
import 'dart:convert';

import 'hoomi_offline_database.dart';

/// Shared cache-first read helpers for `Cached{Feature}Repository` decorators.
///
/// Phase 162 introduces this mixin so the six Tier 1 module decorators
/// (`CachedLocationsRepository`, `CachedTagsRepository`, etc.) don't
/// duplicate the read-through-cache / background-refresh machinery that
/// `CachedItemsRepository` carries. The mixin owns:
///
/// - The `CachedEntities` lookup (`readCachedJson`).
/// - The `CachedEntities` upsert (`writeCachedJson`).
/// - The tracked-key set + cooldown refresh loop (`refreshTrackedKeys`).
///
/// The decorator provides a `refresher` closure so the mixin stays
/// feature-agnostic. The closure maps a cache key back to a network
/// re-fetch — by parsing the key prefix and dispatching to the right
/// inner-repository method.
///
/// **Ponytail:** kept intentionally narrow. Do not add write methods
/// (Phase 159 owns the outbox, not this mixin).
mixin CachedReadDecorator {
  AppDatabase get db;
  int? Function() get activeGroupId;
  DateTime Function() get clock;
  Duration get refreshCooldown;

  /// In-memory set of cache keys touched since the last refresh.
  Set<String> trackedKeys = <String>{};

  DateTime? _lastRefreshAt;

  /// Read a cached payload, or `null` on miss. The caller decides how to
  /// decode it (the mixin only carries opaque JSON).
  Future<Map<String, dynamic>?> readCachedJson({
    required int groupId,
    required String entityType,
    required String entityId,
  }) async {
    final query = db.select(db.cachedEntities)
      ..where((t) => t.groupId.equals(groupId))
      ..where((t) => t.entityType.equals(entityType))
      ..where((t) => t.entityId.equals(entityId));
    final row = await query.getSingleOrNull();
    if (row == null) return null;
    try {
      final decoded = jsonDecode(row.payloadJson);
      if (decoded is Map<String, dynamic>) return decoded;
    } catch (_) {}
    return null;
  }

  /// Upsert a payload into the cache row.
  Future<void> writeCachedJson({
    required int groupId,
    required String entityType,
    required String entityId,
    required Map<String, dynamic> payload,
    DateTime? lastFetchedAt,
  }) async {
    final ts = lastFetchedAt ?? clock();
    await db
        .into(db.cachedEntities)
        .insertOnConflictUpdate(
          CachedEntitiesCompanion.insert(
            id: '$groupId:$entityType:$entityId',
            groupId: groupId,
            entityType: entityType,
            entityId: entityId,
            payloadJson: jsonEncode(payload),
            updatedAt: ts.millisecondsSinceEpoch,
          ),
        );
  }

  /// Drop the cache row for a specific entity id (called by the
  /// WebSocket invalidation flow / post-mutation cleanup).
  Future<void> deleteCachedJson({
    required int groupId,
    required String entityType,
    required String entityId,
  }) async {
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(groupId))
          ..where((t) => t.entityType.equals(entityType))
          ..where((t) => t.entityId.equals(entityId)))
        .go();
  }

  /// Returns the `updated_at` timestamp of the cached row, or null when
  /// no row exists. Used by dashboard/reports to render the staleness pill.
  Future<DateTime?> readCachedTimestamp({
    required int groupId,
    required String entityType,
    required String entityId,
  }) async {
    final query = db.select(db.cachedEntities)
      ..where((t) => t.groupId.equals(groupId))
      ..where((t) => t.entityType.equals(entityType))
      ..where((t) => t.entityId.equals(entityId));
    final row = await query.getSingleOrNull();
    if (row == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(row.updatedAt, isUtc: true);
  }

  /// Re-fetch every tracked cache key from the network and overwrite the
  /// cache row. Honours [refreshCooldown] to avoid stampedes.
  ///
  /// Designed to be called from [scheduleMicrotask] so it never blocks
  /// the caller. Network failures are logged and swallowed.
  ///
  /// [refresher] is a closure the decorator supplies that knows how to
  /// re-fetch a given cache key. It returns `null` for keys that cannot
  /// be refreshed (e.g. list-query keys whose params hash is not
  /// reversible), or a JSON payload that is written back to the cache.
  Future<void> refreshTrackedKeys(
    Future<Map<String, dynamic>?> Function(String key)? refresher,
  ) async {
    final now = clock();
    final last = _lastRefreshAt;
    if (last != null && now.difference(last) < refreshCooldown) {
      return;
    }
    _lastRefreshAt = now;

    if (refresher == null) return;
    final keys = trackedKeys.toList(growable: false);
    for (final key in keys) {
      try {
        // Capture the group *before* the fetch: a switch while it is in
        // flight must not file the old group's payload under the new one.
        final groupId = activeGroupId();
        if (groupId == null) continue;
        final payload = await refresher(key);
        if (payload == null || activeGroupId() != groupId) continue;
        final parts = key.split(':');
        if (parts.length < 3) continue;
        final entityType = parts[0];
        final entityId = parts.sublist(2).join(':');
        await writeCachedJson(
          groupId: groupId,
          entityType: entityType,
          entityId: entityId,
          payload: payload,
          lastFetchedAt: now,
        );
      } catch (_) {
        // Swallow — next refresh will retry.
      }
    }
  }

  /// Drop every cache row for a given entity type in the current group.
  /// Used by `invalidateAll{Feature}`.
  Future<void> invalidateAllOfType(String entityType) async {
    final groupId = activeGroupId();
    if (groupId == null) return;
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(groupId))
          ..where((t) => t.entityType.equals(entityType)))
        .go();
    trackedKeys.removeWhere((k) => k.startsWith('$entityType:'));
  }
}
