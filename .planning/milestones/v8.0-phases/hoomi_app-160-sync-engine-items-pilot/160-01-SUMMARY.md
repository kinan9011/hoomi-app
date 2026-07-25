---
phase: hoomi_app-160-sync-engine-items-pilot
plan: 01
subsystem: infra
tags: [dart, exponential-backoff, websocket, jitter, retry, sync-engine]

# Dependency graph
requires: []
provides:
  - "computeBackoff(int attempt, {int initialDelaySeconds, int maxDelaySeconds, Random? random}) -> int (seconds) in lib/core/utils/backoff.dart"
  - "WebSocketService._scheduleReconnect delegating to computeBackoff instead of inlining the formula"
affects: [hoomi_app-160-sync-engine-items-pilot plan 03 (sync retry scheduler), hoomi_app-160-sync-engine-items-pilot plan 02, 04, 05]

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "Shared pure-function extraction: a formula used by two subsystems (WS reconnect, SyncEngine retry) lives in exactly one place, injectable Random for determinism, matching the project's existing OutboxController Random-injection pattern."

key-files:
  created:
    - lib/core/utils/backoff.dart
    - test/core/utils/backoff_test.dart
  modified:
    - lib/core/websocket/websocket_service.dart
    - test/core/websocket/websocket_service_test.dart

key-decisions:
  - "computeBackoff caps the final result (base + jitter) at maxDelaySeconds, not just the base — jitter can never push the delay above the cap, per the threat register's T-160-06 mitigation."
  - "WS test suite's Exponential backoff calculation group now calls computeBackoff directly with a seeded Random and range assertions (inInclusiveRange) instead of duplicating the raw formula with exact-value assertions, per CONTEXT.md/VALIDATION.md Wave 0 requirement."

patterns-established:
  - "Single shared retry-backoff formula: any future subsystem needing exponential backoff (e.g. SyncEngine in plan 160-03) must import and call computeBackoff from lib/core/utils/backoff.dart rather than re-implementing the math."

requirements-completed: [SYNCENG-03]

coverage:
  - id: D1
    description: "computeBackoff is a pure, Random-injectable function; identical (attempt, seed) always yields identical output; result is always <= maxDelaySeconds across attempts and jitter draws."
    requirement: "SYNCENG-03"
    verification:
      - kind: unit
        ref: "test/core/utils/backoff_test.dart#computeBackoff attempt 0/5/10, determinism, never-exceeds-cap (200 draws), custom cap"
        status: pass
    human_judgment: false
  - id: D2
    description: "WebSocketService._scheduleReconnect delegates its delay computation to computeBackoff instead of inlining min(pow(2, attempt), cap); no other WS state-transition behavior changed."
    requirement: "SYNCENG-03"
    verification:
      - kind: unit
        ref: "test/core/websocket/websocket_service_test.dart (all 22 tests, including Exponential backoff calculation group and WebSocketService reconnection group)"
        status: pass
    human_judgment: false

duration: 4min
completed: 2026-07-25
status: complete
---

# Phase 160 Plan 01: Shared Backoff Utility Summary

**Extracted WebSocketService's inline exponential-backoff formula into a single, pure, Random-injectable `computeBackoff` utility with bounded jitter and a hard cap, then rewired the WS reconnect scheduler to call it.**

## Performance

- **Duration:** 4 min
- **Started:** 2026-07-25T00:13:39Z
- **Completed:** 2026-07-25T00:17:29Z
- **Tasks:** 2
- **Files modified:** 4 (2 created, 2 modified)

## Accomplishments
- `lib/core/utils/backoff.dart` exports `computeBackoff`, a pure top-level function: capped exponential base delay (`initialDelaySeconds * 2^attempt`, capped at `maxDelaySeconds`) plus bounded jitter (`0..ceil(base*0.2)`), with the final result re-capped so it never exceeds `maxDelaySeconds`.
- `WebSocketService._scheduleReconnect` now calls `computeBackoff(_reconnectAttempts, maxDelaySeconds: Env.wsMaxBackoffSeconds)` instead of inlining `min(pow(2, attempt), cap)` — no change to `_reconnectAttempts` increment/reset semantics or `manualReconnect()`.
- WS test suite's `Exponential backoff calculation` group converted from exact-value assertions on a duplicated formula to range-based assertions calling `computeBackoff` directly with a seeded `Random`, satisfying the plan's post-jitter conversion requirement.
- This single formula is now the shared contract plan 160-03's `SyncEngine` retry scheduler will import — no second implementation to maintain.

## Task Commits

Each task was committed atomically (TDD RED -> GREEN, and test-update -> refactor for Task 2):

1. **Task 1: Create the shared computeBackoff utility**
   - `962d54ac` (test) — failing test for `computeBackoff` (RED)
   - `7584393a` (feat) — `computeBackoff` implementation (GREEN)
2. **Task 2: Refactor WebSocketService to use computeBackoff; update its test to range assertions**
   - `e68cf8f0` (test) — WS backoff group converted to seeded `computeBackoff` calls with range assertions
   - `b89f7021` (refactor) — `_scheduleReconnect` delegates to `computeBackoff`; unused `dart:math` import dropped

**Plan metadata:** (final docs commit follows this SUMMARY)

_Note: Task 2's "test-first" commit does not represent a classic RED — the test calls the already-implemented, already-green `computeBackoff` (from Task 1) directly, so it could not fail without a bug in that function. It exists to convert the assertions to the new range-based/seeded style before the source delegation call was wired in, matching the plan's explicit sequencing. The `refactor` commit is the behavior-preserving delegation change._

## Files Created/Modified
- `lib/core/utils/backoff.dart` - New pure `computeBackoff(attempt, {initialDelaySeconds, maxDelaySeconds, random})` function
- `test/core/utils/backoff_test.dart` - Unit tests: base case, both capped-attempt cases (exact), determinism with fixed seed, 200-iteration never-exceeds-cap property, custom-cap property
- `lib/core/websocket/websocket_service.dart` - `_scheduleReconnect` now calls `computeBackoff`; dropped now-unused `dart:math` import
- `test/core/websocket/websocket_service_test.dart` - `Exponential backoff calculation` group rewritten to call `computeBackoff` with seeded `Random` and range/exact assertions matching jitter semantics

## Decisions Made
- Jitter ceiling formula: `(base * 0.2).ceil()`, jitter drawn from `[0, ceiling]` inclusive via `random.nextInt(max(1, ceiling + 1))` — documented inline in `backoff.dart` since plan 160-03 will rely on this exact contract.
- Final result is `min(base + jitter, maxDelaySeconds)` — the cap applies twice (once to the base, once to the jittered total) so the returned delay can never exceed `maxDelaySeconds` regardless of jitter draw, directly satisfying threat register item T-160-06.
- Kept `WebSocketService`'s public API and state-machine behavior (`connect`, `disconnect`, `manualReconnect`, `WsConnectionState` transitions) completely unchanged — this was a pure internal refactor.

## Deviations from Plan

None - plan executed exactly as written.

## Issues Encountered

None. Full test suite for both files (22 tests total: 7 in `backoff_test.dart`, 15 in `websocket_service_test.dart`) passes. `dart analyze lib/core/utils/backoff.dart lib/core/websocket/websocket_service.dart` reports zero issues. A broader `flutter analyze` run shows 18 pre-existing errors in unrelated test files (calendar, printing, search feature tests) — these are out of scope per the executor's scope-boundary rule and match STATE.md's already-accepted analyzer drift baseline; none involve files touched by this plan.

## User Setup Required

None - no external service configuration required.

## Next Phase Readiness
- Plan 160-03's `SyncEngine` retry scheduler can now `import 'package:hoomi_app/core/utils/backoff.dart'` and call `computeBackoff` directly with no further changes needed to this file.
- No blockers identified for plans 160-02 through 160-05.

---
*Phase: hoomi_app-160-sync-engine-items-pilot*
*Completed: 2026-07-25*

## Self-Check: PASSED

All created/modified files found on disk; all 5 commit hashes (962d54ac, 7584393a, e68cf8f0, b89f7021, 4cc30b2b) found in git log.
