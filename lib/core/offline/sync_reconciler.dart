import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:drift/drift.dart';

import '../../features/items/models/item_models.dart';
import 'client_id_generator.dart';
import 'hoomi_offline_database.dart';

/// Reconciles a freshly-pulled server list of `items` into the local
/// [CachedEntities] table.
///
/// Phase 160 plan 04 owns this class because the work has three subtle
/// constraints the foreground `SyncEngine.pullDeltas()` would have to
/// re-discover if it tried to do it inline:
///
/// 1. The `CachedEntities` table is feature-agnostic and the same
///    `entity_type = 'item'` column is shared by two row shapes — a true
///    detail row keyed by raw item id, and a list/path/lending/etc. cache
///    blob keyed by a composite `'items:list:1:12345'`-style id. The
///    soft-delete-missing sweep must skip the composite rows entirely.
/// 2. A local edit that still has a pending outbox mutation must never be
///    overwritten or soft-deleted — `excludeEntityIds` carries the
///    already-flushed-or-not-yet-synced local ids; the reconciler also
///    defends in depth by skipping `ClientIdGenerator.isClientId` rows.
/// 3. `SyncCursors` is still written after every successful reconcile so
///    the schema is forward-compatible with a future backend delta-cursor
///    upgrade, even though today's full-refetch path does not consume it
///    yet.
class SyncReconciler {
  SyncReconciler({required AppDatabase db}) : _db = db;

  final AppDatabase _db;

  static const _entityType = 'item';

  /// Upserts a detail row for every [serverItems] entry not in
  /// [excludeEntityIds] into [CachedEntities], then soft-deletes (sets `deleted = 1`) any cached
  /// detail row in the same `(groupId, entityType)` slice whose `entityId`
  /// is not present in [serverItems], not in [excludeEntityIds], and not a
  /// still-unsynced `client-` id. Composite cache blobs (rows whose
  /// `entityId` starts with `'items:'`) are never touched.
  Future<void> reconcileFullRefetch({
    required int groupId,
    required List<ItemSummary> serverItems,
    required Set<String> excludeEntityIds,
  }) async {
    final serverIds = serverItems.map((s) => s.id).toSet();

    // One transaction: atomic (D-19) and one fsync instead of one per row.
    await _db.transaction(() async {
      for (final item in serverItems) {
        // A row with a pending local mutation keeps its optimistic local
        // state (an edit, or a delete that removed the row) until the
        // flush lands — overwriting it here would revert/resurrect it.
        if (excludeEntityIds.contains(item.id)) continue;
        await _db
            .into(_db.cachedEntities)
            .insertOnConflictUpdate(
              CachedEntitiesCompanion.insert(
                id: '$groupId:$_entityType:${item.id}',
                groupId: groupId,
                entityType: _entityType,
                entityId: item.id,
                payloadJson: jsonEncode(item.toJson()),
                updatedAt: item.updatedAt.millisecondsSinceEpoch,
                deleted: const Value(0),
              ),
            );
      }

      final candidates =
          await (_db.select(_db.cachedEntities)
                ..where((t) => t.groupId.equals(groupId))
                ..where((t) => t.entityType.equals(_entityType))
                ..where((t) => t.deleted.equals(0)))
              .get();

      for (final row in candidates) {
        // Skip composite cache blobs (list/path/lending/etc) — their
        // entityId starts with 'items:' and they are NOT real items, so a
        // soft-delete-missing sweep must never touch them.
        if (row.entityId.startsWith('items:')) continue;
        if (serverIds.contains(row.entityId)) continue;
        if (excludeEntityIds.contains(row.entityId)) continue;
        if (ClientIdGenerator.isClientId(row.entityId)) continue;

        await (_db.update(_db.cachedEntities)
              ..where((t) => t.id.equals(row.id)))
            .write(const CachedEntitiesCompanion(deleted: Value(1)));
      }
    });
  }
}
