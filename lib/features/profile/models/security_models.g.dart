// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'security_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TotpSetupResponseImpl _$$TotpSetupResponseImplFromJson(
  Map<String, dynamic> json,
) => _$TotpSetupResponseImpl(
  secret: json['secret'] as String,
  qrCodeURI: json['qrCodeURI'] as String,
);

Map<String, dynamic> _$$TotpSetupResponseImplToJson(
  _$TotpSetupResponseImpl instance,
) => <String, dynamic>{
  'secret': instance.secret,
  'qrCodeURI': instance.qrCodeURI,
};

_$TwoFactorStatusImpl _$$TwoFactorStatusImplFromJson(
  Map<String, dynamic> json,
) => _$TwoFactorStatusImpl(
  totpEnabled: json['totpEnabled'] as bool,
  webauthnCount: (json['webauthnCount'] as num).toInt(),
  recoveryCodesRemaining: (json['recoveryCodesRemaining'] as num).toInt(),
);

Map<String, dynamic> _$$TwoFactorStatusImplToJson(
  _$TwoFactorStatusImpl instance,
) => <String, dynamic>{
  'totpEnabled': instance.totpEnabled,
  'webauthnCount': instance.webauthnCount,
  'recoveryCodesRemaining': instance.recoveryCodesRemaining,
};

_$AuthLinkImpl _$$AuthLinkImplFromJson(Map<String, dynamic> json) =>
    _$AuthLinkImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      providerSlug: json['providerSlug'] as String,
      providerEmail: json['providerEmail'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$AuthLinkImplToJson(_$AuthLinkImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'providerSlug': instance.providerSlug,
      'providerEmail': instance.providerEmail,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

_$WebAuthnRegisterOptionsImpl _$$WebAuthnRegisterOptionsImplFromJson(
  Map<String, dynamic> json,
) => _$WebAuthnRegisterOptionsImpl(
  options: json['options'] as Map<String, dynamic>? ?? const {},
);

Map<String, dynamic> _$$WebAuthnRegisterOptionsImplToJson(
  _$WebAuthnRegisterOptionsImpl instance,
) => <String, dynamic>{'options': instance.options};

_$WebAuthnAttestationRequestImpl _$$WebAuthnAttestationRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WebAuthnAttestationRequestImpl(
  credential: json['credential'] as Map<String, dynamic>,
);

Map<String, dynamic> _$$WebAuthnAttestationRequestImplToJson(
  _$WebAuthnAttestationRequestImpl instance,
) => <String, dynamic>{'credential': instance.credential};

_$WebAuthnCredentialImpl _$$WebAuthnCredentialImplFromJson(
  Map<String, dynamic> json,
) => _$WebAuthnCredentialImpl(
  id: json['id'] as String,
  attestationType: json['attestationType'] as String,
  signCount: (json['signCount'] as num).toInt(),
  name: json['name'] as String,
  lastUsedAt: json['lastUsedAt'] == null
      ? null
      : DateTime.parse(json['lastUsedAt'] as String),
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$$WebAuthnCredentialImplToJson(
  _$WebAuthnCredentialImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'attestationType': instance.attestationType,
  'signCount': instance.signCount,
  'name': instance.name,
  'lastUsedAt': instance.lastUsedAt?.toIso8601String(),
  'createdAt': instance.createdAt.toIso8601String(),
};

_$UserSessionImpl _$$UserSessionImplFromJson(Map<String, dynamic> json) =>
    _$UserSessionImpl(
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

Map<String, dynamic> _$$UserSessionImplToJson(_$UserSessionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt.toIso8601String(),
      'deviceLabel': instance.deviceLabel,
      'expiresAt': instance.expiresAt?.toIso8601String(),
      'ipAddress': instance.ipAddress,
      'isCurrent': instance.isCurrent,
      'userAgent': instance.userAgent,
    };

_$SecurityEventImpl _$$SecurityEventImplFromJson(Map<String, dynamic> json) =>
    _$SecurityEventImpl(
      id: json['id'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      eventType: json['eventType'] as String,
      ipAddress: json['ipAddress'] as String? ?? '',
      metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$SecurityEventImplToJson(_$SecurityEventImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt.toIso8601String(),
      'eventType': instance.eventType,
      'ipAddress': instance.ipAddress,
      'metadata': instance.metadata,
    };
