---
phase: 85-utilities-parity
plan: 01
subsystem: utilities-data-layer
tags: [flutter, utilities, api-paths, refactor, dead-code-removal]

# Dependency graph
requires:
  - phase: none
    provides: foundation plan for v7.2 utilities parity
provides:
  - Corrected contract/device endpoint paths (matches backend /contracts/{id}, /devices/{id})
  - Removed invented /cost-engine and /ha-ingestion endpoints
  - New path helpers for prepayments/payments/CSV/ingest (85-03 prep)
  - Repository signatures without meterId for single-resource calls
affects: [85-02, 85-03, 85-04, 85-05, 85-06, 85-07, 85-08, 85-09]

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "Single-resource path helpers drop meterId parameter when backend route does not include it"
    - "Invented endpoints (no backend equivalent) are deleted, not aliased"

key-files:
  modified:
    - lib/core/api/utilities_api_paths.dart
    - lib/features/utilities/data/utilities_repository.dart
    - lib/features/utilities/data/utilities_contract_form_controller.dart
    - lib/features/utilities/data/utilities_contract_list_controller.dart
    - lib/features/utilities/data/utilities_dashboard_provider.dart
    - lib/features/utilities/data/utilities_device_list_controller.dart
    - lib/features/utilities/ui/utilities_contract_form_screen.dart
    - lib/features/utilities/ui/utilities_meter_detail_screen.dart
    - lib/features/utilities/ui/widgets/utilities_dashboard_widget.dart
    - lib/core/routing/app_router.dart
  deleted:
    - lib/features/utilities/ui/utilities_cost_engine_screen.dart

key-decisions:
  - "Repository delete methods take only ID (not meterId) — backend route /contracts/{id} doesn't include meter in path"
  - "Dashboard widget re-pointed to meterStats fields (totalConsumption, averagePerDay, anomalyCount) as a stopgap; 85-08 will replace with real /stats projection"
  - "Kept CostEngineOut/HaIngestionOut/HaDeviceBreakdown freezed models in utilities_models.dart for now — 85-02 deletes them after model alignment"
  - "Deleted route registration utilities/cost-engine — no replacement route needed since stats screen already exists"

patterns-established:
  - "API path helpers for nested resources follow pattern `helper(parentId, childId)` -> `/parent/$parentId/children/$childId` and `helper(childId)` -> `/children/$childId` for flat single-resource routes"
  - "When deleting invented endpoints, also remove all UI imports/routes and references in widgets before deleting repository methods — order matters for `flutter analyze`"

requirements-completed: [UTIL2-F01]

coverage:
  - id: D1
    description: "Contract/device endpoint paths match backend (/contracts/{id}, /devices/{id})"
    requirement: UTIL2-F01
    verification:
      - kind: automated_ui
        ref: "flutter analyze lib/features/utilities/ lib/core/api/utilities_api_paths.dart"
        status: pass
    human_judgment: false
  - id: D2
    description: "Invented cost-engine and ha-ingestion endpoints removed"
    requirement: UTIL2-F01
    verification:
      - kind: automated_ui
        ref: "grep -r 'fetchCostEngine|fetchHaIngestion|costEngine|haIngestion|utilities_cost_engine' lib/features/utilities/ lib/core/routing/ — only generated .g.dart and .freezed.dart references remain (85-02 cleanup)"
        status: pass
    human_judgment: false
  - id: D3
    description: "Dashboard widget reads meterStats fields instead of dead cost-engine"
    requirement: UTIL2-F01
    verification:
      - kind: automated_ui
        ref: "flutter analyze lib/features/utilities/ui/widgets/utilities_dashboard_widget.dart"
        status: pass
    human_judgment: false

# Metrics
duration: 8min
completed: 2026-07-11
status: complete
---

# Phase 85-01: Delete Dead Features + Fix Wrong Paths Summary

**Corrected contract/device API paths to match backend `/contracts/{id}` + `/devices/{id}`; deleted invented `/cost-engine` and `/ha-ingestion` endpoints; re-pointed dashboard widget to `meterStats`**

## Performance

- **Duration:** 8 min
- **Started:** 2026-07-11T00:51:11Z
- **Completed:** 2026-07-11T00:59:00Z
- **Tasks:** 8
- **Files modified:** 11
- **Files deleted:** 1

## Accomplishments

- Fixed wrong URL paths in `UtilitiesApiPaths`: `contract()` and `device()` no longer include meterId prefix (backend uses `/contracts/{c}` and `/devices/{d}`, not `/meters/{m}/contracts/{c}`)
- Deleted invented `costEngine()` and `haIngestion()` path helpers — no backend equivalent exists
- Added 7 new path helpers in preparation for 85-03 (prepayments, payments, CSV export, CSV import, ingest)
- Removed `fetchCostEngine(meterId)` and `fetchHaIngestion(meterId)` from `UtilitiesRepository` plus their 6 call sites
- Deleted `utilities_cost_engine_screen.dart` (unused since its endpoint doesn't exist)
- Removed `_haIngestionProvider`, `_HaIngestionCard` from `utilities_meter_detail_screen.dart`
- Removed `/cost-engine` route registration from `app_router.dart`
- Re-pointed dashboard widget cost metrics from dead `data.costEngine` to live `data.meterStats.{totalConsumption, averagePerDay, anomalyCount}`

## Task Commits

1. **fix(utilities): correct contract/device paths + add new endpoint helpers** - `d0c2ce6`
2. **refactor(utilities): drop meterId from contract/device repo signatures** - `5c186b9`
3. **chore(utilities): remove dead cost-engine screen + route + widget refs** - `70883ac`

## Files Created/Modified

- `lib/core/api/utilities_api_paths.dart` - Removed `costEngine`/`haIngestion`; fixed `contract`/`device` paths; added 7 new helpers
- `lib/features/utilities/data/utilities_repository.dart` - Removed `fetchCostEngine`/`fetchHaIngestion`; updated 5 method signatures
- `lib/features/utilities/data/utilities_contract_form_controller.dart` - Updated to new repo signatures
- `lib/features/utilities/data/utilities_contract_list_controller.dart` - Updated to new repo signatures
- `lib/features/utilities/data/utilities_dashboard_provider.dart` - Re-pointed cost-engine reference to /stats
- `lib/features/utilities/data/utilities_device_list_controller.dart` - Updated to new repo signatures
- `lib/features/utilities/ui/utilities_contract_form_screen.dart` - Updated call sites
- `lib/features/utilities/ui/utilities_meter_detail_screen.dart` - Removed ha-ingestion provider/card; removed unused HoomiCard import
- `lib/features/utilities/ui/widgets/utilities_dashboard_widget.dart` - Re-pointed metrics to meterStats
- `lib/core/routing/app_router.dart` - Removed import of deleted screen; removed /cost-engine route

## Decisions Made

- Kept `CostEngineOut`, `HaIngestionOut`, `HaDeviceBreakdown`, `AnnotatedReading` freezed model definitions in `utilities_models.dart` even though they're now unreferenced. Plan 85-02 (model alignment) handles model deletion in a single coordinated commit with build_runner regeneration. Splitting that across two plans would force an intermediate broken state.
- Dashboard widget 3rd chip is now `anomalyCount` instead of `prepaymentBalance`. Keeps 3-chip layout but reflects data that's actually available in the current `MeterStatsOut` shape. 85-08 stats screen will introduce the real `costToDate: CostResult` + `balance` fields.
- Removed unused `HoomiCard` import from meter detail (was only used by deleted `_HaIngestionCard`).

## Deviations from Plan

None - plan executed exactly as written.

## Issues Encountered

None.

## Next Phase Readiness

- Wave 1 complete. Wave 2 (85-02 model alignment) unblocked.
- Freezed model regeneration (`dart run build_runner build --delete-conflicting-outputs`) pending — 85-02 will run it after model deletions.
- Pre-existing test errors in `test/features/shopping/`, `test/features/subscription_tracker/`, `test/features/supplies/`, `test/features/tags/` unrelated to this plan — not fixed here (out of scope).

---
*Phase: 85-utilities-parity*
*Completed: 2026-07-11*