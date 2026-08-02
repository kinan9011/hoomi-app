---
quick: 170
phase: 170
plan: 02
type: tdd
subsystem: auth
tags: [auth, auth-interceptor, 401, refresh, f-003, regression-test]
requirements: [F-003]
key-files:
  added:
    - test/core/api/auth_interceptor_no_session_test.dart
  modified:
    - lib/core/api/interceptors/auth_interceptor.dart
decisions:
  - "Three regression tests lock in the three correct 401-path behaviours rather than refactoring the early-return order"
  - "Inline F-003 audit comments in both onRequest and onError so future readers see the read-chain alignment intent"
metrics:
  duration: ~3min
  tasks: 2
  files: 2
  commit: fc9da5b8
---

# Phase 170 Plan 02: F-003 AuthInterceptor 401-Path Regression Tests

## Summary

Added three regression tests covering the three 401 paths in `AuthInterceptor.onError`, plus inline audit comments naming the F-003 finding. Current source already reads both the in-memory token provider AND `tokenStore.readToken()` so the stored-but-not-in-memory case is handled; the risk was regression via a future edit.

## One-liner

`AuthInterceptor` now has lock-in tests for (1) no-token 401 propagation, (2) stored-but-not-in-memory 401 refresh, (3) SSE 401 no-refresh.

## Changes

- **test/core/api/auth_interceptor_no_session_test.dart** (new) — three test cases using `_MockSecureStorage` + `_MockDio` mirroring the existing `auth_interceptor_sse_skip_test.dart` scaffold:
  - `readActiveToken` returns null AND `tokenStore.readToken` returns null → no refresh, no logout, original error propagates.
  - `readActiveToken` returns null AND `tokenStore.readToken` returns `Bearer stored-token` → refresh IS attempted, logout NOT called when the retry succeeds.
  - SSE stream request (`extra['__sseStream'] == true`) → no refresh, no logout, error propagates.
- **lib/core/api/interceptors/auth_interceptor.dart** — added `// F-003 audit:` comments on both `onRequest` line 30 (read chain) and `onError` line 62 (early-return check) so future readers see the alignment intent and don't simplify the chain back to in-memory only.

## Verification

```bash
flutter test test/core/api/auth_interceptor_sse_skip_test.dart \
               test/core/api/auth_interceptor_no_session_test.dart
# 5 tests pass (2 existing + 3 new)
dart analyze lib/core/api/interceptors/auth_interceptor.dart  # 0 errors
```

## Deviations

None. Plan executed exactly as written. The second test initially failed because the mock's retry threw and triggered the catch path's `_onLogout()`; fixed by stubbing `_dio.fetch` to return a successful response so the test exercises the "refresh succeeds + retry succeeds" happy path.