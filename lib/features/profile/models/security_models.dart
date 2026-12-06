// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'security_models.freezed.dart';
part 'security_models.g.dart';

/// Response from POST /api/v1/users/self/totp/setup.
/// [VERIFIED: backend services/service_2fa.go TOTPSetupResult struct]
@freezed
abstract class TotpSetupResponse with _$TotpSetupResponse {
  const factory TotpSetupResponse({
    required String secret,
    required String qrCodeURI,
  }) = _TotpSetupResponse;

  factory TotpSetupResponse.fromJson(Map<String, dynamic> json) =>
      _$TotpSetupResponseFromJson(json);
}

/// Response from GET /api/v1/users/self/2fa/status.
/// [VERIFIED: backend services/service_2fa.go TwoFactorStatus struct]
@freezed
abstract class TwoFactorStatus with _$TwoFactorStatus {
  const factory TwoFactorStatus({
    required bool totpEnabled,
    required int webauthnCount,
    required int recoveryCodesRemaining,
  }) = _TwoFactorStatus;

  factory TwoFactorStatus.fromJson(Map<String, dynamic> json) =>
      _$TwoFactorStatusFromJson(json);
}

/// Single OIDC auth link from GET /api/v1/users/self/auth-links (items array).
/// [VERIFIED: backend data/repo/repo_auth_links.go AuthLinkOut — providerSubject has json:"-"]
@freezed
abstract class AuthLink with _$AuthLink {
  const factory AuthLink({
    required String id,
    required String userId,
    required String providerSlug,
    required String providerEmail,
    // The provider's configured name; the server falls back to the slug.
    @Default('') String displayName,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _AuthLink;

  factory AuthLink.fromJson(Map<String, dynamic> json) =>
      _$AuthLinkFromJson(json);
}

/// A registered passkey from GET /api/v1/users/self/webauthn (`items`).
/// Backend: repo.WebAuthnCredentialOut. Registering one needs the platform
/// WebAuthn ceremony, which the app can't run yet (no passkey plugin).
@freezed
abstract class WebAuthnCredential with _$WebAuthnCredential {
  const factory WebAuthnCredential({
    required String id,
    @Default('') String name,
    required DateTime createdAt,
    DateTime? lastUsedAt,
    @Default(<String>[]) List<String> transports,
    @Default(false) bool backupEligible,
  }) = _WebAuthnCredential;

  factory WebAuthnCredential.fromJson(Map<String, dynamic> json) =>
      _$WebAuthnCredentialFromJson(json);
}

/// A provider the user can still link (GET /users/self/auth-links/available).
@freezed
abstract class AvailableAuthProvider with _$AvailableAuthProvider {
  const factory AvailableAuthProvider({
    required String slug,
    @Default('') String displayName,
  }) = _AvailableAuthProvider;

  factory AvailableAuthProvider.fromJson(Map<String, dynamic> json) =>
      _$AvailableAuthProviderFromJson(json);
}

/// Proof of presence for sensitive actions (PR2): the account password or a
/// current TOTP / unused recovery code. The server answers 403
/// `reauth_required` when it is missing or wrong.
class ReauthCredentials {
  const ReauthCredentials.password(String this.password) : code = null;
  const ReauthCredentials.code(String this.code) : password = null;

  final String? password;
  final String? code;

  Map<String, String> toJson() => {'password': ?password, 'code': ?code};
}

/// An active user session — returned by GET /api/v1/users/self/sessions.
/// Backend schema: repo.SessionOut
@freezed
abstract class UserSession with _$UserSession {
  const factory UserSession({
    required String id,
    required DateTime createdAt,
    String? deviceLabel,
    DateTime? expiresAt,
    @Default('') String ipAddress,
    @Default(false) bool isCurrent,
    @Default('') String userAgent,
  }) = _UserSession;

  factory UserSession.fromJson(Map<String, dynamic> json) =>
      _$UserSessionFromJson(json);
}

/// A security audit event — returned by GET /api/v1/users/self/security-events.
/// Backend schema: repo.SecurityEventOut
@freezed
abstract class SecurityEvent with _$SecurityEvent {
  const factory SecurityEvent({
    required String id,
    required DateTime createdAt,
    required String eventType,
    @Default('') String ipAddress,
    @Default({}) Map<String, dynamic> metadata,
  }) = _SecurityEvent;

  factory SecurityEvent.fromJson(Map<String, dynamic> json) =>
      _$SecurityEventFromJson(json);
}
