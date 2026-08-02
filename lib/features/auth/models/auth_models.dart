// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_models.freezed.dart';
part 'auth_models.g.dart';

@freezed
class LoginRequest with _$LoginRequest {
  const factory LoginRequest({
    @JsonKey(name: 'username') required String email,
    required String password,
    required bool stayLoggedIn,
  }) = _LoginRequest;

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);
}

@freezed
class RegisterRequest with _$RegisterRequest {
  const factory RegisterRequest({
    String? token,
    required String name,
    required String email,
    required String password,
  }) = _RegisterRequest;

  factory RegisterRequest.fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestFromJson(json);
}

@freezed
class TokenResponse with _$TokenResponse {
  const factory TokenResponse({
    required String token,
    required DateTime expiresAt,
    String? attachmentToken,
    @Default(false) bool twoFactorRequired,
  }) = _TokenResponse;

  factory TokenResponse.fromJson(Map<String, dynamic> json) =>
      _$TokenResponseFromJson(json);
}

@freezed
class AuthUser with _$AuthUser {
  const factory AuthUser({
    required String id,
    required String name,
    required String email,
    required bool isSuperuser,
    required bool isBlocked,
    // F-002 audit: backend `DefaultGroupID uuid.UUID` is non-nullable.
    required String defaultGroupId,
    @Default(<String>[]) List<String> groupIds,
    required bool isOwner,
    String? oidcIssuer,
    String? oidcSubject,
    @Default(<String>[]) List<String> permissions,
    @Default('') String groupRole,
  }) = _AuthUser;

  factory AuthUser.fromJson(Map<String, dynamic> json) =>
      _$AuthUserFromJson(json);
}

@freezed
class WrappedAuthUser with _$WrappedAuthUser {
  const factory WrappedAuthUser({required AuthUser item}) = _WrappedAuthUser;

  factory WrappedAuthUser.fromJson(Map<String, dynamic> json) =>
      _$WrappedAuthUserFromJson(json);
}

@freezed
class TwoFactorVerifyRequest with _$TwoFactorVerifyRequest {
  const factory TwoFactorVerifyRequest({
    required String method,
    required String code,
  }) = _TwoFactorVerifyRequest;

  factory TwoFactorVerifyRequest.fromJson(Map<String, dynamic> json) =>
      _$TwoFactorVerifyRequestFromJson(json);
}

@freezed
class OidcProvider with _$OidcProvider {
  const factory OidcProvider({
    required String id,
    required String name,
    @JsonKey(name: 'redirect_url') required String redirectUrl,
  }) = _OidcProvider;

  factory OidcProvider.fromJson(Map<String, dynamic> json) =>
      _$OidcProviderFromJson(json);
}

enum UnblockStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('denied')
  denied,
}

@freezed
class UnblockRequest with _$UnblockRequest {
  const factory UnblockRequest({
    required UnblockStatus status,
    String? reason,
  }) = _UnblockRequest;

  factory UnblockRequest.fromJson(Map<String, dynamic> json) =>
      _$UnblockRequestFromJson(json);
}

/// Public subscription tier — returned by GET /api/v1/tiers (no auth required).
/// Backend schema: SubscriptionTierOut {id, name, description, price, features[]}.
@freezed
class PublicTier with _$PublicTier {
  const factory PublicTier({
    required String id,
    required String name,
    String? description,
    @Default(0.0) double price,
    @Default([]) List<String> features,
  }) = _PublicTier;

  factory PublicTier.fromJson(Map<String, dynamic> json) =>
      _$PublicTierFromJson(json);
}
