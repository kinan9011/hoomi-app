---
phase: 29-cross-cutting-auth-enhancements
plan: "01"
subsystem: auth
tags: [freezed, l10n, oidc, model]
dependency_graph:
  requires: []
  provides: [OidcProvider model, 18 l10n keys for auth flows]
  affects: [lib/features/auth/models/auth_models.dart, lib/l10n/app_en.arb, lib/l10n/app_ar.arb]
tech_stack:
  added: []
  patterns: [freezed + json_annotation with snake_case JsonKey]
key_files:
  created: []
  modified:
    - lib/features/auth/models/auth_models.dart
    - lib/features/auth/models/auth_models.freezed.dart
    - lib/features/auth/models/auth_models.g.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
decisions:
  - OidcProvider uses @JsonKey(name:'redirect_url') to map backend snake_case to Dart camelCase
metrics:
  duration: ~10 minutes
  completed: 2026-05-17T10:08:20Z
  tasks_completed: 2
  tasks_total: 2
---

# Phase 29 Plan 01: Auth Models + L10n Foundation Summary

OidcProvider @freezed model with snake_case redirect_url deserialization and 18 new l10n keys for forgot-password, blocked-user, and OIDC flows in EN+AR.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Add OidcProvider freezed model + build_runner | f085f55 | auth_models.dart, auth_models.freezed.dart, auth_models.g.dart |
| 2 | Add 18 l10n keys to app_en.arb and app_ar.arb | cc79936 | app_en.arb, app_ar.arb, app_localizations_en.dart, app_localizations_ar.dart |

## Verification Results

- `flutter analyze lib/features/auth/models/ --no-fatal-infos`: No issues found
- `flutter gen-l10n`: Exit 0, no errors
- `grep -c 'OidcProvider' lib/features/auth/models/auth_models.g.dart`: 3 (>= 1 required)
- `grep -c '"forgotPasswordHeading"' lib/l10n/app_en.arb`: 1 (no duplicates)
- 18 new keys present in both EN and AR ARB files

## Deviations from Plan

None - plan executed exactly as written.

## Known Stubs

None.

## Threat Flags

T-29-01 mitigated: `@JsonKey(name: 'redirect_url')` on OidcProvider.redirectUrl prevents silent null on backend snake_case deserialization; build_runner enforces contract at compile time.

## Self-Check: PASSED

- lib/features/auth/models/auth_models.dart: FOUND (OidcProvider appended)
- lib/features/auth/models/auth_models.g.dart: FOUND (OidcProvider fromJson generated)
- lib/l10n/app_en.arb: FOUND (18 new keys)
- lib/l10n/app_ar.arb: FOUND (18 new keys)
- Commit f085f55: FOUND
- Commit cc79936: FOUND
