// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_models.freezed.dart';
part 'admin_models.g.dart';

/// A user returned by GET /api/v1/admin/users.
@freezed
class AdminUser with _$AdminUser {
  const factory AdminUser({
    @JsonKey(name: 'userId') required String id,
    @JsonKey(name: 'userName') required String name,
    @JsonKey(name: 'userEmail') required String email,
    required bool isBlocked,
    required bool isSuperuser,
    @JsonKey(name: 'roleName') required String role,
  }) = _AdminUser;

  factory AdminUser.fromJson(Map<String, dynamic> json) =>
      _$AdminUserFromJson(json);
}

/// Paginated list of users returned by GET /api/v1/admin/users.
@freezed
class PaginatedUsers with _$PaginatedUsers {
  const factory PaginatedUsers({
    required List<AdminUser> items,
    required int total,
    required int page,
    required int pageSize,
  }) = _PaginatedUsers;

  factory PaginatedUsers.fromJson(Map<String, dynamic> json) =>
      _$PaginatedUsersFromJson(json);
}

/// An unblock request returned by GET /api/v1/admin/unblock-requests.
@freezed
class UnblockRequest with _$UnblockRequest {
  const factory UnblockRequest({
    required String id,
    required String userName,
    required String userEmail,
    required String reason,
    required DateTime createdAt,
  }) = _UnblockRequest;

  factory UnblockRequest.fromJson(Map<String, dynamic> json) =>
      _$UnblockRequestFromJson(json);
}

/// A subscription tier returned by GET /api/v1/admin/subscriptions/tiers.
/// Named AdminSubscriptionTier to avoid collision with enum SubscriptionTier
/// in lib/features/payments/models/subscription_models.dart.
@freezed
class AdminSubscriptionTier with _$AdminSubscriptionTier {
  const factory AdminSubscriptionTier({
    required String id,
    required String name,
    @Default({}) Map<String, dynamic> limits,
    required double price,
    String? stripeLink,
  }) = _AdminSubscriptionTier;

  factory AdminSubscriptionTier.fromJson(Map<String, dynamic> json) =>
      _$AdminSubscriptionTierFromJson(json);
}

/// Request body for POST /api/v1/admin/subscriptions/tiers
/// and PUT /api/v1/admin/subscriptions/tiers/:id.
@freezed
class AdminSubscriptionTierInput with _$AdminSubscriptionTierInput {
  const factory AdminSubscriptionTierInput({
    required String name,
    @Default({}) Map<String, dynamic> limits,
    required double price,
    String? stripeLink,
  }) = _AdminSubscriptionTierInput;

  factory AdminSubscriptionTierInput.fromJson(Map<String, dynamic> json) =>
      _$AdminSubscriptionTierInputFromJson(json);
}

/// Paginated list of subscription tiers returned by GET /api/v1/admin/subscriptions/tiers.
@freezed
class PaginatedSubscriptionTiers with _$PaginatedSubscriptionTiers {
  const factory PaginatedSubscriptionTiers({
    required List<AdminSubscriptionTier> items,
    required int total,
    required int page,
    required int pageSize,
  }) = _PaginatedSubscriptionTiers;

  factory PaginatedSubscriptionTiers.fromJson(Map<String, dynamic> json) =>
      _$PaginatedSubscriptionTiersFromJson(json);
}

/// A user subscription returned by GET /api/v1/admin/subscriptions/users.
@freezed
class UserSubscription with _$UserSubscription {
  const factory UserSubscription({
    required String userId,
    required String userEmail,
    required String tierId,
    required String tierName,
  }) = _UserSubscription;

  factory UserSubscription.fromJson(Map<String, dynamic> json) =>
      _$UserSubscriptionFromJson(json);
}

/// Paginated list of user subscriptions returned by GET /api/v1/admin/subscriptions/users.
@freezed
class PaginatedUserSubscriptions with _$PaginatedUserSubscriptions {
  const factory PaginatedUserSubscriptions({
    required List<UserSubscription> items,
    required int total,
    required int page,
    required int pageSize,
  }) = _PaginatedUserSubscriptions;

  factory PaginatedUserSubscriptions.fromJson(Map<String, dynamic> json) =>
      _$PaginatedUserSubscriptionsFromJson(json);
}

/// A collection returned by GET /api/v1/admin/collections.
@freezed
class AdminCollection with _$AdminCollection {
  const factory AdminCollection({
    required String id,
    required String name,
    @Default([]) List<String> owners,
    @Default(0) int memberCount,
    required DateTime createdAt,
  }) = _AdminCollection;

  factory AdminCollection.fromJson(Map<String, dynamic> json) =>
      _$AdminCollectionFromJson(json);
}

/// Type aliases so tests can use shorter names without colliding with the
/// payments enum `SubscriptionTier` (which lives in a different package tree).
typedef SubscriptionTier = AdminSubscriptionTier;
typedef SubscriptionTierInput = AdminSubscriptionTierInput;

/// Branding settings returned by GET /api/v1/admin/branding.
@freezed
class BrandingSettings with _$BrandingSettings {
  const factory BrandingSettings({
    required String appName,
    @Default('') String supportUrl,
    @Default('') String privacyUrl,
    String? logoUrl,
    @Default([]) List<SupportLink> supportLinks,
    HelpLinks? helpLinks,
  }) = _BrandingSettings;

  factory BrandingSettings.fromJson(Map<String, dynamic> json) =>
      _$BrandingSettingsFromJson(json);
}

/// A support link entry in BrandingSettings (D-03).
@freezed
class SupportLink with _$SupportLink {
  const factory SupportLink({
    required String label,
    required String url,
    @Default('link') String icon,
  }) = _SupportLink;

  factory SupportLink.fromJson(Map<String, dynamic> json) =>
      _$SupportLinkFromJson(json);
}

/// Help links configuration in BrandingSettings (D-03).
@freezed
class HelpLinks with _$HelpLinks {
  const factory HelpLinks({
    @Default('') String documentation,
    @Default('') String reportBug,
    @Default('') String requestFeature,
  }) = _HelpLinks;

  factory HelpLinks.fromJson(Map<String, dynamic> json) =>
      _$HelpLinksFromJson(json);
}

/// Request body for PUT /api/v1/admin/branding.
@freezed
class BrandingInput with _$BrandingInput {
  const factory BrandingInput({
    required String appName,
    required String supportUrl,
    required String privacyUrl,
  }) = _BrandingInput;

  factory BrandingInput.fromJson(Map<String, dynamic> json) =>
      _$BrandingInputFromJson(json);
}

// --- Phase 28 @freezed models (Wave 1 codegen) ---

/// Landing page content returned by GET /api/v1/admin/landing-page.
@freezed
class LandingPageContent with _$LandingPageContent {
  const factory LandingPageContent({
    @Default('visual') String mode,
    @Default('') String customHtml,
  }) = _LandingPageContent;
  factory LandingPageContent.fromJson(Map<String, dynamic> json) =>
      _$LandingPageContentFromJson(json);
}

/// An authentication provider returned by GET /api/v1/admin/auth/providers.
@freezed
class AuthProvider with _$AuthProvider {
  const factory AuthProvider({
    required String id,
    required String name,
    required String clientId,
    String? clientSecret,
    String? callbackUrl,
    @Default(false) bool enabled,
  }) = _AuthProvider;
  factory AuthProvider.fromJson(Map<String, dynamic> json) =>
      _$AuthProviderFromJson(json);
}

/// Request body for POST/PUT /api/v1/admin/auth/providers.
@freezed
class AuthProviderInput with _$AuthProviderInput {
  const factory AuthProviderInput({
    required String name,
    required String clientId,
    required String clientSecret,
    String? callbackUrl,
    @Default(true) bool enabled,
  }) = _AuthProviderInput;
  factory AuthProviderInput.fromJson(Map<String, dynamic> json) =>
      _$AuthProviderInputFromJson(json);
}

/// MCP configuration settings.
@freezed
class McpConfig with _$McpConfig {
  const factory McpConfig({
    @Default({}) Map<String, dynamic> settings,
  }) = _McpConfig;
  factory McpConfig.fromJson(Map<String, dynamic> json) =>
      _$McpConfigFromJson(json);
}

/// A backup file entry.
@freezed
class BackupFile with _$BackupFile {
  const factory BackupFile({
    required String id,
    required String filename,
    required int size,
    required DateTime createdAt,
    required String downloadUrl,
  }) = _BackupFile;
  factory BackupFile.fromJson(Map<String, dynamic> json) =>
      _$BackupFileFromJson(json);
}

/// A backup job (export/import) returned by POST /api/v1/admin/backups/export.
@freezed
class BackupJob with _$BackupJob {
  const factory BackupJob({
    required String id,
    required String status,
    @Default(0.0) double progress,
  }) = _BackupJob;
  factory BackupJob.fromJson(Map<String, dynamic> json) =>
      _$BackupJobFromJson(json);
}

/// Request body for POST /api/v1/admin/backups/export.
@freezed
class BackupExportRequest with _$BackupExportRequest {
  const factory BackupExportRequest({
    @Default([]) List<String> modules,
  }) = _BackupExportRequest;
  factory BackupExportRequest.fromJson(Map<String, dynamic> json) =>
      _$BackupExportRequestFromJson(json);
}

/// A scheduled backup entry.
@freezed
class BackupSchedule with _$BackupSchedule {
  const factory BackupSchedule({
    required String id,
    required String label,
    required String cron,
    DateTime? nextRun,
  }) = _BackupSchedule;
  factory BackupSchedule.fromJson(Map<String, dynamic> json) =>
      _$BackupScheduleFromJson(json);
}

/// Request body for POST/PUT /api/v1/admin/backups/schedules.
@freezed
class BackupScheduleInput with _$BackupScheduleInput {
  const factory BackupScheduleInput({
    required String label,
    required String cron,
  }) = _BackupScheduleInput;
  factory BackupScheduleInput.fromJson(Map<String, dynamic> json) =>
      _$BackupScheduleInputFromJson(json);
}

/// An application module returned by GET /api/v1/admin/modules.
@freezed
class AppModule with _$AppModule {
  const factory AppModule({
    required String id,
    required String name,
    required String description,
    @Default(false) bool enabled,
  }) = _AppModule;
  factory AppModule.fromJson(Map<String, dynamic> json) =>
      _$AppModuleFromJson(json);
}

/// Detailed member info for admin collection member management.
/// Returned by GET /api/v1/admin/collections/{id}/members.
/// Different from GroupMember (UserSummary shape) — this includes admin-level fields.
@freezed
class MemberDetail with _$MemberDetail {
  const factory MemberDetail({
    required String id,
    required String userId,
    required String userName,
    required String userEmail,
    required String groupId,
    required String groupName,
    required String roleId,
    required String roleName,
    required DateTime joinedAt,
    @Default(false) bool has2fa,
    @Default(false) bool isSuperuser,
    @Default(false) bool isBlocked,
  }) = _MemberDetail;

  factory MemberDetail.fromJson(Map<String, dynamic> json) =>
      _$MemberDetailFromJson(json);
}

