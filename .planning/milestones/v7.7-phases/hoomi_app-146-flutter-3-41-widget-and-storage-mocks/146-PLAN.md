# Phase 146: Flutter 3.41 Widget & Storage Mocks - Plan

**Goal:** Tests mock secure storage, find deprecated Flutter widgets, or match widget-tree text expectations are updated to compile and pass under Flutter 3.41.5.

**Strategy:** Storage mocks already mostly migrated (uses `_InMemorySecureStorage extends FlutterSecureStorage` pattern, addressing SC-1). Focus remaining effort on the `NavigationBar` finder migration in `adaptive_shell_test.dart`. Label-text mismatches (e.g. 'Dashboard' vs 'Home') are phase 147.

## Tasks

### Task 1: Verify storage mocks (SC-1)

**Files:** test/features/auth/*_test.dart, test/features/dashboard/dashboard_screen_test.dart

**Status:** ✅ DONE — `_InMemorySecureStorage extends FlutterSecureStorage` pattern is used across all 5 auth test files + dashboard. The original 5 `_MemoryStorage can't be assigned to FlutterSecureStorage` errors are gone.

### Task 2: Migrate NavigationBar finder (SC-2)

**File:** test/core/routing/adaptive_shell_test.dart

**Issue:** Production uses `_NotchedBottomBar` (a custom widget, not Flutter's `NavigationBar`); the test still searches `find.byType(NavigationBar)`.

**Fix:** Replace `find.byType(NavigationBar)` with `find.byTooltip('Open Module Drawer')` (already asserted) OR `find.byType(InkWell)` AND/OR `find.bySemanticsLabel('Home')` etc. Minimum diff: drop the `NavigationBar` assertion since the test already checks the drawer button (`findsOneWidget`) — semantically equivalent.

For text expectation failures ('Dashboard'/'Pantry'/'Settings'): these are API-rename issues (label names changed from old design to 'Home'/'Locations'/'More'). **Deferred to phase 147** per that phase's scope.

### Task 3: Material 3 deprecated APIs (SC-3)

**Status:** ✅ N/A — no test-side usage of `Radio.groupValue` / `Radio.onChanged` / form field `value:` patterns found.

## Verification

- [ ] `dart analyze test/` returns 0 errors
- [ ] `flutter test test/core/routing/adaptive_shell_test.dart` returns 0 NavigationBar-related failures
- [ ] Storage mocks verified — no `_MemoryStorage can't be assigned` errors