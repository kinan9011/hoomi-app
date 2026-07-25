---
gsd_state_version: 1.0
milestone: v8.0
milestone_name: Offline Mode + Sync
current_phase: 160
current_phase_name: sync-engine-items-pilot
status: executing
stopped_at: Completed 160-02-PLAN.md
last_updated: "2026-07-25T00:29:49.513Z"
last_activity: 2026-07-25
last_activity_desc: Phase hoomi_app-160 execution started
progress:
  total_phases: 8
  completed_phases: 3
  total_plans: 13
  completed_plans: 10
  percent: 38
---

# Project State: Hoomi Flutter App

## Project Reference

See: `.planning/PROJECT.md` (updated 2026-07-24)

**Core value:** Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.
**Current focus:** Phase hoomi_app-160 — sync-engine-items-pilot

## Current Position

Phase: hoomi_app-160 (sync-engine-items-pilot) — EXECUTING
Plan: 3 of 5
Status: Executing Phase hoomi_app-160
Last activity: 2026-07-25 — Phase hoomi_app-160 execution started

Progress: [███████░░░] 69%

## v8.0 Roadmap Overview

| Phase | Name | Requirements |
|-------|------|--------------|
| 157 | Persistence Foundation + Backend-Dependency Audit | BEAUDIT-01..06, PERSIST-01..04, DEVTEST-01..03 |
| 158 | Cache-Aware Reads (Items Pilot) | OFFREAD-01..04 |
| 159 | Client IDs + Outbox (Items Pilot) | OUTBOX-01..08 |
| 160 | Sync Engine (Items Pilot) | SYNCENG-01..05 |
| 161 | Conflict Resolution (Items Pilot) | CONFLICT-01..04 |
| 162 | Tier 1 Read Rollout + Online-Only Decision | OFFREAD-05/06, ROLLOUT-03/04 |
| 163 | Tier 2 Write+Sync Rollout | ROLLOUT-01/02 |
| 164 | Offline UX Polish + Attachment Sync | OFFUX-01..06 |

**Gate:** Phases 158-161 must all pass their success criteria on `items` before Phase 162 rollout begins — explicit checkpoint per research, not a soft recommendation.

## Performance Metrics

| Phase-Plan | Duration | Tasks | Files |
|------------|----------|-------|-------|
| Phase 160 P01 | 4min | 2 tasks | 4 files |
| Phase 160 P02 | 9min | 2 tasks | 8 files |

## Accumulated Context

### Decisions

- v8.0: Decorator pattern (`Cached{Feature}Repository`) per module instead of retrofitting all 27 existing repos directly — gives an incremental checkpoint per module.
- v8.0: Single feature-agnostic `CachedEntities` JSON-blob table under `lib/core/offline/`, not per-feature typed tables — avoids a `core → features` import violation.
- v8.0: `payments`, `subscription_tracker`, `admin` explicitly excluded from offline queuing (user-confirmed scope amendment) — see REQUIREMENTS.md Out of Scope.
- v8.0: LWW + visible marker for general conflicts; additive-merge reserved for physical counters only (filament weight, meter readings) — full CRDT/OT explicitly rejected as disproportionate.
- v8.0: Developer offline testing is part of Phase 157: non-release Settings exposes a persistent force-offline switch that overrides automatic connectivity and is covered by tests.
- Phase 160: computeBackoff caps the final result (base + jitter) at maxDelaySeconds, not just the base - jitter can never push the delay above the cap (T-160-06).
- Phase 160: WS backoff test group now calls computeBackoff directly with a seeded Random and range assertions instead of duplicating the raw formula (VALIDATION.md Wave 0 requirement).
- [Phase ?]: Phase 160-02: flushOutbox() dispatches only the single oldest pending entry per call in this plan (one entry, one Dio call) — the full multi-entry loop + Completer _flushLock is plan 160-03's explicit scope.
- [Phase ?]: Phase 160-02: OutboxController.markSynced added in Task 1 (not Task 2) since SyncEngine.flushOutbox() itself calls it — a Rule 3 blocking-dependency reorder, not a scope change.

### Pending Todos

None yet.

### Blockers/Concerns

- BEAUDIT (Phase 157) hard-gates Phases 159-161 detailed design — idempotency-key/client-ID/delta-cursor/tombstone backend support is unresolved as of 2026-07-24; a full-refetch-degradation fallback must be documented wherever the backend can't change.
- Carried forward: v7.7.1 Test Mocks Completion (60 pre-existing runtime test failures) remains open and unscheduled.

## Deferred Items

| Category | Item | Status | Deferred At |
|----------|------|--------|-------------|
| Test debt | v7.7.1 MockDio + auth/platform-channel overrides (60 runtime failures) | Open | v7.7 |
| Analyzer drift | +81 info/warning drift vs v7.7 baseline (0 errors) | Accepted | v7.8 |
| Offline writes | `profile`/`settings`/`preferences` edits, scanner barcode-lookup queuing | Deferred to v8.x+ | v8.0 requirements |

## Session Continuity

Last session: 2026-07-25T00:29:49.507Z
Stopped at: Completed 160-02-PLAN.md
Resume file: None
