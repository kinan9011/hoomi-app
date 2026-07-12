// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdminUserImpl _$$AdminUserImplFromJson(Map<String, dynamic> json) =>
    _$AdminUserImpl(
      id: json['userId'] as String,
      name: json['userName'] as String,
      email: json['userEmail'] as String,
      isBlocked: json['isBlocked'] as bool,
      isSuperuser: json['isSuperuser'] as bool,
      role: json['roleName'] as String,
    );

Map<String, dynamic> _$$AdminUserImplToJson(_$AdminUserImpl instance) =>
    <String, dynamic>{
      'userId': instance.id,
      'userName': instance.name,
      'userEmail': instance.email,
      'isBlocked': instance.isBlocked,
      'isSuperuser': instance.isSuperuser,
      'roleName': instance.role,
    };

_$PaginatedUsersImpl _$$PaginatedUsersImplFromJson(Map<String, dynamic> json) =>
    _$PaginatedUsersImpl(
      items: (json['items'] as List<dynamic>)
          .map((e) => AdminUser.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      pageSize: (json['pageSize'] as num).toInt(),
    );

Map<String, dynamic> _$$PaginatedUsersImplToJson(
  _$PaginatedUsersImpl instance,
) => <String, dynamic>{
  'items': instance.items,
  'total': instance.total,
  'page': instance.page,
  'pageSize': instance.pageSize,
};

_$UnblockRequestImpl _$$UnblockRequestImplFromJson(Map<String, dynamic> json) =>
    _$UnblockRequestImpl(
      id: json['id'] as String,
      userName: json['userName'] as String,
      userEmail: json['userEmail'] as String,
      reason: json['reason'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$UnblockRequestImplToJson(
  _$UnblockRequestImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'userName': instance.userName,
  'userEmail': instance.userEmail,
  'reason': instance.reason,
  'createdAt': instance.createdAt.toIso8601String(),
};

_$AdminSubscriptionTierImpl _$$AdminSubscriptionTierImplFromJson(
  Map<String, dynamic> json,
) => _$AdminSubscriptionTierImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  limits: json['limits'] as Map<String, dynamic>? ?? const {},
  price: (json['price'] as num).toDouble(),
  stripeLink: json['stripeLink'] as String?,
);

Map<String, dynamic> _$$AdminSubscriptionTierImplToJson(
  _$AdminSubscriptionTierImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'limits': instance.limits,
  'price': instance.price,
  'stripeLink': instance.stripeLink,
};

_$AdminSubscriptionTierInputImpl _$$AdminSubscriptionTierInputImplFromJson(
  Map<String, dynamic> json,
) => _$AdminSubscriptionTierInputImpl(
  name: json['name'] as String,
  limits: json['limits'] as Map<String, dynamic>? ?? const {},
  price: (json['price'] as num).toDouble(),
  stripeLink: json['stripeLink'] as String?,
);

Map<String, dynamic> _$$AdminSubscriptionTierInputImplToJson(
  _$AdminSubscriptionTierInputImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'limits': instance.limits,
  'price': instance.price,
  'stripeLink': instance.stripeLink,
};

_$PaginatedSubscriptionTiersImpl _$$PaginatedSubscriptionTiersImplFromJson(
  Map<String, dynamic> json,
) => _$PaginatedSubscriptionTiersImpl(
  items: (json['items'] as List<dynamic>)
      .map((e) => AdminSubscriptionTier.fromJson(e as Map<String, dynamic>))
      .toList(),
  total: (json['total'] as num).toInt(),
  page: (json['page'] as num).toInt(),
  pageSize: (json['pageSize'] as num).toInt(),
);

Map<String, dynamic> _$$PaginatedSubscriptionTiersImplToJson(
  _$PaginatedSubscriptionTiersImpl instance,
) => <String, dynamic>{
  'items': instance.items,
  'total': instance.total,
  'page': instance.page,
  'pageSize': instance.pageSize,
};

_$UserSubscriptionImpl _$$UserSubscriptionImplFromJson(
  Map<String, dynamic> json,
) => _$UserSubscriptionImpl(
  userId: json['userId'] as String,
  userEmail: json['userEmail'] as String,
  tierId: json['tierId'] as String,
  tierName: json['tierName'] as String,
);

Map<String, dynamic> _$$UserSubscriptionImplToJson(
  _$UserSubscriptionImpl instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'userEmail': instance.userEmail,
  'tierId': instance.tierId,
  'tierName': instance.tierName,
};

_$PaginatedUserSubscriptionsImpl _$$PaginatedUserSubscriptionsImplFromJson(
  Map<String, dynamic> json,
) => _$PaginatedUserSubscriptionsImpl(
  items: (json['items'] as List<dynamic>)
      .map((e) => UserSubscription.fromJson(e as Map<String, dynamic>))
      .toList(),
  total: (json['total'] as num).toInt(),
  page: (json['page'] as num).toInt(),
  pageSize: (json['pageSize'] as num).toInt(),
);

Map<String, dynamic> _$$PaginatedUserSubscriptionsImplToJson(
  _$PaginatedUserSubscriptionsImpl instance,
) => <String, dynamic>{
  'items': instance.items,
  'total': instance.total,
  'page': instance.page,
  'pageSize': instance.pageSize,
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
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$$AdminCollectionImplToJson(
  _$AdminCollectionImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'owners': instance.owners,
  'memberCount': instance.memberCount,
  'createdAt': instance.createdAt.toIso8601String(),
};

_$BrandingSettingsImpl _$$BrandingSettingsImplFromJson(
  Map<String, dynamic> json,
) => _$BrandingSettingsImpl(
  appName: json['appName'] as String,
  supportUrl: json['supportUrl'] as String? ?? '',
  privacyUrl: json['privacyUrl'] as String? ?? '',
  logoUrl: json['logoUrl'] as String?,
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
  'supportUrl': instance.supportUrl,
  'privacyUrl': instance.privacyUrl,
  'logoUrl': instance.logoUrl,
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
    _$BrandingInputImpl(
      appName: json['appName'] as String,
      supportUrl: json['supportUrl'] as String,
      privacyUrl: json['privacyUrl'] as String,
    );

Map<String, dynamic> _$$BrandingInputImplToJson(_$BrandingInputImpl instance) =>
    <String, dynamic>{
      'appName': instance.appName,
      'supportUrl': instance.supportUrl,
      'privacyUrl': instance.privacyUrl,
    };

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
      id: json['id'] as String,
      name: json['name'] as String,
      clientId: json['clientId'] as String,
      clientSecret: json['clientSecret'] as String?,
      callbackUrl: json['callbackUrl'] as String?,
      enabled: json['enabled'] as bool? ?? false,
    );

Map<String, dynamic> _$$AuthProviderImplToJson(_$AuthProviderImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'clientId': instance.clientId,
      'clientSecret': instance.clientSecret,
      'callbackUrl': instance.callbackUrl,
      'enabled': instance.enabled,
    };

_$AuthProviderInputImpl _$$AuthProviderInputImplFromJson(
  Map<String, dynamic> json,
) => _$AuthProviderInputImpl(
  name: json['name'] as String,
  clientId: json['clientId'] as String,
  clientSecret: json['clientSecret'] as String,
  callbackUrl: json['callbackUrl'] as String?,
  enabled: json['enabled'] as bool? ?? true,
);

Map<String, dynamic> _$$AuthProviderInputImplToJson(
  _$AuthProviderInputImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'clientId': instance.clientId,
  'clientSecret': instance.clientSecret,
  'callbackUrl': instance.callbackUrl,
  'enabled': instance.enabled,
};

_$McpConfigImpl _$$McpConfigImplFromJson(Map<String, dynamic> json) =>
    _$McpConfigImpl(
      settings: json['settings'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$McpConfigImplToJson(_$McpConfigImpl instance) =>
    <String, dynamic>{'settings': instance.settings};

_$BackupFileImpl _$$BackupFileImplFromJson(Map<String, dynamic> json) =>
    _$BackupFileImpl(
      id: json['id'] as String,
      filename: json['filename'] as String,
      size: (json['size'] as num).toInt(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      downloadUrl: json['downloadUrl'] as String,
    );

Map<String, dynamic> _$$BackupFileImplToJson(_$BackupFileImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'filename': instance.filename,
      'size': instance.size,
      'createdAt': instance.createdAt.toIso8601String(),
      'downloadUrl': instance.downloadUrl,
    };

_$BackupJobImpl _$$BackupJobImplFromJson(Map<String, dynamic> json) =>
    _$BackupJobImpl(
      id: json['id'] as String,
      status: json['status'] as String,
      progress: (json['progress'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$$BackupJobImplToJson(_$BackupJobImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'progress': instance.progress,
    };

_$BackupExportRequestImpl _$$BackupExportRequestImplFromJson(
  Map<String, dynamic> json,
) => _$BackupExportRequestImpl(
  modules:
      (json['modules'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$$BackupExportRequestImplToJson(
  _$BackupExportRequestImpl instance,
) => <String, dynamic>{'modules': instance.modules};

_$BackupScheduleImpl _$$BackupScheduleImplFromJson(Map<String, dynamic> json) =>
    _$BackupScheduleImpl(
      id: json['id'] as String,
      label: json['label'] as String,
      cron: json['cron'] as String,
      nextRun: json['nextRun'] == null
          ? null
          : DateTime.parse(json['nextRun'] as String),
    );

Map<String, dynamic> _$$BackupScheduleImplToJson(
  _$BackupScheduleImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'label': instance.label,
  'cron': instance.cron,
  'nextRun': instance.nextRun?.toIso8601String(),
};

_$BackupScheduleInputImpl _$$BackupScheduleInputImplFromJson(
  Map<String, dynamic> json,
) => _$BackupScheduleInputImpl(
  label: json['label'] as String,
  cron: json['cron'] as String,
);

Map<String, dynamic> _$$BackupScheduleInputImplToJson(
  _$BackupScheduleInputImpl instance,
) => <String, dynamic>{'label': instance.label, 'cron': instance.cron};

_$AppModuleImpl _$$AppModuleImplFromJson(Map<String, dynamic> json) =>
    _$AppModuleImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      enabled: json['enabled'] as bool? ?? false,
    );

Map<String, dynamic> _$$AppModuleImplToJson(_$AppModuleImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'enabled': instance.enabled,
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
