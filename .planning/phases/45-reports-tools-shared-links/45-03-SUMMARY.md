---
phase: 45-reports-tools-shared-links
plan: "03"
subsystem: settings/shares
tags: [shares, create-share, expiry, bottom-sheet, freezed, model]
dependency_graph:
  requires: []
  provides: [CreateShareRequest model, createShare(expiresAt), _CreateShareSheet UI]
  affects: [settings_models.dart, settings_repository.dart, shares_controller.dart, shares_screen.dart]
tech_stack:
  added: []
  patterns: [freezed model, StateNotifier, showModalBottomSheet, StatefulWidget]
key_files:
  created: []
  modified:
    - lib/features/settings/models/settings_models.dart
    - lib/features/settings/models/settings_models.g.dart
    - lib/features/settings/models/settings_models.freezed.dart
    - lib/features/settings/data/settings_repository.dart
    - lib/features/settings/controllers/shares_controller.dart
    - lib/features/settings/ui/shares_screen.dart
decisions:
  - "Used colorScheme tokens (onSurface, onSurfaceVariant, outlineVariant) instead of HoomiColors extension — extension lacks ink/hairline fields referenced in plan template"
  - "Typed _CreateShareSheet.onConfirm as Future<void> Function(...) to allow await in StatefulWidget body without lint errors"
  - "Used camelCase JSON keys (expiresAt, locationId, tagIds) matching existing GroupShare model convention in same file"
metrics:
  duration: "~8 minutes"
  completed: "2026-05-20T11:16:22Z"
  tasks_completed: 2
  tasks_total: 2
---

# Phase 45 Plan 03: Create Share With Expiry — Summary

CreateShareRequest freezed model, updated repository/controller signatures, and a bottom sheet in SharesScreen triggered by FAB — wiring optional expiry date through the full stack.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Add CreateShareRequest model and update repository + controller | f7e73f8 | settings_models.dart, settings_models.g.dart, settings_models.freezed.dart, settings_repository.dart, shares_controller.dart |
| 2 | Add _CreateShareSheet bottom sheet to SharesScreen | 1582804 | shares_screen.dart |

## Verification

All passing:
- `dart analyze` on all 4 files: 0 issues
- `CreateShareRequest` in settings_models.dart: 5 occurrences
- `_CreateShareSheet` in shares_screen.dart: 5 occurrences
- `expiresAt` in shares_controller.dart: 2 occurrences

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Replaced HoomiColors extension fields with colorScheme tokens**
- **Found during:** Task 2
- **Issue:** Plan template used `colors.ink`, `colors.inkSoft`, `colors.inkMuted`, `colors.hairline` but `HoomiColors` extension only has `surface`, `surfaceVariant`, `onSurface`, `onSurfaceVariant`, `outline`, `outlineVariant` etc.
- **Fix:** Used `colorScheme.onSurface`, `colorScheme.onSurfaceVariant`, `colorScheme.outlineVariant`, `colorScheme.surface` from standard Material `ThemeData`
- **Files modified:** lib/features/settings/ui/shares_screen.dart

**2. [Rule 1 - Bug] Fixed void callback type causing lint error**
- **Found during:** Task 2
- **Issue:** `void Function(DateTime?)` callback type with `await` triggered `use_of_void_result` and `await_only_futures` lint errors
- **Fix:** Changed callback type to `Future<void> Function(DateTime? expiresAt)`
- **Files modified:** lib/features/settings/ui/shares_screen.dart

## Known Stubs

None. All data flows are wired: expiry date from `_CreateShareSheet` -> `createShare(expiresAt:)` -> `CreateShareRequest` -> `SettingsRepository.createShare()` -> POST body.

## Threat Flags

None. No new network endpoints or auth paths beyond what the plan's threat model covers.

## Self-Check: PASSED

- `lib/features/settings/models/settings_models.dart` — found
- `lib/features/settings/models/settings_models.g.dart` — found (regenerated)
- `lib/features/settings/data/settings_repository.dart` — found
- `lib/features/settings/controllers/shares_controller.dart` — found
- `lib/features/settings/ui/shares_screen.dart` — found
- Commit f7e73f8 — found
- Commit 1582804 — found
