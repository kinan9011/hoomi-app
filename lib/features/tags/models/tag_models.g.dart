// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tag_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InventoryTag _$InventoryTagFromJson(Map<String, dynamic> json) =>
    _InventoryTag(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      color: json['color'] as String? ?? '',
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      itemCount: (json['itemCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$InventoryTagToJson(_InventoryTag instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'color': instance.color,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'itemCount': instance.itemCount,
    };

_TagCreateInput _$TagCreateInputFromJson(Map<String, dynamic> json) =>
    _TagCreateInput(
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      color: json['color'] as String? ?? '',
    );

Map<String, dynamic> _$TagCreateInputToJson(_TagCreateInput instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'color': instance.color,
    };

_TagUpdateInput _$TagUpdateInputFromJson(Map<String, dynamic> json) =>
    _TagUpdateInput(
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      color: json['color'] as String? ?? '',
    );

Map<String, dynamic> _$TagUpdateInputToJson(_TagUpdateInput instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'color': instance.color,
    };
