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
      'joinedAt': instance.joinedAt?.toIso8601String(),
    };

_$GroupStorageInfoImpl _$$GroupStorageInfoImplFromJson(
  Map<String, dynamic> json,
) => _$GroupStorageInfoImpl(
  usedBytes: (json['usedBytes'] as num).toInt(),
  limitBytes: (json['limitBytes'] as num).toInt(),
  percentUsed: (json['percentUsed'] as num).toDouble(),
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

_$GroupShareImpl _$$GroupShareImplFromJson(
  Map<String, dynamic> json,
) => _$GroupShareImpl(
  id: json['id'] as String,
  shareToken: json['shareToken'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  groupId: json['groupId'] as String,
  expiresAt: json['expiresAt'] == null
      ? null
      : DateTime.parse(json['expiresAt'] as String),
  locationId: json['locationId'] as String?,
  tagIds:
      (json['tagIds'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  itemIds:
      (json['itemIds'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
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
  tier: json['tier'] as String,
  isActive: json['isActive'] as bool,
  expiresAt: json['expiresAt'] as String?,
  renewsAt: json['renewsAt'] as String?,
  cancelledAt: json['cancelledAt'] as String?,
);

Map<String, dynamic> _$$UserSubscriptionDetailImplToJson(
  _$UserSubscriptionDetailImpl instance,
) => <String, dynamic>{
  'tier': instance.tier,
  'isActive': instance.isActive,
  'expiresAt': instance.expiresAt,
  'renewsAt': instance.renewsAt,
  'cancelledAt': instance.cancelledAt,
};

_$UserUsageImpl _$$UserUsageImplFromJson(Map<String, dynamic> json) =>
    _$UserUsageImpl(
      itemsUsed: (json['itemsUsed'] as num).toInt(),
      itemsMax: (json['itemsMax'] as num?)?.toInt(),
      storageUsedMb: (json['storageUsedMb'] as num).toInt(),
      storageMaxMb: (json['storageMaxMb'] as num?)?.toInt(),
      membersUsed: (json['membersUsed'] as num).toInt(),
      membersMax: (json['membersMax'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$UserUsageImplToJson(_$UserUsageImpl instance) =>
    <String, dynamic>{
      'itemsUsed': instance.itemsUsed,
      'itemsMax': instance.itemsMax,
      'storageUsedMb': instance.storageUsedMb,
      'storageMaxMb': instance.storageMaxMb,
      'membersUsed': instance.membersUsed,
      'membersMax': instance.membersMax,
    };

_$PaymentEntryImpl _$$PaymentEntryImplFromJson(Map<String, dynamic> json) =>
    _$PaymentEntryImpl(
      id: json['id'] as String,
      description: json['description'] as String,
      amount: (json['amount'] as num).toDouble(),
      currency: json['currency'] as String,
      status: json['status'] as String,
      paidAt: DateTime.parse(json['paidAt'] as String),
    );

Map<String, dynamic> _$$PaymentEntryImplToJson(_$PaymentEntryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'description': instance.description,
      'amount': instance.amount,
      'currency': instance.currency,
      'status': instance.status,
      'paidAt': instance.paidAt.toIso8601String(),
    };

_$TrashItemImpl _$$TrashItemImplFromJson(Map<String, dynamic> json) =>
    _$TrashItemImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as String,
      deletedAt: DateTime.parse(json['deletedAt'] as String),
      locationName: json['locationName'] as String?,
    );

Map<String, dynamic> _$$TrashItemImplToJson(_$TrashItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'deletedAt': instance.deletedAt.toIso8601String(),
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
);

Map<String, dynamic> _$$CreateShareRequestImplToJson(
  _$CreateShareRequestImpl instance,
) => <String, dynamic>{
  'expiresAt': instance.expiresAt?.toIso8601String(),
  'locationId': instance.locationId,
  'tagIds': instance.tagIds,
};

_$ApiKeyImpl _$$ApiKeyImplFromJson(Map<String, dynamic> json) => _$ApiKeyImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  lastUsedAt: json['lastUsedAt'] == null
      ? null
      : DateTime.parse(json['lastUsedAt'] as String),
  value: json['value'] as String?,
);

Map<String, dynamic> _$$ApiKeyImplToJson(_$ApiKeyImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'createdAt': instance.createdAt.toIso8601String(),
      'lastUsedAt': instance.lastUsedAt?.toIso8601String(),
      'value': instance.value,
    };
