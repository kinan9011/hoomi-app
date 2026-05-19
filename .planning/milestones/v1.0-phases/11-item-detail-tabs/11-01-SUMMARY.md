---
phase: 11-item-detail-tabs
plan: "01"
subsystem: items-data-layer
tags: [models, repository, localization, freezed, phase-11]
dependency_graph:
  requires: []
  provides:
    - LendingRecord, LendingRecordCreate, LendingReturnBody (item_models.dart)
    - ActivityLogEntry, ActivityLogPage (item_models.dart)
    - ConditionEntry with snake_case @JsonKey mapping (item_models.dart)
    - MaintenanceEntryCreate, MaintenanceEntryUpdate (item_models.dart)
    - fetchLendingRecords, createLendingRecord, markLendingReturned, deleteLendingRecord (items_repository.dart)
    - fetchActivity with pagination+filter, fetchConditionEntries (items_repository.dart)
    - createMaintenanceEntry, updateMaintenanceEntry, deleteMaintenanceEntry (items_repository.dart)
    - 60+ Phase 11 localization keys in app_en.arb and app_ar.arb
  affects:
    - lib/features/items/models/item_models.dart
    - lib/features/items/data/items_repository.dart
    - lib/l10n/app_en.arb, app_ar.arb, app_localizations*.dart
tech_stack:
  added: []
  patterns:
    - freezed + json_serializable for all new models
    - @JsonKey(name:'snake_case') for ent ORM ConditionEntry mapping
    - StateNotifierProvider.family pattern (repository only; controllers in Wave 2)
    - removeWhere(null) for optional query parameters
key_files:
  created:
    - test/features/items/item_models_test.dart (extended with 6 new test cases)
    - test/features/items/items_repository_test.dart (extended with 10 new test groups)
  modified:
    - lib/features/items/models/item_models.dart
    - lib/features/items/models/item_models.freezed.dart (regenerated)
    - lib/features/items/models/item_models.g.dart (regenerated)
    - lib/features/items/data/items_repository.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/l10n/app_localizations.dart (regenerated)
    - lib/l10n/app_localizations_en.dart (regenerated)
    - lib/l10n/app_localizations_ar.dart (regenerated)
decisions:
  - "ConditionEntry.itemId typed as String? (nullable) to match ent ORM behavior when item_id key missing"
  - "fetchActivity uses removeWhere(null) map pattern instead of if-in-map to satisfy lint"
  - "LendingRecord.createdAt typed as DateTime? (nullable) via _nullableDateTimeFromJson, required in constructor"
metrics:
  duration: "~25 minutes"
  completed_date: "2026-05-14"
  tasks_completed: 3
  files_modified: 9
---

# Phase 11 Plan 01: Data Layer — Models, Repository, Localization Summary

Added the complete data layer for Phase 11 item detail tabs: 8 new @freezed model classes, 9 new repository methods wiring those models to all backend API endpoints, and 60+ localization strings in English and Arabic.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Add @freezed models (RED) | e1d4b02 | test/features/items/item_models_test.dart |
| 1 | Add @freezed models (GREEN) | 9a1492f | item_models.dart, item_models.freezed.dart, item_models.g.dart |
| 2 | Add repository methods (RED) | 9efb7d9 | test/features/items/items_repository_test.dart |
| 2 | Add repository methods (GREEN) | 6b29696 | items_repository.dart |
| 3 | Add ARB strings + gen-l10n | 3ed6e24 | app_en.arb, app_ar.arb, app_localizations*.dart |
| — | Refactor eventType query param | 3b2ce88 | items_repository.dart |

## Verification Results

- `flutter test test/features/items/ --no-pub` → 62 tests passed (0 failures)
- `flutter analyze lib/features/items/data/items_repository.dart --no-pub` → No issues found
- `dart run build_runner build --delete-conflicting-outputs` → exits 0, idempotent after Task 1
- `flutter gen-l10n` → exits 0, generated parameterized methods for lendingDeleteDialogBody and maintenanceDeleteDialogBody
- `flutter analyze lib/l10n/ --no-pub` → No issues found

Note: `flutter analyze lib/features/items/models/ ...` shows 21 info-level hints, all in generated files (item_models.g.dart, item_models.freezed.dart). These are code-gen style hints that cannot be fixed in handwritten code and are pre-existing in other generated files in the project.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] ConditionEntry.itemId typed as nullable String?**
- **Found during:** Task 1 implementation
- **Issue:** ConditionEntry has `@JsonKey(name: 'item_id')` mapping, but when `item_id` is absent from JSON (e.g., malformed response), the field must be nullable to avoid runtime crash. The behavior test `"fromJson with camelCase itemId (wrong key) returns itemId null"` required nullable typing.
- **Fix:** Changed `required String itemId` to `required String? itemId` in ConditionEntry factory
- **Files modified:** lib/features/items/models/item_models.dart
- **Commit:** 9a1492f

**2. [Rule 2 - Style] eventType query parameter uses removeWhere pattern**
- **Found during:** Task 2 verification (flutter analyze)
- **Issue:** `if (eventType != null) 'eventType': eventType` in map literal triggers `use_null_aware_elements` info hint
- **Fix:** Changed to `<String, dynamic>{..., 'eventType': eventType}..removeWhere((_, v) => v == null)`
- **Files modified:** lib/features/items/data/items_repository.dart
- **Commit:** 3b2ce88

## Known Stubs

None — this plan adds data contracts only; no UI rendering, no placeholder values.

## Threat Flags

None — no new network endpoints beyond what was planned; all 9 repository methods correspond to endpoints in the plan's threat model. ConditionEntry snake_case @JsonKey mitigations applied per T-11-01-04.

## Self-Check: PASSED

All required files exist. All 6 commits verified in git log. 62 tests pass. No errors in analyze.
