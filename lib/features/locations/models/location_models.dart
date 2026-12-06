// ignore_for_file: invalid_annotation_target

import 'dart:convert';
import 'dart:math' as math;
import 'dart:ui' show Size;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'location_models.freezed.dart';
part 'location_models.g.dart';

@freezed
abstract class LocationRelationSummary with _$LocationRelationSummary {
  const factory LocationRelationSummary({
    required String id,
    required String name,
  }) = _LocationRelationSummary;

  factory LocationRelationSummary.fromJson(Map<String, dynamic> json) =>
      _$LocationRelationSummaryFromJson(json);
}

@freezed
abstract class LocationSummary with _$LocationSummary {
  const factory LocationSummary({
    required String id,
    required String name,
    String? description,
    required DateTime createdAt,
    required DateTime updatedAt,
    LocationRelationSummary? parent,
    @Default(<LocationRelationSummary>[])
    List<LocationRelationSummary> children,

    /// Live (not trashed/archived) items stored directly here.
    @Default(0) int itemCount,

    /// [itemCount] plus the items in every sub-location.
    @Default(0) int itemCountRecursive,

    /// Sum of the direct items' quantities.
    @Default(0) int totalQuantity,
    num? totalPrice,
    @Default(<String>[]) List<String> itemTypes,
    @Default(<String>[]) List<String> assignedModules,
  }) = _LocationSummary;

  factory LocationSummary.fromJson(Map<String, dynamic> json) =>
      _$LocationSummaryFromJson(json);
}

@freezed
abstract class LocationTreeApiNode with _$LocationTreeApiNode {
  const factory LocationTreeApiNode({
    required String id,
    required String name,
    String? description,
    required String type,
    @Default(<LocationTreeApiNode>[]) List<LocationTreeApiNode> children,
    @Default(<String>[]) List<String> itemTypes,
    @Default(<String>[]) List<String> assignedModules,
  }) = _LocationTreeApiNode;

  factory LocationTreeApiNode.fromJson(Map<String, dynamic> json) =>
      _$LocationTreeApiNodeFromJson(json);
}

@freezed
abstract class LocationTreeNode with _$LocationTreeNode {
  const factory LocationTreeNode({
    required String id,
    required String name,
    String? description,
    @Default(<LocationTreeNode>[]) List<LocationTreeNode> children,
    @Default(<ItemTreeNode>[]) List<ItemTreeNode> items,
    @Default(0) int directItemCount,
    @Default(0) int recursiveItemCount,
    @Default(<String>[]) List<String> itemTypes,
    @Default(<String>[]) List<String> assignedModules,
  }) = _LocationTreeNode;

  factory LocationTreeNode.fromJson(Map<String, dynamic> json) =>
      _$LocationTreeNodeFromJson(json);
}

@freezed
abstract class LocationCreateInput with _$LocationCreateInput {
  const factory LocationCreateInput({
    required String name,
    @Default('') String description,
    String? parentId,
    @Default(<String>[]) List<String> itemTypes,
    @Default(<String>[]) List<String> assignedModules,
  }) = _LocationCreateInput;

  factory LocationCreateInput.fromJson(Map<String, dynamic> json) =>
      _$LocationCreateInputFromJson(json);
}

@freezed
abstract class LocationUpdateInput with _$LocationUpdateInput {
  const factory LocationUpdateInput({
    required String name,

    /// Null leaves the stored description untouched (the PUT omits it).
    String? description,
    String? parentId,
    @Default(<String>[]) List<String> itemTypes,
    @Default(<String>[]) List<String> assignedModules,
  }) = _LocationUpdateInput;

  factory LocationUpdateInput.fromJson(Map<String, dynamic> json) =>
      _$LocationUpdateInputFromJson(json);
}

@freezed
abstract class ItemTreeNode with _$ItemTreeNode {
  const factory ItemTreeNode({required String id, required String name}) =
      _ItemTreeNode;

  factory ItemTreeNode.fromJson(Map<String, dynamic> json) =>
      _$ItemTreeNodeFromJson(json);
}

@freezed
abstract class ItemTypeSpec with _$ItemTypeSpec {
  const factory ItemTypeSpec({required String key, required String label}) =
      _ItemTypeSpec;

  factory ItemTypeSpec.fromJson(Map<String, dynamic> json) =>
      _$ItemTypeSpecFromJson(json);
}

@freezed
abstract class ItemTypeSpecGroup with _$ItemTypeSpecGroup {
  const factory ItemTypeSpecGroup({
    required String moduleId,
    required String name,
    @Default(<ItemTypeSpec>[]) List<ItemTypeSpec> types,
  }) = _ItemTypeSpecGroup;

  factory ItemTypeSpecGroup.fromJson(Map<String, dynamic> json) =>
      _$ItemTypeSpecGroupFromJson(json);
}

@freezed
abstract class LocationCatalog with _$LocationCatalog {
  const factory LocationCatalog({
    @Default(<ItemTypeSpec>[]) List<ItemTypeSpec> core,
    @Default(<ItemTypeSpecGroup>[]) List<ItemTypeSpecGroup> modules,
  }) = _LocationCatalog;

  factory LocationCatalog.fromJson(Map<String, dynamic> json) =>
      _$LocationCatalogFromJson(json);

  factory LocationCatalog.empty() => const LocationCatalog();
}

@freezed
abstract class FloorPlanMarker with _$FloorPlanMarker {
  const factory FloorPlanMarker({
    required String id,
    required double x,
    required double y,
    required String itemId,
    String? itemName,
  }) = _FloorPlanMarker;

  factory FloorPlanMarker.fromJson(Map<String, dynamic> json) =>
      _$FloorPlanMarkerFromJson(json);
}

@freezed
abstract class FloorPlan with _$FloorPlan {
  const factory FloorPlan({
    String? id,
    String? locationId,
    // ponytail: server field is `imagePath`, Flutter field renamed/stayed `imageUrl`
    @JsonKey(name: 'imagePath') String? imageUrl,

    /// [floorPlanMarkersFractions]: marker x/y are 0..1 fractions of the
    /// image. 0: legacy web stage pixels (server could not read the image
    /// size, or an older server/cache entry); see [FloorPlanMarkersX].
    @JsonKey(readValue: _readMarkersVersion)
    @Default(floorPlanMarkersFractions)
    int markersVersion,
    // Typed `markerList` (L2) when present, else the legacy `markers`
    // JSON string / array; parsed per [markersVersion] in [_readMarkers].
    @JsonKey(readValue: _readMarkers, fromJson: _markersFromJson)
    @Default(<FloorPlanMarker>[])
    List<FloorPlanMarker> markers,

    /// Row version for optimistic concurrency (`If-Match`). Null from a
    /// backend that predates versions.
    int? version,
  }) = _FloorPlan;

  factory FloorPlan.fromJson(Map<String, dynamic> json) =>
      _$FloorPlanFromJson(json);
}

/// `markersVersion` of a plan whose marker x/y are 0..1 image fractions.
const floorPlanMarkersFractions = 1;

/// Legacy (markersVersion 0) markers were written by the web editor in
/// stage pixels: the image fitted inside 800×600, never upscaled. The app
/// holds them as pixels / 800×600 until the image size is known, then
/// [FloorPlanMarkersX.withImageFractions] converts them like the server's
/// one-off migration does.
const floorPlanStageWidth = 800.0;
const floorPlanStageHeight = 600.0;

/// The web stage for an image: fitted inside 800×600, never upscaled.
Size floorPlanStageSize(Size image) {
  if (image.isEmpty) {
    return const Size(floorPlanStageWidth, floorPlanStageHeight);
  }
  final ratio = math.min(
    1.0,
    math.min(
      floorPlanStageWidth / image.width,
      floorPlanStageHeight / image.height,
    ),
  );
  return Size(
    (image.width * ratio).roundToDouble(),
    (image.height * ratio).roundToDouble(),
  );
}

extension FloorPlanMarkersX on FloorPlan {
  /// The plan with its markers as fractions of [image]. Legacy plans
  /// (markersVersion 0) are divided by the web stage fit; others are
  /// returned as is.
  FloorPlan withImageFractions(Size image) {
    if (markersVersion >= floorPlanMarkersFractions) return this;
    final stage = floorPlanStageSize(image);
    final sx = stage.width / floorPlanStageWidth;
    final sy = stage.height / floorPlanStageHeight;
    return copyWith(
      markersVersion: floorPlanMarkersFractions,
      markers: List.unmodifiable([
        for (final m in markers)
          m.copyWith(
            x: (m.x / sx).clamp(0.0, 1.0),
            y: (m.y / sy).clamp(0.0, 1.0),
          ),
      ]),
    );
  }
}

extension FloorPlanMarkerApiX on FloorPlanMarker {
  /// Typed marker for `PUT …/floor-plan/markers` with `units: "fraction"`
  /// (x/y are 0..1 of the image). The server shows `label` as the name.
  Map<String, dynamic> toApiJson() => <String, dynamic>{
    'id': id,
    'itemId': itemId,
    'x': x,
    'y': y,
    'label': _markerLabel(itemName),
  };
}

/// The backend rejects labels over 255 bytes (422); item names may be
/// longer once UTF-8 encoded.
String _markerLabel(String? name) {
  var label = name ?? '';
  while (utf8.encode(label).length > 255) {
    label = String.fromCharCodes(label.runes.take(label.runes.length - 1));
  }
  return label;
}

Object? _readMarkersVersion(Map<dynamic, dynamic> json, String key) {
  final v = json[key];
  return v is num ? v.toInt() : 0;
}

Object? _readMarkers(Map<dynamic, dynamic> json, String key) {
  final fractions =
      (_readMarkersVersion(json, 'markersVersion') as int) >=
      floorPlanMarkersFractions;
  final list = json['markerList'];
  return _parseMarkers(list is List ? list : json[key], fractions: fractions);
}

List<FloorPlanMarker> _markersFromJson(Object? raw) =>
    raw is List<FloorPlanMarker> ? raw : const <FloorPlanMarker>[];

List<FloorPlanMarker> _parseMarkers(Object? raw, {required bool fractions}) {
  if (raw == null) return const <FloorPlanMarker>[];
  Object? decoded = raw;
  if (raw is String) {
    if (raw.trim().isEmpty) return const <FloorPlanMarker>[];
    try {
      decoded = json.decode(raw);
    } on FormatException {
      return const <FloorPlanMarker>[];
    }
  }
  if (decoded is! List) return const <FloorPlanMarker>[];
  final markers = <FloorPlanMarker>[];
  for (var i = 0; i < decoded.length; i++) {
    final marker = _markerFromWire(decoded[i], i, fractions: fractions);
    if (marker != null) markers.add(marker);
  }
  return List.unmodifiable(markers);
}

/// Parses one marker written by either client. Skips entries without an
/// item or coordinates instead of failing the whole floor plan.
FloorPlanMarker? _markerFromWire(
  Object? raw,
  int index, {
  required bool fractions,
}) {
  if (raw is FloorPlanMarker) return raw;
  if (raw is! Map) return null;
  final itemId = raw['itemId'];
  final x = raw['x'];
  final y = raw['y'];
  if (itemId is! String || itemId.isEmpty || x is! num || y is! num) {
    return null;
  }
  // Legacy: values within 0..1 on both axes are already stage-normalised
  // (app cache, older app builds); anything larger is a stage pixel.
  final normalised = fractions || (x <= 1 && y <= 1 && x >= 0 && y >= 0);
  final nx = normalised ? x.toDouble() : x / floorPlanStageWidth;
  final ny = normalised ? y.toDouble() : y / floorPlanStageHeight;
  final rawId = raw['id'];
  final name = raw['itemName'] ?? raw['label'];
  return FloorPlanMarker(
    id: rawId is String && rawId.isNotEmpty ? rawId : '$itemId#$index',
    x: nx.clamp(0.0, 1.0),
    y: ny.clamp(0.0, 1.0),
    itemId: itemId,
    itemName: name is String && name.isNotEmpty ? name : null,
  );
}

List<LocationTreeNode> normalizeLocationTree(List<LocationTreeApiNode> nodes) {
  return nodes
      .where((node) => node.type == _locationNodeType)
      .map(_normalizeLocationNode)
      .toList(growable: false);
}

LocationTreeNode _normalizeLocationNode(LocationTreeApiNode node) {
  final locationChildren = node.children
      .where((child) => child.type == _locationNodeType)
      .map(_normalizeLocationNode)
      .toList(growable: false);

  final itemChildren = node.children
      .where((child) => child.isItem)
      .map((child) => ItemTreeNode(id: child.id, name: child.name))
      .toList(growable: false);

  final directItemCount = node.children.where((child) => child.isItem).length;
  final recursiveItemCount = _countItemDescendants(node);

  return LocationTreeNode(
    id: node.id,
    name: node.name,
    description: node.description,
    children: locationChildren,
    items: itemChildren,
    directItemCount: directItemCount,
    recursiveItemCount: recursiveItemCount,
    itemTypes: node.itemTypes,
    assignedModules: node.assignedModules,
  );
}

int _countItemDescendants(LocationTreeApiNode node) {
  var total = 0;
  for (final child in node.children) {
    if (child.isItem) {
      total += 1;
    }
    total += _countItemDescendants(child);
  }
  return total;
}

const _locationNodeType = 'location';
const _itemNodeType = 'item';

extension LocationTreeApiNodeX on LocationTreeApiNode {
  bool get isItem => type == _itemNodeType;
}

bool _nodeMatchesCatalog({
  required List<String> nodeItemTypes,
  required List<String> nodeAssignedModules,
  required List<String> filterItemTypes,
  required List<String> filterModules,
}) {
  // Wildcard: empty filter side = match. Otherwise intersect required.
  // AND across dimensions, OR within.
  final modOk =
      filterModules.isEmpty ||
      nodeAssignedModules.isEmpty ||
      filterModules.any(nodeAssignedModules.contains);
  final typeOk =
      filterItemTypes.isEmpty ||
      nodeItemTypes.isEmpty ||
      filterItemTypes.any(nodeItemTypes.contains);
  return modOk && typeOk;
}

List<LocationTreeNode> filterLocationTree(
  List<LocationTreeNode> nodes, {
  List<String> itemTypes = const <String>[],
  List<String> assignedModules = const <String>[],
}) {
  if (itemTypes.isEmpty && assignedModules.isEmpty) {
    return nodes;
  }

  // Returns (matchedNode?, didMatch). When the node doesn't match, its
  // filtered descendants get promoted up (siblings of the omitted parent).
  (LocationTreeNode?, bool) prune(LocationTreeNode node) {
    final matchedChildren = <LocationTreeNode>[];
    for (final child in node.children) {
      final (sub, _) = prune(child);
      if (sub != null) matchedChildren.add(sub);
    }
    final matches = _nodeMatchesCatalog(
      nodeItemTypes: node.itemTypes,
      nodeAssignedModules: node.assignedModules,
      filterItemTypes: itemTypes,
      filterModules: assignedModules,
    );
    if (matches) {
      return (node.copyWith(children: matchedChildren), true);
    }
    if (matchedChildren.isEmpty) {
      return (null, false);
    }
    // Parent doesn't match — promote its matching children up.
    // We re-anchor them at this level so the caller's tree shape stays flat.
    return (
      LocationTreeNode(
        id: node.id,
        name: node.name,
        description: node.description,
        children: matchedChildren,
        items: node.items,
        directItemCount: node.directItemCount,
        recursiveItemCount: node.recursiveItemCount,
        itemTypes: node.itemTypes,
        assignedModules: node.assignedModules,
      ),
      false,
    );
  }

  final out = <LocationTreeNode>[];
  for (final node in nodes) {
    final (sub, _) = prune(node);
    if (sub != null) out.add(sub);
  }
  return out;
}
