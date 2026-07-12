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
    );

Map<String, dynamic> _$$LoginRequestImplToJson(_$LoginRequestImpl instance) =>
    <String, dynamic>{
      'username': instance.email,
      'password': instance.password,
      'stayLoggedIn': instance.stayLoggedIn,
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
      defaultGroupId: json['defaultGroupId'] as String?,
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
);

Map<String, dynamic> _$$TwoFactorVerifyRequestImplToJson(
  _$TwoFactorVerifyRequestImpl instance,
) => <String, dynamic>{'method': instance.method, 'code': instance.code};

_$OidcProviderImpl _$$OidcProviderImplFromJson(Map<String, dynamic> json) =>
    _$OidcProviderImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      redirectUrl: json['redirect_url'] as String,
    );

Map<String, dynamic> _$$OidcProviderImplToJson(_$OidcProviderImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'redirect_url': instance.redirectUrl,
    };

_$UnblockRequestImpl _$$UnblockRequestImplFromJson(Map<String, dynamic> json) =>
    _$UnblockRequestImpl(
      status: $enumDecode(_$UnblockStatusEnumMap, json['status']),
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$$UnblockRequestImplToJson(
  _$UnblockRequestImpl instance,
) => <String, dynamic>{
  'status': _$UnblockStatusEnumMap[instance.status]!,
  'reason': instance.reason,
};

const _$UnblockStatusEnumMap = {
  UnblockStatus.pending: 'pending',
  UnblockStatus.denied: 'denied',
};

_$PublicTierImpl _$$PublicTierImplFromJson(Map<String, dynamic> json) =>
    _$PublicTierImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      features:
          (json['features'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$PublicTierImplToJson(_$PublicTierImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'price': instance.price,
      'features': instance.features,
    };
