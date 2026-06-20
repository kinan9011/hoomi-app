// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'utilities_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MeterCreateImpl _$$MeterCreateImplFromJson(Map<String, dynamic> json) =>
    _$MeterCreateImpl(
      name: json['name'] as String,
      type: $enumDecode(_$MeterTypeEnumMap, json['type']),
      unit: json['unit'] as String,
      icon: json['icon'] as String? ?? 'bolt',
      notes: json['notes'] as String? ?? '',
    );

Map<String, dynamic> _$$MeterCreateImplToJson(_$MeterCreateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'type': _$MeterTypeEnumMap[instance.type]!,
      'unit': instance.unit,
      'icon': instance.icon,
      'notes': instance.notes,
    };

const _$MeterTypeEnumMap = {
  MeterType.electricity: 'electricity',
  MeterType.gas: 'gas',
  MeterType.water: 'water',
  MeterType.heating: 'heating',
  MeterType.other: 'other',
};

_$MeterUpdateImpl _$$MeterUpdateImplFromJson(Map<String, dynamic> json) =>
    _$MeterUpdateImpl(
      name: json['name'] as String?,
      type: $enumDecodeNullable(_$MeterTypeEnumMap, json['type']),
      unit: json['unit'] as String?,
      icon: json['icon'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$MeterUpdateImplToJson(_$MeterUpdateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'type': _$MeterTypeEnumMap[instance.type],
      'unit': instance.unit,
      'icon': instance.icon,
      'notes': instance.notes,
    };

_$MeterOutImpl _$$MeterOutImplFromJson(Map<String, dynamic> json) =>
    _$MeterOutImpl(
      id: json['id'] as String,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
      name: json['name'] as String,
      type: $enumDecode(_$MeterTypeEnumMap, json['type']),
      unit: json['unit'] as String,
      icon: json['icon'] as String? ?? 'bolt',
      notes: json['notes'] as String? ?? '',
    );

Map<String, dynamic> _$$MeterOutImplToJson(_$MeterOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': _nullableDateTimeToJson(instance.createdAt),
      'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
      'name': instance.name,
      'type': _$MeterTypeEnumMap[instance.type]!,
      'unit': instance.unit,
      'icon': instance.icon,
      'notes': instance.notes,
    };
