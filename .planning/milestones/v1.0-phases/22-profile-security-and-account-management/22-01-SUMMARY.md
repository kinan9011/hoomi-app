---
phase: 22-profile-security-and-account-management
plan: "01"
subsystem: profile/security
tags: [models, repository, freezed, dio, 2fa, totp, auth-links, webauthn]
dependency_graph:
  requires: []
  provides:
    - lib/features/profile/models/security_models.dart (TotpSetupResponse, TwoFactorStatus, AuthLink, WebAuthnCredential)
    - lib/features/profile/data/security_repository.dart (SecurityRepository, securityRepositoryProvider)
  affects:
    - lib/features/profile/data/security_controller.dart (plan 22-02, consumes SecurityRepository)
    - lib/features/profile/ui/security_screen.dart (plan 22-03, consumes SecurityController → SecurityRepository)
tech_stack:
  added: []
  patterns:
    - freezed + json_serializable models (settings_models.dart pattern)
    - Hand-crafted Dio repository with _guard() (settings_repository.dart pattern)
    - Riverpod Provider for repository injection
key_files:
  created:
    - lib/features/profile/models/security_models.dart
    - lib/features/profile/models/security_models.freezed.dart
    - lib/features/profile/models/security_models.g.dart
    - lib/features/profile/data/security_repository.dart
  modified: []
decisions:
  - "WebAuthnCredential model defined despite no Phase 22 GET list endpoint — ready for Phase 29"
  - "initiateAuthLink uses followRedirects:false + Location header return for url_launcher (OIDC 302 pitfall)"
  - "verifyTotp parses 'recoveryCodes' key; regenerateRecoveryCodes parses 'codes' key — distinct by design"
  - "fetchAuthLinks decodes Results wrapper via r.data['items'] list (not direct fromJson)"
metrics:
  duration: "8 minutes"
  completed: "2026-05-16"
  tasks_completed: 2
  files_created: 4
---

# Phase 22 Plan 01: Security Data Layer (Models + Repository) Summary

**One-liner:** Four freezed models (TotpSetupResponse, TwoFactorStatus, AuthLink, WebAuthnCredential) plus SecurityRepository with 9 Dio endpoint methods and _guard() error mapping.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Create security_models.dart with four freezed models | 1a0a590 | security_models.dart, .freezed.dart, .g.dart |
| 2 | Create security_repository.dart with all 9 endpoint methods | d286fde | security_repository.dart |

## Verification Results

- `dart run build_runner build --delete-conflicting-outputs` — SUCCESS (24s, 280 outputs written)
- `flutter analyze lib/features/profile/models/security_models.dart --no-fatal-infos` — No issues found
- `flutter analyze lib/features/profile/data/security_repository.dart --no-fatal-infos` — No issues found
- `flutter analyze lib/features/profile/models/ lib/features/profile/data/security_repository.dart --no-fatal-infos` — No issues found
- Generated files verified: security_models.freezed.dart, security_models.g.dart both exist

## Critical Pitfalls Enforced

| Pitfall | Implementation |
|---------|----------------|
| verifyTotp uses `recoveryCodes` key | `r.data?['recoveryCodes'] as List?` |
| regenerateRecoveryCodes uses `codes` key | `r.data?['codes'] as List?` — different key |
| fetchAuthLinks decodes Results wrapper | `r.data?['items'] as List?` — not direct fromJson |
| initiateAuthLink OIDC 302 | `followRedirects: false`, returns `response.headers.value('location')` |
| No WebAuthn GET list endpoint | WebAuthnCredential defined for Phase 29; not called in Phase 22 |
| WebAuthn delete endpoints are 501 stubs | Not included in repository (plan explicitly excludes them) |

## Deviations from Plan

None — plan executed exactly as written.

## Threat Flags

No new threat surface beyond plan's threat model (T-22-01, T-22-02, T-22-03 all addressed in implementation).

## Known Stubs

None — this plan is data layer only (models + repository). No UI rendering paths.

## Self-Check: PASSED

- lib/features/profile/models/security_models.dart — FOUND
- lib/features/profile/models/security_models.freezed.dart — FOUND
- lib/features/profile/models/security_models.g.dart — FOUND
- lib/features/profile/data/security_repository.dart — FOUND
- Commit 1a0a590 — FOUND (feat(22-01): create security_models.dart)
- Commit d286fde — FOUND (feat(22-01): create security_repository.dart)
