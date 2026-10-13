// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoginRequestImpl _$$LoginRequestImplFromJson(Map<String, dynamic> json) =>
    _$LoginRequestImpl(
      email: json['username'] as String,
      password: json['password'] as String,
      stayLoggedIn: json['stayLoggedIn'] as bool,
      deviceLabel: json['deviceLabel'] as String?,
    );

Map<String, dynamic> _$$LoginRequestImplToJson(_$LoginRequestImpl instance) =>
    <String, dynamic>{
      'username': instance.email,
      'password': instance.password,
      'stayLoggedIn': instance.stayLoggedIn,
      if (instance.deviceLabel case final value?) 'deviceLabel': value,
    };

_$RegisterRequestImpl _$$RegisterRequestImplFromJson(
  Map<String, dynamic> json,
) => _$RegisterRequestImpl(
  token: json['token'] as String?,
  name: json['name'] as String,
  email: json['email'] as String,
  password: json['password'] as String,
);

Map<String, dynamic> _$$RegisterRequestImplToJson(
  _$RegisterRequestImpl instance,
) => <String, dynamic>{
  'token': instance.token,
  'name': instance.name,
  'email': instance.email,
  'password': instance.password,
};

_$TokenResponseImpl _$$TokenResponseImplFromJson(Map<String, dynamic> json) =>
    _$TokenResponseImpl(
      token: json['token'] as String,
      expiresAt: DateTime.parse(json['expiresAt'] as String),
      attachmentToken: json['attachmentToken'] as String?,
      twoFactorRequired: json['twoFactorRequired'] as bool? ?? false,
    );

Map<String, dynamic> _$$TokenResponseImplToJson(_$TokenResponseImpl instance) =>
    <String, dynamic>{
      'token': instance.token,
      'expiresAt': instance.expiresAt.toIso8601String(),
      'attachmentToken': instance.attachmentToken,
      'twoFactorRequired': instance.twoFactorRequired,
    };

_$AuthUserImpl _$$AuthUserImplFromJson(Map<String, dynamic> json) =>
    _$AuthUserImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      isSuperuser: json['isSuperuser'] as bool,
      isBlocked: json['isBlocked'] as bool,
      defaultGroupId: json['defaultGroupId'] as String,
      groupIds:
          (json['groupIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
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

Map<String, dynamic> _$$AuthUserImplToJson(_$AuthUserImpl instance) =>
    <String, dynamic>{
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

_$WrappedAuthUserImpl _$$WrappedAuthUserImplFromJson(
  Map<String, dynamic> json,
) => _$WrappedAuthUserImpl(
  item: AuthUser.fromJson(json['item'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$WrappedAuthUserImplToJson(
  _$WrappedAuthUserImpl instance,
) => <String, dynamic>{'item': instance.item};

_$TwoFactorVerifyRequestImpl _$$TwoFactorVerifyRequestImplFromJson(
  Map<String, dynamic> json,
) => _$TwoFactorVerifyRequestImpl(
  method: json['method'] as String,
  code: json['code'] as String,
  deviceLabel: json['deviceLabel'] as String?,
);

Map<String, dynamic> _$$TwoFactorVerifyRequestImplToJson(
  _$TwoFactorVerifyRequestImpl instance,
) => <String, dynamic>{
  'method': instance.method,
  'code': instance.code,
  if (instance.deviceLabel case final value?) 'deviceLabel': value,
};

_$AuthProviderInfoImpl _$$AuthProviderInfoImplFromJson(
  Map<String, dynamic> json,
) => _$AuthProviderInfoImpl(
  slug: json['slug'] as String,
  displayName: json['displayName'] as String? ?? '',
  buttonText: json['buttonText'] as String?,
);

Map<String, dynamic> _$$AuthProviderInfoImplToJson(
  _$AuthProviderInfoImpl instance,
) => <String, dynamic>{
  'slug': instance.slug,
  'displayName': instance.displayName,
  'buttonText': instance.buttonText,
};

_$UnblockRequestImpl _$$UnblockRequestImplFromJson(Map<String, dynamic> json) =>
    _$UnblockRequestImpl(
      status: $enumDecode(_$UnblockStatusEnumMap, json['status']),
      message: json['message'] as String? ?? '',
      reason: json['adminReason'] as String?,
    );

Map<String, dynamic> _$$UnblockRequestImplToJson(
  _$UnblockRequestImpl instance,
) => <String, dynamic>{
  'status': _$UnblockStatusEnumMap[instance.status]!,
  'message': instance.message,
  'adminReason': instance.reason,
};

const _$UnblockStatusEnumMap = {
  UnblockStatus.pending: 'pending',
  UnblockStatus.approved: 'approved',
  UnblockStatus.denied: 'denied',
};
