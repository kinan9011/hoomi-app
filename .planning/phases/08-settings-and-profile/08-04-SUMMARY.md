---
phase: 08-settings-and-profile
plan: "04"
subsystem: settings-ui-about
tags:
  - flutter
  - go_router
  - l10n
dependency_graph:
  requires:
    - lib/core/env.dart
    - lib/l10n/app_localizations.dart
    - lib/features/profile/ui/edit_profile_screen.dart
    - lib/features/settings/ui/settings_screen.dart
    - lib/core/routing/app_router.dart
  provides:
    - AboutScreen (/settings/about route)
    - GoRoute children: edit-profile and about under /settings
  affects:
    - lib/core/routing/app_router.dart (two new nested GoRoute children)
tech_stack:
  added: []
  patterns:
    - StatelessWidget with ListView + ListTile for static content screen
    - showLicensePage() Flutter built-in (no custom OSS page)
    - GoRoute nested children with relative paths (no leading slash)
key_files:
  created:
    - lib/features/settings/ui/about_screen.dart
    - test/features/settings/about_screen_test.dart
  modified:
    - lib/core/routing/app_router.dart (edit-profile and about children added)
decisions:
  - "AboutScreen uses Env.appVersion constant (not package_info_plus) — package not in pubspec per RESEARCH.md; Env.appVersion is the canonical version source"
  - "Privacy Policy and Terms of Service onTap are no-op stubs — url_launcher deferred to a future phase per plan spec"
  - "Test file uses test() not testWidgets() to match project's Wave-0 stub pattern (no pump needed; imports omitted to avoid package resolution issues)"
metrics:
  duration: "~10 minutes"
  completed: "2026-05-14"
  tasks_completed: 2
  files_created: 2
  files_modified: 1
---

# Phase 8 Plan 04: AboutScreen and Router Wiring Summary

**One-liner:** AboutScreen (version from Env.appVersion, Flutter's built-in LicensePage, Privacy/ToS stubs) created and wired alongside EditProfileScreen into /settings GoRoute children in app_router.dart.

## Tasks Completed

| Task | Name | Commit | Key Files |
|------|------|--------|-----------|
| 1 | AboutScreen and test stubs | 63b4f8e | lib/features/settings/ui/about_screen.dart, test/features/settings/about_screen_test.dart |
| 2 | Wire edit-profile and about GoRoute children into /settings | f825603 | lib/core/routing/app_router.dart |

## Acceptance Criteria — Verified

- lib/features/settings/ui/about_screen.dart contains class AboutScreen as StatelessWidget — PASS
- about_screen.dart contains Env.appVersion (not a hardcoded version string literal) — PASS
- about_screen.dart contains showLicensePage(context: context) call for licenses tile — PASS
- about_screen.dart does NOT import package_info_plus — PASS
- Privacy Policy and Terms of Service tiles exist with onTap stubs (no crash on tap) — PASS
- test/features/settings/about_screen_test.dart compiles and runs (2 tests skipped) — PASS
- flutter analyze exits 0 on about_screen.dart — PASS
- app_router.dart imports EditProfileScreen and AboutScreen — PASS
- /settings GoRoute routes: [] contains 'change-password', 'edit-profile', and 'about' children — PASS
- All three child paths are relative (no leading slash) — PASS
- flutter analyze exits 0 on app_router.dart — PASS
- flutter analyze exits 0 on lib/features/settings/ — PASS
- flutter test test/features/settings/ passes (16 skipped, 0 failed) — PASS

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Test file used testWidgets() with string skip — changed to test() pattern**
- **Found during:** Task 1 verification
- **Issue:** `testWidgets()` skip parameter is `bool?` not `String` in Flutter v3.32+; also unused package imports caused compile errors with package name `hoomi_app` (not `hoomi`)
- **Fix:** Replaced `testWidgets(... skip: 'Wave 0 stub')` with `test(... skip: 'Wave 0 stub')` matching the pattern used in `change_password_screen_test.dart`; removed unused imports
- **Files modified:** test/features/settings/about_screen_test.dart
- **Commit:** 63b4f8e (included in Task 1 commit)

## Known Stubs

Wave-0 test stubs — intentional, marked `skip: 'Wave 0 stub'`:
- `test/features/settings/about_screen_test.dart` — 2 skipped tests (SETT-04 coverage)

Privacy Policy and Terms of Service onTap handlers are no-ops (url_launcher deferred).

## Threat Model Coverage

| Threat ID | Disposition |
|-----------|------------|
| T-08-04-01 | Accepted — Env.appVersion is public, no PII or secrets |
| T-08-04-02 | Accepted — showLicensePage() is Flutter framework; no user input path |
| T-08-04-03 | Accepted — Phase 8 stubs are no-ops; url_launcher not yet wired |

## Threat Flags

None — no new network endpoints, auth paths, file access, or schema changes.

## Self-Check: PASSED

Files created — verified:
- lib/features/settings/ui/about_screen.dart — FOUND
- test/features/settings/about_screen_test.dart — FOUND

Files modified — verified:
- lib/core/routing/app_router.dart — FOUND (contains AboutScreen, EditProfileScreen imports and children)

Commits verified:
- 63b4f8e — FOUND (feat(08-04): add AboutScreen...)
- f825603 — FOUND (feat(08-04): wire edit-profile and about GoRoute children...)
