---
phase: 50-food-models
plan: "01"
subsystem: api
tags: [freezed, json_serializable, food, models, pantry_unit, dart]

# Dependency graph
requires:
  - phase: 49-pantry-infrastructure
    provides: PantryUnit enum in lib/core/pantry/pantry_enums.dart
provides:
  - 20 Freezed model classes for Food domain in lib/features/food/models/food_models.dart
  - PantryUnit bridge via _pantryUnitToJson helper on all unit fields
  - toQueryParameters() on FoodItemQuery and FoodAuditLogQuery
  - All 6 serialization helpers (nullable DateTime, nullable num, num, _pantryUnitToJson)
affects: [51-food-repository, 52-food-ui]

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "Single-file Freezed model with all domain classes"
    - "@JsonSerializable(explicitToJson: true) on nested request bodies"
    - "Private const ctor + toQueryParameters() on query models"
    - "PantryUnit bridged via @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)"
    - "Go zero-time sentinel handling in _nullableDateTimeFromJson"

key-files:
  created:
    - lib/features/food/models/food_models.dart
  modified: []

key-decisions:
  - "20 model classes (not 21): plan contained a count discrepancy; TypeScript source has exactly 20 distinct interfaces"
  - "FoodLocationSummary mirrors TS LocationSummary with createdAt/updatedAt (plan decision D-02)"
  - "FoodItemBatchOut uses DateTime? (nullable) for all date fields since they come from API responses"
  - "explicitToJson: true applied to FoodItemBatchCreate, FoodItemBatchUpdate, FoodItemCreate, FoodItemUpdate (4 classes)"

patterns-established:
  - "Freezed food models follow exact same conventions as item_models.dart"
  - "All nullable num? fields use _nullableNumFromJson/_nullableNumToJson"
  - "All required num fields use _numFromJson/_numToJson with @Default(0) where appropriate"

requirements-completed: [FOOD-01, FOOD-02, FOOD-03, FOOD-04, FOOD-05, FOOD-06, FOOD-07, FOOD-08, FOOD-09, FOOD-10]

# Metrics
duration: 10min
completed: 2026-05-21
---

# Phase 50 Plan 01: Food Models Summary

**20 Freezed model classes for the Food domain defined in food_models.dart, matching all TypeScript DTOs with PantryUnit bridging, explicitToJson on nested request bodies, and toQueryParameters on query models**

## Performance

- **Duration:** ~10 min
- **Started:** 2026-05-21T06:45:00Z
- **Completed:** 2026-05-21T06:55:00Z
- **Tasks:** 1
- **Files modified:** 1

## Accomplishments
- Created `lib/features/food/models/food_models.dart` with all 20 Food domain Freezed models
- Wired PantryUnit enum to all `unit` fields via `@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)`
- Implemented `toQueryParameters()` on FoodItemQuery and FoodAuditLogQuery with private const constructors
- Copied all 6 serialization helpers verbatim from `item_models.dart` plus `_pantryUnitToJson`
- Applied `@JsonSerializable(explicitToJson: true)` to 4 request body classes with nested objects

## Task Commits

1. **Task 1: Create food feature directory and write food_models.dart** - `48a07a4` (feat)

**Plan metadata:** (docs commit — see final_commit below)

## Files Created/Modified
- `lib/features/food/models/food_models.dart` — 20 Freezed model classes for Food domain (497 lines)

## Decisions Made
- Plan stated 21 model classes in multiple places but the TypeScript source `food.ts` defines exactly 20 distinct interfaces. Implemented all 20 — no missing class.
- `FoodItemBatchOut` date fields are nullable (`DateTime?`) since response JSON may omit them; matches plan spec.
- `@Default(<FoodWarningOut>[])` and `@Default(<FoodItemBatchOut>[])` use typed empty lists to avoid Dart generic type inference issues.
- `FoodLocationSummary` uses `description`, `createdAt`, `updatedAt` per the TS `LocationSummary` interface and plan decision D-02.

## Deviations from Plan

None — plan executed exactly as written. The 20 vs 21 class count discrepancy is a plan documentation error (TypeScript source is the source of truth per plan); all TypeScript interfaces are implemented.

## Issues Encountered
None.

## Known Stubs
None — this is a data model file with no UI rendering or data source wiring. `build_runner` generation of `.freezed.dart` and `.g.dart` is deferred to Plan 02.

## Threat Surface Scan
No new network endpoints, auth paths, file access patterns, or schema changes at trust boundaries. Models are pure data transfer objects. T-50-01 (null-safe `_nullableDateTimeFromJson` with Go zero-time sentinel handling) implemented verbatim.

## Next Phase Readiness
- `lib/features/food/models/food_models.dart` is ready for `build_runner` (Plan 02)
- Phase 51 (Food Repository) can import and use all 20 model types after Plan 02 generates the `.freezed.dart` / `.g.dart` files
- No blockers

---
*Phase: 50-food-models*
*Completed: 2026-05-21*
