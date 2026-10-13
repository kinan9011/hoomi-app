// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UnblockRequestImpl _$$UnblockRequestImplFromJson(Map<String, dynamic> json) =>
    _$UnblockRequestImpl(
      id: json['id'] as String,
      userId: json['userId'] as String? ?? '',
      userName: json['userName'] as String? ?? '',
      userEmail: json['userEmail'] as String? ?? '',
      message: json['message'] as String? ?? '',
      status: json['status'] as String? ?? 'pending',
      adminReason: json['adminReason'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$UnblockRequestImplToJson(
  _$UnblockRequestImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'userName': instance.userName,
  'userEmail': instance.userEmail,
  'message': instance.message,
  'status': instance.status,
  'adminReason': instance.adminReason,
  'createdAt': instance.createdAt.toIso8601String(),
};

_$AdminSubscriptionTierImpl _$$AdminSubscriptionTierImplFromJson(
  Map<String, dynamic> json,
) => _$AdminSubscriptionTierImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  slug: json['slug'] as String? ?? '',
  description: json['description'] as String? ?? '',
  sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
  isDefault: json['isDefault'] as bool? ?? false,
  isTrial: json['isTrial'] as bool? ?? false,
  isActive: json['isActive'] as bool? ?? true,
  maxCollections: (json['maxCollections'] as num?)?.toInt() ?? 0,
  maxMembersPerCollection:
      (json['maxMembersPerCollection'] as num?)?.toInt() ?? 0,
  maxGuestsPerCollection:
      (json['maxGuestsPerCollection'] as num?)?.toInt() ?? 0,
  storageLimitMb: (json['storageLimitMb'] as num?)?.toInt() ?? 0,
  aiCallsPerMonth: (json['aiCallsPerMonth'] as num?)?.toInt() ?? 0,
  apiRequestsPerMinute: (json['apiRequestsPerMinute'] as num?)?.toInt() ?? 0,
  apiRequestsPerHour: (json['apiRequestsPerHour'] as num?)?.toInt() ?? 0,
  trialDurationDays: (json['trialDurationDays'] as num?)?.toInt() ?? 0,
  stripeLink: json['stripeLink'] as String? ?? '',
  billingInterval: json['billingInterval'] as String?,
  priceCents: (json['priceCents'] as num?)?.toInt() ?? 0,
  currency: json['currency'] as String? ?? 'usd',
);

Map<String, dynamic> _$$AdminSubscriptionTierImplToJson(
  _$AdminSubscriptionTierImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'slug': instance.slug,
  'description': instance.description,
  'sortOrder': instance.sortOrder,
  'isDefault': instance.isDefault,
  'isTrial': instance.isTrial,
  'isActive': instance.isActive,
  'maxCollections': instance.maxCollections,
  'maxMembersPerCollection': instance.maxMembersPerCollection,
  'maxGuestsPerCollection': instance.maxGuestsPerCollection,
  'storageLimitMb': instance.storageLimitMb,
  'aiCallsPerMonth': instance.aiCallsPerMonth,
  'apiRequestsPerMinute': instance.apiRequestsPerMinute,
  'apiRequestsPerHour': instance.apiRequestsPerHour,
  'trialDurationDays': instance.trialDurationDays,
  'stripeLink': instance.stripeLink,
  'billingInterval': instance.billingInterval,
  'priceCents': instance.priceCents,
  'currency': instance.currency,
};

_$AdminSubscriptionTierInputImpl _$$AdminSubscriptionTierInputImplFromJson(
  Map<String, dynamic> json,
) => _$AdminSubscriptionTierInputImpl(
  name: json['name'] as String,
  slug: json['slug'] as String,
  description: json['description'] as String? ?? '',
  sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
  isDefault: json['isDefault'] as bool? ?? false,
  isTrial: json['isTrial'] as bool? ?? false,
  isActive: json['isActive'] as bool? ?? true,
  maxCollections: (json['maxCollections'] as num?)?.toInt() ?? 0,
  maxMembersPerCollection:
      (json['maxMembersPerCollection'] as num?)?.toInt() ?? 0,
  maxGuestsPerCollection:
      (json['maxGuestsPerCollection'] as num?)?.toInt() ?? 0,
  storageLimitMb: (json['storageLimitMb'] as num?)?.toInt() ?? 0,
  aiCallsPerMonth: (json['aiCallsPerMonth'] as num?)?.toInt() ?? 0,
  apiRequestsPerMinute: (json['apiRequestsPerMinute'] as num?)?.toInt() ?? 0,
  apiRequestsPerHour: (json['apiRequestsPerHour'] as num?)?.toInt() ?? 0,
  trialDurationDays: (json['trialDurationDays'] as num?)?.toInt() ?? 0,
  stripeLink: json['stripeLink'] as String? ?? '',
  billingInterval: json['billingInterval'] as String?,
  priceCents: (json['priceCents'] as num?)?.toInt() ?? 0,
  currency: json['currency'] as String? ?? 'usd',
);

Map<String, dynamic> _$$AdminSubscriptionTierInputImplToJson(
  _$AdminSubscriptionTierInputImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'slug': instance.slug,
  'description': instance.description,
  'sortOrder': instance.sortOrder,
  'isDefault': instance.isDefault,
  'isTrial': instance.isTrial,
  'isActive': instance.isActive,
  'maxCollections': instance.maxCollections,
  'maxMembersPerCollection': instance.maxMembersPerCollection,
  'maxGuestsPerCollection': instance.maxGuestsPerCollection,
  'storageLimitMb': instance.storageLimitMb,
  'aiCallsPerMonth': instance.aiCallsPerMonth,
  'apiRequestsPerMinute': instance.apiRequestsPerMinute,
  'apiRequestsPerHour': instance.apiRequestsPerHour,
  'trialDurationDays': instance.trialDurationDays,
  'stripeLink': instance.stripeLink,
  'billingInterval': instance.billingInterval,
  'priceCents': instance.priceCents,
  'currency': instance.currency,
};

_$UserSubscriptionImpl _$$UserSubscriptionImplFromJson(
  Map<String, dynamic> json,
) => _$UserSubscriptionImpl(
  userId: json['userId'] as String,
  userName: json['userName'] as String? ?? '',
  userEmail: json['userEmail'] as String? ?? '',
  subscription: json['subscription'] == null
      ? null
      : AdminUserSubscriptionDetail.fromJson(
          json['subscription'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$$UserSubscriptionImplToJson(
  _$UserSubscriptionImpl instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'userName': instance.userName,
  'userEmail': instance.userEmail,
  'subscription': instance.subscription,
};

_$AdminUserSubscriptionDetailImpl _$$AdminUserSubscriptionDetailImplFromJson(
  Map<String, dynamic> json,
) => _$AdminUserSubscriptionDetailImpl(
  tierId: json['tierId'] as String,
  status: json['status'] as String? ?? '',
  expiresAt: json['expiresAt'] == null
      ? null
      : DateTime.parse(json['expiresAt'] as String),
  assignedBy: json['assignedBy'] as String? ?? '',
  notes: json['notes'] as String?,
  tier: json['tier'] == null
      ? null
      : AdminSubscriptionTier.fromJson(json['tier'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$AdminUserSubscriptionDetailImplToJson(
  _$AdminUserSubscriptionDetailImpl instance,
) => <String, dynamic>{
  'tierId': instance.tierId,
  'status': instance.status,
  'expiresAt': instance.expiresAt?.toIso8601String(),
  'assignedBy': instance.assignedBy,
  'notes': instance.notes,
  'tier': instance.tier,
};

_$AdminCollectionImpl _$$AdminCollectionImplFromJson(
  Map<String, dynamic> json,
) => _$AdminCollectionImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  owners:
      (json['owners'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  memberCount: (json['memberCount'] as num?)?.toInt() ?? 0,
  require2fa: json['require2fa'] as bool? ?? false,
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$$AdminCollectionImplToJson(
  _$AdminCollectionImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'owners': instance.owners,
  'memberCount': instance.memberCount,
  'require2fa': instance.require2fa,
  'createdAt': instance.createdAt.toIso8601String(),
};

_$BrandingSettingsImpl _$$BrandingSettingsImplFromJson(
  Map<String, dynamic> json,
) => _$BrandingSettingsImpl(
  appName: json['appName'] as String? ?? '',
  logoUrl: json['logoUrl'] as String?,
  hasCustomLogo: json['hasCustomLogo'] as bool? ?? false,
  supportLinks:
      (json['supportLinks'] as List<dynamic>?)
          ?.map((e) => SupportLink.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  helpLinks: json['helpLinks'] == null
      ? null
      : HelpLinks.fromJson(json['helpLinks'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$BrandingSettingsImplToJson(
  _$BrandingSettingsImpl instance,
) => <String, dynamic>{
  'appName': instance.appName,
  'logoUrl': instance.logoUrl,
  'hasCustomLogo': instance.hasCustomLogo,
  'supportLinks': instance.supportLinks,
  'helpLinks': instance.helpLinks,
};

_$SupportLinkImpl _$$SupportLinkImplFromJson(Map<String, dynamic> json) =>
    _$SupportLinkImpl(
      label: json['label'] as String,
      url: json['url'] as String,
      icon: json['icon'] as String? ?? 'link',
    );

Map<String, dynamic> _$$SupportLinkImplToJson(_$SupportLinkImpl instance) =>
    <String, dynamic>{
      'label': instance.label,
      'url': instance.url,
      'icon': instance.icon,
    };

_$HelpLinksImpl _$$HelpLinksImplFromJson(Map<String, dynamic> json) =>
    _$HelpLinksImpl(
      documentation: json['documentation'] as String? ?? '',
      reportBug: json['reportBug'] as String? ?? '',
      requestFeature: json['requestFeature'] as String? ?? '',
    );

Map<String, dynamic> _$$HelpLinksImplToJson(_$HelpLinksImpl instance) =>
    <String, dynamic>{
      'documentation': instance.documentation,
      'reportBug': instance.reportBug,
      'requestFeature': instance.requestFeature,
    };

_$BrandingInputImpl _$$BrandingInputImplFromJson(Map<String, dynamic> json) =>
    _$BrandingInputImpl(appName: json['appName'] as String);

Map<String, dynamic> _$$BrandingInputImplToJson(_$BrandingInputImpl instance) =>
    <String, dynamic>{'appName': instance.appName};

_$LandingPageContentImpl _$$LandingPageContentImplFromJson(
  Map<String, dynamic> json,
) => _$LandingPageContentImpl(
  mode: json['mode'] as String? ?? 'visual',
  customHtml: json['customHtml'] as String? ?? '',
);

Map<String, dynamic> _$$LandingPageContentImplToJson(
  _$LandingPageContentImpl instance,
) => <String, dynamic>{
  'mode': instance.mode,
  'customHtml': instance.customHtml,
};

_$AuthProviderImpl _$$AuthProviderImplFromJson(Map<String, dynamic> json) =>
    _$AuthProviderImpl(
      id: json['id'] as String? ?? '',
      slug: json['slug'] as String,
      type: json['type'] as String? ?? 'oidc',
      preset: json['preset'] as String?,
      enabled: json['enabled'] as bool? ?? false,
      displayName: json['displayName'] as String? ?? '',
      clientId: json['clientId'] as String? ?? '',
      issuerUrl: json['issuerUrl'] as String?,
      authUrl: json['authUrl'] as String?,
      tokenUrl: json['tokenUrl'] as String?,
      userinfoUrl: json['userinfoUrl'] as String?,
      scopes:
          (json['scopes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      autoRegister: json['autoRegister'] as bool? ?? false,
      autoRedirect: json['autoRedirect'] as bool? ?? false,
      allowedDomains:
          (json['allowedDomains'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      allowedGroups:
          (json['allowedGroups'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      groupClaim: json['groupClaim'] as String?,
      emailClaim: json['emailClaim'] as String? ?? 'email',
      nameClaim: json['nameClaim'] as String? ?? 'name',
      buttonText: json['buttonText'] as String?,
    );

Map<String, dynamic> _$$AuthProviderImplToJson(_$AuthProviderImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'type': instance.type,
      'preset': instance.preset,
      'enabled': instance.enabled,
      'displayName': instance.displayName,
      'clientId': instance.clientId,
      'issuerUrl': instance.issuerUrl,
      'authUrl': instance.authUrl,
      'tokenUrl': instance.tokenUrl,
      'userinfoUrl': instance.userinfoUrl,
      'scopes': instance.scopes,
      'autoRegister': instance.autoRegister,
      'autoRedirect': instance.autoRedirect,
      'allowedDomains': instance.allowedDomains,
      'allowedGroups': instance.allowedGroups,
      'groupClaim': instance.groupClaim,
      'emailClaim': instance.emailClaim,
      'nameClaim': instance.nameClaim,
      'buttonText': instance.buttonText,
    };

_$AuthProviderInputImpl _$$AuthProviderInputImplFromJson(
  Map<String, dynamic> json,
) => _$AuthProviderInputImpl(
  slug: json['slug'] as String,
  type: json['type'] as String? ?? 'oidc',
  preset: json['preset'] as String?,
  enabled: json['enabled'] as bool? ?? true,
  displayName: json['displayName'] as String,
  clientId: json['clientId'] as String,
  clientSecret: json['clientSecret'] as String? ?? '',
  issuerUrl: json['issuerUrl'] as String?,
  authUrl: json['authUrl'] as String?,
  tokenUrl: json['tokenUrl'] as String?,
  userinfoUrl: json['userinfoUrl'] as String?,
  scopes:
      (json['scopes'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  autoRegister: json['autoRegister'] as bool? ?? false,
  autoRedirect: json['autoRedirect'] as bool? ?? false,
  allowedDomains:
      (json['allowedDomains'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  allowedGroups:
      (json['allowedGroups'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  groupClaim: json['groupClaim'] as String?,
  emailClaim: json['emailClaim'] as String? ?? 'email',
  nameClaim: json['nameClaim'] as String? ?? 'name',
  buttonText: json['buttonText'] as String?,
);

Map<String, dynamic> _$$AuthProviderInputImplToJson(
  _$AuthProviderInputImpl instance,
) => <String, dynamic>{
  'slug': instance.slug,
  'type': instance.type,
  'preset': instance.preset,
  'enabled': instance.enabled,
  'displayName': instance.displayName,
  'clientId': instance.clientId,
  'clientSecret': instance.clientSecret,
  'issuerUrl': instance.issuerUrl,
  'authUrl': instance.authUrl,
  'tokenUrl': instance.tokenUrl,
  'userinfoUrl': instance.userinfoUrl,
  'scopes': instance.scopes,
  'autoRegister': instance.autoRegister,
  'autoRedirect': instance.autoRedirect,
  'allowedDomains': instance.allowedDomains,
  'allowedGroups': instance.allowedGroups,
  'groupClaim': instance.groupClaim,
  'emailClaim': instance.emailClaim,
  'nameClaim': instance.nameClaim,
  'buttonText': instance.buttonText,
};

_$McpConfigImpl _$$McpConfigImplFromJson(Map<String, dynamic> json) =>
    _$McpConfigImpl(
      version: (json['version'] as num?)?.toInt() ?? 1,
      enabled: json['enabled'] as bool? ?? false,
      accessLevel: json['access_level'] as String? ?? 'read_only',
      modules: json['modules'] as Map<String, dynamic>? ?? const {},
      adminOperations: json['admin_operations'] as bool? ?? false,
    );

Map<String, dynamic> _$$McpConfigImplToJson(_$McpConfigImpl instance) =>
    <String, dynamic>{
      'version': instance.version,
      'enabled': instance.enabled,
      'access_level': instance.accessLevel,
      'modules': instance.modules,
      'admin_operations': instance.adminOperations,
    };

_$BackupFileImpl _$$BackupFileImplFromJson(Map<String, dynamic> json) =>
    _$BackupFileImpl(
      id: json['id'] as String,
      status: json['status'] as String? ?? 'completed',
      mode: json['mode'] as String? ?? 'full',
      modules:
          (json['modules'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      size: (json['file_size'] as num?)?.toInt() ?? 0,
      source: json['source'] as String? ?? 'manual',
      error: json['error'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      completedAt: json['completed_at'] == null
          ? null
          : DateTime.parse(json['completed_at'] as String),
    );

Map<String, dynamic> _$$BackupFileImplToJson(_$BackupFileImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'mode': instance.mode,
      'modules': instance.modules,
      'file_size': instance.size,
      'source': instance.source,
      'error': instance.error,
      'created_at': instance.createdAt.toIso8601String(),
      'completed_at': instance.completedAt?.toIso8601String(),
    };

_$BackupJobImpl _$$BackupJobImplFromJson(Map<String, dynamic> json) =>
    _$BackupJobImpl(
      id: json['id'] as String,
      type: json['type'] as String? ?? 'export',
      status: json['status'] as String? ?? 'pending',
      progress: json['progress'] as Map<String, dynamic>?,
      error: json['error'] as String?,
    );

Map<String, dynamic> _$$BackupJobImplToJson(_$BackupJobImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'status': instance.status,
      'progress': instance.progress,
      'error': instance.error,
    };

_$BackupScheduleImpl _$$BackupScheduleImplFromJson(Map<String, dynamic> json) =>
    _$BackupScheduleImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      enabled: json['enabled'] as bool? ?? false,
      frequency: json['frequency'] as String? ?? 'daily',
      timeOfDay: json['time_of_day'] as String? ?? '02:00',
      dayOfWeek: (json['day_of_week'] as num?)?.toInt(),
      dayOfMonth: (json['day_of_month'] as num?)?.toInt(),
      modules:
          (json['modules'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      includeAttachments: json['include_attachments'] as bool? ?? true,
      retentionCount: (json['retention_count'] as num?)?.toInt() ?? 5,
      destinations:
          (json['destinations'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          const [],
      lastRunAt: json['last_run_at'] == null
          ? null
          : DateTime.parse(json['last_run_at'] as String),
      lastRunStatus: json['last_run_status'] as String?,
    );

Map<String, dynamic> _$$BackupScheduleImplToJson(
  _$BackupScheduleImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'enabled': instance.enabled,
  'frequency': instance.frequency,
  'time_of_day': instance.timeOfDay,
  'day_of_week': instance.dayOfWeek,
  'day_of_month': instance.dayOfMonth,
  'modules': instance.modules,
  'include_attachments': instance.includeAttachments,
  'retention_count': instance.retentionCount,
  'destinations': instance.destinations,
  'last_run_at': instance.lastRunAt?.toIso8601String(),
  'last_run_status': instance.lastRunStatus,
};

_$BackupScheduleInputImpl _$$BackupScheduleInputImplFromJson(
  Map<String, dynamic> json,
) => _$BackupScheduleInputImpl(
  name: json['name'] as String,
  enabled: json['enabled'] as bool? ?? true,
  frequency: json['frequency'] as String? ?? 'daily',
  timeOfDay: json['time_of_day'] as String? ?? '02:00',
  dayOfWeek: (json['day_of_week'] as num?)?.toInt(),
  dayOfMonth: (json['day_of_month'] as num?)?.toInt(),
  modules:
      (json['modules'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  includeAttachments: json['include_attachments'] as bool? ?? true,
  retentionCount: (json['retention_count'] as num?)?.toInt() ?? 5,
  destinations:
      (json['destinations'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList() ??
      const [],
);

Map<String, dynamic> _$$BackupScheduleInputImplToJson(
  _$BackupScheduleInputImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'enabled': instance.enabled,
  'frequency': instance.frequency,
  'time_of_day': instance.timeOfDay,
  'day_of_week': instance.dayOfWeek,
  'day_of_month': instance.dayOfMonth,
  'modules': instance.modules,
  'include_attachments': instance.includeAttachments,
  'retention_count': instance.retentionCount,
  'destinations': instance.destinations,
};

_$AppModuleImpl _$$AppModuleImplFromJson(Map<String, dynamic> json) =>
    _$AppModuleImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      icon: json['icon'] as String? ?? '',
      version: json['version'] as String? ?? '',
      critical: json['critical'] as bool? ?? false,
      enabled: json['enabled'] as bool? ?? false,
      allowed: json['allowed'] as bool? ?? true,
      warning: json['warning'] as bool? ?? false,
    );

Map<String, dynamic> _$$AppModuleImplToJson(_$AppModuleImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'icon': instance.icon,
      'version': instance.version,
      'critical': instance.critical,
      'enabled': instance.enabled,
      'allowed': instance.allowed,
      'warning': instance.warning,
    };

_$MemberDetailImpl _$$MemberDetailImplFromJson(Map<String, dynamic> json) =>
    _$MemberDetailImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      userName: json['userName'] as String,
      userEmail: json['userEmail'] as String,
      groupId: json['groupId'] as String,
      groupName: json['groupName'] as String,
      roleId: json['roleId'] as String,
      roleName: json['roleName'] as String,
      joinedAt: DateTime.parse(json['joinedAt'] as String),
      has2fa: json['has2fa'] as bool? ?? false,
      isSuperuser: json['isSuperuser'] as bool? ?? false,
      isBlocked: json['isBlocked'] as bool? ?? false,
    );

Map<String, dynamic> _$$MemberDetailImplToJson(_$MemberDetailImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'userName': instance.userName,
      'userEmail': instance.userEmail,
      'groupId': instance.groupId,
      'groupName': instance.groupName,
      'roleId': instance.roleId,
      'roleName': instance.roleName,
      'joinedAt': instance.joinedAt.toIso8601String(),
      'has2fa': instance.has2fa,
      'isSuperuser': instance.isSuperuser,
      'isBlocked': instance.isBlocked,
    };
