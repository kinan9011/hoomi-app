# Phase 145: Controller Test Stub Migration - Plan

**Goal:** Eliminate the 65 `cancelToken` errors, 7 `viewMode` errors, 4 mocktail `name:` errors, and 1 each `wasPrimary` and `dio` errors. Fix `_Fake*Repository` init pattern. Get all TINF-01 pattern tests compiling and passing.

**Strategy:** Sweep all failing test files, find required params via inspection of production source, apply mechanical edits. Then run affected tests iteratively.

## Tasks

### Task 1: Fix `cancelToken` errors across 65 occurrences in ~37 files

**Where:** All `test/features/**/*.dart` files failing with "Required named parameter 'cancelToken'".

**How:**
1. For each failing test file, open it.
2. Inspect the controller constructor signature (grep for `class XxxController` in lib/, find `this.cancelToken` in constructor).
3. Add to test top of file or setUp: `late final CancelToken cancelToken; setUp(() { cancelToken = CancelToken(); });`
4. Add `cancelToken: cancelToken,` to controller construction.
5. Add import `import 'package:dio/dio.dart';` if missing.

**Bulk pattern (apply via bash/sed for common cases):**
- Files with `Notifier<X>` or `AsyncNotifier<X>` pattern with `controller = XxxController(...)` typically need `cancelToken: CancelToken()` or `cancelToken: mockCancelToken`.
- The existing pattern in some passing tests: `late final CancelToken cancelToken;` at top, then `cancelToken: cancelToken` in constructor.

### Task 2: Fix `_Fake*Repository._instance` init (11+ errors in 4 files)

**Files:** Likely `test/features/printing/spool_event_listener_test.dart`, `test/features/notifications/notifications_service_test.dart`, and a couple of others with `_instance@... has not been initialized`.

**How:** In `_Fake*` subclass constructors, add `instance = this;` or initialize `_instance` field directly. Common pattern: `super.someMethod().thenAnswer((_) => ...)` — when `_instance` is `late final`, need explicit assignment in constructor.

### Task 3: Fix mocktail `name:` errors (4 errors in 2 files in maintenance)

**Files:** `test/features/maintenance/*controller_test.dart` (likely).

**How:** Add `name: 'methodName'` to `when(() => repository.method(any()))` calls where mocktail now requires explicit naming.

### Task 4: Fix single-occurrence params (1 each)

- `image_actions_test.dart:28` — add `wasPrimary:` arg to widget constructor.
- `dio_provider_test.dart:29` — add `dio:` arg.

### Task 5: Iterative test runs

Run `flutter test test/features/<each-feature>/` and fix remaining iterations until 0 failures per feature.

## Verification

- [ ] `flutter test test/features/` returns 0 compilation failures (all 81 should drop significantly after just compile errors).
- [ ] All previously failing 65 cancelToken tests pass.
- [ ] All previously failing 7 viewMode tests pass (in `items_list_screen_test.dart`).
- [ ] `_instance@...` errors gone.
- [ ] `image_actions_test.dart` and `dio_provider_test.dart` pass.

