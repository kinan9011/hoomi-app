---
phase: 12-item-detail-actions-sold-details-attachments
plan: "02"
subsystem: items-data-layer
tags: [models, repository, localization, freezed, dart]
dependency_graph:
  requires: []
  provides:
    - ItemDuplicateRequest (item_models.dart)
    - TemplateCreateRequest (item_models.dart)
    - ItemsRepository.duplicateItem
    - ItemsRepository.saveAsTemplate
    - Phase 12 ARB keys (35 new strings, EN + AR)
  affects:
    - lib/features/items/models/item_models.dart
    - lib/features/items/models/item_models.freezed.dart
    - lib/features/items/models/item_models.g.dart
    - lib/features/items/data/items_repository.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
tech_stack:
  added: []
  patterns:
    - freezed request model with @Default bool fields
    - _guard() repository method pattern for POST endpoints
    - ARB placeholder metadata (@subItemParentBanner with parentItemName)
key_files:
  created: []
  modified:
    - lib/features/items/models/item_models.dart
    - lib/features/items/data/items_repository.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
decisions:
  - saveAsTemplate sends itemId as raw body field (not TemplateCreateRequest model) to keep repository thin; controller layer can adapt if backend rejects
  - Arabic translations use fluent Arabic (not [AR] placeholders) for all 35 keys
metrics:
  duration: "~10 minutes"
  completed: "2026-05-14"
  tasks_completed: 3
  files_modified: 9
---

# Phase 12 Plan 02: Data-Layer Foundations and Localization Summary

One-liner: ItemDuplicateRequest + TemplateCreateRequest freezed models, duplicateItem/saveAsTemplate repository methods, and 35 Phase 12 ARB keys (EN + AR) unblocking Plans 03-06.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Add ItemDuplicateRequest and TemplateCreateRequest models | e9af42b | item_models.dart, .freezed.dart, .g.dart |
| 2 | Add duplicateItem and saveAsTemplate repository methods | dcfe5b6 | items_repository.dart |
| 3 | Add all Phase 12 localization strings | 745324a | app_en.arb, app_ar.arb, app_localizations*.dart |

## What Was Built

**Task 1 — Models:**
- `ItemDuplicateRequest`: freezed class with `copyMaintenance`, `copyAttachments`, `copyCustomFields` (all `@Default(true)`)
- `TemplateCreateRequest`: freezed class with `required String itemId`
- build_runner regenerated item_models.freezed.dart and item_models.g.dart with 0 errors

**Task 2 — Repository:**
- `duplicateItem(String id, ItemDuplicateRequest request)`: POST `/api/v1/items/$id/duplicate`, returns `ItemDetail`
- `saveAsTemplate(String itemId)`: POST `/api/v1/templates` with `{'itemId': itemId}` body, returns void
- Both use the existing `_guard()` interceptor pattern; no new imports needed

**Task 3 — Localization:**
- 35 new ARB keys added to both `app_en.arb` and `app_ar.arb`
- Keys cover: item actions menu, duplicate dialog, sold details section, attachment section tabs, primary photo controls, null field placeholder
- `subItemParentBanner` includes proper placeholder metadata for `parentItemName`
- `flutter gen-l10n` regenerated all app_localizations*.dart files successfully

## Verification Results

- `dart run build_runner build --delete-conflicting-outputs`: 0 errors, 374 outputs written
- `flutter analyze lib/features/items/models/item_models.dart`: No issues found
- `flutter analyze lib/features/items/data/items_repository.dart`: No issues found
- `flutter analyze lib/features/items/` (full directory): 0 errors (38 pre-existing info/lint warnings unrelated to this plan)
- `grep -c "itemActionsTooltip" app_en.arb`: 1
- `grep -c "itemActionsTooltip" app_ar.arb`: 1
- `grep -c "soldDetailsSection" app_en.arb`: 1
- `grep -c "soldDetailsSection" app_ar.arb`: 1

## Deviations from Plan

None - plan executed exactly as written.

## Known Stubs

None - this plan is pure data layer with no UI rendering.

## Threat Flags

No new security surface beyond what is documented in the plan's threat model (T-12-02-01 through T-12-02-03, all accepted/mitigated by existing auth interceptor and server-side ownership validation).

## Self-Check: PASSED

- [x] item_models.dart contains >= 2 occurrences of ItemDuplicateRequest and TemplateCreateRequest
- [x] items_repository.dart contains duplicateItem and saveAsTemplate
- [x] /api/v1/items/$id/duplicate endpoint wired
- [x] /api/v1/templates endpoint wired
- [x] All 35 ARB keys present in both EN and AR files
- [x] Commits e9af42b, dcfe5b6, 745324a exist in git log
