---
phase: 69-bug-fixes-reliability
plan: "02"
subsystem: api / items / reports / dashboard
tags: [bug, reliability, interceptor, null-safety, forced-unwrap]
dependency_graph:
  requires: []
  provides: [401-reaches-auth-interceptor, null-safe-state-access]
  affects:
    - lib/core/api/interceptors/error_interceptor.dart
    - lib/features/items/data/item_detail_controller.dart
    - lib/features/reports/ui/controllers/label_sheet_controller.dart
    - lib/features/dashboard/ui/widgets/pantry_expiry_widget.dart
tech_stack:
  added: []
  patterns:
    - handler.next() to continue Dio interceptor chain
    - local variable capture before async gap for null-safe state access
    - null guard + early return for nullable render objects
key_files:
  created: []
  modified:
    - lib/core/api/interceptors/error_interceptor.dart
    - lib/features/items/data/item_detail_controller.dart
    - lib/features/reports/ui/controllers/label_sheet_controller.dart
    - lib/features/dashboard/ui/widgets/pantry_expiry_widget.dart
decisions:
  - handler.next() chosen over handler.reject() so mapped DioException continues to AuthInterceptor for 401 handling
  - local variable capture (final detail = state.detail!) immediately after null guard prevents stale-state race across async gaps
  - byteData null guard uses early return with user-visible error state rather than throwing
metrics:
  duration: ~8 minutes
  completed: 2026-06-13
  tasks_completed: 4
  files_modified: 4
---

# Phase 69 Plan 02: Defensive Coding (BUG-03, BUG-04) Summary

One-liner: Fixed Dio 401 short-circuit and five null-unwrap crash sites via handler.next() and local variable capture pattern.

## Tasks Completed

| Task | Description | Commit |
|------|-------------|--------|
| 1 | BUG-03: handler.next() in ErrorInterceptor | cb6806f |
| 2 | BUG-04a: local capture in item_detail_controller | de9d28c |
| 3 | BUG-04b: null-safe label_sheet + pantry_expiry | 6795473 |
| 4 | Static analysis gate: 0 errors confirmed | — |

## What Was Built

**BUG-03 (ErrorInterceptor):** Changed `handler.reject()` to `handler.next()` in `ErrorInterceptor.onError`. Dio processes `onError` interceptors in reverse-add order, so ErrorInterceptor runs first. With `handler.reject()`, the AuthInterceptor (which handles 401 → token refresh → auto-logout) was never reached. `handler.next()` passes the mapped error through the chain so AuthInterceptor executes.

**BUG-04a (item_detail_controller):** In `setPrimaryPhoto` and `patchQuantity`, captured `final detail = state.detail!` immediately after the null guard before any `await`. All subsequent `state.detail!` usages replaced with `detail`. This eliminates the async-gap race where state could theoretically change between the null check and the `!` access.

**BUG-04b (label_sheet_controller + pantry_expiry_widget):**
- `label_sheet_controller.dart`: Replaced `repaintKey.currentContext!` with the already-verified `context` local variable. Added null guard for `byteData` before `.buffer.asUint8List()` with early-return and error state.
- `pantry_expiry_widget.dart`: Where closure uses local `expiry` variable with null check. Sort comparator uses `?? DateTime(0)` fallback instead of `!`.

## Deviations from Plan

None — plan executed exactly as written.

## Static Analysis Result

```
flutter analyze --no-pub [4 files]
1 issue found: info • prefer_initializing_formals • item_detail_controller.dart:37
```

- 0 errors, 0 warnings
- 1 pre-existing info (line 37, `ItemDetailState` constructor parameter — not touched by this plan)

## Self-Check

- [x] `handler.reject(` absent from error_interceptor.dart
- [x] `state.detail!` absent in setPrimaryPhoto and patchQuantity bodies (capture lines only)
- [x] `repaintKey.currentContext!` absent from label_sheet_controller.dart
- [x] `byteData!` absent from label_sheet_controller.dart; null guard added
- [x] `i.expiryDate!` absent from pantry_expiry_widget.dart
- [x] `a.expiryDate!` / `b.expiryDate!` absent from pantry_expiry_widget.dart
- [x] All 3 fix commits present: cb6806f, de9d28c, 6795473
