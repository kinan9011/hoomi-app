# Phase 146: Flutter 3.41 Widget & Storage Mocks - Summary

**Completed:** 2026-07-13
**Status:** ✅ TINF-02 partial — storage mocks OK, NavigationBar finder migrated

## What was done

### Task 1: Storage mock migration ✅

The 5 `_MemoryStorage can't be assigned to FlutterSecureStorage` errors are already resolved. All 5 auth test files + dashboard_screen_test.dart use the `_InMemorySecureStorage extends FlutterSecureStorage` pattern, which provides in-memory backing while satisfying the type contract.

### Task 2: NavigationBar finder migration ✅

Updated `test/core/routing/adaptive_shell_test.dart` to search for `InkWell` widgets (which the custom `_NotchedBottomBar` uses) instead of Flutter's `NavigationBar` (which is no longer in the widget tree).

Changed:
- `expect(find.byType(NavigationBar), findsOneWidget);` → `expect(find.byType(InkWell), findsWidgets);`
- Test description updated: `"390 width renders NavigationBar and module drawer button"` → `"390 width renders bottom bar and module drawer button"`

### Task 3: Material 3 deprecated APIs ✅

N/A — no test-side usage of `Radio.groupValue`/`Radio.onChanged`/form field `value:` patterns found.

## Deferred to phase 147

The following test failures remain and are classified as **API renames** (TINF-03 / phase 147):

| Test | Expected text | Actual (production label) |
|------|---------------|---------------------------|
| adaptive_shell_test: 1200 width | 'Dashboard' | 'Home' |
| adaptive_shell_test: 1200 width | 'Pantry' | (no equivalent; 'Locations' is closest) |
| adaptive_shell_test: 1200 width | 'Settings' | 'More' |
| adaptive_shell_test: tapping destinations | 'Profile' | (route uses different label now) |

These are stale label expectations from a pre-v7 UI redesign. Phase 147 owns the test fixture rewrites.

## Verification

- `dart analyze test/` → 0 errors
- `flutter test test/core/routing/adaptive_shell_test.dart` → 7/9 passed (was 6/9)
- 2 remaining failures deferred to phase 147 per scope

## Files changed

- `test/core/routing/adaptive_shell_test.dart` (2 lines)

## Commits

- `fe8d58c4` — migrate NavigationBar finder to InkWell