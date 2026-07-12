// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_models.freezed.dart';
part 'settings_models.g.dart';

/// Request body for PUT /api/v1/users/self.
/// Backend requires both name and email even for name-only updates.
@freezed
class UserUpdateRequest with _$UserUpdateRequest {
  const factory UserUpdateRequest({
    required String name,
    required String email,
  }) = _UserUpdateRequest;

  factory UserUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$UserUpdateRequestFromJson(json);
}

/// Group/collection info returned by GET /api/v1/groups.
@freezed
class GroupInfo with _$GroupInfo {
  const factory GroupInfo({
    required String id,
    required String name,
    required String currency,
    @Default(0) int warrantyAlertDays,
  }) = _GroupInfo;

  factory GroupInfo.fromJson(Map<String, dynamic> json) =>
      _$GroupInfoFromJson(json);
}

/// A member of a group returned by GET /api/v1/groups/members.
/// Backend returns UserSummary: { id, name, email, isOwner }.
/// role and joinedAt are optional — not in the UserSummary schema.
@freezed
class GroupMember with _$GroupMember {
  const factory GroupMember({
    required String id,
    required String name,
    required String email,
    @Default(false) bool isOwner,
    @Default(null) String? role,
    @Default(null) DateTime? joinedAt,
  }) = _GroupMember;

  factory GroupMember.fromJson(Map<String, dynamic> json) =>
      _$GroupMemberFromJson(json);
}

/// Storage quota for the group returned by GET /api/v1/groups/storage.
@freezed
class GroupStorageInfo with _$GroupStorageInfo {
  const factory GroupStorageInfo({
    required int usedBytes,
    required int limitBytes,
    required double percentUsed,
  }) = _GroupStorageInfo;

  factory GroupStorageInfo.fromJson(Map<String, dynamic> json) =>
      _$GroupStorageInfoFromJson(json);
}

/// An invitation to a group returned by GET /api/v1/groups/invitations.
@freezed
class GroupInvitation with _$GroupInvitation {
  const factory GroupInvitation({
    required String id,
    required String token,
    required String role,
    required DateTime createdAt,
    DateTime? expiresAt,
  }) = _GroupInvitation;

  factory GroupInvitation.fromJson(Map<String, dynamic> json) =>
      _$GroupInvitationFromJson(json);
}

/// A permission category returned by GET /api/v1/permissions.
@freezed
class RolePermissionCategory with _$RolePermissionCategory {
  const factory RolePermissionCategory({
    required String name,
    required List<String> permissions,
  }) = _RolePermissionCategory;

  factory RolePermissionCategory.fromJson(Map<String, dynamic> json) =>
      _$RolePermissionCategoryFromJson(json);
}

/// A custom group role returned by GET /api/v1/roles.
@freezed
class GroupRole with _$GroupRole {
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
class GroupNotifier with _$GroupNotifier {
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
@freezed
class GroupShare with _$GroupShare {
  const factory GroupShare({
    required String id,
    required String shareToken,
    required DateTime createdAt,
    required String groupId,
    DateTime? expiresAt,
    String? locationId,
    @Default([]) List<String> tagIds,
    @Default([]) List<String> itemIds,
  }) = _GroupShare;

  factory GroupShare.fromJson(Map<String, dynamic> json) =>
      _$GroupShareFromJson(json);
}

/// One entry returned by GET /api/v1/notifications/log.
@freezed
class NotificationLogEntry with _$NotificationLogEntry {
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
class NotificationLogQuery with _$NotificationLogQuery {
  const factory NotificationLogQuery({
    String? topic,
    String? status,
    int? limit,
  }) = _NotificationLogQuery;
}

/// Notifier type — plain enum used only in the UI dialog.
/// NOT used inside any @freezed model.
enum NotifierType { generic, discord, slack, telegram, gotify }

/// Subscription detail returned by GET /api/v1/users/self/subscription.
@freezed
class UserSubscriptionDetail with _$UserSubscriptionDetail {
  const factory UserSubscriptionDetail({
    required String tier,
    required bool isActive,
    String? expiresAt,
    String? renewsAt,
    String? cancelledAt,
  }) = _UserSubscriptionDetail;

  factory UserSubscriptionDetail.fromJson(Map<String, dynamic> json) =>
      _$UserSubscriptionDetailFromJson(json);
}

/// Usage stats returned by GET /api/v1/users/self/usage.
/// Nullable max fields indicate unlimited (treat -1 as unlimited in UI).
@freezed
class UserUsage with _$UserUsage {
  const factory UserUsage({
    required int itemsUsed,
    int? itemsMax,
    required int storageUsedMb,
    int? storageMaxMb,
    required int membersUsed,
    int? membersMax,
  }) = _UserUsage;

  factory UserUsage.fromJson(Map<String, dynamic> json) =>
      _$UserUsageFromJson(json);
}

/// One entry in GET /api/v1/users/self/payments.
@freezed
class PaymentEntry with _$PaymentEntry {
  const factory PaymentEntry({
    required String id,
    required String description,
    required double amount,
    required String currency,
    required String status,
    required DateTime paidAt,
  }) = _PaymentEntry;

  factory PaymentEntry.fromJson(Map<String, dynamic> json) =>
      _$PaymentEntryFromJson(json);
}

/// One entry in GET /api/v1/trash.
@freezed
class TrashItem with _$TrashItem {
  const factory TrashItem({
    required String id,
    required String name,
    required String type,
    required DateTime deletedAt,
    String? locationName,
  }) = _TrashItem;

  factory TrashItem.fromJson(Map<String, dynamic> json) =>
      _$TrashItemFromJson(json);
}

/// Request body for POST /api/v1/shares.
/// [locationId] and [tagIds] are included for future use but not exposed in UI (per D-12).
// Run: flutter pub run build_runner build --delete-conflicting-outputs
@freezed
class CreateShareRequest with _$CreateShareRequest {
  const factory CreateShareRequest({
    @JsonKey(name: 'expiresAt') DateTime? expiresAt,
    @JsonKey(name: 'locationId') String? locationId,
    @JsonKey(name: 'tagIds') List<String>? tagIds,
  }) = _CreateShareRequest;

  factory CreateShareRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateShareRequestFromJson(json);
}

/// An API key returned by GET /api/v1/api-keys.
/// The [value] field is only populated in the POST create response;
/// it is null in all subsequent GET list responses.
@freezed
class ApiKey with _$ApiKey {
  const factory ApiKey({
    required String id,
    required String name,
    required DateTime createdAt,
    DateTime? lastUsedAt,
    String? value,
  }) = _ApiKey;

  factory ApiKey.fromJson(Map<String, dynamic> json) =>
      _$ApiKeyFromJson(json);
}
