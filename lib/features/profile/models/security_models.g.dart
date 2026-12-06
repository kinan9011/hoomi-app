// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'security_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TotpSetupResponse _$TotpSetupResponseFromJson(Map<String, dynamic> json) =>
    _TotpSetupResponse(
      secret: json['secret'] as String,
      qrCodeURI: json['qrCodeURI'] as String,
    );

Map<String, dynamic> _$TotpSetupResponseToJson(_TotpSetupResponse instance) =>
    <String, dynamic>{
      'secret': instance.secret,
      'qrCodeURI': instance.qrCodeURI,
    };

_TwoFactorStatus _$TwoFactorStatusFromJson(Map<String, dynamic> json) =>
    _TwoFactorStatus(
      totpEnabled: json['totpEnabled'] as bool,
      webauthnCount: (json['webauthnCount'] as num).toInt(),
      recoveryCodesRemaining: (json['recoveryCodesRemaining'] as num).toInt(),
    );

Map<String, dynamic> _$TwoFactorStatusToJson(_TwoFactorStatus instance) =>
    <String, dynamic>{
      'totpEnabled': instance.totpEnabled,
      'webauthnCount': instance.webauthnCount,
      'recoveryCodesRemaining': instance.recoveryCodesRemaining,
    };

_AuthLink _$AuthLinkFromJson(Map<String, dynamic> json) => _AuthLink(
  id: json['id'] as String,
  userId: json['userId'] as String,
  providerSlug: json['providerSlug'] as String,
  providerEmail: json['providerEmail'] as String,
  displayName: json['displayName'] as String? ?? '',
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$AuthLinkToJson(_AuthLink instance) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'providerSlug': instance.providerSlug,
  'providerEmail': instance.providerEmail,
  'displayName': instance.displayName,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};

_WebAuthnCredential _$WebAuthnCredentialFromJson(Map<String, dynamic> json) =>
    _WebAuthnCredential(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastUsedAt: json['lastUsedAt'] == null
          ? null
          : DateTime.parse(json['lastUsedAt'] as String),
      transports:
          (json['transports'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      backupEligible: json['backupEligible'] as bool? ?? false,
    );

Map<String, dynamic> _$WebAuthnCredentialToJson(_WebAuthnCredential instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'createdAt': instance.createdAt.toIso8601String(),
      'lastUsedAt': instance.lastUsedAt?.toIso8601String(),
      'transports': instance.transports,
      'backupEligible': instance.backupEligible,
    };

_AvailableAuthProvider _$AvailableAuthProviderFromJson(
  Map<String, dynamic> json,
) => _AvailableAuthProvider(
  slug: json['slug'] as String,
  displayName: json['displayName'] as String? ?? '',
);

Map<String, dynamic> _$AvailableAuthProviderToJson(
  _AvailableAuthProvider instance,
) => <String, dynamic>{
  'slug': instance.slug,
  'displayName': instance.displayName,
};

_UserSession _$UserSessionFromJson(Map<String, dynamic> json) => _UserSession(
  id: json['id'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  deviceLabel: json['deviceLabel'] as String?,
  expiresAt: json['expiresAt'] == null
      ? null
      : DateTime.parse(json['expiresAt'] as String),
  ipAddress: json['ipAddress'] as String? ?? '',
  isCurrent: json['isCurrent'] as bool? ?? false,
  userAgent: json['userAgent'] as String? ?? '',
);

Map<String, dynamic> _$UserSessionToJson(_UserSession instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt.toIso8601String(),
      'deviceLabel': instance.deviceLabel,
      'expiresAt': instance.expiresAt?.toIso8601String(),
      'ipAddress': instance.ipAddress,
      'isCurrent': instance.isCurrent,
      'userAgent': instance.userAgent,
    };

_SecurityEvent _$SecurityEventFromJson(Map<String, dynamic> json) =>
    _SecurityEvent(
      id: json['id'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      eventType: json['eventType'] as String,
      ipAddress: json['ipAddress'] as String? ?? '',
      metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$SecurityEventToJson(_SecurityEvent instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt.toIso8601String(),
      'eventType': instance.eventType,
      'ipAddress': instance.ipAddress,
      'metadata': instance.metadata,
    };
