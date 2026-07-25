---
gsd_state_version: 1.0
milestone: v8.0
milestone_name: Offline Mode + Sync (Complete)
current_phase: 164
current_phase_name: offline-ux-polish-attachment-sync
status: complete
stopped_at: Completed 164-06-PLAN.md
last_updated: "2026-07-25T16:50:00.000Z"
last_activity: 2026-07-25
last_activity_desc: Phase hoomi_app-164 execution complete
progress:
  total_phases: 8
  completed_phases: 8
  total_plans: 34
  completed_plans: 34
  percent: 100
---

# Project State: Hoomi Flutter App

## Project Reference

See: `.planning/PROJECT.md` (updated 2026-07-24)

**Core value:** Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.
**Current focus:** Phase hoomi_app-164 — offline-ux-polish-attachment-sync — COMPLETE. v8.0 milestone is ready for audit / lifecycle completion.

## Current Position

Phase: hoomi_app-164 (offline-ux-polish-attachment-sync) — COMPLETE
Plan: 6 of 6 — COMPLETE
Status: All 6 OFFUX requirements covered. End-to-end integration test (`test/integration/phase164_offline_ux_test.dart`, 12 tests) exercises banner states, offline query parity, single-flight guards, attachment independence + process-restart persistence, background pre-sync, group isolation, and dead-network timeout fallback.
Last activity: 2026-07-25 — Phase hoomi_app-164 execution complete

Progress: [██████████] 100%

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
| Phase 160 P03 | 8min | 2 tasks | 6 files |
| Phase 160 P04 | 12min | 2 tasks | 8 files |
| Phase 160 P05 | 15min | 2 tasks | 4 files |
| Phase 164 P01 | 20min | 1 task | 4 files |
| Phase 164 P04 | 33min | 4 tasks | 10 files |
**Per-Plan Metrics:**

| Plan | Duration | Tasks | Files |
|------|----------|-------|-------|
| Phase 164 P02 | 45min | 1 tasks | 5 files |
| Phase 164 P03 | 35min | 4 tasks | 11 files |
| Phase 164 P05 | 22min | 1 task | 2 files |
| Phase 164 P06 | 8min | 1 task | 2 files |

## Accumulated Context

### Decisions

- v8.0: Decorator pattern (`Cached{Feature}Repository`) per module instead of retrofitting all 27 existing repos directly — gives an incremental checkpoint per module.
- v8.0: Single feature-agnostic `CachedEntities` JSON-blob table under `lib/core/offline/`, not per-feature typed tables — avoids a `core → features` import violation.
- v8.0: `payments`, `subscription_tracker`, `admin` explicitly excluded from offline queuing (user-confirmed scope amendment) — see REQUIREMENTS.md Out of Scope.
- v8.0: LWW + visible marker for general conflicts; additive-merge reserved for physical counters only (filament weight, meter readings) — full CRDT/OT explicitly rejected as disproportionate.
- v8.0: Developer offline testing is part of Phase 157: non-release Settings exposes a persistent force-offline switch that overrides automatic connectivity and is covered by tests.
- Phase 160: computeBackoff caps the final result (base + jitter) at maxDelaySeconds, not just the base - jitter can never push the delay above the cap (T-160-06).
- Phase 160: WS backoff test group now calls computeBackoff directly with a seeded Random and range assertions instead of duplicating the raw formula (VALIDATION.md Wave 0 requirement).
- [Phase 160]: flushOutbox processes every pending entry strictly one at a time under a Completer-based _flushLock; concurrent calls join the in-flight future (SYNCENG-02).
- [Phase 160]: 'kind' payload tag disambiguates PUT vs PATCH in OutboxOperation.update entries; legacy rows default to 'put' for backward compatibility.
- [Phase 160]: SyncReconciler filters composite cache blobs (entityId starts with 'items:') in Dart rather than at the SQL layer — Drift 2.28's NOT LIKE syntax didn't match cleanly.
- [Phase 160]: runSyncPull uses raw dio.get instead of ItemsRepository.fetchItems so the 401/403 swallow can read the status code before the _guard wrapper maps it.
- [Phase 160]: SyncCursors row is written only when collected.isNotEmpty (no sentinel '1970-01-01' marker).
- [Phase 164]: NetworkBanner derives mutually exclusive state from connectivity, SyncEngine lifecycle/error, JSON outbox counts, and attachment counts; retry taps are single-flight.
- [Phase 164 Plan 03]: SyncDiagnosticsScreen reuses the same DiagnosticsRetryGuard as the banner — duplicate taps during an in-flight flush coalesce into one cycle; diagnostics surface is operational only, never exposes payload JSON, auth headers, or secrets.
- [Phase 164 Plan 04]: Attachment uploads persist in a separate group-scoped Drift table; the byte-aware transport boundary stores progress, while the current backend fallback retries whole files and never claims byte-level resume.
- [Phase 164 Plan 05]: runAttachmentResume is the same function WorkManager calls after runSyncPull — defense-in-depth gate checks (force-offline, missing auth, no active group) keep the resume safe even when called directly; always returns true so WorkManager's best-effort contract is honoured.
- [Phase 164]: Offline cached repositories apply local query transforms only after non-cancelled read failures — Preserves online behavior while making cache misses usable offline.
- [Phase 164]: Local cache scans remain active-group scoped and exclude Drift/payload tombstones — Prevents cross-tenant and soft-deleted rows from appearing in offline results.

### Pending Todos

None yet.

### Blockers/Concerns

- BEAUDIT (Phase 157) hard-gates Phases 159-161 detailed design — idempotency-key/client-ID/delta-cursor/tombstone backend support is unresolved as of 2026-07-24; a full-refetch-degradation fallback must be documented wherever the backend can't change.
- Carried forward: v7.7.1 Test Mocks Completion (60 pre-existing runtime test failures) remains open and unscheduled.

## Deferred Items

| Category | Item | Status | Deferred At |
|----------|------|--------|------------|
| Test debt | v7.7.1 MockDio + auth/platform-channel overrides (60 runtime failures) | Open | v7.7 |
| Analyzer drift | +81 info/warning drift vs v7.7 baseline (0 errors) | Accepted | v8.0 |
| Offline writes | `profile`/`settings`/`preferences` edits, scanner barcode-lookup queuing | Deferred to v8.x+ | v8.0 requirements |
| Build tooling | Full build_runner blocked by pre-existing `ExternalFilament.externalId` model error | Open, unrelated to Plan 164-04 | 2026-07-25 |

## Session Continuity

Last session: 2026-07-25T16:50:00.000Z
Stopped at: Completed 164-06-PLAN.md (phase 164 complete; v8.0 milestone ready for audit / lifecycle completion)
Resume file: None
