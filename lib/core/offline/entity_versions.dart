import 'dart:convert';

import 'package:drift/drift.dart';

import 'hoomi_offline_database.dart';

/// Where the offline cache keeps the server copy of an outbox entity.
typedef CacheLocation = ({String type, String id});

/// Outbox entity types whose server rows carry a `version` (optimistic
/// concurrency), mapped to their `CachedEntities` row. Null for entity types
/// without a version (spool/meter counters, stock moves, ...).
///
/// The cache rows hold the same JSON the server returns, so the `version`
/// of the last fetched copy is readable straight from the payload.
CacheLocation? cacheLocationFor(String outboxEntityType, String entityId) =>
    switch (outboxEntityType) {
      'item' => (type: 'item', id: entityId),
      'template' => (type: 'template', id: entityId),
      'maintenance_entry' => (type: 'maintenance_entry', id: entityId),
      'recipe' => (type: 'recipe', id: entityId),
      'supplies_item' => (type: 'supplies_item', id: entityId),
      'wardrobe_item' => (type: 'wardrobe_item', id: entityId),
      'location_floor_markers' => (
        type: 'location_floor_plan',
        id: 'floor:$entityId',
      ),
      _ => null,
    };

/// True when writes to [outboxEntityType] are version-checked server-side.
bool isVersionedEntityType(String outboxEntityType) =>
    cacheLocationFor(outboxEntityType, '') != null;

/// The cached `version` of an entity, or null when it was never fetched, is
/// from a build before the backend sent versions, or [groupId] is null. A
/// null baseline sends no `If-Match`, i.e. last write wins as before.
Future<int?> readCachedEntityVersion(
  AppDatabase db,
  int? groupId,
  String outboxEntityType,
  String entityId,
) async {
  if (groupId == null) return null;
  final location = cacheLocationFor(outboxEntityType, entityId);
  if (location == null) return null;
  final row =
      await (db.select(db.cachedEntities)
            ..where((t) => t.groupId.equals(groupId))
            ..where((t) => t.entityType.equals(location.type))
            ..where((t) => t.entityId.equals(location.id)))
          .getSingleOrNull();
  if (row == null) return null;
  try {
    final decoded = jsonDecode(row.payloadJson);
    final v = decoded is Map ? decoded['version'] : null;
    return v is num ? v.toInt() : null;
  } catch (_) {
    return null;
  }
}
