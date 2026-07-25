---
phase: 161-conflict-resolution-items-pilot
plan: 03
subsystem: offline-conflict-resolver
tags: [resolver, additive-merge, spool, meter-reading, d12]

requires:
  - phase: 161-02
    provides: sealed ConflictResolution + ConflictResolver that the additive tests extend
provides:
  - Dedicated additive-merge test file covering spool /use, /measure, and meter reading paths
  - D-12 guard: missing baseline returns retryNextCycle rather than fabricating one
  - D-13 idempotency-key propagation through the verdict payload
affects:
  - 161-04 (sync engine consults resolvePhysicalCounter on spool/meter outbox rows)

tech-stack:
  added: []
  patterns: [additive-merge math (merged = currentServerValue + (localValue - baselineValue)), idempotency-key carry-through without dedup at the resolver layer]

key-files:
  created:
    - test/core/offline/conflict_resolver_additive_test.dart
  modified: []

key-decisions:
  - "Resolver carries the idempotency key into the verdict but does not dedup; the engine owns dedup (T-161-06)"
  - "The D-12 naive-sum guard test pins that merged != local + server whenever baseline != local — protects against future code drift toward absolute-summing"

patterns-established:
  - "Additive-merge is shape-agnostic: spool /use, spool /measure, and meter reading all flow through resolvePhysicalCounter with the same primitive (double) inputs"

requirements-completed: [CONFLICT-03]

duration: 8 min
completed: 2026-07-25
status: complete
---

# Phase 161 Plan 03: Additive-Merge Resolver Summary

**Dedicated additive-merge test file for spool `/use`, spool `/measure`, and meter reading resolutions — the resolver was extended in plan 161-02; this plan formalizes the D-10..D-13 contract with grouped tests.**

## Performance
- **Duration:** ~8 min
- **Tasks:** 1 (additive test file)
- **Files modified:** 1 created
- **Tests:** 13 new (5 in this file + 7 already in `conflict_resolver_test.dart` from 161-02), 0 regressions (104 offline tests green)

## Accomplishments
- `ConflictResolver.resolvePhysicalCounter` covered for spool `/use` (consumption delta), spool `/measure` (gross reading → derived delta), and meter reading (cumulative vs absolute-summing guard).
- D-12 fallback pinned: null `baselineValue` returns `retryNextCycle()` rather than fabricating a baseline. The resolver stays shape-agnostic; the engine applies the verdict.
- Idempotency key propagation covered: the resolver carries the key into the verdict; dedup is the engine's job (T-161-06).
- Parameterized delta coverage tests both positive and negative deltas across spool and meter contexts.

## Task Commits
1. `test(161-03): additive-merge resolver tests for spool/measure/meter` — `9896a776`

## Files Created/Modified
- `test/core/offline/conflict_resolver_additive_test.dart` — grouped test cases per `161-03-PLAN.md <behavior>` list
- `lib/core/offline/conflict_resolver.dart` — `resolvePhysicalCounter` and `AdditiveMerge` sealed subclass shipped in plan 161-02 (no delta in this plan)

## Decisions Made
- The additive-merge math was implemented in 161-02's `ConflictResolver` to keep the resolver whole in one commit (tested through `conflict_resolver_test.dart`'s `resolvePhysicalCounter` group). Plan 161-03 ships the dedicated test file that breaks the additive cases out by entity type and pins the D-12/D-13 contracts.
- The naive-sum guard test (D-12 anti-pattern) is included so any future "simplification" toward absolute-summing will fail loudly.

## Deviations from Plan
None - plan executed exactly as written.

## Issues Encountered
None.

## Next Phase Readiness
- Plan 161-04 can consult `resolvePhysicalCounter` from `SyncEngine._dispatch` whenever `record.entityType` is `spool_use` / `spool_measure` / `meter_reading`. The engine owns idempotency-key dedup, the resolver does not.
- The Outbox schema does NOT need an extra `baseline_value` column: the engine reads the baseline from the row's `payload` JSON and passes it as a `double` into the resolver. (Plan 161-04 task 1 still adds `baseline_updated_at` / `baseline_deleted` columns for the items path; physical-counter baselines stay inside the payload per D-14's "do not retrofit full offline repos" decision.)
