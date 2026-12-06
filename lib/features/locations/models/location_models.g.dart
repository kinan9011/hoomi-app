// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LocationRelationSummary _$LocationRelationSummaryFromJson(
  Map<String, dynamic> json,
) => _LocationRelationSummary(
  id: json['id'] as String,
  name: json['name'] as String,
);

Map<String, dynamic> _$LocationRelationSummaryToJson(
  _LocationRelationSummary instance,
) => <String, dynamic>{'id': instance.id, 'name': instance.name};

_LocationSummary _$LocationSummaryFromJson(Map<String, dynamic> json) =>
    _LocationSummary(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      parent: json['parent'] == null
          ? null
          : LocationRelationSummary.fromJson(
              json['parent'] as Map<String, dynamic>,
            ),
      children:
          (json['children'] as List<dynamic>?)
              ?.map(
                (e) =>
                    LocationRelationSummary.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <LocationRelationSummary>[],
      itemCount: (json['itemCount'] as num?)?.toInt() ?? 0,
      itemCountRecursive: (json['itemCountRecursive'] as num?)?.toInt() ?? 0,
      totalQuantity: (json['totalQuantity'] as num?)?.toInt() ?? 0,
      totalPrice: json['totalPrice'] as num?,
      itemTypes:
          (json['itemTypes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      assignedModules:
          (json['assignedModules'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$LocationSummaryToJson(_LocationSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'parent': instance.parent,
      'children': instance.children,
      'itemCount': instance.itemCount,
      'itemCountRecursive': instance.itemCountRecursive,
      'totalQuantity': instance.totalQuantity,
      'totalPrice': instance.totalPrice,
      'itemTypes': instance.itemTypes,
      'assignedModules': instance.assignedModules,
    };

_LocationTreeApiNode _$LocationTreeApiNodeFromJson(
  Map<String, dynamic> json,
) => _LocationTreeApiNode(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  type: json['type'] as String,
  children:
      (json['children'] as List<dynamic>?)
          ?.map((e) => LocationTreeApiNode.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <LocationTreeApiNode>[],
  itemTypes:
      (json['itemTypes'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  assignedModules:
      (json['assignedModules'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
);

Map<String, dynamic> _$LocationTreeApiNodeToJson(
  _LocationTreeApiNode instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'type': instance.type,
  'children': instance.children,
  'itemTypes': instance.itemTypes,
  'assignedModules': instance.assignedModules,
};

_LocationTreeNode _$LocationTreeNodeFromJson(Map<String, dynamic> json) =>
    _LocationTreeNode(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      children:
          (json['children'] as List<dynamic>?)
              ?.map((e) => LocationTreeNode.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <LocationTreeNode>[],
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => ItemTreeNode.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ItemTreeNode>[],
      directItemCount: (json['directItemCount'] as num?)?.toInt() ?? 0,
      recursiveItemCount: (json['recursiveItemCount'] as num?)?.toInt() ?? 0,
      itemTypes:
          (json['itemTypes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      assignedModules:
          (json['assignedModules'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$LocationTreeNodeToJson(_LocationTreeNode instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'children': instance.children,
      'items': instance.items,
      'directItemCount': instance.directItemCount,
      'recursiveItemCount': instance.recursiveItemCount,
      'itemTypes': instance.itemTypes,
      'assignedModules': instance.assignedModules,
    };

_LocationCreateInput _$LocationCreateInputFromJson(Map<String, dynamic> json) =>
    _LocationCreateInput(
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      parentId: json['parentId'] as String?,
      itemTypes:
          (json['itemTypes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      assignedModules:
          (json['assignedModules'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$LocationCreateInputToJson(
  _LocationCreateInput instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'parentId': instance.parentId,
  'itemTypes': instance.itemTypes,
  'assignedModules': instance.assignedModules,
};

_LocationUpdateInput _$LocationUpdateInputFromJson(Map<String, dynamic> json) =>
    _LocationUpdateInput(
      name: json['name'] as String,
      description: json['description'] as String?,
      parentId: json['parentId'] as String?,
      itemTypes:
          (json['itemTypes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      assignedModules:
          (json['assignedModules'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$LocationUpdateInputToJson(
  _LocationUpdateInput instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'parentId': instance.parentId,
  'itemTypes': instance.itemTypes,
  'assignedModules': instance.assignedModules,
};

_ItemTreeNode _$ItemTreeNodeFromJson(Map<String, dynamic> json) =>
    _ItemTreeNode(id: json['id'] as String, name: json['name'] as String);

Map<String, dynamic> _$ItemTreeNodeToJson(_ItemTreeNode instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_ItemTypeSpec _$ItemTypeSpecFromJson(Map<String, dynamic> json) =>
    _ItemTypeSpec(key: json['key'] as String, label: json['label'] as String);

Map<String, dynamic> _$ItemTypeSpecToJson(_ItemTypeSpec instance) =>
    <String, dynamic>{'key': instance.key, 'label': instance.label};

_ItemTypeSpecGroup _$ItemTypeSpecGroupFromJson(Map<String, dynamic> json) =>
    _ItemTypeSpecGroup(
      moduleId: json['moduleId'] as String,
      name: json['name'] as String,
      types:
          (json['types'] as List<dynamic>?)
              ?.map((e) => ItemTypeSpec.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ItemTypeSpec>[],
    );

Map<String, dynamic> _$ItemTypeSpecGroupToJson(_ItemTypeSpecGroup instance) =>
    <String, dynamic>{
      'moduleId': instance.moduleId,
      'name': instance.name,
      'types': instance.types,
    };

_LocationCatalog _$LocationCatalogFromJson(Map<String, dynamic> json) =>
    _LocationCatalog(
      core:
          (json['core'] as List<dynamic>?)
              ?.map((e) => ItemTypeSpec.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ItemTypeSpec>[],
      modules:
          (json['modules'] as List<dynamic>?)
              ?.map(
                (e) => ItemTypeSpecGroup.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <ItemTypeSpecGroup>[],
    );

Map<String, dynamic> _$LocationCatalogToJson(_LocationCatalog instance) =>
    <String, dynamic>{'core': instance.core, 'modules': instance.modules};

_FloorPlanMarker _$FloorPlanMarkerFromJson(Map<String, dynamic> json) =>
    _FloorPlanMarker(
      id: json['id'] as String,
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
      itemId: json['itemId'] as String,
      itemName: json['itemName'] as String?,
    );

Map<String, dynamic> _$FloorPlanMarkerToJson(_FloorPlanMarker instance) =>
    <String, dynamic>{
      'id': instance.id,
      'x': instance.x,
      'y': instance.y,
      'itemId': instance.itemId,
      'itemName': instance.itemName,
    };

_FloorPlan _$FloorPlanFromJson(Map<String, dynamic> json) => _FloorPlan(
  id: json['id'] as String?,
  locationId: json['locationId'] as String?,
  imageUrl: json['imagePath'] as String?,
  markersVersion:
      (_readMarkersVersion(json, 'markersVersion') as num?)?.toInt() ??
      floorPlanMarkersFractions,
  markers: _readMarkers(json, 'markers') == null
      ? const <FloorPlanMarker>[]
      : _markersFromJson(_readMarkers(json, 'markers')),
  version: (json['version'] as num?)?.toInt(),
);

Map<String, dynamic> _$FloorPlanToJson(_FloorPlan instance) =>
    <String, dynamic>{
      'id': instance.id,
      'locationId': instance.locationId,
      'imagePath': instance.imageUrl,
      'markersVersion': instance.markersVersion,
      'markers': instance.markers,
      'version': instance.version,
    };
