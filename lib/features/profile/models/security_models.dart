// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'security_models.freezed.dart';
part 'security_models.g.dart';

/// Response from POST /api/v1/users/self/totp/setup.
/// [VERIFIED: backend services/service_2fa.go TOTPSetupResult struct]
@freezed
class TotpSetupResponse with _$TotpSetupResponse {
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
class TwoFactorStatus with _$TwoFactorStatus {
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
class AuthLink with _$AuthLink {
  const factory AuthLink({
    required String id,
    required String userId,
    required String providerSlug,
    required String providerEmail,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _AuthLink;

  factory AuthLink.fromJson(Map<String, dynamic> json) =>
      _$AuthLinkFromJson(json);
}

/// Server response from POST /api/v1/users/self/webauthn/register/begin.
/// Contains credential creation options (standard WebAuthn PublicKeyCredentialCreationOptions).
/// Flutter does not process these options directly — they are forwarded to the
/// platform authenticator via a future platform channel or plugin integration.
@freezed
class WebAuthnRegisterOptions with _$WebAuthnRegisterOptions {
  const factory WebAuthnRegisterOptions({
    /// Raw JSON map of PublicKeyCredentialCreationOptions from backend.
    /// Stored as-is for future platform channel consumption.
    @Default({}) Map<String, dynamic> options,
  }) = _WebAuthnRegisterOptions;

  factory WebAuthnRegisterOptions.fromJson(Map<String, dynamic> json) =>
      _$WebAuthnRegisterOptionsFromJson(json);
}

/// Request body for POST /api/v1/users/self/webauthn/register/finish.
/// Client sends the attestation response from the platform authenticator.
@freezed
class WebAuthnAttestationRequest with _$WebAuthnAttestationRequest {
  const factory WebAuthnAttestationRequest({
    required Map<String, dynamic> credential,
  }) = _WebAuthnAttestationRequest;

  factory WebAuthnAttestationRequest.fromJson(Map<String, dynamic> json) =>
      _$WebAuthnAttestationRequestFromJson(json);
}

/// WebAuthn credential model.
/// [VERIFIED: backend data/repo/repo_webauthn.go WebAuthnCredentialOut — binary fields have json:"-"]
/// NOTE: No GET list endpoint exists in Phase 22; model is defined for Phase 29 use.
/// webauthnCount from TwoFactorStatus is the only Phase 22 runtime usage.
@freezed
class WebAuthnCredential with _$WebAuthnCredential {
  const factory WebAuthnCredential({
    required String id,
    required String attestationType,
    required int signCount,
    required String name,
    DateTime? lastUsedAt,
    required DateTime createdAt,
  }) = _WebAuthnCredential;

  factory WebAuthnCredential.fromJson(Map<String, dynamic> json) =>
      _$WebAuthnCredentialFromJson(json);
}

/// An active user session — returned by GET /api/v1/users/self/sessions.
/// Backend schema: repo.SessionOut
@freezed
class UserSession with _$UserSession {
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
class SecurityEvent with _$SecurityEvent {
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

