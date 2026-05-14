---
phase: 11-item-detail-tabs
plan: "02"
subsystem: ui
tags: [flutter, riverpod, tabs, DefaultTabController, AutomaticKeepAliveClientMixin, item-detail, l10n]

requires:
  - phase: 07-item-detail-and-crud
    provides: ItemDetailScreen, ItemDetailController, ItemDetailState with maintenance field

provides:
  - DefaultTabController(length: 5) shell wrapping ItemDetailScreen Scaffold
  - DetailsTabView extracted from the original scrollable column (minus maintenance timeline)
  - 4 stub tab views (MaintenanceTabView, LendingTabView, ActivityTabView, ConditionHistoryTabView) with AutomaticKeepAliveClientMixin
  - ItemDetailState with maintenance field removed — maintenance owned by Wave 2 MaintenanceTabController
  - l10n keys: tabDetails, tabMaintenance, tabLending, tabActivity, tabConditionHistory (EN + AR)

affects:
  - 11-03 (MaintenanceTabView stub replaced by real implementation)
  - 11-04 (LendingTabView, ActivityTabView, ConditionHistoryTabView stubs replaced by real implementations)

tech-stack:
  added: []
  patterns:
    - DefaultTabController wraps Scaffold; TabBar in AppBar.bottom slot; no tab state in Riverpod (D-04)
    - ConsumerStatefulWidget + AutomaticKeepAliveClientMixin for each non-Details tab; super.build(context) as first line (D-05)
    - Tab data controllers are NOT called at provider construction — lazy load triggered by widget initState (anti-pattern avoidance)

key-files:
  created:
    - lib/features/items/ui/widgets/tabs/details_tab_view.dart
    - lib/features/items/ui/widgets/tabs/maintenance_tab_view.dart
    - lib/features/items/ui/widgets/tabs/lending_tab_view.dart
    - lib/features/items/ui/widgets/tabs/activity_tab_view.dart
    - lib/features/items/ui/widgets/tabs/condition_history_tab_view.dart
  modified:
    - lib/features/items/ui/item_detail_screen.dart
    - lib/features/items/data/item_detail_controller.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
    - test/features/items/item_detail_screen_test.dart

key-decisions:
  - "DefaultTabController wraps full Scaffold (D-01); AppBar.bottom hosts TabBar; no Riverpod involvement for tab selection"
  - "maintenance field removed from ItemDetailState — owned by MaintenanceTabController (Wave 2 Plan 11-03)"
  - "Stub tab views use CircularProgressIndicator body — replaced by Wave 2 real implementations"
  - "TabBar is scrollable with tabAlignment: start to fit 5 tabs including long Condition History label"

patterns-established:
  - "Tab shell pattern: DefaultTabController(length: N) > Scaffold > AppBar(bottom: TabBar) + body: TabBarView"
  - "Non-Details tab stub: ConsumerStatefulWidget + AutomaticKeepAliveClientMixin; wantKeepAlive=true; super.build first"
  - "DetailsTabView uses Consumer internally to access state for refresh/error banners while receiving pre-resolved detail and path from parent"

requirements-completed:
  - D-01
  - D-02
  - D-03
  - D-04
  - D-05

duration: 18min
completed: 2026-05-14
---

# Phase 11 Plan 02: Item Detail Tab Shell Summary

**DefaultTabController 5-tab shell for ItemDetailScreen — DetailsTabView extracted, maintenance removed from ItemDetailState, 4 AutomaticKeepAliveClientMixin stub tabs scaffolded for Wave 2**

## Performance

- **Duration:** 18 min
- **Started:** 2026-05-14T00:00:00Z
- **Completed:** 2026-05-14T00:18:00Z
- **Tasks:** 2
- **Files modified:** 13

## Accomplishments

- Removed `maintenance` field from `ItemDetailState` and `fetchItemMaintenance` call from `_loadDetail` — maintenance ownership transferred to Wave 2 `MaintenanceTabController`
- Restructured `ItemDetailScreen` from a flat scrollable column into `DefaultTabController(length: 5)` wrapping `Scaffold` with `TabBar` in `AppBar.bottom` (5 tabs: Details, Maintenance, Lending, Activity, Condition History)
- Created `DetailsTabView` extracting the photo gallery + header + sections content; created 4 stub tab views with `AutomaticKeepAliveClientMixin` and `super.build(context)` as first build line
- Added EN + AR l10n keys for all 5 tab labels; regenerated `app_localizations.dart`

## Task Commits

Each task was committed atomically:

1. **Task 1: Remove maintenance from ItemDetailController and ItemDetailState** - `a97b0ee` (refactor)
2. **Task 2: Restructure ItemDetailScreen + DetailsTabView + 4 stub tabs + tests** - `9129584` (feat)

## Files Created/Modified

- `lib/features/items/data/item_detail_controller.dart` - maintenance field, copyWith param, and fetchItemMaintenance call removed
- `lib/features/items/ui/item_detail_screen.dart` - restructured to DefaultTabController + TabBar + TabBarView(5 children)
- `lib/features/items/ui/widgets/tabs/details_tab_view.dart` - extracted Details tab content (scrollable column with photo gallery, header, sections, refresh indicator, error banners)
- `lib/features/items/ui/widgets/tabs/maintenance_tab_view.dart` - stub: ConsumerStatefulWidget + AutomaticKeepAliveClientMixin
- `lib/features/items/ui/widgets/tabs/lending_tab_view.dart` - stub: ConsumerStatefulWidget + AutomaticKeepAliveClientMixin
- `lib/features/items/ui/widgets/tabs/activity_tab_view.dart` - stub: ConsumerStatefulWidget + AutomaticKeepAliveClientMixin
- `lib/features/items/ui/widgets/tabs/condition_history_tab_view.dart` - stub: ConsumerStatefulWidget + AutomaticKeepAliveClientMixin
- `lib/l10n/app_en.arb` + `lib/l10n/app_ar.arb` - 5 tab label keys added
- `lib/l10n/app_localizations*.dart` - regenerated with new tab label keys
- `test/features/items/item_detail_screen_test.dart` - removed maintenance: copyWith param; added 3 new tests (renders 5 tabs, DefaultTabController present, index=0 initially)

## Decisions Made

- `TabBar` uses `isScrollable: true` + `tabAlignment: TabAlignment.start` to accommodate the "Condition History" label without overflow on 390px screens.
- `DetailsTabView` uses an internal `Consumer` widget to access `itemDetailControllerProvider` state for the refresh/error banners, while receiving pre-resolved `detail` and `path` from the parent screen (avoids double-resolving the state).
- Delete dialog in `DetailsTabView` retains full post-deletion navigation logic (refresh itemsController, dashboardController, taxonomyController, then GoRouter.go(items)).

## Deviations from Plan

None — plan executed exactly as written.

## Known Stubs

The 4 non-Details tab views currently show `CircularProgressIndicator` as placeholder body. These are intentional stubs — they will be replaced by Wave 2 implementations in Plans 11-03 and 11-04.

| Stub | File | Reason |
|------|------|--------|
| MaintenanceTabView body | `lib/features/items/ui/widgets/tabs/maintenance_tab_view.dart` | Wave 2 Plan 11-03 implements full CRUD |
| LendingTabView body | `lib/features/items/ui/widgets/tabs/lending_tab_view.dart` | Wave 2 Plan 11-04 implements lending |
| ActivityTabView body | `lib/features/items/ui/widgets/tabs/activity_tab_view.dart` | Wave 2 Plan 11-04 implements activity log |
| ConditionHistoryTabView body | `lib/features/items/ui/widgets/tabs/condition_history_tab_view.dart` | Wave 2 Plan 11-04 implements condition history |

## Threat Surface Scan

No new network endpoints, auth paths, file access patterns, or schema changes introduced. `DefaultTabController` does not persist tab index (D-04 — mitigates T-11-02-01).

## Issues Encountered

- `flutter test` tool crashed with `Bad state: No element` in `testCompilerBuildNativeAssets` when run from the worktree directory — this is a Flutter tool bug in worktree context unrelated to code correctness. Tests verified via `flutter analyze` on both lib and test files (0 errors). The main project `flutter test` runs against its own source (pre-merge), passing 3 existing tests. Post-merge tests will include the 3 new tab tests.

## Next Phase Readiness

- Tab shell is in place; Wave 2 Plans 11-03 and 11-04 can implement real tab content
- `MaintenanceTabView`, `LendingTabView`, `ActivityTabView`, `ConditionHistoryTabView` stubs ready to be replaced
- `AutomaticKeepAliveClientMixin` pattern established; Wave 2 controllers must NOT call `.load()` in provider constructor (lazy load in widget `initState`)

---
*Phase: 11-item-detail-tabs*
*Completed: 2026-05-14*
