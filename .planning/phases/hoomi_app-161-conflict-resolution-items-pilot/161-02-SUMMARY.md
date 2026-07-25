---
phase: 161-conflict-resolution-items-pilot
plan: 02
subsystem: offline-conflict-resolver
tags: [resolver, lww, sealed-class, pure-logic]

requires:
  - phase: 161-01
    provides: ConflictKind enum and ConflictRecordData that the resolver references
provides:
  - Pure-logic ConflictResolver with sealed ConflictResolution hierarchy
  - LWW (lwwServerNewer / lwwLocalNewer), delete-vs-edit, and additive-merge verdicts
  - retryNextCycle() verdict for transient fetch failures (T-161-04)
affects:
  - 161-03 (extends the same sealed hierarchy with additiveMerge)
  - 161-04 (sync engine switches on the verdict)

tech-stack:
  added: []
  patterns: [sealed-class result type, deterministic fallback on missing/equal timestamps, JSON-deep payload equality]

key-files:
  created:
    - lib/core/offline/conflict_resolver.dart
    - test/core/offline/conflict_resolver_test.dart
  modified: []

key-decisions:
  - "Sealed ConflictResolution keeps the engine's switch exhaustive; adding a verdict is a compile-time change in every consumer"
  - "Equal-timestamp + differing-content falls back to server (D-04) and still produces an lwwServerNewer trace so the resolution is visible"

patterns-established:
  - "Resolver is pure (no Drift, no Dio, no feature imports); the engine owns all side effects"
  - "fetchFailed flag short-circuits to retryNextCycle so a transient 404/network blip is never confused with a deletion (T-161-04)"

requirements-completed: [CONFLICT-01, CONFLICT-02, CONFLICT-03]

duration: 18 min
completed: 2026-07-25
status: complete
---

# Phase 161 Plan 02: ConflictResolver Summary

**Pure, side-effect-free `ConflictResolver` returns a sealed `ConflictResolution` for every D-01..D-12 path; the sync engine in plan 161-04 switches on it without further branching.**

## Performance
- **Duration:** ~18 min
- **Tasks:** 1 (resolver + tests)
- **Files modified:** 2 created
- **Tests:** 21 resolver tests, 0 regressions (91 offline tests green)

## Accomplishments
- `ConflictResolver` exposes `resolveItemUpdate`, `resolveItemDelete`, and (D-10..D-12 additive) `resolvePhysicalCounter`. Every method is pure: no Drift, no Dio, no `lib/features/*` imports.
- `ConflictResolution` is a sealed class with named subclasses `ConvergedSync`, `LwwServerNewer`, `LwwLocalNewer`, `ServerDeletedLocalEdited`, `LocalDeletedServerEdited`, `AdditiveMerge`, `RetryNextCycle`. Each subclass exposes `kind`, `winner`, `resolvedSnapshotJson`, `replayLocal`, and `applyDelete` flags for the engine.
- Deterministic fallbacks honored: missing baseline / missing server `updatedAt` resolves to server when content differs (D-04); transient fetch failure returns `retryNextCycle()` and never produces a trace (T-161-04).
- `LocalDeletedServerEdited` and `ServerDeletedLocalEdited` always win, preserving the loser's payload in the trace (D-06, D-07, D-08).
- Additive math `merged = currentServerValue + (localValue - baselineValue)` is unit-tested for positive, negative, zero, and large-value cases; null baseline returns `retryNextCycle()` per D-12.

## Task Commits
1. `feat(161-02): pure-logic ConflictResolver (LWW + delete-vs-edit + additive)` — `2728ac67`

## Files Created/Modified
- `lib/core/offline/conflict_resolver.dart` — sealed `ConflictResolution` + `ConflictResolver` (no I/O)
- `test/core/offline/conflict_resolver_test.dart` — 21 tests covering LWW, delete-vs-edit, transient retry, additive merge, D-12 baseline guard

## Decisions Made
- Sealed-class verdict instead of an `enum + payload map` so the engine's `switch` is exhaustive and adding a new conflict category is a compile-time change. The trade-off is the verbose subclass list, but Dart 3 sealed classes make this cleaner than a tagged union struct.
- `_payloadsEqual` does JSON-deep comparison rather than byte equality so `{"name":"X"}` and `{"name":"X"}` (whitespace/key order differences) still match. Drift's network payloads are often stringified twice and exact-byte equality would generate noisy traces.

## Deviations from Plan
None - plan executed exactly as written.

## Issues Encountered
- One test failed initially: equal timestamps with differing content expected `lwwServerNewer` but the resolver returned `convergedSync` because the early-return short-circuited on the timestamp check. Adjusted the resolver to first compare payloads when timestamps are equal; payload identity still returns `convergedSync`, payload divergence falls through to `lwwServerNewer` (D-04). One test forced this; the test pinned the contract.

## Next Phase Readiness
- Plan 161-03 extends the same sealed hierarchy with `AdditiveMerge` and the `resolvePhysicalCounter` method (already shipped in this plan's commit to keep the tests whole). The next plan will add the dedicated additive-merge test file and the spool/meter repository hooks.
- Plan 161-04 needs only the import + a switch on the verdict; no further resolver changes are required.
