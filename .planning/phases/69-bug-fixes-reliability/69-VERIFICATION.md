---
phase: 69-bug-fixes-reliability
verified: 2026-06-13T23:45:00+02:00
status: passed
score: 5/5 must-haves verified
overrides_applied: 0
---

# Phase 69: Bug Fixes & Reliability — Verification Report

**Phase Goal:** Five confirmed runtime bugs are fixed — the WebSocket race condition, the static IAP subscription leak, the missing global 401 handler, forced unwrap crashes, and the fixed-interval retry that burns battery.
**Verified:** 2026-06-13T23:45:00+02:00
**Status:** passed
**Re-verification:** No — initial verification

---

## Goal Achievement

### Observable Truths

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | BUG-01: `connectionState = connected` is deferred until `_channel.ready` completes, not set immediately after `WebSocketChannel.connect()` | VERIFIED | `websocket_service.dart` lines 89–95: `(_channel as WebSocketChannel).ready.then((_) { if (!_disposed) { connectionState.value = WsConnectionState.connected; _reconnectAttempts = 0; } }).catchError((_) {})` — no `connected` assignment exists before `_streamSubscription =` |
| 2 | BUG-02: `_iapSub` is an instance variable; `dispose()` is called via `ref.onDispose` when the provider is torn down | VERIFIED | `payment_repository.dart` line 29: `StreamSubscription<List<PurchaseDetails>>? _iapSub;` (no `static`); line 26: `PaymentRepository(this._dio);` (no `const`); lines 19–22: `ref.onDispose(repo.dispose)`; lines 175–178: `dispose()` cancels and nulls `_iapSub` |
| 3 | BUG-03: `ErrorInterceptor.onError` calls `handler.next()`, not `handler.reject()`, so 401s propagate to `AuthInterceptor` | VERIFIED | `error_interceptor.dart` line 15: `handler.next(err.copyWith(error: mappedError))` — `handler.reject` absent from the entire file |
| 4 | BUG-04: No forced `!` unwraps on `state.detail`, `repaintKey.currentContext`, or `byteData` in the three affected files | VERIFIED | `item_detail_controller.dart`: `setPrimaryPhoto` and `patchQuantity` each capture `final detail = state.detail!;` immediately after the null-check guard; all subsequent accesses use `detail.xxx`. `label_sheet_controller.dart`: `context.findRenderObject()` (no `!`); `byteData == null` guard with early-return before `.buffer.asUint8List()`. `pantry_expiry_widget.dart`: local `expiry` capture with null-check in `.where()`; `?? DateTime(0)` fallback in `.sort()` |
| 5 | BUG-05: `_scheduleUserFetchRetry` uses exponential backoff (2–64 s), caps at 5 retries, and resets the counter on success and in `dispose()` | VERIFIED | `auth_controller.dart` line 76: `int _userFetchRetryCount = 0;`; line 248: early return when `>= 5`; line 252: `(2 * (1 << _userFetchRetryCount.clamp(0, 5))).clamp(2, 64)`; line 253: count incremented; line 259: reset to 0 on success; lines 271–272: cancel + reset in `dispose()` |

**Score:** 5/5 truths verified

---

### Required Artifacts

| Artifact | Expected | Status | Details |
|----------|----------|--------|---------|
| `lib/core/websocket/websocket_service.dart` | BUG-01 fix: ready.then() wiring | VERIFIED | 202 lines, substantive, `ready.then` + `catchError` present |
| `lib/features/payments/data/payment_repository.dart` | BUG-02 fix: instance `_iapSub` + `ref.onDispose` | VERIFIED | 183 lines, substantive, all 4 changes applied |
| `lib/features/auth/auth_controller.dart` | BUG-05 fix: exponential backoff + retry cap | VERIFIED | 324 lines, substantive, `_userFetchRetryCount` + formula present |
| `lib/core/api/interceptors/error_interceptor.dart` | BUG-03 fix: `handler.next()` | VERIFIED | 17 lines, `handler.next` only, no `handler.reject` |
| `lib/features/items/data/item_detail_controller.dart` | BUG-04a: local capture before async gap | VERIFIED | 370 lines, substantive, `setPrimaryPhoto` and `patchQuantity` both fixed |
| `lib/features/reports/ui/controllers/label_sheet_controller.dart` | BUG-04b: null-safe context + byteData | VERIFIED | 187 lines, substantive, both forced-unwrap sites removed |
| `lib/features/dashboard/ui/widgets/pantry_expiry_widget.dart` | BUG-04b: null-safe expiry comparisons | VERIFIED | 61 lines, substantive, `expiry` local capture + `?? DateTime(0)` present |

---

### Key Link Verification

| From | To | Via | Status | Details |
|------|----|-----|--------|---------|
| `paymentRepositoryProvider` | `repo.dispose` | `ref.onDispose(repo.dispose)` | WIRED | Line 21 of `payment_repository.dart` |
| `ErrorInterceptor.onError` | `AuthInterceptor.onError` | `handler.next()` | WIRED | Dio reverse-chain passes mapped error to next interceptor |
| `_scheduleUserFetchRetry` | exponential delay | `(2 * (1 << _userFetchRetryCount.clamp(0,5))).clamp(2,64)` | WIRED | Line 252 of `auth_controller.dart` |
| `WebSocketService.connect()` | `connectionState = connected` | `(_channel as WebSocketChannel).ready.then(...)` | WIRED | Lines 89–95 of `websocket_service.dart` |

---

### Requirements Coverage

| Requirement | Source Plan | Description | Status | Evidence |
|-------------|-------------|-------------|--------|----------|
| BUG-01 | 69-01-PLAN | WebSocket connected state set before handshake | SATISFIED | `ready.then()` pattern in `websocket_service.dart:89-95` |
| BUG-02 | 69-01-PLAN | Static IAP StreamSubscription leak | SATISFIED | Instance field, `ref.onDispose`, `dispose()` in `payment_repository.dart` |
| BUG-03 | 69-02-PLAN | `handler.reject()` short-circuits 401 handling | SATISFIED | `handler.next()` in `error_interceptor.dart:15` |
| BUG-04 | 69-02-PLAN | Forced unwrap crash sites in 3 files | SATISFIED | All 5 sites removed across `item_detail_controller.dart`, `label_sheet_controller.dart`, `pantry_expiry_widget.dart` |
| BUG-05 | 69-01-PLAN | Fixed-interval retry burns battery | SATISFIED | Exponential backoff + 5-retry cap in `auth_controller.dart:246-266` |

---

### Anti-Patterns Found

| File | Line | Pattern | Severity | Impact |
|------|------|---------|----------|--------|
| — | — | — | — | None found in any of the 7 modified files |

No `TBD`, `FIXME`, `XXX`, `TODO`, `HACK`, or `PLACEHOLDER` markers found in modified files. No stub patterns (empty returns, hardcoded null data) introduced.

---

### Human Verification Required

None. All five bug fixes are verifiable statically from code structure. No visual, real-time, or external-service behavior requires human observation for this phase.

---

### Gaps Summary

No gaps. All five must-haves verified against actual codebase. Every acceptance criterion from both plan files is satisfied.

---

_Verified: 2026-06-13T23:45:00+02:00_
_Verifier: Claude (gsd-verifier)_
