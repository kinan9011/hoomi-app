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
  totalPrice: json['totalPrice'] as num?,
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
  'totalPrice': instance.totalPrice,
};

_$LocationTreeApiNodeImpl _$$LocationTreeApiNodeImplFromJson(
  Map<String, dynamic> json,
) => _$LocationTreeApiNodeImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  type: json['type'] as String,
  children:
      (json['children'] as List<dynamic>?)
          ?.map((e) => LocationTreeApiNode.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <LocationTreeApiNode>[],
);

Map<String, dynamic> _$$LocationTreeApiNodeImplToJson(
  _$LocationTreeApiNodeImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'type': instance.type,
  'children': instance.children,
};

_$LocationTreeNodeImpl _$$LocationTreeNodeImplFromJson(
  Map<String, dynamic> json,
) => _$LocationTreeNodeImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  children:
      (json['children'] as List<dynamic>?)
          ?.map((e) => LocationTreeNode.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <LocationTreeNode>[],
  directItemCount: (json['directItemCount'] as num?)?.toInt() ?? 0,
  recursiveItemCount: (json['recursiveItemCount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$LocationTreeNodeImplToJson(
  _$LocationTreeNodeImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'children': instance.children,
  'directItemCount': instance.directItemCount,
  'recursiveItemCount': instance.recursiveItemCount,
};

_$LocationCreateInputImpl _$$LocationCreateInputImplFromJson(
  Map<String, dynamic> json,
) => _$LocationCreateInputImpl(
  name: json['name'] as String,
  description: json['description'] as String? ?? '',
  parentId: json['parentId'] as String?,
);

Map<String, dynamic> _$$LocationCreateInputImplToJson(
  _$LocationCreateInputImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'parentId': instance.parentId,
};

_$LocationUpdateInputImpl _$$LocationUpdateInputImplFromJson(
  Map<String, dynamic> json,
) => _$LocationUpdateInputImpl(
  name: json['name'] as String,
  description: json['description'] as String? ?? '',
  parentId: json['parentId'] as String?,
);

Map<String, dynamic> _$$LocationUpdateInputImplToJson(
  _$LocationUpdateInputImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'parentId': instance.parentId,
};
