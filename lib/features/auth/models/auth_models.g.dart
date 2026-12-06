// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) =>
    _LoginRequest(
      email: json['username'] as String,
      password: json['password'] as String,
      stayLoggedIn: json['stayLoggedIn'] as bool,
      deviceLabel: json['deviceLabel'] as String?,
    );

Map<String, dynamic> _$LoginRequestToJson(_LoginRequest instance) =>
    <String, dynamic>{
      'username': instance.email,
      'password': instance.password,
      'stayLoggedIn': instance.stayLoggedIn,
      'deviceLabel': ?instance.deviceLabel,
    };

_RegisterRequest _$RegisterRequestFromJson(Map<String, dynamic> json) =>
    _RegisterRequest(
      token: json['token'] as String?,
      name: json['name'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
    );

Map<String, dynamic> _$RegisterRequestToJson(_RegisterRequest instance) =>
    <String, dynamic>{
      'token': instance.token,
      'name': instance.name,
      'email': instance.email,
      'password': instance.password,
    };

_TokenResponse _$TokenResponseFromJson(Map<String, dynamic> json) =>
    _TokenResponse(
      token: json['token'] as String,
      expiresAt: DateTime.parse(json['expiresAt'] as String),
      attachmentToken: json['attachmentToken'] as String?,
      twoFactorRequired: json['twoFactorRequired'] as bool? ?? false,
    );

Map<String, dynamic> _$TokenResponseToJson(_TokenResponse instance) =>
    <String, dynamic>{
      'token': instance.token,
      'expiresAt': instance.expiresAt.toIso8601String(),
      'attachmentToken': instance.attachmentToken,
      'twoFactorRequired': instance.twoFactorRequired,
    };

_AuthUser _$AuthUserFromJson(Map<String, dynamic> json) => _AuthUser(
  id: json['id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  isSuperuser: json['isSuperuser'] as bool,
  isBlocked: json['isBlocked'] as bool,
  defaultGroupId: json['defaultGroupId'] as String,
  groupIds:
      (json['groupIds'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  isOwner: json['isOwner'] as bool,
  oidcIssuer: json['oidcIssuer'] as String?,
  oidcSubject: json['oidcSubject'] as String?,
  permissions:
      (json['permissions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  groupRole: json['groupRole'] as String? ?? '',
  isCollectionOwner: json['isCollectionOwner'] as bool? ?? false,
);

Map<String, dynamic> _$AuthUserToJson(_AuthUser instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'isSuperuser': instance.isSuperuser,
  'isBlocked': instance.isBlocked,
  'defaultGroupId': instance.defaultGroupId,
  'groupIds': instance.groupIds,
  'isOwner': instance.isOwner,
  'oidcIssuer': instance.oidcIssuer,
  'oidcSubject': instance.oidcSubject,
  'permissions': instance.permissions,
  'groupRole': instance.groupRole,
  'isCollectionOwner': instance.isCollectionOwner,
};

_WrappedAuthUser _$WrappedAuthUserFromJson(Map<String, dynamic> json) =>
    _WrappedAuthUser(
      item: AuthUser.fromJson(json['item'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WrappedAuthUserToJson(_WrappedAuthUser instance) =>
    <String, dynamic>{'item': instance.item};

_TwoFactorVerifyRequest _$TwoFactorVerifyRequestFromJson(
  Map<String, dynamic> json,
) => _TwoFactorVerifyRequest(
  method: json['method'] as String,
  code: json['code'] as String,
  deviceLabel: json['deviceLabel'] as String?,
);

Map<String, dynamic> _$TwoFactorVerifyRequestToJson(
  _TwoFactorVerifyRequest instance,
) => <String, dynamic>{
  'method': instance.method,
  'code': instance.code,
  'deviceLabel': ?instance.deviceLabel,
};

_AuthProviderInfo _$AuthProviderInfoFromJson(Map<String, dynamic> json) =>
    _AuthProviderInfo(
      slug: json['slug'] as String,
      displayName: json['displayName'] as String? ?? '',
      buttonText: json['buttonText'] as String?,
    );

Map<String, dynamic> _$AuthProviderInfoToJson(_AuthProviderInfo instance) =>
    <String, dynamic>{
      'slug': instance.slug,
      'displayName': instance.displayName,
      'buttonText': instance.buttonText,
    };

_UnblockRequest _$UnblockRequestFromJson(Map<String, dynamic> json) =>
    _UnblockRequest(
      status: $enumDecode(_$UnblockStatusEnumMap, json['status']),
      message: json['message'] as String? ?? '',
      reason: json['adminReason'] as String?,
    );

Map<String, dynamic> _$UnblockRequestToJson(_UnblockRequest instance) =>
    <String, dynamic>{
      'status': _$UnblockStatusEnumMap[instance.status]!,
      'message': instance.message,
      'adminReason': instance.reason,
    };

const _$UnblockStatusEnumMap = {
  UnblockStatus.pending: 'pending',
  UnblockStatus.approved: 'approved',
  UnblockStatus.denied: 'denied',
};
