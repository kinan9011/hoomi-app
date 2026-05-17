---
phase: 28-admin-panel-landing-page-auth-backups-modules
plan: "11"
subsystem: admin-routing-shell
tags: [flutter, go_router, navigation-rail, drawer, admin-panel, wave-5]
dependency_graph:
  requires: [28-07, 28-08, 28-09, 28-10]
  provides: [admin-shell-10-destinations, admin-routing-5-new-routes]
  affects: [admin-shell, app-router]
tech_stack:
  added: []
  patterns: [ShellRoute-GoRoute, NavigationRail-10-destinations, Drawer-Divider-boundary]
key_files:
  created:
    - lib/features/admin/ui/admin_landing_page_screen.dart
    - lib/features/admin/ui/admin_ai_screen.dart
  modified:
    - lib/core/routing/app_router.dart
    - lib/features/admin/ui/admin_shell.dart
decisions:
  - "AdminLandingPageScreen and AdminAiScreen created as prerequisite screens (28-07 plan was not executed before reset — deviation Rule 3)"
  - "HoomiSpacing imported into admin_shell.dart for Drawer Divider indent values"
  - "No _protectedPaths entries added — existing startsWith('/admin/') in _isProtectedPath covers all 5 new routes"
metrics:
  duration: ~20 minutes
  completed: "2026-05-17"
  tasks_completed: 2
  tasks_total: 2
---

# Phase 28 Plan 11: Admin Shell + Router Integration Summary

**One-liner:** AdminShell extended to 10 NavigationRail destinations with Drawer Divider at index 4/5 boundary; 5 GoRoutes + AppRoutes constants wired for landing page, auth, AI, backup, and modules screens.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| prereq | AdminLandingPageScreen + AdminAiScreen | 1a0d020 | lib/features/admin/ui/admin_landing_page_screen.dart, lib/features/admin/ui/admin_ai_screen.dart |
| 1 | Add AppRoutes constants and GoRoutes in app_router.dart | b5f8b4d | lib/core/routing/app_router.dart |
| 2 | Extend AdminShell 5→10 destinations + Drawer Divider | adebc03 | lib/features/admin/ui/admin_shell.dart |

## What Was Built

**app_router.dart:**
- 5 AppRoutes constants: `adminLandingPage`, `adminAuth`, `adminAi`, `adminBackup`, `adminModules`
- 5 GoRoute entries inside ShellRoute builder: AdminLandingPageScreen, AdminAuthScreen, AdminAiScreen, AdminBackupScreen, AdminModulesScreen
- 5 screen imports added alongside existing admin imports

**admin_shell.dart:**
- selectedIndex chain extended: ternary for indices 5–9 appended after existing `? 4 : 0` branch
- onDestinationSelected switch: cases 5–9 added before `_ => AppRoutes.adminUsers`
- NavigationRail: 5 new NavigationRailDestinations (web/security/smart_toy/backup/view_module icons per D-01)
- Drawer: `const Divider(height: 1, indent: HoomiSpacing.md, endIndent: HoomiSpacing.md)` inserted after Branding ListTile (index 4), then 5 new ListTiles for indices 5–9

**admin_landing_page_screen.dart (prerequisite):**
- ConsumerStatefulWidget with PopScope unsaved-changes guard + AlertDialog
- Monospace TextFormField (fontFamily: monospace, fontSize: 14, minLines: 12)
- ref.listen pre-fills controller when content data arrives
- adminSaveChanges button with isSubmitting guard

**admin_ai_screen.dart (prerequisite):**
- ConsumerStatefulWidget with single Card (surfaceContainerHighest, radiusLg)
- Dynamic TextFormField per McpConfig.settings key
- Empty-settings fallback text
- adminSaveChanges button with isSubmitting guard

## Verification Results

```
flutter analyze lib/ --no-fatal-infos → No issues found
flutter test test/features/admin/admin_repository_28_test.dart test/features/admin/admin_controllers_28_test.dart --no-pub → 20 tests passed
grep -c "NavigationRailDestination" admin_shell.dart → 10
grep "Divider" admin_shell.dart → 1 Drawer Divider (+ 1 VerticalDivider for rail separator)
grep -c "adminLandingPage|adminAuth|adminAi|adminBackup|adminModules" app_router.dart → 10
```

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] Created AdminLandingPageScreen and AdminAiScreen before routing integration**
- **Found during:** Pre-execution file check
- **Issue:** `admin_landing_page_screen.dart` and `admin_ai_screen.dart` were missing — plan 28-07 was never executed on this worktree branch (worktree reset to ddf76eb wiped those files)
- **Fix:** Implemented both screens inline following 28-07-PLAN.md specs — PopScope guard, monospace TextFormField, ref.listen pre-fill, Card-based dynamic form
- **Files modified:** lib/features/admin/ui/admin_landing_page_screen.dart, lib/features/admin/ui/admin_ai_screen.dart
- **Commit:** 1a0d020

**2. [Rule 2 - Missing critical] Added HoomiSpacing import to admin_shell.dart**
- **Found during:** Task 2 — Drawer Divider uses HoomiSpacing.md/endIndent
- **Fix:** Added `import '../../../core/theme/hoomi_spacing.dart';`
- **Files modified:** lib/features/admin/ui/admin_shell.dart
- **Commit:** adebc03

## Threat Mitigations Applied

| Threat ID | Mitigation | Status |
|-----------|-----------|--------|
| T-28-11-01 | All 5 new /admin/* routes covered by existing GoRouter redirect (startsWith('/admin')) | Applied — no new guard code needed |
| T-28-11-02 | selectedIndex chain ordering: /admin/landing-page checked before /admin/auth — no false-match risk | Applied — order safe per spec |

## Known Stubs

None — all 5 screens wired to their respective controllers with real state handling.

## Self-Check: PASSED

- lib/features/admin/ui/admin_landing_page_screen.dart — FOUND
- lib/features/admin/ui/admin_ai_screen.dart — FOUND
- lib/core/routing/app_router.dart — MODIFIED (verified)
- lib/features/admin/ui/admin_shell.dart — MODIFIED (verified)
- Commit 1a0d020 — EXISTS
- Commit b5f8b4d — EXISTS
- Commit adebc03 — EXISTS
- flutter analyze lib/: 0 errors
- All 20 Phase 28 tests: GREEN
- NavigationRailDestination count: 10
- Drawer Divider: 1 match
