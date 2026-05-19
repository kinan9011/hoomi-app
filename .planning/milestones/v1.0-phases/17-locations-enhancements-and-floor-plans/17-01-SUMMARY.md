---
phase: 17-locations-enhancements-and-floor-plans
plan: "01"
subsystem: locations/models
tags: [freezed, models, codegen, floor-plan, location-tree]
dependency_graph:
  requires: []
  provides:
    - lib/features/locations/models/location_models.dart (FloorPlan, FloorPlanMarker, ItemTreeNode, description, items)
    - lib/core/env.dart (showItemsKey)
  affects:
    - lib/features/locations/models/location_models.freezed.dart
    - lib/features/locations/models/location_models.g.dart
tech_stack:
  added: []
  patterns:
    - Freezed immutable models with fromJson factory
    - build_runner codegen pipeline
key_files:
  created: []
  modified:
    - lib/features/locations/models/location_models.dart
    - lib/features/locations/models/location_models.freezed.dart
    - lib/features/locations/models/location_models.g.dart
    - lib/core/env.dart
    - test/features/locations/location_models_test.dart
decisions:
  - Separate ItemTreeNode list (items field) on LocationTreeNode rather than union child type — clean separation avoids discriminated union complexity
  - description field added before type in LocationTreeApiNode to follow required/optional parameter ordering convention
metrics:
  duration: ~7 minutes
  completed_date: "2026-05-15T20:05:07Z"
  tasks_completed: 2
  tasks_total: 2
  files_modified: 5
requirements_satisfied:
  - LOC-17-TREE
  - LOC-17-DESC
  - LOC-17-FP-MODELS
---

# Phase 17 Plan 01: Location Model Extensions Summary

**One-liner:** Freezed models extended with description propagation, ItemTreeNode, FloorPlan, FloorPlanMarker, and showItemsKey — build_runner clean, DESC-01 test passing.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Extend location_models.dart — description, ItemTreeNode, FloorPlan, FloorPlanMarker | fb8d918 | location_models.dart, location_models.freezed.dart, location_models.g.dart, location_models_test.dart |
| 2 | Add showItemsKey to Env + run build_runner | ddfa28b | lib/core/env.dart |

## Changes Made

### location_models.dart

**LocationTreeApiNode:** Added `String? description` field after `name`, before `type`.

**LocationTreeNode:** Added `String? description` field after `name`; added `@Default(<ItemTreeNode>[]) List<ItemTreeNode> items` field after `children`.

**_normalizeLocationNode:** Propagates `description: node.description` and extracts item children into `ItemTreeNode` list passed as `items:` parameter.

**New models added (in order):**
- `ItemTreeNode` — `{required String id, required String name}` with fromJson
- `FloorPlanMarker` — `{required String id, required double x, required double y, required String itemId, String? itemName}` with fromJson
- `FloorPlan` — `{required String id, required String imageUrl, @Default(<FloorPlanMarker>[]) List<FloorPlanMarker> markers}` with fromJson

### env.dart

Added `static const String showItemsKey = 'locations_show_items'` after `itemsViewModeKey`.

### location_models_test.dart

Unskipped DESC-01 test and implemented: creates two `LocationTreeApiNode` instances (one with description, one without), normalizes via `normalizeLocationTree`, asserts description propagation and null handling.

## Verification Results

- `flutter pub run build_runner build --delete-conflicting-outputs` — exit 0 ("Built with build_runner in 4s; wrote 0 outputs" on second run)
- `flutter analyze lib/features/locations/models/ lib/core/env.dart` — "No issues found!"
- `grep -c "FloorPlan\|FloorPlanMarker\|ItemTreeNode" location_models.dart` — 18 matches (>= 3 required)
- `flutter test test/features/locations/location_models_test.dart` — 4/4 tests passed, DESC-01 no longer skipped

## Deviations from Plan

None — plan executed exactly as written.

## Threat Model Check

Threat T-17-01 (Tampering — FloorPlanMarker.x/y clamping) is assigned disposition `mitigate` in Wave 3 controller. This plan creates the model only — no input handling here. The mitigation is correctly deferred to Wave 3 as specified.

Threat T-17-02 (Information Disclosure — ItemTreeNode.name) disposition `accept` — no action required.

## Known Stubs

None — this plan only creates data models. No UI or API wiring.

## Threat Flags

None — no new network endpoints, auth paths, or file access patterns introduced. Pure model definitions.

## Self-Check: PASSED

- location_models.dart: FOUND
- env.dart: FOUND
- 17-01-SUMMARY.md: FOUND
- Commit fb8d918 (Task 1): FOUND
- Commit ddfa28b (Task 2): FOUND
