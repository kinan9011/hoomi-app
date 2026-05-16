// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserUpdateRequestImpl _$$UserUpdateRequestImplFromJson(
  Map<String, dynamic> json,
) => _$UserUpdateRequestImpl(
  name: json['name'] as String,
  email: json['email'] as String,
);

Map<String, dynamic> _$$UserUpdateRequestImplToJson(
  _$UserUpdateRequestImpl instance,
) => <String, dynamic>{'name': instance.name, 'email': instance.email};

_$GroupInfoImpl _$$GroupInfoImplFromJson(Map<String, dynamic> json) =>
    _$GroupInfoImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      currency: json['currency'] as String,
      warrantyAlertDays: (json['warrantyAlertDays'] as num).toInt(),
    );

Map<String, dynamic> _$$GroupInfoImplToJson(_$GroupInfoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'currency': instance.currency,
      'warrantyAlertDays': instance.warrantyAlertDays,
    };

_$GroupMemberImpl _$$GroupMemberImplFromJson(Map<String, dynamic> json) =>
    _$GroupMemberImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      role: json['role'] as String,
      joinedAt: DateTime.parse(json['joinedAt'] as String),
    );

Map<String, dynamic> _$$GroupMemberImplToJson(_$GroupMemberImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'role': instance.role,
      'joinedAt': instance.joinedAt.toIso8601String(),
    };

_$GroupInvitationImpl _$$GroupInvitationImplFromJson(
  Map<String, dynamic> json,
) => _$GroupInvitationImpl(
  id: json['id'] as String,
  token: json['token'] as String,
  role: json['role'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  expiresAt: json['expiresAt'] == null
      ? null
      : DateTime.parse(json['expiresAt'] as String),
);

Map<String, dynamic> _$$GroupInvitationImplToJson(
  _$GroupInvitationImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'token': instance.token,
  'role': instance.role,
  'createdAt': instance.createdAt.toIso8601String(),
  'expiresAt': instance.expiresAt?.toIso8601String(),
};
