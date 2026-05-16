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
