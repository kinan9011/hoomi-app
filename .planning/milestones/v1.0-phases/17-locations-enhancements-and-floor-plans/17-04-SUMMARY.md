---
phase: 17-locations-enhancements-and-floor-plans
plan: "04"
subsystem: locations/data+ui
tags: [flutter, riverpod, floor-plan, interactive-viewer, l10n, image-picker]
dependency_graph:
  requires:
    - "17-01 (FloorPlan, FloorPlanMarker, ItemTreeNode models)"
    - "17-02 (LocationsRepository floor plan CRUD methods)"
  provides:
    - lib/features/locations/data/floor_plan_controller.dart (FloorPlanController + FloorPlanState + floorPlanControllerProvider)
    - lib/features/locations/ui/floor_plan_screen.dart (FloorPlanScreen — full screen with AppBar, empty state, canvas)
    - lib/features/locations/ui/widgets/floor_plan_canvas.dart (FloorPlanCanvas with InteractiveViewer + tap normalization)
    - lib/features/locations/ui/widgets/item_search_sheet.dart (ItemSearchSheet bottom sheet item picker)
    - lib/l10n/app_en.arb + app_ar.arb (all floor plan ARB keys)
  affects:
    - "17-05 (FloorPlanScreen route registration in GoRouter)"
tech_stack:
  added: []
  patterns:
    - StateNotifier plain class (non-Freezed) with copyWith + named initial constructor
    - StateNotifierProvider.family.autoDispose keyed by locationId
    - InteractiveViewer + Matrix4.inverted + MatrixUtils.transformPoint for tap normalization
    - ConsumerStatefulWidget with TransformationController for canvas zoom/pan state
    - showModalBottomSheet with ConsumerStatefulWidget for item search
key_files:
  created:
    - lib/features/locations/data/floor_plan_controller.dart
    - lib/features/locations/ui/floor_plan_screen.dart
    - lib/features/locations/ui/widgets/floor_plan_canvas.dart
    - lib/features/locations/ui/widgets/item_search_sheet.dart
  modified:
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/l10n/app_localizations.dart (gen-l10n regenerated)
    - lib/l10n/app_localizations_en.dart (gen-l10n regenerated)
    - lib/l10n/app_localizations_ar.dart (gen-l10n regenerated)
    - test/features/locations/floor_plan_controller_test.dart
decisions:
  - "Used plain class (non-Freezed) StateNotifier pattern matching taxonomy_controller.dart — consistent with existing non-Freezed controller style in this feature"
  - "ARB keys added in Task 2 commit (not Task 3) to unblock widget analysis — rule 3 deviation, no scope impact"
  - "ItemSearchSheet uses itemsRepositoryProvider + ItemsQuery(search: query) — confirmed via items_repository.dart read_first"
  - "_FakeLocationsRepository in tests subclasses LocationsRepository directly (passing Dio() to super) to avoid complex injection infrastructure"
metrics:
  duration: ~20 minutes
  completed_date: "2026-05-15T20:32:46Z"
  tasks_completed: 3
  tasks_total: 3
  files_modified: 10
requirements_satisfied:
  - LOC-17-FP-SCREEN
  - LOC-17-FP-CANVAS
  - LOC-17-FP-MARKERS
---

# Phase 17 Plan 04: FloorPlan UI + Controller Summary

**One-liner:** FloorPlanController (7 methods, autoDispose family provider) + FloorPlanCanvas (InteractiveViewer tap normalization) + ItemSearchSheet (itemsRepositoryProvider) + FloorPlanScreen (full screen empty/loaded/delete flows) — all analyze clean, FP-01..FP-06 pass.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | FloorPlanController + FloorPlanState + FP-01..FP-06 tests | e0178be | floor_plan_controller.dart, floor_plan_controller_test.dart |
| 2 | FloorPlanCanvas + ItemSearchSheet + all floor plan ARB keys | 227dc23 | floor_plan_canvas.dart, item_search_sheet.dart, app_en.arb, app_ar.arb, generated l10n |
| 3 | FloorPlanScreen — empty/loaded/delete flows + FAB | fbf0faa | floor_plan_screen.dart |

## Changes Made

### floor_plan_controller.dart

- `FloorPlanState` plain class: `loadStatus`, `mutationStatus`, `floorPlan`, `placementMode`, `error`, `mutationError` + `copyWith` with nullable clear flags + `FloorPlanState.initial()` named constructor
- `FloorPlanController` with 7 methods: `load()`, `uploadFloorPlan()`, `addMarker()` (clamps x/y to [0,1] — T-17-08 mitigated), `deleteMarker()`, `deleteFloorPlan()`, `togglePlacementMode()`, `resetMutationStatus()`
- `floorPlanControllerProvider` — `StateNotifierProvider.family.autoDispose<FloorPlanController, FloorPlanState, String>` with `..load()` chained on construction

### floor_plan_canvas.dart

- `FloorPlanCanvas` StatelessWidget: `InteractiveViewer` (constrained: false, 0.5..4.0 scale) wrapping `GestureDetector` + `Stack`
- Tap normalization: `Matrix4.inverted(transformController.value)` → `MatrixUtils.transformPoint` → `.clamp(0,1)` per axis
- `WidgetsBinding.instance.addPostFrameCallback` + `NetworkImage(...).resolve` → `ImageStreamListener` calls `onImageSizeResolved`
- `_MarkerDot`: `Semantics` label, `GestureDetector` (onTap + onLongPress), label `Container` (`primaryContainer`, 4dp radius), 12dp circle `Container` (`primary`, white 1.5dp border)

### item_search_sheet.dart

- `showItemSearchSheet(context)` → `showModalBottomSheet<ItemTreeNode?>` with `isScrollControlled: true`, `radiusLg` top corners
- `_ItemSearchSheetContent` ConsumerStatefulWidget: `_query`, `_results`, `_loading` state; `initState` calls `_search('')`
- `_search(query)`: `ref.read(itemsRepositoryProvider).fetchItems(ItemsQuery(search: query, pageSize: 25))`
- `ListView.builder` of `ItemSummary` items; `Navigator.of(context).pop(ItemTreeNode(id, name))` on tap

### floor_plan_screen.dart

- `FloorPlanScreen` ConsumerStatefulWidget: `locationId` + optional `locationName`
- `TransformationController _transformController` + `Size? _imageSize` local state
- AppBar: parametrized title (`locationsFloorPlanTitle` / `locationsFloorPlanFallbackTitle`); delete `IconButton` shown only when `hasFloorPlan`
- Body switch on `FloorPlanLoadStatus`: loading → `CircularProgressIndicator`; failure → error text; empty → `_EmptyFloorPlanView`; loaded → `FloorPlanCanvas`
- `FloatingActionButton.extended`: toggles `placementMode` + shows placement hint `SnackBar` (4s)
- `_onCanvasTap`: exits placement mode → `showItemSearchSheet` → `controller.addMarker`
- `_onDeleteMarker` / `_onDeleteFloorPlan`: `AlertDialog` confirm flows with error-colored `FilledButton`
- `_EmptyFloorPlanView`: icon (64dp), title, body, `FilledButton.icon` upload CTA

### app_en.arb + app_ar.arb

Added 20 new keys (10 EN + 10 AR) including parametrized `locationsRemoveMarkerBody` (itemName placeholder).

## Verification Results

- `flutter analyze` (all 4 source files) — "No issues found!"
- `flutter gen-l10n` — exits 0
- `flutter test test/features/locations/floor_plan_controller_test.dart` — 6/6 FP tests pass (FP-01 through FP-06, not skipped)
- `grep -c "floorPlanControllerProvider" floor_plan_controller.dart` — 1
- `grep -c "uploadFloorPlan|deleteFloorPlan|addMarker|deleteMarker" floor_plan_controller.dart` — 6
- `grep -c "InteractiveViewer" floor_plan_canvas.dart` — 1
- `grep -c "showItemSearchSheet" item_search_sheet.dart` — 1
- `grep -c "MatrixUtils.transformPoint|Matrix4.inverted" floor_plan_canvas.dart` — 2
- `grep -c "locationsAddMarker|locationsUploadFloorPlan|locationsDeleteFloorPlan" app_en.arb` — 7

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] ARB keys added in Task 2 commit to unblock widget analysis**
- **Found during:** Task 2 (when analyzing floor_plan_canvas.dart and item_search_sheet.dart)
- **Issue:** `item_search_sheet.dart` references `l10n.locationsItemSearchTitle`, `l10n.locationsItemSearchHint`, `l10n.locationsItemSearchEmpty` — these are defined in Task 3's ARB list but required for Task 2 to analyze clean
- **Fix:** Added all 20 floor plan ARB keys (planned for Task 3) to both ARB files and ran `flutter gen-l10n` in Task 2 commit
- **Files modified:** app_en.arb, app_ar.arb (and gen-l10n generated files)
- **Commit:** 227dc23
- **Impact:** Task 3 ARB step was a no-op (keys already present) — no scope change

## Known Stubs

None — all methods are fully implemented. ItemSearchSheet wires live data via `itemsRepositoryProvider`. FloorPlanController methods all call through to `LocationsRepository` (no mocks in production code).

## Threat Flags

- **T-17-08 mitigated:** `FloorPlanController.addMarker()` clamps `normalizedPosition.dx` and `normalizedPosition.dy` to `[0.0, 1.0]` before building `FloorPlanMarker` and before calling `updateFloorPlanMarkers`.
- No new security-relevant surface beyond what the threat model covers.

## Self-Check: PASSED

- lib/features/locations/data/floor_plan_controller.dart: FOUND
- lib/features/locations/ui/floor_plan_screen.dart: FOUND
- lib/features/locations/ui/widgets/floor_plan_canvas.dart: FOUND
- lib/features/locations/ui/widgets/item_search_sheet.dart: FOUND
- lib/l10n/app_en.arb (floor plan keys): FOUND
- lib/l10n/app_ar.arb (floor plan keys): FOUND
- Commit e0178be (Task 1): FOUND
- Commit 227dc23 (Task 2): FOUND
- Commit fbf0faa (Task 3): FOUND
