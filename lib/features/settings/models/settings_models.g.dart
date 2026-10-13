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
  password: json['password'] as String?,
  code: json['code'] as String?,
);

Map<String, dynamic> _$$UserUpdateRequestImplToJson(
  _$UserUpdateRequestImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'email': instance.email,
  if (instance.password case final value?) 'password': value,
  if (instance.code case final value?) 'code': value,
};

_$GroupInfoImpl _$$GroupInfoImplFromJson(Map<String, dynamic> json) =>
    _$GroupInfoImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      currency: json['currency'] as String? ?? '',
      warrantyAlertDays: (json['warrantyAlertDays'] as num?)?.toInt() ?? 0,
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
      isOwner: json['isOwner'] as bool? ?? false,
      role: json['role'] as String? ?? null,
      roleId: json['roleId'] as String? ?? '',
      joinedAt: json['joinedAt'] == null
          ? null
          : DateTime.parse(json['joinedAt'] as String),
    );

Map<String, dynamic> _$$GroupMemberImplToJson(_$GroupMemberImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'isOwner': instance.isOwner,
      'role': instance.role,
      'roleId': instance.roleId,
      'joinedAt': instance.joinedAt?.toIso8601String(),
    };

_$GroupStorageInfoImpl _$$GroupStorageInfoImplFromJson(
  Map<String, dynamic> json,
) => _$GroupStorageInfoImpl(
  usedBytes: (json['usedBytes'] as num).toInt(),
  limitBytes: (json['limitBytes'] as num?)?.toInt() ?? 0,
  percentUsed: (json['percentUsed'] as num?)?.toDouble() ?? 0,
);

Map<String, dynamic> _$$GroupStorageInfoImplToJson(
  _$GroupStorageInfoImpl instance,
) => <String, dynamic>{
  'usedBytes': instance.usedBytes,
  'limitBytes': instance.limitBytes,
  'percentUsed': instance.percentUsed,
};

_$GroupInvitationImpl _$$GroupInvitationImplFromJson(
  Map<String, dynamic> json,
) => _$GroupInvitationImpl(
  id: json['id'] as String,
  token: json['token'] as String? ?? '',
  role: json['role'] as String? ?? '',
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  expiresAt: json['expiresAt'] == null
      ? null
      : DateTime.parse(json['expiresAt'] as String),
  uses: (json['uses'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$GroupInvitationImplToJson(
  _$GroupInvitationImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'token': instance.token,
  'role': instance.role,
  'createdAt': instance.createdAt?.toIso8601String(),
  'expiresAt': instance.expiresAt?.toIso8601String(),
  'uses': instance.uses,
};

_$RolePermissionCategoryImpl _$$RolePermissionCategoryImplFromJson(
  Map<String, dynamic> json,
) => _$RolePermissionCategoryImpl(
  name: json['name'] as String,
  permissions: (json['permissions'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$$RolePermissionCategoryImplToJson(
  _$RolePermissionCategoryImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'permissions': instance.permissions,
};

_$GroupRoleImpl _$$GroupRoleImplFromJson(Map<String, dynamic> json) =>
    _$GroupRoleImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      permissions: (json['permissions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      isSystem: json['isSystem'] as bool,
      groupId: json['groupId'] as String,
      userCount: (json['userCount'] as num).toInt(),
    );

Map<String, dynamic> _$$GroupRoleImplToJson(_$GroupRoleImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'permissions': instance.permissions,
      'isSystem': instance.isSystem,
      'groupId': instance.groupId,
      'userCount': instance.userCount,
    };

_$GroupNotifierImpl _$$GroupNotifierImplFromJson(Map<String, dynamic> json) =>
    _$GroupNotifierImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      groupId: json['groupId'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      name: json['name'] as String,
      isActive: json['isActive'] as bool,
      url: json['url'] as String,
    );

Map<String, dynamic> _$$GroupNotifierImplToJson(_$GroupNotifierImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'groupId': instance.groupId,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'name': instance.name,
      'isActive': instance.isActive,
      'url': instance.url,
    };

_$GroupShareImpl _$$GroupShareImplFromJson(Map<String, dynamic> json) =>
    _$GroupShareImpl(
      id: json['id'] as String,
      shareToken: json['shareToken'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      groupId: json['groupId'] as String,
      expiresAt: json['expiresAt'] == null
          ? null
          : DateTime.parse(json['expiresAt'] as String),
      locationId: json['locationId'] as String?,
      tagIds: json['tagIds'] == null ? const [] : _idList(json['tagIds']),
      itemIds: json['itemIds'] == null ? const [] : _idList(json['itemIds']),
      scope: json['scope'] as String? ?? 'all',
    );

Map<String, dynamic> _$$GroupShareImplToJson(_$GroupShareImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'shareToken': instance.shareToken,
      'createdAt': instance.createdAt.toIso8601String(),
      'groupId': instance.groupId,
      'expiresAt': instance.expiresAt?.toIso8601String(),
      'locationId': instance.locationId,
      'tagIds': instance.tagIds,
      'itemIds': instance.itemIds,
      'scope': instance.scope,
    };

_$NotificationLogEntryImpl _$$NotificationLogEntryImplFromJson(
  Map<String, dynamic> json,
) => _$NotificationLogEntryImpl(
  id: json['id'] as String,
  eventTopic: json['eventTopic'] as String,
  moduleId: json['moduleId'] as String,
  notifierId: json['notifierId'] as String,
  status: json['status'] as String,
  errorMessage: json['errorMessage'] as String?,
  sentAt: json['sentAt'] as String,
);

Map<String, dynamic> _$$NotificationLogEntryImplToJson(
  _$NotificationLogEntryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'eventTopic': instance.eventTopic,
  'moduleId': instance.moduleId,
  'notifierId': instance.notifierId,
  'status': instance.status,
  'errorMessage': instance.errorMessage,
  'sentAt': instance.sentAt,
};

_$UserSubscriptionDetailImpl _$$UserSubscriptionDetailImplFromJson(
  Map<String, dynamic> json,
) => _$UserSubscriptionDetailImpl(
  tierSlug: json['tierSlug'] as String? ?? 'free',
  status: json['status'] as String? ?? 'active',
  paymentStatus: json['paymentStatus'] as String?,
  expiresAt: json['expiresAt'] == null
      ? null
      : DateTime.parse(json['expiresAt'] as String),
  currentPeriodEnd: json['currentPeriodEnd'] == null
      ? null
      : DateTime.parse(json['currentPeriodEnd'] as String),
  isInGracePeriod: json['isInGracePeriod'] as bool? ?? false,
  assignedBy: json['assignedBy'] as String? ?? '',
  maxCollections: (json['maxCollections'] as num?)?.toInt() ?? 0,
  maxMembersPerCollection:
      (json['maxMembersPerCollection'] as num?)?.toInt() ?? 0,
  storageLimitMb: (json['storageLimitMb'] as num?)?.toInt() ?? 0,
  aiCallsPerMonth: (json['aiCallsPerMonth'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$UserSubscriptionDetailImplToJson(
  _$UserSubscriptionDetailImpl instance,
) => <String, dynamic>{
  'tierSlug': instance.tierSlug,
  'status': instance.status,
  'paymentStatus': instance.paymentStatus,
  'expiresAt': instance.expiresAt?.toIso8601String(),
  'currentPeriodEnd': instance.currentPeriodEnd?.toIso8601String(),
  'isInGracePeriod': instance.isInGracePeriod,
  'assignedBy': instance.assignedBy,
  'maxCollections': instance.maxCollections,
  'maxMembersPerCollection': instance.maxMembersPerCollection,
  'storageLimitMb': instance.storageLimitMb,
  'aiCallsPerMonth': instance.aiCallsPerMonth,
};

_$UserUsageImpl _$$UserUsageImplFromJson(Map<String, dynamic> json) =>
    _$UserUsageImpl(
      collectionCount: (json['collectionCount'] as num?)?.toInt() ?? 0,
      storageUsedMb: (json['storageUsedMb'] as num?)?.toInt() ?? 0,
      aiCallsThisPeriod: (json['aiCallsThisPeriod'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$UserUsageImplToJson(_$UserUsageImpl instance) =>
    <String, dynamic>{
      'collectionCount': instance.collectionCount,
      'storageUsedMb': instance.storageUsedMb,
      'aiCallsThisPeriod': instance.aiCallsThisPeriod,
    };

_$TrashItemImpl _$$TrashItemImplFromJson(Map<String, dynamic> json) =>
    _$TrashItemImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['itemType'] as String? ?? '',
      deletedAt: DateTime.parse(json['deletedAt'] as String),
      expiresAt: json['expiresAt'] == null
          ? null
          : DateTime.parse(json['expiresAt'] as String),
      locationName: _locationName(json, 'locationName') as String?,
    );

Map<String, dynamic> _$$TrashItemImplToJson(_$TrashItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'itemType': instance.type,
      'deletedAt': instance.deletedAt.toIso8601String(),
      'expiresAt': instance.expiresAt?.toIso8601String(),
      'locationName': instance.locationName,
    };

_$CreateShareRequestImpl _$$CreateShareRequestImplFromJson(
  Map<String, dynamic> json,
) => _$CreateShareRequestImpl(
  expiresAt: json['expiresAt'] == null
      ? null
      : DateTime.parse(json['expiresAt'] as String),
  locationId: json['locationId'] as String?,
  tagIds: (json['tagIds'] as List<dynamic>?)?.map((e) => e as String).toList(),
  scope: json['scope'] as String?,
);

Map<String, dynamic> _$$CreateShareRequestImplToJson(
  _$CreateShareRequestImpl instance,
) => <String, dynamic>{
  'expiresAt': _utcIso(instance.expiresAt),
  'locationId': instance.locationId,
  'tagIds': instance.tagIds,
  'scope': instance.scope,
};

_$ApiKeyImpl _$$ApiKeyImplFromJson(Map<String, dynamic> json) => _$ApiKeyImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  createdAt: DateTime.parse(json['created_at'] as String),
  lastUsedAt: json['last_used_at'] == null
      ? null
      : DateTime.parse(json['last_used_at'] as String),
  expiresAt: json['expires_at'] == null
      ? null
      : DateTime.parse(json['expires_at'] as String),
  keyPrefix: json['key_prefix'] as String? ?? '',
  value: json['raw_key'] as String?,
);

Map<String, dynamic> _$$ApiKeyImplToJson(_$ApiKeyImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'created_at': instance.createdAt.toIso8601String(),
      'last_used_at': instance.lastUsedAt?.toIso8601String(),
      'expires_at': instance.expiresAt?.toIso8601String(),
      'key_prefix': instance.keyPrefix,
      'raw_key': instance.value,
    };

_$BillingEntryImpl _$$BillingEntryImplFromJson(Map<String, dynamic> json) =>
    _$BillingEntryImpl(
      id: json['id'] as String,
      description: json['description'] as String? ?? '',
      amount: (json['amount'] as num?)?.toInt(),
      currency: json['currency'] as String?,
      status: json['status'] as String? ?? 'paid',
      paidAt: DateTime.parse(json['paidAt'] as String),
    );

Map<String, dynamic> _$$BillingEntryImplToJson(_$BillingEntryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'description': instance.description,
      'amount': instance.amount,
      'currency': instance.currency,
      'status': instance.status,
      'paidAt': instance.paidAt.toIso8601String(),
    };
