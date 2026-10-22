// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LocationRelationSummaryImpl _$$LocationRelationSummaryImplFromJson(
  Map<String, dynamic> json,
) => _$LocationRelationSummaryImpl(
  id: json['id'] as String,
  name: json['name'] as String,
);

Map<String, dynamic> _$$LocationRelationSummaryImplToJson(
  _$LocationRelationSummaryImpl instance,
) => <String, dynamic>{'id': instance.id, 'name': instance.name};

_$LocationSummaryImpl _$$LocationSummaryImplFromJson(
  Map<String, dynamic> json,
) => _$LocationSummaryImpl(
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
            (e) => LocationRelationSummary.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <LocationRelationSummary>[],
  itemCount: (json['itemCount'] as num?)?.toInt() ?? 0,
  itemCountRecursive: (json['itemCountRecursive'] as num?)?.toInt() ?? 0,
  totalQuantity: (json['totalQuantity'] as num?)?.toInt() ?? 0,
  totalPrice: json['totalPrice'] as num?,
  itemTypes:
      (json['itemTypes'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  assignedModules:
      (json['assignedModules'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
);

Map<String, dynamic> _$$LocationSummaryImplToJson(
  _$LocationSummaryImpl instance,
) => <String, dynamic>{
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

_$LocationTreeApiNodeImpl _$$LocationTreeApiNodeImplFromJson(
  Map<String, dynamic> json,
) => _$LocationTreeApiNodeImpl(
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

Map<String, dynamic> _$$LocationTreeApiNodeImplToJson(
  _$LocationTreeApiNodeImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'type': instance.type,
  'children': instance.children,
  'itemTypes': instance.itemTypes,
  'assignedModules': instance.assignedModules,
};

_$LocationTreeNodeImpl _$$LocationTreeNodeImplFromJson(
  Map<String, dynamic> json,
) => _$LocationTreeNodeImpl(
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
      (json['itemTypes'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  assignedModules:
      (json['assignedModules'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
);

Map<String, dynamic> _$$LocationTreeNodeImplToJson(
  _$LocationTreeNodeImpl instance,
) => <String, dynamic>{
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

_$LocationCreateInputImpl _$$LocationCreateInputImplFromJson(
  Map<String, dynamic> json,
) => _$LocationCreateInputImpl(
  name: json['name'] as String,
  description: json['description'] as String? ?? '',
  parentId: json['parentId'] as String?,
  itemTypes:
      (json['itemTypes'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  assignedModules:
      (json['assignedModules'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
);

Map<String, dynamic> _$$LocationCreateInputImplToJson(
  _$LocationCreateInputImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'parentId': instance.parentId,
  'itemTypes': instance.itemTypes,
  'assignedModules': instance.assignedModules,
};

_$LocationUpdateInputImpl _$$LocationUpdateInputImplFromJson(
  Map<String, dynamic> json,
) => _$LocationUpdateInputImpl(
  name: json['name'] as String,
  description: json['description'] as String?,
  parentId: json['parentId'] as String?,
  itemTypes:
      (json['itemTypes'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  assignedModules:
      (json['assignedModules'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
);

Map<String, dynamic> _$$LocationUpdateInputImplToJson(
  _$LocationUpdateInputImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'parentId': instance.parentId,
  'itemTypes': instance.itemTypes,
  'assignedModules': instance.assignedModules,
};

_$ItemTreeNodeImpl _$$ItemTreeNodeImplFromJson(Map<String, dynamic> json) =>
    _$ItemTreeNodeImpl(id: json['id'] as String, name: json['name'] as String);

Map<String, dynamic> _$$ItemTreeNodeImplToJson(_$ItemTreeNodeImpl instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_$ItemTypeSpecImpl _$$ItemTypeSpecImplFromJson(Map<String, dynamic> json) =>
    _$ItemTypeSpecImpl(
      key: json['key'] as String,
      label: json['label'] as String,
    );

Map<String, dynamic> _$$ItemTypeSpecImplToJson(_$ItemTypeSpecImpl instance) =>
    <String, dynamic>{'key': instance.key, 'label': instance.label};

_$ItemTypeSpecGroupImpl _$$ItemTypeSpecGroupImplFromJson(
  Map<String, dynamic> json,
) => _$ItemTypeSpecGroupImpl(
  moduleId: json['moduleId'] as String,
  name: json['name'] as String,
  types:
      (json['types'] as List<dynamic>?)
          ?.map((e) => ItemTypeSpec.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ItemTypeSpec>[],
);

Map<String, dynamic> _$$ItemTypeSpecGroupImplToJson(
  _$ItemTypeSpecGroupImpl instance,
) => <String, dynamic>{
  'moduleId': instance.moduleId,
  'name': instance.name,
  'types': instance.types,
};

_$LocationCatalogImpl _$$LocationCatalogImplFromJson(
  Map<String, dynamic> json,
) => _$LocationCatalogImpl(
  core:
      (json['core'] as List<dynamic>?)
          ?.map((e) => ItemTypeSpec.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ItemTypeSpec>[],
  modules:
      (json['modules'] as List<dynamic>?)
          ?.map((e) => ItemTypeSpecGroup.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ItemTypeSpecGroup>[],
);

Map<String, dynamic> _$$LocationCatalogImplToJson(
  _$LocationCatalogImpl instance,
) => <String, dynamic>{'core': instance.core, 'modules': instance.modules};

_$FloorPlanMarkerImpl _$$FloorPlanMarkerImplFromJson(
  Map<String, dynamic> json,
) => _$FloorPlanMarkerImpl(
  id: json['id'] as String,
  x: (json['x'] as num).toDouble(),
  y: (json['y'] as num).toDouble(),
  itemId: json['itemId'] as String,
  itemName: json['itemName'] as String?,
);

Map<String, dynamic> _$$FloorPlanMarkerImplToJson(
  _$FloorPlanMarkerImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'x': instance.x,
  'y': instance.y,
  'itemId': instance.itemId,
  'itemName': instance.itemName,
};

_$FloorPlanImpl _$$FloorPlanImplFromJson(Map<String, dynamic> json) =>
    _$FloorPlanImpl(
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

Map<String, dynamic> _$$FloorPlanImplToJson(_$FloorPlanImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'locationId': instance.locationId,
      'imagePath': instance.imageUrl,
      'markersVersion': instance.markersVersion,
      'markers': instance.markers,
      'version': instance.version,
    };
