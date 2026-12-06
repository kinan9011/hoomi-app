// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserUpdateRequest _$UserUpdateRequestFromJson(Map<String, dynamic> json) =>
    _UserUpdateRequest(
      name: json['name'] as String,
      email: json['email'] as String,
      password: json['password'] as String?,
      code: json['code'] as String?,
    );

Map<String, dynamic> _$UserUpdateRequestToJson(_UserUpdateRequest instance) =>
    <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
      'password': ?instance.password,
      'code': ?instance.code,
    };

_GroupInfo _$GroupInfoFromJson(Map<String, dynamic> json) => _GroupInfo(
  id: json['id'] as String,
  name: json['name'] as String,
  currency: json['currency'] as String? ?? '',
  warrantyAlertDays: (json['warrantyAlertDays'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$GroupInfoToJson(_GroupInfo instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'currency': instance.currency,
      'warrantyAlertDays': instance.warrantyAlertDays,
    };

_GroupMember _$GroupMemberFromJson(Map<String, dynamic> json) => _GroupMember(
  id: json['id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  isOwner: json['isOwner'] as bool? ?? false,
  role: json['role'] as String?,
  roleId: json['roleId'] as String? ?? '',
  joinedAt: json['joinedAt'] == null
      ? null
      : DateTime.parse(json['joinedAt'] as String),
);

Map<String, dynamic> _$GroupMemberToJson(_GroupMember instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'isOwner': instance.isOwner,
      'role': instance.role,
      'roleId': instance.roleId,
      'joinedAt': instance.joinedAt?.toIso8601String(),
    };

_GroupStorageInfo _$GroupStorageInfoFromJson(Map<String, dynamic> json) =>
    _GroupStorageInfo(
      usedBytes: (json['usedBytes'] as num).toInt(),
      limitBytes: (json['limitBytes'] as num?)?.toInt() ?? 0,
      percentUsed: (json['percentUsed'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$GroupStorageInfoToJson(_GroupStorageInfo instance) =>
    <String, dynamic>{
      'usedBytes': instance.usedBytes,
      'limitBytes': instance.limitBytes,
      'percentUsed': instance.percentUsed,
    };

_GroupInvitation _$GroupInvitationFromJson(Map<String, dynamic> json) =>
    _GroupInvitation(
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

Map<String, dynamic> _$GroupInvitationToJson(_GroupInvitation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'token': instance.token,
      'role': instance.role,
      'createdAt': instance.createdAt?.toIso8601String(),
      'expiresAt': instance.expiresAt?.toIso8601String(),
      'uses': instance.uses,
    };

_RolePermissionCategory _$RolePermissionCategoryFromJson(
  Map<String, dynamic> json,
) => _RolePermissionCategory(
  name: json['name'] as String,
  permissions: (json['permissions'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$RolePermissionCategoryToJson(
  _RolePermissionCategory instance,
) => <String, dynamic>{
  'name': instance.name,
  'permissions': instance.permissions,
};

_GroupRole _$GroupRoleFromJson(Map<String, dynamic> json) => _GroupRole(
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

Map<String, dynamic> _$GroupRoleToJson(_GroupRole instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'permissions': instance.permissions,
      'isSystem': instance.isSystem,
      'groupId': instance.groupId,
      'userCount': instance.userCount,
    };

_GroupNotifier _$GroupNotifierFromJson(Map<String, dynamic> json) =>
    _GroupNotifier(
      id: json['id'] as String,
      userId: json['userId'] as String,
      groupId: json['groupId'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      name: json['name'] as String,
      isActive: json['isActive'] as bool,
      url: json['url'] as String,
    );

Map<String, dynamic> _$GroupNotifierToJson(_GroupNotifier instance) =>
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

_GroupShare _$GroupShareFromJson(Map<String, dynamic> json) => _GroupShare(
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

Map<String, dynamic> _$GroupShareToJson(_GroupShare instance) =>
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

_NotificationLogEntry _$NotificationLogEntryFromJson(
  Map<String, dynamic> json,
) => _NotificationLogEntry(
  id: json['id'] as String,
  eventTopic: json['eventTopic'] as String,
  moduleId: json['moduleId'] as String,
  notifierId: json['notifierId'] as String,
  status: json['status'] as String,
  errorMessage: json['errorMessage'] as String?,
  sentAt: json['sentAt'] as String,
);

Map<String, dynamic> _$NotificationLogEntryToJson(
  _NotificationLogEntry instance,
) => <String, dynamic>{
  'id': instance.id,
  'eventTopic': instance.eventTopic,
  'moduleId': instance.moduleId,
  'notifierId': instance.notifierId,
  'status': instance.status,
  'errorMessage': instance.errorMessage,
  'sentAt': instance.sentAt,
};

_UserSubscriptionDetail _$UserSubscriptionDetailFromJson(
  Map<String, dynamic> json,
) => _UserSubscriptionDetail(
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

Map<String, dynamic> _$UserSubscriptionDetailToJson(
  _UserSubscriptionDetail instance,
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

_UserUsage _$UserUsageFromJson(Map<String, dynamic> json) => _UserUsage(
  collectionCount: (json['collectionCount'] as num?)?.toInt() ?? 0,
  storageUsedMb: (json['storageUsedMb'] as num?)?.toInt() ?? 0,
  aiCallsThisPeriod: (json['aiCallsThisPeriod'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$UserUsageToJson(_UserUsage instance) =>
    <String, dynamic>{
      'collectionCount': instance.collectionCount,
      'storageUsedMb': instance.storageUsedMb,
      'aiCallsThisPeriod': instance.aiCallsThisPeriod,
    };

_TrashItem _$TrashItemFromJson(Map<String, dynamic> json) => _TrashItem(
  id: json['id'] as String,
  name: json['name'] as String,
  type: json['itemType'] as String? ?? '',
  deletedAt: DateTime.parse(json['deletedAt'] as String),
  expiresAt: json['expiresAt'] == null
      ? null
      : DateTime.parse(json['expiresAt'] as String),
  locationName: _locationName(json, 'locationName') as String?,
);

Map<String, dynamic> _$TrashItemToJson(_TrashItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'itemType': instance.type,
      'deletedAt': instance.deletedAt.toIso8601String(),
      'expiresAt': instance.expiresAt?.toIso8601String(),
      'locationName': instance.locationName,
    };

_CreateShareRequest _$CreateShareRequestFromJson(Map<String, dynamic> json) =>
    _CreateShareRequest(
      expiresAt: json['expiresAt'] == null
          ? null
          : DateTime.parse(json['expiresAt'] as String),
      locationId: json['locationId'] as String?,
      tagIds: (json['tagIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      scope: json['scope'] as String?,
    );

Map<String, dynamic> _$CreateShareRequestToJson(_CreateShareRequest instance) =>
    <String, dynamic>{
      'expiresAt': _utcIso(instance.expiresAt),
      'locationId': instance.locationId,
      'tagIds': instance.tagIds,
      'scope': instance.scope,
    };

_ApiKey _$ApiKeyFromJson(Map<String, dynamic> json) => _ApiKey(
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

Map<String, dynamic> _$ApiKeyToJson(_ApiKey instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'created_at': instance.createdAt.toIso8601String(),
  'last_used_at': instance.lastUsedAt?.toIso8601String(),
  'expires_at': instance.expiresAt?.toIso8601String(),
  'key_prefix': instance.keyPrefix,
  'raw_key': instance.value,
};

_BillingEntry _$BillingEntryFromJson(Map<String, dynamic> json) =>
    _BillingEntry(
      id: json['id'] as String,
      description: json['description'] as String? ?? '',
      amount: (json['amount'] as num?)?.toInt(),
      currency: json['currency'] as String?,
      status: json['status'] as String? ?? 'paid',
      paidAt: DateTime.parse(json['paidAt'] as String),
    );

Map<String, dynamic> _$BillingEntryToJson(_BillingEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'description': instance.description,
      'amount': instance.amount,
      'currency': instance.currency,
      'status': instance.status,
      'paidAt': instance.paidAt.toIso8601String(),
    };
