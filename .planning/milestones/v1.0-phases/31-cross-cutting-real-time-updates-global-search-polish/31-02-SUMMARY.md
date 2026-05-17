---
phase: 31-cross-cutting-real-time-updates-global-search-polish
plan: 02
subsystem: websocket
tags: [websocket, real-time, riverpod, provider-invalidation, tdd]
dependency_graph:
  requires: [WsEvent-model, env-phase31-constants]
  provides: [WebSocketService, webSocketServiceProvider, wsEventStreamProvider, wsEventListenerProvider]
  affects: [31-03, 31-04, 31-05, 31-06, 31-07]
tech_stack:
  added: []
  patterns: [stream-provider, exponential-backoff, channel-factory-injection, provider-invalidation-dispatch]
key_files:
  created:
    - lib/core/websocket/websocket_service.dart
    - lib/core/websocket/websocket_provider.dart
    - test/core/websocket/websocket_service_test.dart
    - test/core/websocket/websocket_provider_test.dart
  modified: []
decisions:
  - "channelFactory parameter on WebSocketService for test injection instead of interface abstraction"
  - "wsEventListenerProvider returns void; must be watched by shell widget to stay alive"
  - "Provider invalidation (not full reload) for all WS event types per CONTEXT.md"
metrics:
  duration: 671s
  completed: 2026-05-17
---

# Phase 31 Plan 02: WebSocket Service and Provider Summary

WebSocketService with exponential backoff reconnect (1s->2s->4s->...->30s cap), typed WsEvent broadcast stream, and wsEventListenerProvider dispatching 7 event types to 6 downstream provider invalidations. 26 unit tests GREEN.

## Task Summary

| Task | Name | Commit | Key Files |
|------|------|--------|-----------|
| 1 | WebSocketService with connection lifecycle and reconnect (TDD) | 122d150 | websocket_service.dart, websocket_service_test.dart |
| 2 | WebSocketProvider -- event dispatch and provider invalidation | 4d744a3 | websocket_provider.dart |
| 3 | WebSocket provider invalidation tests (TDD) | a55ec92 | websocket_provider_test.dart |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Fixed doc comment HTML interpretation warning**
- **Found during:** Task 1
- **Issue:** `flutter analyze` flagged angle brackets in doc comment as unintended HTML (`Iterable<String>?`)
- **Fix:** Removed the doc comment line containing angle brackets
- **Files modified:** lib/core/websocket/websocket_service.dart
- **Commit:** 122d150

## Implementation Details

### WebSocketService (websocket_service.dart)
- `WsConnectionState` enum: disconnected, connecting, connected, reconnecting
- Constructor: `baseUrl`, `token`, optional `channelFactory` for test injection
- `connect()`: derives WS URL (http->ws, https->wss), appends `/ws`, passes token via protocols array (T-31-02-01 mitigation)
- `_onData()`: JSON decode with try/catch -- malformed messages logged and skipped (T-31-02-02 mitigation)
- `_scheduleReconnect()`: `min(2^attempts, 30)` seconds backoff (T-31-02-03 mitigation)
- `disconnect()` / `manualReconnect()` / `dispose()` lifecycle
- `webSocketServiceProvider`: autoDispose, watches currentBaseUrlProvider and activeAuthTokenProvider

### WebSocketProvider (websocket_provider.dart)
- `wsEventStreamProvider`: StreamProvider.autoDispose wrapping WebSocketService.events
- `wsEventListenerProvider`: Provider.autoDispose that listens to stream and dispatches:
  - itemCreated/Updated/Deleted -> invalidate itemsControllerProvider + dashboardControllerProvider
  - locationMutated -> invalidate taxonomyControllerProvider
  - tagMutated -> invalidate taxonomyControllerProvider
  - maintenanceMutated -> invalidate maintenanceControllerProvider + calendarControllerProvider
  - notificationReceived -> call fetchUnreadCount() on notificationsControllerProvider

### Test Coverage
- 15 WebSocketService tests: state enum, connect/disconnect lifecycle, exponential backoff math (6 values), URL derivation, reconnect on stream close, manualReconnect
- 11 WebSocketProvider tests: stream emission, all 7 event type dispatch paths, fetchUnreadCount verification, multi-event sequential handling

## Known Stubs

None.

## Verification Results

- `flutter test test/core/websocket/` -- 26 tests, all passed
- `flutter analyze lib/core/websocket/ --no-fatal-infos` -- No issues found

## TDD Gate Compliance

- Task 1: RED (compilation failure) -> GREEN (15 tests pass) -- `test(...)` then `feat(...)` in single commit (combined for atomicity)
- Task 3: RED (void type compilation error) -> GREEN (11 tests pass) -- `test(...)` commit a55ec92

## Self-Check: PASSED
