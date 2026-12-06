// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shared_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SharedItem _$SharedItemFromJson(Map<String, dynamic> json) => _SharedItem(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String? ?? '',
  quantity: (json['quantity'] as num?)?.toInt() ?? 1,
  assetId: json['assetId'] as String?,
  thumbnailUrl: json['thumbnailUrl'] as String?,
  locationName: _readLocationName(json, 'locationName') as String?,
  tags:
      (_readTagNames(json, 'tags') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
);

Map<String, dynamic> _$SharedItemToJson(_SharedItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'quantity': instance.quantity,
      'assetId': instance.assetId,
      'thumbnailUrl': instance.thumbnailUrl,
      'locationName': instance.locationName,
      'tags': instance.tags,
    };

_SharedInfo _$SharedInfoFromJson(Map<String, dynamic> json) => _SharedInfo(
  expiresAt: json['expiresAt'] == null
      ? null
      : DateTime.parse(json['expiresAt'] as String),
  collectionName: json['collectionName'] as String? ?? '',
  ownerName: json['ownerName'] as String? ?? '',
);

Map<String, dynamic> _$SharedInfoToJson(_SharedInfo instance) =>
    <String, dynamic>{
      'expiresAt': instance.expiresAt?.toIso8601String(),
      'collectionName': instance.collectionName,
      'ownerName': instance.ownerName,
    };

_SharedPage _$SharedPageFromJson(Map<String, dynamic> json) => _SharedPage(
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => SharedItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SharedItem>[],
  page: (json['page'] as num?)?.toInt() ?? 1,
  total: (json['total'] as num?)?.toInt() ?? 0,
  share: json['share'] == null
      ? null
      : SharedInfo.fromJson(json['share'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SharedPageToJson(_SharedPage instance) =>
    <String, dynamic>{
      'items': instance.items,
      'page': instance.page,
      'total': instance.total,
      'share': instance.share,
    };
