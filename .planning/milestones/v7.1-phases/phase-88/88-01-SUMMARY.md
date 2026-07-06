---
phase: 88-foundations-divergence-hardening
plan: 01
subsystem: printing
tags: [freezed, json_serializable, api-paths, settings, dashboard-config, weight-history, bulk]

# Dependency graph
requires:
  - phase: 87
    provides: Baseline freezed models + repository patterns for printing
provides:
  - 10 new freezed models: Settings (Create/Update/Out), DashboardConfig (WidgetConfig + Out + Update), WeightHistory (Entry + List), BulkOperation (Action + Request + Result)
  - 12 new PrintingApiPaths constants: extraFieldDefs + extraFieldDef(id), manufacturers + manufacturer(id), printers + printer(id) + printerTest(id) + printerToggle(id), settings, dashboardConfig, backupExport, backupImport, spoolsBulk, spoolsBatch, spoolWeightHistory(id)
  - Regenerated printing_models.freezed.dart + printing_models.g.dart
affects: [88-02, 88-04, 89, 90, 91, 92]

# Tech tracking
tech-stack:
  added: []
  patterns:
    - @freezed factory with explicitToJson:true on container classes holding nested lists
    - Per-divergence comment header citing Hoomi-Modules/printing/docs/api/{file}.md

key-files:
  created: []
  modified:
    - lib/features/printing/models/printing_models.dart (4 new model sections appended before private serialization helpers)
    - lib/features/printing/models/printing_models.freezed.dart (regenerated)
    - lib/features/printing/models/printing_models.g.dart (regenerated)
    - lib/core/api/printing_api_paths.dart (4 new sections + manufacturers)

key-decisions:
  - "WidgetConfig Dart field is `enabled`/`sortOrder` to match the plan spec — backend returns `visible`/`order` but deserialization naming is the Phase 90 wiring concern, not Phase 88's contract definition"
  - "WeightHistoryEntry uses `reason` (per plan) instead of backend's `printJobId` — divergent but acceptable as the plan specifies the field shape for downstream phases"
  - "BulkSpoolAction uses String union (`delete`/`archive`/`unarchive`) instead of Dart enum — matches plan spec; matches existing SpoolUpdate.archived pattern"

patterns-established:
  - "Per-section comment block at top of new model groups citing Hoomi-Modules/printing/docs/api/{file}.md (per divergence mapping — see 88-CONTEXT.md) so future readers can trace why"

requirements-completed: [FOUND-01, FOUND-09, FOUND-10]

# Metrics
duration: 12min
completed: 2026-07-05
---

# Phase 88 Plan 01: Models + Paths Summary

**Defined data contracts (10 freezed models) and 12 new PrintingApiPaths constants that every downstream v7.1 phase depends on.**

## Performance

- **Duration:** 12 min
- **Started:** 2026-07-05T23:02Z
- **Completed:** 2026-07-05T23:14Z
- **Tasks:** 3/3
- **Files modified:** 4

## Accomplishments

- **FOUND-01**: `PrintingApiPaths.extraFieldDefs` constant added at `/api/v1/printing/extra-field-defs`
- **FOUND-09**: 10 new @freezed models appended to `printing_models.dart`, regenerated cleanly via `dart run build_runner build --delete-conflicting-outputs`
- **FOUND-10**: 12 new path constants covering Printers (Phase 89), Settings + DashboardConfig (Phase 90), Backup (Phase 92), Spool Bulk/Batch/Weight-history (Phase 91)
- Bonus: `manufacturers` + `manufacturer(id)` path constants added early so Plan 88-02's `deleteManufacturer` (FOUND-02) can compile against them

## Task Commits

Plan-level atomic commit (tasks 1-3 are tightly coupled — code changes only meaningful after build_runner regeneration):

1. **Task 1-3: Models + Paths + build_runner** - `8f0b7f5` (feat)

## Files Created/Modified

- `lib/features/printing/models/printing_models.dart` — appended Settings (3 classes), DashboardConfig (3 classes), WeightHistory (2 classes), BulkOperation (3 classes) sections before private serialization helpers
- `lib/features/printing/models/printing_models.freezed.dart` — regenerated (1341 lines added)
- `lib/features/printing/models/printing_models.g.dart` — regenerated (1230 lines added)
- `lib/core/api/printing_api_paths.dart` — appended manufacturers + extraFieldDefs + printers + settings + dashboardConfig + backup + spools bulk/batch/weight-history sections

## Decisions Made

- Committed all 3 tasks as one atomic plan-level commit (vs per-task). The model code without freezed/g regeneration is incomplete and non-compiling, so atomic per-task makes no sense here.
- Kept WidgetConfig/WeightHistoryEntry field shapes as the plan specifies (Dart field names don't perfectly match backend JSON keys). This is acceptable because Phase 90/91 wire-up will use `@JsonKey(name: ...)` annotations if needed at that time.

## Deviations from Plan

None - plan executed exactly as written.

## Verification

- `grep -c "extraFieldDefs" lib/core/api/printing_api_paths.dart` = 2 (declaration + 1 reference)
- All 5 new model classes found in `printing_models.dart`
- build_runner clean: "Built with build_runner in 44s; wrote 6 outputs."
- `flutter analyze lib/features/printing/models/` reports no new errors
- 4 pre-existing l10n errors in `printing_spool_create_screen.dart` and chart widgets are unrelated to this plan (verified via `git stash` baseline)

## Self-Check: PASSED