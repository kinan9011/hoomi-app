---
phase: 17-locations-enhancements-and-floor-plans
plan: "00"
subsystem: locations/test-stubs
tags: [tdd, test-stubs, locations, floor-plans]
dependency_graph:
  requires: []
  provides:
    - test/features/locations/taxonomy_controller_test.dart (TREE-01 to TREE-04 stubs)
    - test/features/locations/location_models_test.dart (DESC-01 stub)
    - test/features/locations/floor_plan_controller_test.dart (FP-01 to FP-06 stubs)
  affects:
    - Wave 1 plans (17-01, 17-02) must make TREE-01 to TREE-04 and DESC-01 pass
    - Wave 2 plans (17-04) must make FP-01 to FP-06 pass
tech_stack:
  added: []
  patterns: [TDD RED phase — skip-marked placeholder tests]
key_files:
  created:
    - test/features/locations/floor_plan_controller_test.dart
  modified:
    - test/features/locations/taxonomy_controller_test.dart
    - test/features/locations/location_models_test.dart
decisions:
  - Appended TREE-01 to TREE-04 to existing taxonomy_controller_test.dart (file already existed with passing tests; placeholders inserted before last two test cases)
  - Appended DESC-01 to existing location_models_test.dart within the existing group
  - Created floor_plan_controller_test.dart with commented-out import (floor_plan_controller.dart does not exist until plan 17-04)
metrics:
  duration: "~5 minutes"
  completed: "2026-05-15"
  tasks_completed: 2
  files_changed: 3
---

# Phase 17 Plan 00: Test Stubs for Locations Enhancements and Floor Plans

One-liner: Skip-marked placeholder tests establishing behavioral contracts for all 11 Phase 17 requirements (TREE-01 to FP-06) before Wave 1 and Wave 2 implementation begins.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Create taxonomy_controller_test.dart and location_models_test.dart stubs | 8bff3ce | test/features/locations/taxonomy_controller_test.dart, test/features/locations/location_models_test.dart |
| 2 | Create floor_plan_controller_test.dart stub | e315bd7 | test/features/locations/floor_plan_controller_test.dart |

## Verification

- `flutter test test/features/locations/` — 24 passing, 11 skipped, 0 failures
- All 3 target files exist
- taxonomy_controller_test.dart contains TREE-01, TREE-02, TREE-03, TREE-04
- location_models_test.dart contains DESC-01
- floor_plan_controller_test.dart contains FP-01, FP-02, FP-03, FP-04, FP-05, FP-06

## Deviations from Plan

None — plan executed exactly as written.

The two existing test files (taxonomy_controller_test.dart, location_models_test.dart) already had content from earlier phases. The Phase 17 placeholder tests were appended inside existing groups/main without disrupting pre-existing tests.

## Known Stubs

All 11 tests in this plan are intentional stubs (skip-marked placeholders). They are not production stubs — they are TDD RED phase anchors. Each will be wired and unskipped in subsequent Wave 1/Wave 2 plans:

| Stub | File | Resolved in |
|------|------|-------------|
| TREE-01: expandAll | taxonomy_controller_test.dart | 17-02 |
| TREE-02: collapseAll | taxonomy_controller_test.dart | 17-02 |
| TREE-03: showItems SharedPreferences | taxonomy_controller_test.dart | 17-02 |
| TREE-04: toggleShowItems fetchLocationTree | taxonomy_controller_test.dart | 17-02 |
| DESC-01: description propagation | location_models_test.dart | 17-01 |
| FP-01 through FP-06 | floor_plan_controller_test.dart | 17-04 |

## Self-Check: PASSED

- test/features/locations/taxonomy_controller_test.dart: FOUND
- test/features/locations/location_models_test.dart: FOUND
- test/features/locations/floor_plan_controller_test.dart: FOUND
- Commit 8bff3ce: FOUND
- Commit e315bd7: FOUND
