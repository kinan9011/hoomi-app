// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shared_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SharedItemImpl _$$SharedItemImplFromJson(Map<String, dynamic> json) =>
    _$SharedItemImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      assetId: json['assetId'] as String?,
      locationName: json['locationName'] as String?,
      primaryPhotoUrl: json['primaryPhotoUrl'] as String?,
    );

Map<String, dynamic> _$$SharedItemImplToJson(_$SharedItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'assetId': instance.assetId,
      'locationName': instance.locationName,
      'primaryPhotoUrl': instance.primaryPhotoUrl,
    };
