---
phase: 31-cross-cutting-real-time-updates-global-search-polish
plan: "06"
subsystem: shell-ui, items-form
tags: [quick-create, keyboard-shortcuts, fab, ctrl-s, desktop]
dependency_graph:
  requires: [31-04]
  provides: [QuickCreateFab-on-screens, ctrl-s-form-save]
  affects: [dashboard_screen, items_list_screen, item_form_screen]
tech_stack:
  added: []
  patterns: [Shortcuts+Actions for desktop keyboard shortcuts, TargetPlatformVariant in tests]
key_files:
  created:
    - test/features/items/item_form_shortcuts_test.dart
  modified:
    - lib/features/dashboard/ui/dashboard_screen.dart
    - lib/features/items/ui/items_list_screen.dart
    - lib/features/items/ui/item_form_screen.dart
decisions:
  - Only ItemFormScreen gets Ctrl+S because it is the only full Scaffold form screen; location and tag editing uses inline dialogs
  - QuickCreateFab added only to the main Scaffold on each screen (not to transient loading/error Scaffolds)
  - Save logic extracted into local doSave() function for reuse by both button and keyboard shortcut
  - Used Focus(autofocus: true) wrapper to ensure Shortcuts widget captures keyboard events
metrics:
  duration: 485s
  completed: "2026-05-17T16:14:00Z"
  tasks_completed: 3
  tasks_total: 3
  files_changed: 4
---

# Phase 31 Plan 06: QuickCreate FAB Placement and Ctrl+S Form Shortcut Summary

QuickCreateFab on Dashboard and Items List screens; Ctrl+S desktop-only save shortcut on ItemFormScreen with 3 passing widget tests.

## Completed Tasks

| Task | Name | Commit | Key Files |
|------|------|--------|-----------|
| 1 | Add QuickCreateFab to DashboardScreen and ItemsListScreen | fb5356b | dashboard_screen.dart, items_list_screen.dart |
| 2 | Ctrl+S save shortcut on ItemFormScreen | bb46f2d | item_form_screen.dart |
| 3 | Ctrl+S form shortcut tests | 7de3ce3 | item_form_shortcuts_test.dart |

## Implementation Details

### Task 1: QuickCreateFab on Screens
- Added `floatingActionButton: const QuickCreateFab()` to the main Scaffold in both DashboardScreen and ItemsListScreen
- Import added for `quick_create_fab.dart` in both files
- FAB handles its own permission gating (renders SizedBox.shrink when user lacks create permissions)
- Only added to the primary Scaffold, not to transient loading/error state Scaffolds

### Task 2: Ctrl+S Save Shortcut
- Extracted inline save logic from FilledButton.onPressed into a local `doSave()` function
- Added platform detection: `isDesktop` checks for macOS, Linux, or Windows (excludes web)
- On desktop: wraps Scaffold with `Shortcuts` + `Actions` + `Focus(autofocus: true)`
- Maps `LogicalKeyboardKey.meta + keyS` on macOS, `LogicalKeyboardKey.control + keyS` on Linux/Windows
- Guards against double-submit via `isSubmitting` check in the callback
- Added `_SaveFormIntent` private Intent class at file bottom

### Task 3: Shortcut Tests
- KB-02a: Verifies Shortcuts widget present on Linux (desktop)
- KB-02b: Verifies no _SaveFormIntent mapping on Android (mobile)
- KB-02c: Verifies Cmd+S (Meta key) mapping on macOS
- Uses `TargetPlatformVariant` for proper platform override handling
- Required SharedPreferencesAsync setup in setUp() for TaxonomyController dependency

## Deviations from Plan

### Scope Clarification (not a code deviation)

**Ctrl+S scope:** Only ItemFormScreen receives Ctrl+S. The plan's scope note acknowledges this: location and tag editing uses inline dialogs, not full Scaffold form screens. This is documented per plan instructions.

### Auto-fixed Issues

**1. [Rule 3 - Blocking] SharedPreferencesAsync setup in tests**
- **Found during:** Task 3
- **Issue:** TaxonomyController requires SharedPreferencesAsyncPlatform to be initialized; without it, tests throw `Bad state: The SharedPreferencesAsyncPlatform instance must be set`
- **Fix:** Added `InMemorySharedPreferencesAsync.empty()` in setUp(), following existing pattern from taxonomy_picker_test.dart
- **Files modified:** test/features/items/item_form_shortcuts_test.dart

**2. [Rule 3 - Blocking] debugDefaultTargetPlatformOverride reset timing**
- **Found during:** Task 3
- **Issue:** Using `tearDown` or `addTearDown` to reset `debugDefaultTargetPlatformOverride` fails because Flutter test framework checks foundation debug variables before tearDown executes
- **Fix:** Switched to `TargetPlatformVariant` parameter on `testWidgets`, which is Flutter's built-in mechanism for platform-specific testing
- **Files modified:** test/features/items/item_form_shortcuts_test.dart

## Verification Results

- `flutter analyze lib/features/dashboard/ui/ lib/features/items/ui/ --no-fatal-infos`: 0 errors, 0 warnings (19 pre-existing info-level items)
- `flutter test test/features/items/item_form_shortcuts_test.dart`: 3/3 passed

## Self-Check: PASSED

All 4 files found. All 3 commits found. Key patterns (QuickCreateFab, Shortcuts, _SaveFormIntent) verified in target files.
