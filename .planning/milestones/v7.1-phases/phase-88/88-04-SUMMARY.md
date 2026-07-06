---
phase: 88-foundations-divergence-hardening
plan: 04
subsystem: printing
tags: [analytics, freezed, repository, divergence-24]

# Dependency graph
requires:
  - phase: 88-01
    provides: freezed model patterns + build_runner baseline
provides:
  - TimeBreakdownResponse / CostBreakdownResponse freezed models (FOUND-07)
  - TimeBreakdownItem / PrinterTimeBreakdownItem / CostBreakdownItem freezed models
  - fetchTimeBreakdown (hits /analytics/time) and fetchCostBreakdown (hits /analytics/costs) repository methods
  - analyticsTime + analyticsCosts PrintingApiPaths constants
  - TimeBreakdownResponse.hasPrinters as divergence #24 truth signal
affects: [90]

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "Container response classes use @JsonSerializable(explicitToJson:true) so nested list items serialize correctly"
    - "Always-present array (divergence #24) modelled as `@Default(<EmptyList>[]) List<X>` rather than nullable — `hasPrinters` boolean is the truth signal"

key-files:
  created: []
  modified:
    - lib/features/printing/models/printing_models.dart (5 new analytics models before Settings section)
    - lib/features/printing/models/printing_models.freezed.dart (regenerated)
    - lib/features/printing/models/printing_models.g.dart (regenerated)
    - lib/core/api/printing_api_paths.dart (2 new path constants after analyticsBreakdown)
    - lib/features/printing/data/printing_repository.dart (2 new repository methods after fetchBreakdown)

key-decisions:
  - "Used `@Default(<PrinterTimeBreakdownItem>[])` for `byPrinter` (always present per divergence #24) rather than `List<...>?` nullable — this matches the backend contract that always returns the field"
  - "Phase 90 owns dashboard controller wiring — this plan exposes the data layer only"

patterns-established: []

requirements-completed: [FOUND-07]

# Metrics
duration: 6min
completed: 2026-07-05
---

# Phase 88 Plan 04: Analytics Endpoints Summary

**Added the two missing analytics endpoints (`/analytics/costs` and `/analytics/time`, FOUND-07) to the printing repository with minimal freezed models — `TimeBreakdownResponse.hasPrinters` is the divergence #24 truth signal.**

## Performance

- **Duration:** 6 min
- **Started:** 2026-07-05T23:34Z
- **Completed:** 2026-07-05T23:40Z
- **Tasks:** 2/2
- **Files modified:** 5

## Accomplishments

- **FOUND-07**: 5 new freezed models appended to `printing_models.dart` (Analytics Time + Costs Models section):
  - `TimeBreakdownItem` — material, totalJobs, totalDurationMins, avgDurationMins
  - `PrinterTimeBreakdownItem` — printerId, printerName, totalJobs, totalDurationMins, avgDurationMins
  - `TimeBreakdownResponse` — byMaterial (default []), byPrinter (default [], always-present per divergence #24), hasPrinters (default false)
  - `CostBreakdownItem` — material, spoolCount, totalSpend, avgCostPerGram
  - `CostBreakdownResponse` — byMaterial (default [])
- 2 new repository methods: `fetchTimeBreakdown()` hits `PrintingApiPaths.analyticsTime`, `fetchCostBreakdown()` hits `PrintingApiPaths.analyticsCosts`
- 2 new path constants: `analyticsTime`, `analyticsCosts`
- build_runner regenerated cleanly: "Built with build_runner in 44s; wrote 3 outputs."

## Task Commits

Plan-level atomic commit (tasks 1-2 are tightly coupled — analyticsTime/analyticsCosts path constants need to exist before the repository methods can compile against them, and the new models need freezed/g regeneration to be usable):

1. **Tasks 1-2: 5 new models + 2 path constants + 2 repository methods** - `24621b3` (feat)

## Files Created/Modified

- `lib/features/printing/models/printing_models.dart` — appended Analytics Time + Costs Models section between `BreakdownResponse` and the Settings section
- `lib/features/printing/models/printing_models.freezed.dart` — regenerated
- `lib/features/printing/models/printing_models.g.dart` — regenerated
- `lib/core/api/printing_api_paths.dart` — appended `analyticsTime` + `analyticsCosts` after `analyticsBreakdown`
- `lib/features/printing/data/printing_repository.dart` — appended `fetchTimeBreakdown` and `fetchCostBreakdown` after `fetchBreakdown` in the Stats & Analytics section

## Decisions Made

- Per the plan and CONTEXT.md: `byPrinter` is `@Default(<PrinterTimeBreakdownItem>[])` (non-nullable, always-present) rather than nullable. `hasPrinters` (default false) is the divergence #24 truth signal that distinguishes "no printers registered" from "printers exist but no completed jobs yet".
- Dashboard controller wiring is deferred to Phase 90 — this plan exposes the data layer only per the plan's `<objective>`.

## Deviations from Plan

None - plan executed exactly as written.

## Verification

- All 5 new model classes found in `printing_models.dart` via grep
- `_$TimeBreakdownResponse` and `_$CostBreakdownResponse` generated companions found in `printing_models.freezed.dart`
- `fetchTimeBreakdown` and `fetchCostBreakdown` found in `printing_repository.dart`
- `analyticsTime` and `analyticsCosts` found in `printing_api_paths.dart`
- `flutter analyze lib/features/printing/` reports only 4 pre-existing l10n errors unrelated to this plan

## Self-Check: PASSED