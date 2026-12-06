// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shell_layout.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HomeBlock _$HomeBlockFromJson(Map<String, dynamic> json) => _HomeBlock(
  id: json['id'] as String,
  kind: $enumDecode(_$HomeBlockKindEnumMap, json['kind']),
  size: $enumDecodeNullable(
    _$HomeBlockSizeEnumMap,
    json['size'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  cols: (json['cols'] as num?)?.toInt(),
  rows: (json['rows'] as num?)?.toInt(),
  grid: (json['grid'] as num?)?.toInt(),
);

Map<String, dynamic> _$HomeBlockToJson(_HomeBlock instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': _$HomeBlockKindEnumMap[instance.kind]!,
      'size': _$HomeBlockSizeEnumMap[instance.size],
      'cols': instance.cols,
      'rows': instance.rows,
      'grid': instance.grid,
    };

const _$HomeBlockKindEnumMap = {
  HomeBlockKind.icon: 'icon',
  HomeBlockKind.widget: 'widget',
};

const _$HomeBlockSizeEnumMap = {
  HomeBlockSize.small: 'small',
  HomeBlockSize.wide: 'wide',
};

_ShellLayout _$ShellLayoutFromJson(Map<String, dynamic> json) => _ShellLayout(
  barSlots:
      (json['barSlots'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  home: json['home'] == null
      ? const <HomeBlock>[]
      : _homeFromJson(json['home']),
  sidebarPins:
      (json['sidebarPins'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  sidebarOrder:
      (json['sidebarOrder'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  sidebarHidden:
      (json['sidebarHidden'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  sidebarChildHidden:
      (json['sidebarChildHidden'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  sidebarPromoted:
      (json['sidebarPromoted'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  importPromptSeen: json['importPromptSeen'] as bool? ?? false,
  updatedAt: (json['updatedAt'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$ShellLayoutToJson(_ShellLayout instance) =>
    <String, dynamic>{
      'barSlots': instance.barSlots,
      'home': instance.home.map((e) => e.toJson()).toList(),
      'sidebarPins': instance.sidebarPins,
      'sidebarOrder': instance.sidebarOrder,
      'sidebarHidden': instance.sidebarHidden,
      'sidebarChildHidden': instance.sidebarChildHidden,
      'sidebarPromoted': instance.sidebarPromoted,
      'importPromptSeen': instance.importPromptSeen,
      'updatedAt': instance.updatedAt,
    };
