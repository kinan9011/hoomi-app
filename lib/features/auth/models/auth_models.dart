// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_models.freezed.dart';
part 'auth_models.g.dart';

@freezed
abstract class LoginRequest with _$LoginRequest {
  const factory LoginRequest({
    @JsonKey(name: 'username') required String email,
    required String password,
    required bool stayLoggedIn,
    // Shown in the sessions list (PR4); omitted when unknown.
    @JsonKey(includeIfNull: false) String? deviceLabel,
  }) = _LoginRequest;

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);
}

@freezed
abstract class RegisterRequest with _$RegisterRequest {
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
abstract class TokenResponse with _$TokenResponse {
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
abstract class AuthUser with _$AuthUser {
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
    // Holds the Owner role in the current collection (GET /users/self only).
    @Default(false) bool isCollectionOwner,
  }) = _AuthUser;

  factory AuthUser.fromJson(Map<String, dynamic> json) =>
      _$AuthUserFromJson(json);
}

@freezed
abstract class WrappedAuthUser with _$WrappedAuthUser {
  const factory WrappedAuthUser({required AuthUser item}) = _WrappedAuthUser;

  factory WrappedAuthUser.fromJson(Map<String, dynamic> json) =>
      _$WrappedAuthUserFromJson(json);
}

@freezed
abstract class TwoFactorVerifyRequest with _$TwoFactorVerifyRequest {
  const factory TwoFactorVerifyRequest({
    required String method,
    required String code,
    @JsonKey(includeIfNull: false) String? deviceLabel,
  }) = _TwoFactorVerifyRequest;

  factory TwoFactorVerifyRequest.fromJson(Map<String, dynamic> json) =>
      _$TwoFactorVerifyRequestFromJson(json);
}

/// A sign-in provider the login screen can offer (A1). Built from `GET /status`:
/// each `authProviders` entry, plus the instance OIDC provider (slug `oidc`)
/// when `oidc.enabled`.
@freezed
abstract class AuthProviderInfo with _$AuthProviderInfo {
  const factory AuthProviderInfo({
    required String slug,
    @Default('') String displayName,
    String? buttonText,
  }) = _AuthProviderInfo;

  factory AuthProviderInfo.fromJson(Map<String, dynamic> json) =>
      _$AuthProviderInfoFromJson(json);
}

enum UnblockStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('approved')
  approved,
  @JsonValue('denied')
  denied,
}

/// The caller's latest unblock request — backend `repo.UnblockRequestOut`.
/// `reason` is the administrator's note on a decision (`adminReason`), not
/// the user's own message.
@freezed
abstract class UnblockRequest with _$UnblockRequest {
  const factory UnblockRequest({
    required UnblockStatus status,
    @Default('') String message,
    @JsonKey(name: 'adminReason') String? reason,
  }) = _UnblockRequest;

  factory UnblockRequest.fromJson(Map<String, dynamic> json) =>
      _$UnblockRequestFromJson(json);
}
