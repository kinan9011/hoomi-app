---
phase: 69-bug-fixes-reliability
plan: "01"
subsystem: websocket / payments / auth
tags: [bug, reliability, websocket, iap, retry, backoff]
requirements: [BUG-01, BUG-02, BUG-05]
dependency_graph:
  requires: []
  provides: [ws-connected-state-correct, iap-sub-lifecycle-safe, auth-retry-backoff]
  affects:
    - lib/core/websocket/websocket_service.dart
    - lib/features/payments/data/payment_repository.dart
    - lib/features/auth/auth_controller.dart
tech_stack:
  added: []
  patterns:
    - _channel.ready.then() for async WS handshake completion
    - instance variable + dispose() + ref.onDispose() for resource cleanup
    - exponential backoff with clamp() and retry cap
key_files:
  created: []
  modified:
    - lib/core/websocket/websocket_service.dart
    - lib/features/payments/data/payment_repository.dart
    - lib/features/auth/auth_controller.dart
decisions:
  - BUG-01: Used _channel.ready.then() with !_disposed guard and .catchError() to defer connected state until TCP/TLS handshake completes
  - BUG-02: Removed static from _iapSub, removed const from constructor, wired ref.onDispose(repo.dispose) in provider
  - BUG-05: Exponential backoff sequence 2s/4s/8s/16s/32s/64s with 5-retry cap; count reset on success and in dispose()
metrics:
  duration: 76s
  completed: "2026-06-13"
  tasks_completed: 4
  tasks_total: 4
  files_modified: 3
  files_created: 0
---

# Phase 69 Plan 01: Runtime Lifecycle Bugs — WebSocket Race, IAP Leak, Retry Backoff Summary

**One-liner:** Fixed WS connected-state race via `_channel.ready.then()`, eliminated static IAP subscription leak with instance disposal, and replaced fixed 10s retry with exponential backoff (2–64s, max 5 retries).

## Tasks Completed

| Task | Description | Commit |
|------|-------------|--------|
| 1 | BUG-01: Defer WS connected state to `_channel.ready` handshake | 452a3fa |
| 2 | BUG-02: Remove `static` from `_iapSub`, wire `ref.onDispose` | b5419ba |
| 3 | BUG-05: Exponential backoff for `_scheduleUserFetchRetry` | b18f7c2 |
| 4 | Static analysis gate — 0 errors across all 3 files | (verify) |

## Changes

### BUG-01 — `lib/core/websocket/websocket_service.dart`
- Removed the immediate `connectionState.value = WsConnectionState.connected` and `_reconnectAttempts = 0` lines after `WebSocketChannel.connect()`
- Added `(_channel as WebSocketChannel).ready.then((_) { if (!_disposed) { connectionState.value = WsConnectionState.connected; _reconnectAttempts = 0; } }).catchError((_) {});`
- `WsConnectionState.connecting` assignment remains in place before the connect call

### BUG-02 — `lib/features/payments/data/payment_repository.dart`
- Removed `static` from `_iapSub` field (now instance variable)
- Removed `const` from constructor (mutable instance field incompatible with const)
- Updated `paymentRepositoryProvider` to: `final repo = PaymentRepository(...); ref.onDispose(repo.dispose); return repo;`
- `dispose()` method already cancelled and nulled `_iapSub` — no change needed there

### BUG-05 — `lib/features/auth/auth_controller.dart`
- Added `int _userFetchRetryCount = 0;` alongside `_userFetchRetryTimer`
- `_scheduleUserFetchRetry` now returns early (no timer) when `_userFetchRetryCount >= 5`
- Delay formula: `(2 * (1 << _userFetchRetryCount.clamp(0, 5))).clamp(2, 64)` → sequence 2s, 4s, 8s, 16s, 32s, 64s
- Count reset to `0` on successful user fetch inside timer callback
- Count reset to `0` in `dispose()`

## Deviations from Plan

None — plan executed exactly as written.

## Static Analysis

`flutter analyze --no-pub lib/core/websocket/websocket_service.dart lib/features/payments/data/payment_repository.dart lib/features/auth/auth_controller.dart`

Result: **No issues found!** (0 errors, 0 warnings)

## Self-Check: PASSED

- lib/core/websocket/websocket_service.dart — modified, committed 452a3fa
- lib/features/payments/data/payment_repository.dart — modified, committed b5419ba
- lib/features/auth/auth_controller.dart — modified, committed b18f7c2
- All 3 commits verified in git log
