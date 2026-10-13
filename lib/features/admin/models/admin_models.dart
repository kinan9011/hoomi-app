// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_models.freezed.dart';
part 'admin_models.g.dart';

/// One user of the instance, folded from the per-collection rows that
/// GET /api/v1/admin/users returns (one `MemberDetail` per membership).
@freezed
class AdminUser with _$AdminUser {
  const factory AdminUser({
    required String id,
    required String name,
    required String email,
    @Default(false) bool isBlocked,
    @Default(false) bool isSuperuser,
    @Default(false) bool has2fa,
    DateTime? joinedAt,
    @Default([]) List<AdminUserMembership> memberships,
  }) = _AdminUser;
}

/// A collection the [AdminUser] belongs to, with their role there.
@freezed
class AdminUserMembership with _$AdminUserMembership {
  const factory AdminUserMembership({
    required String groupId,
    required String groupName,
    required String roleId,
    required String roleName,
  }) = _AdminUserMembership;
}

/// An unblock request returned by GET /api/v1/admin/unblock-requests
/// (backend `repo.UnblockRequestOut`).
@freezed
class UnblockRequest with _$UnblockRequest {
  const factory UnblockRequest({
    required String id,
    @Default('') String userId,
    @Default('') String userName,
    @Default('') String userEmail,
    @Default('') String message,
    @Default('pending') String status,
    String? adminReason,
    required DateTime createdAt,
  }) = _UnblockRequest;

  factory UnblockRequest.fromJson(Map<String, dynamic> json) =>
      _$UnblockRequestFromJson(json);
}

/// A subscription tier returned by GET /api/v1/admin/subscription/tiers
/// (backend `repo.SubscriptionTierOut`). Limits use 0 for "unlimited".
/// Named AdminSubscriptionTier to avoid collision with enum SubscriptionTier
/// in lib/features/payments/models/subscription_models.dart.
@freezed
class AdminSubscriptionTier with _$AdminSubscriptionTier {
  const factory AdminSubscriptionTier({
    required String id,
    required String name,
    @Default('') String slug,
    @Default('') String description,
    @Default(0) int sortOrder,
    @Default(false) bool isDefault,
    @Default(false) bool isTrial,
    @Default(true) bool isActive,
    @Default(0) int maxCollections,
    @Default(0) int maxMembersPerCollection,
    @Default(0) int maxGuestsPerCollection,
    @Default(0) int storageLimitMb,
    @Default(0) int aiCallsPerMonth,
    @Default(0) int apiRequestsPerMinute,
    @Default(0) int apiRequestsPerHour,
    @Default(0) int trialDurationDays,
    @Default('') String stripeLink,
    String? billingInterval,
    @Default(0) int priceCents,
    @Default('usd') String currency,
  }) = _AdminSubscriptionTier;

  factory AdminSubscriptionTier.fromJson(Map<String, dynamic> json) =>
      _$AdminSubscriptionTierFromJson(json);
}

/// Request body for POST /api/v1/admin/subscription/tiers
/// and PUT /api/v1/admin/subscription/tiers/:id. Fields the form does not
/// edit (allowedModules, priceDisplay, stripePriceIds) are left out so an
/// update keeps them.
@freezed
class AdminSubscriptionTierInput with _$AdminSubscriptionTierInput {
  const factory AdminSubscriptionTierInput({
    required String name,
    required String slug,
    @Default('') String description,
    @Default(0) int sortOrder,
    @Default(false) bool isDefault,
    @Default(false) bool isTrial,
    @Default(true) bool isActive,
    @Default(0) int maxCollections,
    @Default(0) int maxMembersPerCollection,
    @Default(0) int maxGuestsPerCollection,
    @Default(0) int storageLimitMb,
    @Default(0) int aiCallsPerMonth,
    @Default(0) int apiRequestsPerMinute,
    @Default(0) int apiRequestsPerHour,
    @Default(0) int trialDurationDays,
    @Default('') String stripeLink,
    // null = no interval on create; the Go *pointer leaves it unchanged on
    // update (the backend cannot clear it).
    String? billingInterval,
    @Default(0) int priceCents,
    @Default('usd') String currency,
  }) = _AdminSubscriptionTierInput;

  factory AdminSubscriptionTierInput.fromJson(Map<String, dynamic> json) =>
      _$AdminSubscriptionTierInputFromJson(json);
}

/// One row of GET /api/v1/admin/subscription/users: every user, with their
/// subscription or null when they have none.
@freezed
class UserSubscription with _$UserSubscription {
  const UserSubscription._();

  const factory UserSubscription({
    required String userId,
    @Default('') String userName,
    @Default('') String userEmail,
    AdminUserSubscriptionDetail? subscription,
  }) = _UserSubscription;

  factory UserSubscription.fromJson(Map<String, dynamic> json) =>
      _$UserSubscriptionFromJson(json);

  String? get tierId => subscription?.tierId;
}

/// Backend `repo.UserSubscriptionOut`, trimmed to what the admin UI shows.
@freezed
class AdminUserSubscriptionDetail with _$AdminUserSubscriptionDetail {
  const factory AdminUserSubscriptionDetail({
    required String tierId,
    @Default('') String status,
    DateTime? expiresAt,
    @Default('') String assignedBy,
    String? notes,
    AdminSubscriptionTier? tier,
  }) = _AdminUserSubscriptionDetail;

  factory AdminUserSubscriptionDetail.fromJson(Map<String, dynamic> json) =>
      _$AdminUserSubscriptionDetailFromJson(json);
}

/// A collection returned by GET /api/v1/admin/collections.
@freezed
class AdminCollection with _$AdminCollection {
  const factory AdminCollection({
    required String id,
    required String name,
    @Default([]) List<String> owners,
    @Default(0) int memberCount,
    @Default(false) bool require2fa,
    required DateTime createdAt,
  }) = _AdminCollection;

  factory AdminCollection.fromJson(Map<String, dynamic> json) =>
      _$AdminCollectionFromJson(json);
}

/// Type aliases so tests can use shorter names without colliding with the
/// payments enum `SubscriptionTier` (which lives in a different package tree).
typedef SubscriptionTier = AdminSubscriptionTier;
typedef SubscriptionTierInput = AdminSubscriptionTierInput;

/// Branding settings returned by GET /api/v1/branding (`BrandingInfo`).
///
/// `logoUrl` is a server-relative path (`/api/v1/branding/logo`) once a
/// custom logo is uploaded; `hasCustomLogo` tells the two cases apart.
@freezed
class BrandingSettings with _$BrandingSettings {
  const factory BrandingSettings({
    @Default('') String appName,
    String? logoUrl,
    @Default(false) bool hasCustomLogo,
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

/// Request body for PUT /api/v1/branding. The backend decodes only
/// `appName` (`BrandingUpdateBody`); there is no support/privacy URL field.
@freezed
class BrandingInput with _$BrandingInput {
  const factory BrandingInput({required String appName}) = _BrandingInput;

  factory BrandingInput.fromJson(Map<String, dynamic> json) =>
      _$BrandingInputFromJson(json);
}

// --- Phase 28 @freezed models (Wave 1 codegen) ---

/// Landing page content returned by GET /api/v1/admin/landing-page.
///
/// PUT replaces the whole document (hero, features, testimonials, CTA), so
/// [source] keeps the full GET body and the repository merges `mode` and
/// `customHtml` into it instead of wiping the visual-mode content.
@freezed
class LandingPageContent with _$LandingPageContent {
  const factory LandingPageContent({
    @Default('visual') String mode,
    @Default('') String customHtml,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default({})
    Map<String, dynamic> source,
  }) = _LandingPageContent;
  factory LandingPageContent.fromJson(Map<String, dynamic> json) =>
      _$LandingPageContentFromJson(json);
}

/// An OIDC / OAuth2 sign-in provider (`repo.AuthProviderOut`).
///
/// The backend keys update/delete by [slug], never by [id], and never returns
/// the client secret (`json:"-"`).
@freezed
class AuthProvider with _$AuthProvider {
  const factory AuthProvider({
    @Default('') String id,
    required String slug,
    @Default('oidc') String type,
    String? preset,
    @Default(false) bool enabled,
    @Default('') String displayName,
    @Default('') String clientId,
    String? issuerUrl,
    String? authUrl,
    String? tokenUrl,
    String? userinfoUrl,
    @Default([]) List<String> scopes,
    @Default(false) bool autoRegister,
    @Default(false) bool autoRedirect,
    @Default([]) List<String> allowedDomains,
    @Default([]) List<String> allowedGroups,
    String? groupClaim,
    @Default('email') String emailClaim,
    @Default('name') String nameClaim,
    String? buttonText,
  }) = _AuthProvider;
  factory AuthProvider.fromJson(Map<String, dynamic> json) =>
      _$AuthProviderFromJson(json);
}

/// Request body for POST/PUT /api/v1/admin/auth/providers
/// (`repo.AuthProviderCreate`). PUT replaces every field, so edits must start
/// from the existing provider. An empty [clientSecret] on PUT keeps the stored
/// secret.
@freezed
class AuthProviderInput with _$AuthProviderInput {
  const factory AuthProviderInput({
    required String slug,
    @Default('oidc') String type,
    String? preset,
    @Default(true) bool enabled,
    required String displayName,
    required String clientId,
    @Default('') String clientSecret,
    String? issuerUrl,
    String? authUrl,
    String? tokenUrl,
    String? userinfoUrl,
    @Default([]) List<String> scopes,
    @Default(false) bool autoRegister,
    @Default(false) bool autoRedirect,
    @Default([]) List<String> allowedDomains,
    @Default([]) List<String> allowedGroups,
    String? groupClaim,
    @Default('email') String emailClaim,
    @Default('name') String nameClaim,
    String? buttonText,
  }) = _AuthProviderInput;
  factory AuthProviderInput.fromJson(Map<String, dynamic> json) =>
      _$AuthProviderInputFromJson(json);
}

/// Per-group MCP (AI access) configuration from GET/PUT /api/v1/mcp/config.
/// Wire keys are snake_case; `access_level` is one of `read_only`,
/// `read_write`, `full`. [modules] is passed through untouched.
@freezed
class McpConfig with _$McpConfig {
  const factory McpConfig({
    @Default(1) int version,
    @Default(false) bool enabled,
    @JsonKey(name: 'access_level') @Default('read_only') String accessLevel,
    @Default({}) Map<String, dynamic> modules,
    @JsonKey(name: 'admin_operations') @Default(false) bool adminOperations,
  }) = _McpConfig;
  factory McpConfig.fromJson(Map<String, dynamic> json) =>
      _$McpConfigFromJson(json);
}

/// A completed export from GET /api/v1/backups/files (`repo.BackupJobOut`).
/// The archive itself streams from GET /api/v1/backups/files/{id}.
@freezed
class BackupFile with _$BackupFile {
  const BackupFile._();

  const factory BackupFile({
    required String id,
    @Default('completed') String status,
    @Default('full') String mode,
    @Default([]) List<String> modules,
    @JsonKey(name: 'file_size') @Default(0) int size,
    @Default('manual') String source,
    String? error,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'completed_at') DateTime? completedAt,
  }) = _BackupFile;
  factory BackupFile.fromJson(Map<String, dynamic> json) =>
      _$BackupFileFromJson(json);

  /// Mirrors the backend's `Content-Disposition` file name.
  String get filename {
    final d = createdAt.toUtc();
    String two(int v) => v.toString().padLeft(2, '0');
    return 'hoomi-backup-${d.year}-${two(d.month)}-${two(d.day)}.zip';
  }

  bool get isScheduled => source == 'scheduled';
}

/// An export/import job from GET /api/v1/backups/jobs/{id}.
/// POST export/import only return `{"job_id": ...}`.
@freezed
class BackupJob with _$BackupJob {
  const BackupJob._();

  const factory BackupJob({
    required String id,
    @Default('export') String type,
    @Default('pending') String status,
    Map<String, dynamic>? progress,
    String? error,
  }) = _BackupJob;
  factory BackupJob.fromJson(Map<String, dynamic> json) =>
      _$BackupJobFromJson(json);

  bool get isRunning => status == 'pending' || status == 'running';
  bool get isFailed => status == 'failed';

  /// 0..1 from `modules_done / modules_total`; 0 when unknown.
  double get fraction {
    final total = (progress?['modules_total'] as num?)?.toDouble() ?? 0;
    final done = (progress?['modules_done'] as num?)?.toDouble() ?? 0;
    if (total <= 0) return 0;
    return (done / total).clamp(0, 1).toDouble();
  }
}

/// A scheduled backup (`kernel.BackupScheduleOut`). [destinations] come back
/// with masked credentials; sending them back unchanged keeps the stored ones.
@freezed
class BackupSchedule with _$BackupSchedule {
  const factory BackupSchedule({
    required String id,
    required String name,
    @Default(false) bool enabled,
    @Default('daily') String frequency,
    @JsonKey(name: 'time_of_day') @Default('02:00') String timeOfDay,
    @JsonKey(name: 'day_of_week') int? dayOfWeek,
    @JsonKey(name: 'day_of_month') int? dayOfMonth,
    @Default([]) List<String> modules,
    @JsonKey(name: 'include_attachments')
    @Default(true)
    bool includeAttachments,
    @JsonKey(name: 'retention_count') @Default(5) int retentionCount,
    @Default([]) List<Map<String, dynamic>> destinations,
    @JsonKey(name: 'last_run_at') DateTime? lastRunAt,
    @JsonKey(name: 'last_run_status') String? lastRunStatus,
  }) = _BackupSchedule;
  factory BackupSchedule.fromJson(Map<String, dynamic> json) =>
      _$BackupScheduleFromJson(json);
}

/// Request body for POST/PUT /api/v1/backups/schedules
/// (`kernel.BackupScheduleInput`).
@freezed
class BackupScheduleInput with _$BackupScheduleInput {
  const factory BackupScheduleInput({
    required String name,
    @Default(true) bool enabled,
    @Default('daily') String frequency,
    @JsonKey(name: 'time_of_day') @Default('02:00') String timeOfDay,
    @JsonKey(name: 'day_of_week') int? dayOfWeek,
    @JsonKey(name: 'day_of_month') int? dayOfMonth,
    @Default([]) List<String> modules,
    @JsonKey(name: 'include_attachments')
    @Default(true)
    bool includeAttachments,
    @JsonKey(name: 'retention_count') @Default(5) int retentionCount,
    @Default([]) List<Map<String, dynamic>> destinations,
  }) = _BackupScheduleInput;
  factory BackupScheduleInput.fromJson(Map<String, dynamic> json) =>
      _$BackupScheduleInputFromJson(json);
}

/// A module from GET /api/v1/admin/modules (`moduleStatusItem`).
/// [critical] modules cannot be disabled (PUT returns 422); [allowed] is
/// false when the subscription tier does not include the module.
@freezed
class AppModule with _$AppModule {
  const factory AppModule({
    required String id,
    required String name,
    @Default('') String description,
    @Default('') String icon,
    @Default('') String version,
    @Default(false) bool critical,
    @Default(false) bool enabled,
    @Default(true) bool allowed,
    @Default(false) bool warning,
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
