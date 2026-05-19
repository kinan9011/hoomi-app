---
phase: 31-cross-cutting-real-time-updates-global-search-polish
plan: 04
subsystem: ui
tags: [fab, quick-create, keyboard-shortcuts, permission-gating, widget-tests]
dependency_graph:
  requires:
    - phase: 31-01
      provides: Phase 31 ARB localization keys, auth_user_permissions
  provides:
    - QuickCreateFab permission-gated FAB widget
    - QuickCreateSheet bottom sheet with 3 create options
    - KeyboardShortcutsDialog with platform-aware key labels
    - QuickCreateFab permission tests (3 cases)
    - QuickCreateSheet permission gating tests (5 cases)
  affects: [31-05, 31-06]
tech_stack:
  added: []
  patterns: [mocktail-stub-auth-controller, permission-gated-widget]
key_files:
  created:
    - lib/features/shell/widgets/quick_create_fab.dart
    - lib/features/shell/widgets/quick_create_sheet.dart
    - lib/features/shell/widgets/keyboard_shortcuts_dialog.dart
    - test/features/shell/quick_create_fab_test.dart
    - test/features/shell/quick_create_sheet_test.dart
  modified:
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
key_decisions:
  - "Used mocktail Mock for AuthTokenStore and AuthRepository instead of _MemoryStorage pattern (FlutterSecureStorage type mismatch)"
  - "surfaceContainerHighest for shortcut key badge background instead of surfaceVariant (better M3 contrast)"
patterns_established:
  - "_StubAuthController pattern: extend AuthController with Mock deps for widget tests"
  - "QuickCreateSheet uses permission booleans as constructor params (testable without Riverpod)"
requirements-completed: [QC-01, QC-02, QC-03, KB-04]
metrics:
  duration: 425s
  completed: 2026-05-17
---

# Phase 31 Plan 04: Quick Create FAB, Sheet, and Keyboard Shortcuts Dialog Summary

**Permission-gated QuickCreateFab with bottom sheet for item/location/tag creation, KeyboardShortcutsDialog with 5 platform-aware shortcut rows, 8 widget tests GREEN**

## Performance

- **Duration:** 7m 5s
- **Started:** 2026-05-17T15:54:30Z
- **Completed:** 2026-05-17T16:01:35Z
- **Tasks:** 3
- **Files modified:** 8

## Accomplishments
- QuickCreateFab ConsumerWidget with can() permission gating -- hidden when no create permissions, static show() for keyboard shortcut invocation
- QuickCreateSheet StatelessWidget with 3 conditional ListTile entries gated by permission booleans, handle bar and SafeArea matching project bottom sheet pattern
- KeyboardShortcutsDialog with 5 shortcut rows, platform-aware Cmd/Ctrl labels, 400dp max width, Close button
- 8 widget tests covering FAB visibility (3 cases) and sheet permission gating (5 cases)

## Task Commits

Each task was committed atomically:

1. **Task 1: QuickCreateFab + QuickCreateSheet widgets** - `2da28c9` (feat)
2. **Task 2: KeyboardShortcutsDialog + QuickCreateFab tests** - `b53aafb` (feat)
3. **Task 3: QuickCreateSheet permission gating tests** - `bfb6021` (test)

## Files Created/Modified
- `lib/features/shell/widgets/quick_create_fab.dart` - Permission-gated FAB ConsumerWidget with static show() method
- `lib/features/shell/widgets/quick_create_sheet.dart` - Bottom sheet with 3 conditional create options
- `lib/features/shell/widgets/keyboard_shortcuts_dialog.dart` - AlertDialog with 5 shortcut rows, platform-aware labels
- `test/features/shell/quick_create_fab_test.dart` - 3 widget tests for FAB permission gating
- `test/features/shell/quick_create_sheet_test.dart` - 5 widget tests for sheet option visibility
- `lib/l10n/app_localizations.dart` - Regenerated with Phase 31 keys
- `lib/l10n/app_localizations_en.dart` - Regenerated with Phase 31 keys
- `lib/l10n/app_localizations_ar.dart` - Regenerated with Phase 31 keys

## Decisions Made
- Used mocktail Mock for AuthTokenStore/AuthRepository in tests instead of _MemoryStorage pattern (FlutterSecureStorage type mismatch in current version)
- Used surfaceContainerHighest for shortcut key badge background (better M3 contrast than surfaceVariant)

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] Regenerated l10n files for Phase 31 ARB keys**
- **Found during:** Task 1
- **Issue:** Phase 31 ARB keys exist in app_en.arb/app_ar.arb but generated Dart localizations were stale (worktree reset to pre-31-01 merge commit)
- **Fix:** Ran `flutter gen-l10n` to regenerate app_localizations*.dart
- **Files modified:** lib/l10n/app_localizations.dart, app_localizations_en.dart, app_localizations_ar.dart
- **Verification:** flutter analyze passes with 0 errors
- **Committed in:** 2da28c9 (Task 1 commit)

---

**Total deviations:** 1 auto-fixed (1 blocking)
**Impact on plan:** l10n regeneration necessary for compilation. No scope creep.

## Issues Encountered
None.

## Known Stubs
None.

## User Setup Required
None - no external service configuration required.

## Next Phase Readiness
- QuickCreateFab ready for integration into AdaptiveShell (Plan 31-05 or 31-06)
- KeyboardShortcutsDialog ready for Ctrl+/ shortcut binding
- QuickCreateFab.show() ready for Ctrl+N keyboard shortcut invocation
- All test patterns established for future shell widget tests

---
*Phase: 31-cross-cutting-real-time-updates-global-search-polish*
*Completed: 2026-05-17*
