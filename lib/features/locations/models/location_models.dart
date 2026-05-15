// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'location_models.freezed.dart';
part 'location_models.g.dart';

@freezed
class LocationRelationSummary with _$LocationRelationSummary {
  const factory LocationRelationSummary({
    required String id,
    required String name,
  }) = _LocationRelationSummary;

  factory LocationRelationSummary.fromJson(Map<String, dynamic> json) =>
      _$LocationRelationSummaryFromJson(json);
}

@freezed
class LocationSummary with _$LocationSummary {
  const factory LocationSummary({
    required String id,
    required String name,
    String? description,
    required DateTime createdAt,
    required DateTime updatedAt,
    LocationRelationSummary? parent,
    @Default(<LocationRelationSummary>[]) List<LocationRelationSummary> children,
    @Default(0) int itemCount,
    num? totalPrice,
  }) = _LocationSummary;

  factory LocationSummary.fromJson(Map<String, dynamic> json) =>
      _$LocationSummaryFromJson(json);
}

@freezed
class LocationTreeApiNode with _$LocationTreeApiNode {
  const factory LocationTreeApiNode({
    required String id,
    required String name,
    required String type,
    @Default(<LocationTreeApiNode>[]) List<LocationTreeApiNode> children,
  }) = _LocationTreeApiNode;

  factory LocationTreeApiNode.fromJson(Map<String, dynamic> json) =>
      _$LocationTreeApiNodeFromJson(json);
}

@freezed
class LocationTreeNode with _$LocationTreeNode {
  const factory LocationTreeNode({
    required String id,
    required String name,
    @Default(<LocationTreeNode>[]) List<LocationTreeNode> children,
    @Default(0) int directItemCount,
    @Default(0) int recursiveItemCount,
  }) = _LocationTreeNode;

  factory LocationTreeNode.fromJson(Map<String, dynamic> json) =>
      _$LocationTreeNodeFromJson(json);
}

@freezed
class LocationCreateInput with _$LocationCreateInput {
  const factory LocationCreateInput({
    required String name,
    @Default('') String description,
    String? parentId,
  }) = _LocationCreateInput;

  factory LocationCreateInput.fromJson(Map<String, dynamic> json) =>
      _$LocationCreateInputFromJson(json);
}

@freezed
class LocationUpdateInput with _$LocationUpdateInput {
  const factory LocationUpdateInput({
    required String name,
    @Default('') String description,
    String? parentId,
  }) = _LocationUpdateInput;

  factory LocationUpdateInput.fromJson(Map<String, dynamic> json) =>
      _$LocationUpdateInputFromJson(json);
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

  final directItemCount = node.children.where((child) => child.isItem).length;
  final recursiveItemCount = _countItemDescendants(node);

  return LocationTreeNode(
    id: node.id,
    name: node.name,
    children: locationChildren,
    directItemCount: directItemCount,
    recursiveItemCount: recursiveItemCount,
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

@freezed
class FloorPlanMarker with _$FloorPlanMarker {
  const factory FloorPlanMarker({
    required String id,
    required double x,
    required double y,
    required String itemId,
    required String itemName,
  }) = _FloorPlanMarker;

  factory FloorPlanMarker.fromJson(Map<String, dynamic> json) =>
      _$FloorPlanMarkerFromJson(json);
}

@freezed
class FloorPlan with _$FloorPlan {
  const factory FloorPlan({
    required String id,
    required String locationId,
    required String imageUrl,
    @Default(<FloorPlanMarker>[]) List<FloorPlanMarker> markers,
  }) = _FloorPlan;

  factory FloorPlan.fromJson(Map<String, dynamic> json) =>
      _$FloorPlanFromJson(json);
}

const _locationNodeType = 'location';
const _itemNodeType = 'item';

extension LocationTreeApiNodeX on LocationTreeApiNode {
  bool get isItem => type == _itemNodeType;
}
