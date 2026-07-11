---
phase: 52-food-ui-screens
plan: "06"
subsystem: routing
tags: [flutter, go_router, food, pantry, routing]

requires:
  - phase: 52-food-ui-screens
    plan: "04"
    provides: FoodDashboardScreen, FoodItemsListScreen, FoodBarcodeScanScreen
  - phase: 52-food-ui-screens
    plan: "05"
    provides: FoodItemCreateScreen, FoodItemDetailScreen, FoodCategoriesScreen

provides:
  - All 6 food routes wired in app_router.dart
  - AppRoutes.foodBarcodeScan constant

affects:
  - lib/core/routing/app_router.dart (food route block, AppRoutes class)
  - lib/features/food/ui/widgets/food_barcode_field.dart (uses constant now)

tech-stack:
  added: []
  patterns:
    - "Static segment 'barcode-scan' before dynamic ':id' — GoRouter matches static first (PITFALL-01 / T-52-06-B)"

key-files:
  modified:
    - lib/core/routing/app_router.dart
    - lib/features/food/ui/widgets/food_barcode_field.dart

key-decisions:
  - "barcode-scan route placed before :id sibling — prevents 'barcode-scan' being parsed as item ID"
  - "batches sub-route kept as placeholder — out of scope for Phase 52"
  - "supplies routes untouched — separate feature"

requirements-completed: [FOOD-01, FOOD-02, FOOD-03, FOOD-04, FOOD-05, FOOD-06, FOOD-07, FOOD-08, FOOD-09]

duration: 3min
completed: 2026-05-21
---

# Phase 52 Plan 06: Router Wiring Summary

**All 6 food routes wired to real screens in app_router.dart — FoodDashboardScreen replaces /pantry placeholder, barcode-scan static route placed before dynamic :id segment**

## Performance

- **Duration:** ~3 min
- **Completed:** 2026-05-21
- **Tasks:** 1 (+ auto-approved checkpoint)
- **Files modified:** 2

## Accomplishments

- Added 6 food screen imports to app_router.dart
- Replaced 4 food `_buildPlaceholderScreen` calls with real constructors
- Added `FoodBarcodeScanScreen` route at `barcode-scan` (static, before `:id`)
- Added `AppRoutes.foodBarcodeScan` constant to AppRoutes class
- Updated `FoodBarcodeField` to use `AppRoutes.foodBarcodeScan` instead of string literal

## Task Commits

1. **Task 1: Wire food routes** - `33a53c0` (feat)

## Files Created/Modified

- `lib/core/routing/app_router.dart` — 6 food routes wired, AppRoutes.foodBarcodeScan added
- `lib/features/food/ui/widgets/food_barcode_field.dart` — uses AppRoutes.foodBarcodeScan constant

## Verification

- `dart analyze` on both files: clean (2 pre-existing `info` warnings, not introduced here)
- `grep` count: 6 food screen class references in app_router.dart
- Zero food-related `_buildPlaceholderScreen` calls (only `batches` placeholder remains — acceptable per plan)

## Deviations from Plan

None — plan executed exactly as written.

## Threat Surface Scan

No new network endpoints, auth paths, or trust boundary changes introduced. Route wiring only.

## Self-Check: PASSED

- FOUND: lib/core/routing/app_router.dart (modified)
- FOUND: lib/features/food/ui/widgets/food_barcode_field.dart (modified)
- FOUND: commit 33a53c0

---
*Phase: 52-food-ui-screens*
*Completed: 2026-05-21*
