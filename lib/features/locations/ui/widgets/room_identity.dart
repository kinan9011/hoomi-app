import 'package:flutter/material.dart';

import '../../data/taxonomy_controller.dart';
import '../../models/location_models.dart';

/// Design room hues (`HROOMS`, `hoomi-core.jsx:39`).
const kRoomHues = <double>[40, 205, 290, 70, 250, 190, 330, 20];

/// Room glyph; the location model has no icon field.
const kRoomIcon = Icons.meeting_room_rounded;

/// Stable hue for the top-level location [roomId] (FNV-1a, so it is the same
/// on every run and platform, unlike `String.hashCode`).
double roomHue(String roomId) {
  var h = 0x811c9dc5;
  for (final c in roomId.codeUnits) {
    h = ((h ^ c) * 0x01000193) & 0xffffffff;
  }
  return kRoomHues[h % kRoomHues.length];
}

/// A location resolved to its room (top-level ancestor).
class RoomRef {
  const RoomRef({required this.room, required this.place});

  /// Top-level location.
  final LocationTreeNode room;

  /// The location itself (== [room] when it is top-level).
  final LocationTreeNode place;

  double get hue => roomHue(room.id);
  bool get isRoom => room.id == place.id;

  /// "Room · spot" (just "Room" when the item sits in the room itself).
  String get label => isRoom ? room.name : '${room.name} · ${place.name}';
}

/// Resolves [locationId] to its room using the loaded tree, or null when the
/// tree doesn't know it (not loaded yet, or deleted).
RoomRef? roomFor(TaxonomyState taxonomy, String? locationId) {
  if (locationId == null) return null;
  var rootId = locationId;
  final seen = <String>{};
  while (seen.add(rootId)) {
    final parent = taxonomy.parentOfId[rootId];
    if (parent == null) break;
    rootId = parent;
  }
  LocationTreeNode? room;
  for (final n in taxonomy.locationTree) {
    if (n.id == rootId) room = n;
  }
  if (room == null) return null;
  final place = _find(room, locationId);
  return place == null ? null : RoomRef(room: room, place: place);
}

LocationTreeNode? _find(LocationTreeNode node, String id) {
  if (node.id == id) return node;
  for (final c in node.children) {
    final hit = _find(c, id);
    if (hit != null) return hit;
  }
  return null;
}
