---
phase: 22-profile-security-and-account-management
plan: "03"
subsystem: profile/security/ui
tags: [ui, security, totp, webauthn, auth-links, riverpod, flutter, l10n]
dependency_graph:
  requires:
    - lib/features/profile/data/security_controller.dart (plan 22-02)
    - lib/features/profile/models/security_models.dart (plan 22-01)
    - lib/features/profile/data/profile_controller.dart (for user email in danger zone)
    - lib/features/auth/ui/auth_error_banner.dart (error display)
  provides:
    - lib/features/profile/ui/security_screen.dart (SecurityScreen ConsumerStatefulWidget)
    - lib/features/profile/ui/widgets/security_totp_section.dart (TOTP multi-step flow)
    - lib/features/profile/ui/widgets/security_webauthn_section.dart (WebAuthn count display)
    - lib/features/profile/ui/widgets/security_auth_links_section.dart (OIDC links + unlink)
    - lib/features/profile/ui/widgets/security_danger_zone.dart (delete account with email confirmation)
  affects:
    - lib/l10n/app_en.arb (35 new security keys)
    - lib/l10n/app_ar.arb (35 new security keys)
    - lib/l10n/app_localizations.dart (regenerated)
tech_stack:
  added: []
  patterns:
    - ConsumerStatefulWidget for screens/widgets with local state
    - ConsumerWidget for display-only widgets
    - RefreshIndicator + SingleChildScrollView(physics: AlwaysScrollableScrollPhysics) for pull-to-refresh
    - WidgetsBinding.instance.addPostFrameCallback for post-build dialog triggers
    - StatefulBuilder inside showDialog for reactive dialog state
    - QrImageView(data, version: QrVersions.auto, size: 200) for TOTP QR codes
    - Pinput(controller, length: 6, onCompleted) for 6-digit TOTP entry
    - Local _showPinInput bool to toggle QR view → pin entry within setup step
    - Local _codesShown bool gate to prevent repeated recovery codes dialog on rebuild
key_files:
  created:
    - lib/features/profile/ui/security_screen.dart
    - lib/features/profile/ui/widgets/security_totp_section.dart
    - lib/features/profile/ui/widgets/security_webauthn_section.dart
    - lib/features/profile/ui/widgets/security_auth_links_section.dart
    - lib/features/profile/ui/widgets/security_danger_zone.dart
  modified:
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
decisions:
  - "ARB keys added in Plan 03 (not deferred to Plan 04) because analyze gate requires valid l10n getters — parametrized keys generate as methods (securityWebAuthnCount(count)) not getters, resolved by using method call syntax"
  - "Local _showPinInput bool in TotpSection widget state manages QR→pin transition instead of adding a controller method — UI-only concern, keeps controller state machine clean"
  - "Local _codesShown bool prevents re-showing recovery codes dialog on widget rebuild — addPostFrameCallback fires each build cycle if not gated"
  - "SecurityDangerZone uses ref.watch inside StatefulBuilder builder to get fresh isDeleting state inside the open dialog"
metrics:
  duration: "18 minutes"
  completed: "2026-05-16"
  tasks_completed: 2
  files_created: 5
---

# Phase 22 Plan 03: SecurityScreen UI (5 widget files) Summary

**One-liner:** SecurityScreen ConsumerStatefulWidget with RefreshIndicator, 4 section widgets (TOTP QR+Pinput multi-step, WebAuthn count-only, OIDC link list + unlink dialog, danger zone email-confirmed delete), 35 EN+AR l10n keys, 0 analyze errors.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | SecurityScreen + TotpSection + WebAuthnSection + l10n | 4dc783a | security_screen.dart, security_totp_section.dart, security_webauthn_section.dart, app_en.arb, app_ar.arb, app_localizations.dart (+ar/en) |
| 2 | SecurityAuthLinksSection + SecurityDangerZone | b8b7c61 | security_auth_links_section.dart, security_danger_zone.dart |

## Verification Results

- `flutter analyze lib/features/profile/ui/ --no-fatal-infos` — No issues found (0 errors, 0 warnings)
- All 5 widget files individually analyzed clean before committing

## Critical Patterns Enforced

| Pattern | Implementation |
|---------|----------------|
| Section order | Two-Factor Auth → WebAuthn → Linked Accounts → Danger Zone |
| TOTP state machine | TotpStep enum drives switch; local _showPinInput for QR→pin toggle |
| Recovery codes dialog | addPostFrameCallback + _codesShown gate; copy-all + per-code copy via Clipboard |
| WebAuthn display-only | No delete button wired; webauthnCount from TwoFactorStatus only (PITFALL 2) |
| Unlink confirm dialog | AlertDialog with cancel/confirm; calls deleteAuthLink(id) on confirm |
| Add-link best-effort | Coming Soon SnackBar (no OIDC provider list endpoint in Phase 22) |
| Delete account | Email TextField match required; confirm disabled until match; no manual navigation after deleteAccount() |
| T-22-07 mitigated | Email confirmation in AlertDialog; confirm button null until email == userEmail |
| T-22-08 mitigated | Add-link shows SnackBar placeholder; no in-process OAuth redirect |
| T-22-10 mitigated | WebAuthn section display-only; no delete action wired |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 2 - Missing] ARB l10n keys added in Plan 03 instead of deferred to Plan 04**
- **Found during:** Task 1 (flutter analyze failed: undefined_getter for all security* l10n keys)
- **Issue:** Plan 03 success criteria requires 0 analyze errors, but plan text says "ARB keys added in Plan 04". These are in conflict — analyze fails without valid keys.
- **Fix:** Added all 35 security ARB keys (EN + AR) in Plan 03 and ran flutter gen-l10n. Plan 04 will need to verify/adjust keys only, not create them from scratch.
- **Files modified:** lib/l10n/app_en.arb, lib/l10n/app_ar.arb, lib/l10n/app_localizations*.dart
- **Commit:** 4dc783a

**2. [Rule 1 - Bug] Parametrized ARB string called as getter instead of method**
- **Found during:** Task 1 (analyze error: "The method 'replaceAll' isn't defined for the type 'Function'")
- **Issue:** ARB strings with `{count}` placeholder generate as `String method(Object count)` not `String get getter` — using `.replaceAll('{count}', ...)` fails
- **Fix:** Changed to `l10n.securityWebAuthnCount(status.webauthnCount)` and `l10n.securityTotpRecoveryCodesRemaining(status.recoveryCodesRemaining)` method call syntax
- **Files modified:** security_totp_section.dart, security_webauthn_section.dart
- **Commit:** 4dc783a (inline fix before commit)

## Threat Flags

No new threat surface beyond plan's threat model (T-22-07, T-22-08, T-22-09, T-22-10 addressed as noted above).

## Known Stubs

- **Add-link button** in `security_auth_links_section.dart`: Shows "Coming soon in a future update" SnackBar. Intentional per CONTEXT.md — OIDC provider list endpoint deferred to Phase 29. Unlink flow is fully functional.
- **WebAuthn section** in `security_webauthn_section.dart`: Display-only. Registration flow deferred to Phase 29. Count from TwoFactorStatus is live data.

## Self-Check: PASSED

- lib/features/profile/ui/security_screen.dart — FOUND
- lib/features/profile/ui/widgets/security_totp_section.dart — FOUND
- lib/features/profile/ui/widgets/security_webauthn_section.dart — FOUND
- lib/features/profile/ui/widgets/security_auth_links_section.dart — FOUND
- lib/features/profile/ui/widgets/security_danger_zone.dart — FOUND
- Commit 4dc783a — FOUND (feat(22-03): create SecurityScreen, TotpSection, WebAuthnSection + security l10n keys)
- Commit b8b7c61 — FOUND (feat(22-03): create SecurityAuthLinksSection and SecurityDangerZone)
- 0 analyze errors on lib/features/profile/ui/ — VERIFIED
