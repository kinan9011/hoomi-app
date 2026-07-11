# Phase 37 Plan 04: ItemActivityScreen + ItemLendingScreen — SUMMARY

## Tasks Completed

- [x] Task 1: Created `lib/features/items/ui/item_activity_screen.dart`
  - ConsumerStatefulWidget with CustomScrollView + pinned SliverAppBar (28/w800 "Activity")
  - Loads via `activityTabControllerProvider` in initState (addPostFrameCallback pattern)
  - Renders ActivityFilterChipRow + chronological list with Dividers + load-more footer
  - Full loading / error / empty states
- [x] Task 2: Created `lib/features/items/ui/item_lending_screen.dart`
  - ConsumerStatefulWidget with CustomScrollView + pinned SliverAppBar (28/w800 "Lending")
  - Loads via `lendingTabControllerProvider` in initState
  - SectionHeader("Active") + active records, SectionHeader("History") + returned records
  - Swipe-to-return (startToEnd) and swipe-to-delete (endToStart) Dismissibles with confirm dialogs
  - Empty state for zero-records case; FAB for Lend action
- [x] Task 3: Updated `lib/core/routing/app_router.dart`
  - Added imports for both new screens
  - Added `AppRoutes.itemActivity(id)` and `AppRoutes.itemLending(id)` static methods
  - Registered `GoRoute(path: 'activity', ...)` and `GoRoute(path: 'lending', ...)` as child routes under `/items/:id`
- [x] Task 4: Updated `lib/features/items/ui/item_detail_screen.dart`
  - Replaced hardcoded `/items/$itemId/activity` → `AppRoutes.itemActivity(itemId)`
  - Replaced hardcoded `/items/$itemId/lending` → `AppRoutes.itemLending(itemId)`

## Self-Check: PASSED

- lib/features/items/ui/item_activity_screen.dart: CREATED ✓
- lib/features/items/ui/item_lending_screen.dart: CREATED ✓
- lib/core/routing/app_router.dart: itemActivity + itemLending routes + AppRoutes methods ✓
- lib/features/items/ui/item_detail_screen.dart: AppRoutes helpers used ✓
- flutter analyze: No issues found ✓
- commit 647dc25: CREATED ✓

## Deviations from Plan

None.

## Known Stubs

None — all requirement links are fully implemented.

## Threat Flags

T-37-04-01 (itemId tampering): ACCEPTED — server validates ownership via auth'd backend calls.
T-37-04-02 (data exposure): ACCEPTED — same providers as existing tabs, no new surface.

## Requirements Satisfied

- INV-05: ItemActivityScreen standalone screen ✓
- INV-06: ItemLendingScreen standalone screen ✓
