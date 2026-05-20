---
phase: 42-item-detail-completeness
plan: "01"
subsystem: api
tags: [models, localization, data-foundation, freezed, build_runner]
requirements-completed: [ITEM-01, ITEM-02, ITEM-04, ITEM-05, ITEM-08, ITEM-09, ITEM-10]
dependency-graph:
  requires: []
  provides: [ItemMoveEvent, ItemMovesPage, ItemDuplicateRequest-extended, ItemsQuery-extended, move-history-arb-keys, printing-deps]
  affects: [lib/features/items/models/item_models.dart, lib/l10n/app_en.arb]
tech-stack:
  added: [printing ^5.13.0, pdf ^3.11.0]
  patterns: [freezed, json_serializable, flutter_localizations]
key-files:
  created: []
  modified:
    - lib/l10n/app_en.arb
    - lib/features/items/models/item_models.dart
    - lib/features/items/models/item_models.freezed.dart
    - lib/features/items/models/item_models.g.dart
    - pubspec.yaml
    - pubspec.lock
decisions:
  - ItemLocationSummary already existed in item_models.dart (lines 8-17) — skipped re-adding it
  - Pre-existing test errors (_MemoryStorage, viewMode, missing name param) are out of scope for this plan
metrics:
  duration: ~8 minutes
  completed: "2026-05-20"
  tasks-completed: 2
  files-modified: 11
---

# Phase 42 Plan 01: Data Foundation Summary

ARB keys (24), printing/pdf deps, ItemMoveEvent/ItemMovesPage freezed models, extended ItemDuplicateRequest (3 new fields) and ItemsQuery (parentId)

## Tasks Completed

| Task | Commit | Description |
|------|--------|-------------|
| 1 - ARB keys + pubspec deps | 178203c | Added 24 move-history/detail ARB keys; printing ^5.13.0 + pdf ^3.11.0 added to pubspec; flutter pub get succeeded |
| 2 - Freezed models + build_runner | 4a4270c | Added ItemMoveEvent, ItemMovesPage; extended ItemDuplicateRequest (copyChildren, nameSuffix, quantityBehavior); extended ItemsQuery (parentId + toQueryParameters); build_runner regenerated 801 outputs |

## Deviations from Plan

### Auto-fixed Issues

None — plan executed exactly as written.

**Note:** `ItemLocationSummary` was found to already exist at the top of `item_models.dart` (lines 8-17). The plan instructed to add it only if absent. It was correctly skipped.

## Known Stubs

None — this plan adds only data models and ARB strings, no UI components.

## Threat Flags

None — no new network endpoints, auth paths, or trust boundary changes introduced.

## Self-Check: PASSED

- lib/l10n/app_en.arb: tabMoveHistory key present (grep -c = 1)
- pubspec.yaml: printing: entry present (grep -c = 1)
- item_models.dart: ItemMoveEvent present (grep -c = 6 including generated files)
- item_models.dart: copyChildren present (grep -c = 1)
- item_models.dart: parentId present (grep -c = 4)
- flutter analyze --no-pub: 0 errors in non-test source files
- Commits 178203c and 4a4270c both exist in git log
