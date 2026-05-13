// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tag_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InventoryTagImpl _$$InventoryTagImplFromJson(Map<String, dynamic> json) =>
    _$InventoryTagImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      color: json['color'] as String? ?? '',
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      itemCount: (json['itemCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$InventoryTagImplToJson(_$InventoryTagImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'color': instance.color,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'itemCount': instance.itemCount,
    };

_$TagCreateInputImpl _$$TagCreateInputImplFromJson(Map<String, dynamic> json) =>
    _$TagCreateInputImpl(
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      color: json['color'] as String? ?? '',
    );

Map<String, dynamic> _$$TagCreateInputImplToJson(
  _$TagCreateInputImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'color': instance.color,
};

_$TagUpdateInputImpl _$$TagUpdateInputImplFromJson(Map<String, dynamic> json) =>
    _$TagUpdateInputImpl(
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      color: json['color'] as String? ?? '',
    );

Map<String, dynamic> _$$TagUpdateInputImplToJson(
  _$TagUpdateInputImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'color': instance.color,
};
