---
phase: 22-profile-security-and-account-management
plan: "04"
subsystem: profile/routing/l10n
tags: [routing, go_router, security, l10n, profile, flutter]
dependency_graph:
  requires:
    - lib/features/profile/ui/security_screen.dart (plan 22-03)
    - lib/core/routing/app_router.dart (existing)
    - lib/features/profile/ui/profile_screen.dart (existing)
    - lib/l10n/app_en.arb (plan 22-03 added security keys)
    - lib/l10n/app_ar.arb (plan 22-03 added security keys)
  provides:
    - AppRoutes.profileSecurity constant (/profile/security)
    - GoRoute 'security' child under /profile route
    - _protectedPaths includes profileSecurity
    - _isProtectedPath extended for /profile/* paths
    - Security ListTile in ProfileScreen → context.push(/profile/security)
  affects:
    - lib/core/routing/app_router.dart
    - lib/features/profile/ui/profile_screen.dart
tech_stack:
  added: []
  patterns:
    - GoRoute children pattern (relative path 'security' under parent '/profile')
    - _protectedPaths Set<String> + _isProtectedPath startsWith guard
    - context.push(AppRoutes.profileSecurity) from ListTile.onTap
key_files:
  created: []
  modified:
    - lib/core/routing/app_router.dart
    - lib/features/profile/ui/profile_screen.dart
decisions:
  - "ARB keys not added in Plan 04 — Wave 3 deviation already added all 35 security keys with correct names matching actual widget code; plan's STEP C/D key names differ from what widgets use, so no new keys needed"
  - "No analyze errors in lib/ source files — 27 pre-existing test failures in unrelated test files (items_list_screen_test, maintenance_screen_test, app_smoke_test) excluded from scope per deviation rules"
metrics:
  duration: "8 minutes"
  completed: "2026-05-16"
  tasks_completed: 1
  files_created: 0
---

# Phase 22 Plan 04: Routing, Profile Link, Localization, Tests Summary

**One-liner:** GoRouter /profile/security child route wired to SecurityScreen, AppRoutes.profileSecurity constant added with _protectedPaths and _isProtectedPath guards, Security ListTile added to ProfileScreen, all 8 SEC-* controller tests green.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Add routing, Security tile | b7aa0b2 | app_router.dart, profile_screen.dart |

## Verification Results

- `flutter gen-l10n` — clean (no new keys needed; Wave 3 already added all security ARB keys)
- `flutter analyze --no-fatal-infos` — 0 errors in lib/ source files; 27 pre-existing test file errors excluded from scope
- `flutter test test/features/profile/` — 8/8 SEC-* controller tests pass; profile avatar + screen tests skipped (Wave 0 stubs)
- AppRoutes.profileSecurity constant: CONFIRMED
- /profile/security GoRoute child: CONFIRMED
- _protectedPaths includes profileSecurity: CONFIRMED
- _isProtectedPath includes startsWith('/profile/'): CONFIRMED
- Security ListTile in ProfileScreen: CONFIRMED

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Scope] ARB keys not added (Wave 3 already added correct keys)**
- **Found during:** Task 1 (pre-check of ARB files)
- **Issue:** Plan's STEP C/D lists 38 key names that differ from what Wave 3 actually added. Wave 3 deviated from Plan 04's ARB spec and added keys with different names matching actual widget code (e.g., `securityTotpDisabledBody` vs plan's `securityTotpDisabled`). Adding plan's keys would create duplicate/conflicting entries.
- **Fix:** Verified all ARB keys referenced by widget code are present. No keys added.
- **Files modified:** None

## Threat Mitigations Applied

| Threat | Mitigation |
|--------|-----------|
| T-22-11: /profile/security without auth | AppRoutes.profileSecurity added to _protectedPaths; _isProtectedPath extended with startsWith('/profile/') |

## Known Stubs

None introduced by this plan. Pre-existing stubs from Wave 3 documented in 22-03-SUMMARY.md.

## Self-Check: PASSED

- lib/core/routing/app_router.dart — FOUND, contains 'profileSecurity'
- lib/features/profile/ui/profile_screen.dart — FOUND, contains 'profileSecurity'
- Commit b7aa0b2 — FOUND (feat(22-04): add /profile/security route, Security ListTile, auth protection)
- 0 lib/ analyze errors — VERIFIED
- All SEC-* tests pass — VERIFIED

## CHECKPOINT: Human Verify

**Status:** Awaiting human verification of visual/functional behavior.
