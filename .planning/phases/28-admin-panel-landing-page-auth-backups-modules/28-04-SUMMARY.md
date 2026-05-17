---
phase: 28-admin-panel-landing-page-auth-backups-modules
plan: "04"
subsystem: admin-controllers
tags: [flutter, riverpod, state-notifier, admin, landing-page, ai-config]
dependency_graph:
  requires: [28-03]
  provides: [landingPageControllerProvider, aiConfigControllerProvider]
  affects: [admin_landing_page_screen.dart, admin_ai_screen.dart]
tech_stack:
  added: []
  patterns: [StateNotifier, branding_controller pattern, AsyncValue lifecycle]
key_files:
  created: []
  modified:
    - lib/features/admin/controllers/landing_page_controller.dart
    - lib/features/admin/controllers/ai_config_controller.dart
decisions:
  - AiConfigController.save() signature changed from Map<String,dynamic> to McpConfig to match plan spec and repository contract
metrics:
  duration: ~4 minutes
  completed: "2026-05-17T06:20:41Z"
  tasks_completed: 2
  tasks_total: 2
---

# Phase 28 Plan 04: LandingPageController + AiConfigController Summary

**One-liner:** StateNotifier implementations for landing page HTML save and MCP config save, following the branding_controller.dart pattern with field renames.

## Tasks Completed

| # | Name | Commit | Files |
|---|------|--------|-------|
| 1 | Implement LandingPageController | fcff8b2 | landing_page_controller.dart |
| 2 | Implement AiConfigController + run GREEN tests | fcff8b2 | ai_config_controller.dart |

## What Was Built

Both controllers replace UnimplementedError stubs with full StateNotifier implementations:

**LandingPageController:**
- `load()`: sets `content = AsyncLoading()`, calls `fetchLandingPage()`, stores `AsyncData` or `AsyncError`
- `save(String content)`: sets `isSubmitting=true`, calls `saveLandingPage(content)`, then `load()`, clears `isSubmitting`

**AiConfigController:**
- `load()`: sets `config = AsyncLoading()`, calls `fetchMcpConfig()`, stores `AsyncData` or `AsyncError`
- `save(McpConfig config)`: sets `isSubmitting=true`, calls `saveMcpConfig(config)`, then `load()`, clears `isSubmitting`

Both follow the exact branding_controller.dart error-handling pattern: on error, set `isSubmitting=false` + `sectionError`, return early. On success, clear `isSubmitting` after `load()` completes.

## Verification

- CTR28-01 GREEN (LandingPageController.load() sets AsyncData)
- CTR28-02 still RED (AuthProvidersController — handled in 28-05, as expected)
- CTR28-03 GREEN, CTR28-04 GREEN
- `flutter analyze lib/features/admin/controllers/ --no-fatal-infos` → 0 errors

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] AiConfigController.save() signature corrected**
- **Found during:** Task 2
- **Issue:** Stub had `save(Map<String, dynamic> settings)` but plan spec and repository both use `McpConfig config`
- **Fix:** Changed parameter to `McpConfig config` to match `saveMcpConfig(McpConfig)` repository contract
- **Files modified:** ai_config_controller.dart
- **Commit:** fcff8b2

## Known Stubs

None. Both controllers are fully implemented.

## Threat Surface Scan

No new network endpoints, auth paths, file access patterns, or schema changes introduced. Controllers are pure state management wrappers over the repository layer already analyzed in 28-03.

## Self-Check: PASSED

- landing_page_controller.dart exists: FOUND
- ai_config_controller.dart exists: FOUND
- Commit fcff8b2 exists: FOUND
- CTR28-01: PASS
- 0 analyze errors: CONFIRMED
