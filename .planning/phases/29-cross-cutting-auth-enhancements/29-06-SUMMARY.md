---
phase: 29-cross-cutting-auth-enhancements
plan: "06"
subsystem: auth/routing
tags: [routing, oidc, login, blocked, forgot-password]
dependency_graph:
  requires: [29-02, 29-03, 29-04, 29-05]
  provides: [full-phase-29-wiring]
  affects: [app_router, login_screen]
tech_stack:
  added: [url_launcher]
  patterns: [GoRoute, _authOnlyPaths, ConsumerStatefulWidget, OutlinedButton]
key_files:
  modified:
    - lib/core/routing/app_router.dart
    - lib/features/auth/ui/login_screen.dart
decisions:
  - "onResetPassword uses context.push (not context.go) to allow back navigation from forgot-password"
  - "OIDC section rendered below New to Hoomi row, hidden when providers list empty"
  - "Silent OIDC fetch failure — login form never blocked"
metrics:
  completed: 2026-05-17
  tasks: 2
  files: 2
---

# Phase 29 Plan 06: Router + LoginScreen Integration Summary

Wire all Phase 29 auth flows into the running app: GoRoutes for /forgot-password and /blocked, AppRoutes constants, _authOnlyPaths extension, blocked redirect guard, onResetPassword callback, and OIDC providers section in LoginScreen.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Wire app_router.dart | 3a928e8 | lib/core/routing/app_router.dart |
| 2 | Add OIDC providers section to LoginScreen | 639dec7 | lib/features/auth/ui/login_screen.dart |

## What Was Built

**Task 1 — app_router.dart:**
- Added `AppRoutes.forgotPassword = '/forgot-password'` and `AppRoutes.blocked = '/blocked'` constants
- Extended `_authOnlyPaths` const Set with both new paths
- Added blocked redirect guard before `AuthStatus.authenticated` block
- Registered `GoRoute` for `/forgot-password` → `ForgotPasswordScreen()`
- Registered `GoRoute` for `/blocked` → `BlockedScreen()`
- Wired `onResetPassword: () => context.push(AppRoutes.forgotPassword)` in LoginScreen builder

**Task 2 — login_screen.dart:**
- Added `List<OidcProvider> _oidcProviders = []` state field
- Added `initState` + `_loadOidcProviders()` (silent fetch via `authRepositoryProvider.fetchOidcProviders()`)
- Added `_launchOidc(String url)` via `url_launcher`
- OIDC section renders when providers non-empty: `_OrContinueWithDivider` + `OutlinedButton` per provider
- Added `_OrContinueWithDivider` private widget at bottom of file
- Added imports: `url_launcher/url_launcher.dart`, `auth_models.dart`

## Verification

- `flutter analyze lib/ --no-fatal-infos` exits 0 (54 pre-existing info-level issues in unrelated files, 0 errors/warnings)
- All 7 Phase 29 tests GREEN: BLK-01, BLK-02 (auth_controller_blocked_test), OIDC-01 parse bare, OIDC-01 parse wrapped, OIDC-01 network error, FP-01 forgotPassword, BLK-REP-01 submitUnblockRequest (auth_repository_oidc_test)
- Grep verification: forgotPassword|blocked occurrences in router >= 8 (got 11), _authOnlyPaths >= 1 (got 2), fetchOidcProviders >= 1, launchUrl >= 1, orContinueWith >= 1

## Deviations from Plan

None — plan executed exactly as written.

## Known Stubs

None.

## Threat Flags

No new security surface beyond what was in the plan's threat model (T-29-09, T-29-10, T-29-11).

## Self-Check: PASSED

- lib/core/routing/app_router.dart: exists, contains forgotPassword + blocked routes
- lib/features/auth/ui/login_screen.dart: exists, contains fetchOidcProviders + launchUrl + orContinueWith
- Commit 3a928e8: exists
- Commit 639dec7: exists
