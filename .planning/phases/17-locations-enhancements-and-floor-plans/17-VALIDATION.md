# Phase 17: Validation Architecture

**Phase:** 17-locations-enhancements-and-floor-plans
**Generated:** 2026-05-15
**Source:** 17-RESEARCH.md § Validation Architecture

---

## Test Framework

| Property | Value |
|----------|-------|
| Framework | Flutter test (built-in) |
| Quick run command | `flutter test` |
| Full suite command | `flutter test` |
| Phase test directory | `test/features/locations/` |

---

## Requirements → Test Map

| Req ID | Behavior | Test Type | Test File | Automated Command | Stub Created |
|--------|----------|-----------|-----------|-------------------|-------------|
| TREE-01 | expandAll sets all location IDs in expandedLocationIds | unit | taxonomy_controller_test.dart | `flutter test test/features/locations/taxonomy_controller_test.dart` | Wave 0 (17-00) |
| TREE-02 | collapseAll clears expandedLocationIds | unit | taxonomy_controller_test.dart | same | Wave 0 (17-00) |
| TREE-03 | showItems bool persisted to SharedPreferences on toggle | unit | taxonomy_controller_test.dart | same | Wave 0 (17-00) |
| TREE-04 | toggleShowItems triggers fetchLocationTree with withItems param | unit | taxonomy_controller_test.dart | same | Wave 0 (17-00) |
| DESC-01 | description propagated from LocationTreeApiNode to LocationTreeNode via _normalizeLocationNode | unit | location_models_test.dart | `flutter test test/features/locations/location_models_test.dart` | Wave 0 (17-00) |
| FP-01 | FloorPlanController.load() sets loadStatus.loaded when API returns a plan | unit | floor_plan_controller_test.dart | `flutter test test/features/locations/floor_plan_controller_test.dart` | Wave 0 (17-00) |
| FP-02 | FloorPlanController.load() sets loadStatus.empty when API returns 404 | unit | floor_plan_controller_test.dart | same | Wave 0 (17-00) |
| FP-03 | uploadFloorPlan sets mutationStatus.success on completion | unit | floor_plan_controller_test.dart | same | Wave 0 (17-00) |
| FP-04 | addMarker calls PUT markers endpoint and updates state | unit | floor_plan_controller_test.dart | same | Wave 0 (17-00) |
| FP-05 | deleteMarker removes marker from state | unit | floor_plan_controller_test.dart | same | Wave 0 (17-00) |
| FP-06 | deleteFloorPlan clears floorPlan from state | unit | floor_plan_controller_test.dart | same | Wave 0 (17-00) |

---

## Test File → Requirement Coverage

| Test File | Requirements Covered | Plan That Implements |
|-----------|---------------------|---------------------|
| test/features/locations/taxonomy_controller_test.dart | TREE-01, TREE-02, TREE-03, TREE-04 | 17-02 (controller methods) |
| test/features/locations/location_models_test.dart | DESC-01 | 17-01 (model field + normalization) |
| test/features/locations/floor_plan_controller_test.dart | FP-01, FP-02, FP-03, FP-04, FP-05, FP-06 | 17-04 (FloorPlanController) |

---

## Wave 0 Gaps

All three test files are created as stubs in **17-00-PLAN.md** (Wave 0):

- [x] `test/features/locations/taxonomy_controller_test.dart` — TREE-01 through TREE-04 (4 skip tests)
- [x] `test/features/locations/location_models_test.dart` — DESC-01 (1 skip test)
- [x] `test/features/locations/floor_plan_controller_test.dart` — FP-01 through FP-06 (6 skip tests)

---

## Sampling Rate

| Gate | Command | Must Pass |
|------|---------|-----------|
| Per task commit | `flutter test test/features/locations/` | All non-skip tests green |
| Per wave merge | `flutter test` | All non-skip tests green |
| Phase gate (before /gsd-verify-work) | `flutter test` | Full suite green, all 11 req tests unskipped |

---

## Implementation Schedule

Tests start as `skip` in Wave 0. Each implementation wave unskips and implements the relevant tests:

| Wave | Plans | Tests to Unskip |
|------|-------|-----------------|
| 0 | 17-00 | Create stubs (all skip) |
| 1 | 17-01, 17-02 | TREE-01, TREE-02, TREE-03, TREE-04, DESC-01 |
| 2 | 17-03, 17-04 | FP-01, FP-02, FP-03, FP-04, FP-05, FP-06 |
| 3 | 17-05 | Full suite confirm |

**Phase gate:** `flutter test test/features/locations/` must exit 0 with 0 skipped tests and 11 passing tests before `/gsd-verify-work` runs.
