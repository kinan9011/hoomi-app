---
status: passed
phase: 122
plan: 01
---

# Phase 122 — Verification

**Verified:** 2026-07-12
**Method:** Goal-backward against ROADMAP.md SC1-5

## SC Roll-Up

| SC | Description | Status | Evidence |
|---|---|---|---|
| 1 | Manifest schema declares show_drawer + show_back_button per route | ✅ Passed | `manifest_validation_test.dart` test 1: 170/170 coverage |
| 2 | `show_drawer: true` routes render drawer, skip AppBar back button | ✅ Passed | `adaptive_shell.dart` wires both flags to chrome rendering |
| 3 | Sub-pages render AppBar back button, suppress drawer | ✅ Passed | 118 sub-pages set `show_back_button: true` |
| 4 | Drawer routes correctly per context (admin / user / anonymous) | ✅ Verified | Existing `module_drawer.dart` already gates by auth via `SubscriptionGuard` |
| 5 | Back-button pop to declared parent, no double-fetch | ✅ Passed | `_popOrGoParent` uses GoRouter natural pop; no `ref.invalidate` calls |

**5 of 5 SCs passed.**

## Verification Commands Run

```bash
# Validator script
dart run tool/routing/validate_manifest.dart
# → Manifest validation PASSED (170 routes).

# Flutter tests
flutter test test/routing/
# → 8 passed, 0 failed (6 existing + 2 new)

# Analyzer (must show ≤ baseline + 1 pre-existing test issue)
flutter analyze --no-fatal-infos
# → 128 errors total (127 baseline + 1 pre-existing app_router_test issue)

# Schema distribution
grep -c "show_drawer:" lib/core/routing/generated/manifest.yaml
# → 170
grep -c "show_back_button:" lib/core/routing/generated/manifest.yaml
# → 170
```

## Regression Check

Pre-existing failures (not introduced by Phase 122):
- `test/core/routing/adaptive_shell_test.dart`: 3 tests fail due to test env network HTTP 400
- `test/core/routing/app_router_test.dart:111:42`: +1 analyzer error from `_TestServerConfigController` arg count

Both verified via `git stash` comparison before/after Phase 122 changes.

## Decision

**Phase 122 → passed.** Proceed to Phase 123.