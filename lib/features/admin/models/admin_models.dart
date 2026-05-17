// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_models.freezed.dart';
part 'admin_models.g.dart';

/// A user returned by GET /api/v1/admin/users.
@freezed
class AdminUser with _$AdminUser {
  const factory AdminUser({
    required String id,
    required String name,
    required String email,
    required bool isBlocked,
    required bool isSuperuser,
    required String role,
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
    required String ownerEmail,
    required int itemCount,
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
    required String supportUrl,
    required String privacyUrl,
    String? logoUrl,
  }) = _BrandingSettings;

  factory BrandingSettings.fromJson(Map<String, dynamic> json) =>
      _$BrandingSettingsFromJson(json);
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
