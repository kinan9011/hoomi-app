// ignore_for_file: invalid_annotation_target

import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_models.freezed.dart';
part 'settings_models.g.dart';

/// Request body for PUT /api/v1/users/self.
/// Backend requires both name and email even for name-only updates. An email
/// change also needs [password] or a 2FA/recovery [code] (403
/// `reauth_required`).
@freezed
abstract class UserUpdateRequest with _$UserUpdateRequest {
  const factory UserUpdateRequest({
    required String name,
    required String email,
    @JsonKey(includeIfNull: false) String? password,
    @JsonKey(includeIfNull: false) String? code,
  }) = _UserUpdateRequest;

  factory UserUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$UserUpdateRequestFromJson(json);
}

/// Group/collection info returned by GET /api/v1/groups.
///
/// The backend stores [currency] lowercased (`"usd"`) and omits it when
/// unset; compare codes case-insensitively.
@freezed
abstract class GroupInfo with _$GroupInfo {
  const factory GroupInfo({
    required String id,
    required String name,
    @Default('') String currency,
    @Default(0) int warrantyAlertDays,
  }) = _GroupInfo;

  factory GroupInfo.fromJson(Map<String, dynamic> json) =>
      _$GroupInfoFromJson(json);
}

/// A member of a group.
///
/// GET /api/v1/groups/members returns UserSummary `{id, name, email,
/// isOwner}`; `isOwner` = holds this collection's Owner role. The member's
/// collection role comes from
/// GET /api/v1/groups/members/roles and is merged in by the repository:
/// [role] is the role name, [roleId] the id that role changes send.
@freezed
abstract class GroupMember with _$GroupMember {
  const factory GroupMember({
    required String id,
    required String name,
    required String email,
    @Default(false) bool isOwner,
    String? role,
    @Default('') String roleId,
    DateTime? joinedAt,
  }) = _GroupMember;

  factory GroupMember.fromJson(Map<String, dynamic> json) =>
      _$GroupMemberFromJson(json);
}

/// Storage quota for the group returned by GET /api/v1/groups/storage.
@freezed
abstract class GroupStorageInfo with _$GroupStorageInfo {
  const factory GroupStorageInfo({
    required int usedBytes,
    // Backend sends `null` when the collection has no quota (`*int64`).
    @Default(0) int limitBytes,
    @Default(0) double percentUsed,
  }) = _GroupStorageInfo;

  factory GroupStorageInfo.fromJson(Map<String, dynamic> json) =>
      _$GroupStorageInfoFromJson(json);
}

/// An invitation to a group.
///
/// The backend sends `{id, expiresAt, uses}` (plus `group` on the list);
/// `token` comes back only from POST, once. `role` and `createdAt` are not
/// sent (joiners always get the Member role), so they are optional.
@freezed
abstract class GroupInvitation with _$GroupInvitation {
  const factory GroupInvitation({
    required String id,
    @Default('') String token,
    @Default('') String role,
    DateTime? createdAt,
    DateTime? expiresAt,
    @Default(0) int uses,
  }) = _GroupInvitation;

  factory GroupInvitation.fromJson(Map<String, dynamic> json) =>
      _$GroupInvitationFromJson(json);
}

/// A permission category returned by GET /api/v1/permissions.
@freezed
abstract class RolePermissionCategory with _$RolePermissionCategory {
  const factory RolePermissionCategory({
    required String name,
    required List<String> permissions,
  }) = _RolePermissionCategory;

  factory RolePermissionCategory.fromJson(Map<String, dynamic> json) =>
      _$RolePermissionCategoryFromJson(json);
}

/// A custom group role returned by GET /api/v1/roles.
@freezed
abstract class GroupRole with _$GroupRole {
  const factory GroupRole({
    required String id,
    required String name,
    required String description,
    required List<String> permissions,
    required bool isSystem,
    required String groupId,
    required int userCount,
  }) = _GroupRole;

  factory GroupRole.fromJson(Map<String, dynamic> json) =>
      _$GroupRoleFromJson(json);
}

/// A webhook notifier returned by GET /api/v1/notifiers.
@freezed
abstract class GroupNotifier with _$GroupNotifier {
  const factory GroupNotifier({
    required String id,
    required String userId,
    required String groupId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required String name,
    required bool isActive,
    required String url,
  }) = _GroupNotifier;

  factory GroupNotifier.fromJson(Map<String, dynamic> json) =>
      _$GroupNotifierFromJson(json);
}

/// A public share link returned by GET /api/v1/shares.
///
/// The backend sends `tagIds` / `itemIds` as JSON-encoded strings (`"[]"`),
/// so they go through [_idList]. [scope] is `all` (whole collection) or
/// `filtered`.
@freezed
abstract class GroupShare with _$GroupShare {
  const factory GroupShare({
    required String id,
    required String shareToken,
    required DateTime createdAt,
    required String groupId,
    DateTime? expiresAt,
    String? locationId,
    @JsonKey(fromJson: _idList) @Default([]) List<String> tagIds,
    @JsonKey(fromJson: _idList) @Default([]) List<String> itemIds,
    @Default('all') String scope,
  }) = _GroupShare;

  factory GroupShare.fromJson(Map<String, dynamic> json) =>
      _$GroupShareFromJson(json);
}

/// One entry returned by GET /api/v1/notifications/log.
@freezed
abstract class NotificationLogEntry with _$NotificationLogEntry {
  const factory NotificationLogEntry({
    required String id,
    required String eventTopic,
    required String moduleId,
    required String notifierId,
    required String status,
    String? errorMessage,
    required String sentAt,
  }) = _NotificationLogEntry;

  factory NotificationLogEntry.fromJson(Map<String, dynamic> json) =>
      _$NotificationLogEntryFromJson(json);
}

/// Query parameters for GET /api/v1/notifications/log (UI-only, no JSON needed).
@freezed
abstract class NotificationLogQuery with _$NotificationLogQuery {
  const factory NotificationLogQuery({
    String? topic,
    String? status,
    int? limit,
  }) = _NotificationLogQuery;
}

/// Notifier type — plain enum used only in the UI dialog.
/// NOT used inside any @freezed model.
enum NotifierType { generic, discord, slack, telegram, gotify }

/// Subscription returned by GET /api/v1/users/self/subscription (the
/// backend's `SubscriptionContext`). A 404 means "no subscription".
@freezed
abstract class UserSubscriptionDetail with _$UserSubscriptionDetail {
  const factory UserSubscriptionDetail({
    @Default('free') String tierSlug,

    /// `active`, `trial`, `expired`, `cancelled` or `suspended`.
    @Default('active') String status,

    /// `paid`, `past_due`, `unpaid` or null.
    String? paymentStatus,
    DateTime? expiresAt,
    DateTime? currentPeriodEnd,
    @Default(false) bool isInGracePeriod,
    @Default('') String assignedBy,
    @Default(0) int maxCollections,
    @Default(0) int maxMembersPerCollection,
    @Default(0) int storageLimitMb,
    @Default(0) int aiCallsPerMonth,
  }) = _UserSubscriptionDetail;

  const UserSubscriptionDetail._();

  bool get isActive => status == 'active' || status == 'trial';

  factory UserSubscriptionDetail.fromJson(Map<String, dynamic> json) =>
      _$UserSubscriptionDetailFromJson(json);
}

/// Usage returned by GET /api/v1/users/self/usage. Limits live on
/// [UserSubscriptionDetail]; a limit of 0 or less means unlimited.
@freezed
abstract class UserUsage with _$UserUsage {
  const factory UserUsage({
    @Default(0) int collectionCount,
    @Default(0) int storageUsedMb,
    @Default(0) int aiCallsThisPeriod,
  }) = _UserUsage;

  factory UserUsage.fromJson(Map<String, dynamic> json) =>
      _$UserUsageFromJson(json);
}

/// One entry in GET /api/v1/trash/items (an ItemSummary plus `deletedAt`
/// and `expiresAt`, when the server deletes it for good).
@freezed
abstract class TrashItem with _$TrashItem {
  const factory TrashItem({
    required String id,
    required String name,
    @JsonKey(name: 'itemType') @Default('') String type,
    required DateTime deletedAt,
    DateTime? expiresAt,
    @JsonKey(readValue: _locationName) String? locationName,
  }) = _TrashItem;

  factory TrashItem.fromJson(Map<String, dynamic> json) =>
      _$TrashItemFromJson(json);
}

/// Request body for POST /api/v1/shares.
///
/// The backend refuses a share without a filter unless [scope] is `all`,
/// and refuses `all` combined with a filter, so [scope] is only sent when
/// neither [locationId] nor [tagIds] is set (see the repository).
/// [expiresAt] must carry a timezone: send it as UTC.
@freezed
abstract class CreateShareRequest with _$CreateShareRequest {
  const factory CreateShareRequest({
    @JsonKey(toJson: _utcIso) DateTime? expiresAt,
    String? locationId,
    List<String>? tagIds,
    String? scope,
  }) = _CreateShareRequest;

  factory CreateShareRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateShareRequestFromJson(json);
}

/// An API key returned by GET /api/v1/api-keys (snake_case on the wire).
/// [value] is the secret (`raw_key`), sent only once by POST; it is null in
/// every list response.
@freezed
abstract class ApiKey with _$ApiKey {
  const factory ApiKey({
    required String id,
    required String name,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'last_used_at') DateTime? lastUsedAt,
    @JsonKey(name: 'expires_at') DateTime? expiresAt,
    @JsonKey(name: 'key_prefix') @Default('') String keyPrefix,
    @JsonKey(name: 'raw_key') String? value,
  }) = _ApiKey;

  const ApiKey._();

  bool get isExpired =>
      expiresAt != null && expiresAt!.isBefore(DateTime.now());

  factory ApiKey.fromJson(Map<String, dynamic> json) => _$ApiKeyFromJson(json);
}

/// One billing record from GET /api/v1/users/self/payments. [amount] is in
/// the currency's smallest unit (cents); it and [currency] are null when the
/// provider didn't report them. [status] is `paid` or `failed`.
@freezed
abstract class BillingEntry with _$BillingEntry {
  const factory BillingEntry({
    required String id,
    @Default('') String description,
    int? amount,
    String? currency,
    @Default('paid') String status,
    required DateTime paidAt,
  }) = _BillingEntry;

  factory BillingEntry.fromJson(Map<String, dynamic> json) =>
      _$BillingEntryFromJson(json);
}

/// Decodes an id list the backend sends either as a JSON array or as a
/// JSON-encoded string (`"[\"a\",\"b\"]"`, `""`).
List<String> _idList(Object? raw) {
  Object? value = raw;
  if (value is String) {
    if (value.trim().isEmpty) return const [];
    try {
      value = jsonDecode(value);
    } on FormatException {
      return const [];
    }
  }
  return value is List ? value.whereType<String>().toList() : const [];
}

Object? _locationName(Map<dynamic, dynamic> json, String key) =>
    json[key] ?? (json['location'] as Map?)?['name'];

String? _utcIso(DateTime? value) => value?.toUtc().toIso8601String();
