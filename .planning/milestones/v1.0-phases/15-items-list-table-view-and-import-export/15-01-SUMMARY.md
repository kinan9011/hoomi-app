---
phase: 15
plan: 01
subsystem: items-data-layer
tags: [items, import, export, view-mode, l10n, shared-preferences]
dependency_graph:
  requires: []
  provides: [ItemsViewMode, importItems, exportItems, getItemByAssetId, 17-arb-keys]
  affects: [items_controller, items_repository, env, l10n]
tech_stack:
  added: []
  patterns: [SharedPreferencesAsync, _guard-wrapper, multipart-upload, ResponseType.bytes]
key_files:
  created: []
  modified:
    - lib/core/env.dart
    - lib/features/items/data/items_repository.dart
    - lib/features/items/data/items_controller.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
decisions:
  - Used SharedPreferencesAsync (not legacy getInstance) per project pattern
  - importItems uses MultipartFile.fromFile with basename from path.split('/')
  - exportItems returns Uint8List via ResponseType.bytes (same pattern as downloadAttachment)
  - getItemByAssetId parses ItemsPage and returns first item or null
  - _loadViewMode swallows all errors to keep grid default on corrupt prefs
metrics:
  duration: 15m
  completed: "2026-05-15"
  tasks_completed: 2
  files_modified: 5
---

# Phase 15 Plan 01: Data Layer — Import/Export/ViewMode Summary

Data layer foundation for Phase 15: three new repository methods, ItemsViewMode enum with SharedPreferences persistence, and all 17 localization strings for import/export/table/search features.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | env key, repository methods, controller enum/field/methods | 0bdd4a6 | env.dart, items_repository.dart, items_controller.dart |
| 2 | 17 ARB keys in app_en.arb and app_ar.arb | 6064c30 | app_en.arb, app_ar.arb |

## What Was Built

- `Env.itemsViewModeKey = 'items_view_mode'` added to `lib/core/env.dart`
- `ItemsRepository.importItems(File)` — multipart POST to `/api/v1/items/import`, returns count
- `ItemsRepository.exportItems()` — GET `/api/v1/items/export` with bytes response type, returns `Uint8List`
- `ItemsRepository.getItemByAssetId(String)` — GET `/api/v1/items` with assetId query param, returns first `ItemSummary?`
- `enum ItemsViewMode { grid, table }` added to `items_controller.dart`
- `ItemsState.viewMode` field defaulting to `ItemsViewMode.grid`
- `ItemsController._loadViewMode()` — reads `SharedPreferencesAsync`, sets table if stored == 'table', swallows errors
- `ItemsController.setViewMode(mode)` — updates state first, then persists `mode.name`
- `ItemsController.importItems/exportItems/lookupByAssetId` — thin delegation methods
- `itemsControllerProvider` wired with `.._loadViewMode()` after `..load()`
- 17 new ARB keys in both `app_en.arb` and `app_ar.arb` for import/export/table/search-tips

## Deviations from Plan

None - plan executed exactly as written.

## Verification

- `flutter analyze` — 0 issues on all 5 modified files
- `flutter gen-l10n` — exits clean
- `dart run build_runner build --delete-conflicting-outputs` — exits clean (461 outputs)

## Known Stubs

None — this is a data layer plan with no UI rendering.

## Self-Check: PASSED

- lib/core/env.dart — FOUND
- lib/features/items/data/items_repository.dart — FOUND (importItems, exportItems, getItemByAssetId)
- lib/features/items/data/items_controller.dart — FOUND (enum ItemsViewMode, viewMode field, _loadViewMode, setViewMode, lookupByAssetId)
- lib/l10n/app_en.arb — FOUND (17 keys)
- lib/l10n/app_ar.arb — FOUND (17 keys)
- Commit 0bdd4a6 — FOUND
- Commit 6064c30 — FOUND
