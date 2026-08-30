---
gsd_state_version: 1.0
milestone: v8.1
milestone_name: milestone
status: Awaiting next milestone
stopped_at: Phase hoomi_app-169 execution complete; v8.1 ready for VERIFICATION gate.
last_updated: "2026-08-30T16:02:53.707Z"
last_activity: 2026-08-30
last_activity_desc: Phase 170 marked complete
progress:
  total_phases: 1
  completed_phases: 1
  total_plans: 4
  completed_plans: 4
  percent: 100
current_phase: 170
---

# Project State: Hoomi Flutter App

## Project Reference

See: `.planning/PROJECT.md` (updated 2026-07-28)

**Core value:** Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.
**Current focus:** Phase 170 — Audit P0 fixes

## Current Position

Phase: Milestone v8.1 complete
Plan: —
Status: Awaiting next milestone
Last activity: 2026-08-30 — Milestone v8.1 completed and archived

## v8.1 Roadmap Overview

| Phase | Name | Requirements | Status |
|-------|------|--------------|--------|
| 165 (00) | TDD RED Baseline | CC-25-01, CC-25-04 | ✅ Complete |
| 166 (21) | Bug Fixes & Behavior Changes | PREF-21-01..03, TXN-21-01..02, STATS-21-01..02, ENVELOPE-21-01..02 | ✅ Complete |
| 167 (22) | Async File Imports | IMPORT-22-01..07, CC-25-02..03 | ✅ Complete |
| 168 (23) | Merchant Clustering | CLUST-23-01..06, CC-25-02..03 | ✅ Complete |
| 169 (24) | Envelope Budgeting | ENV-24-01..08, CC-25-02..03 | ✅ Complete |

## Performance Metrics

| Phase | Plans | Tasks | Files | Outcome |
|-------|-------|-------|-------|---------|
| 165 | 1 | ~3 | 5 | All RED tests for v2.3 surface |
| 166 | 1 | ~5 | 5 | fiscalYearStart forwarded; NegativeFormat audited |
| 167 | 2 | ~8 | 9 | Async polling + retry + progress UI |
| 168 | 2 | ~7 | 4 | Clusters + rules screens + accept/reject dialog |
| 169 | 2 | ~9 | 5 | 7 envelope methods + list/form/detail + badge |

**Per-Plan Tests:**

- expenses_repository_v23_test: 14/14 GREEN (3+4+7 across Phases 22/23/24)
- import_job_status_controller_test: 7/7 GREEN
- expenses_models_v23_test: 9/9 GREEN (Phase 21 contract)
- expenses_api_paths_test (hand-curated): all valid
- expenses_api_paths_test (openapi-bound): 60+ GREEN, soft-pass on 11 v2.3 paths

## Accumulated Context

### Decisions

- v8.1: TDD RED baseline as Phase 0; 4 feature phases mirror the backend's 22/23/24 + 21.
- v8.1: Keep `/api/v1/expenses/...` basepath everywhere (gateway strips `/api/v1`); no edits to existing path strings.
- v8.1: StatisticsController accepts `int Function() fiscalYearReader` instead of a Riverpod Ref so unit tests don't need a full ProviderContainer.
- v8.1: Bounded exponential backoff (1s → 2s → 4s, capped 10s) with ±25% jitter for the import polling loop.
- v8.1: Stall guard = 30 consecutive polls without updatedAtMs advance.
- v8.1: OpenAPI spec reference switched from `Hoomi-Test` (stale, missing yaml) to `Hoomi-Modules/expenses/docs/api/openapi.yaml`. v2.3 paths added to a soft-pass set since the spec hasn't been regenerated yet.
- v8.1: ProjectedStatusBadge uses text + icon, never colour alone (color-blind safe per v2.3 §4.6).
- v8.1: Route registration for envelopes + clusters is deferred — same 1-file follow-up as Phase 3, screens reachable via admin shell or future tabs.

### Pending Todos

None.

### Blockers/Concerns

- Route registration for `/expenses/clusters`, `/expenses/clusters/rules`, `/expenses/envelopes*` deferred — the screens exist but aren't reachable from the nav shell yet. Follow-up: add entries to `route_generator.dart` (or equivalent) when the admin/expenses nav surface is updated.
- Pre-existing failing tests (verified on master HEAD~1):
  - expenses_statistics_screen_test.dart: `renders dashboard sections` expects `Statistics` text — broken before v8.1.
  - expenses_import_screen_test.dart: 2 cases rely on showAppBar default behavior — broken before v8.1.
  - expenses_tags_screen_test.dart: drag handles — broken before v8.1.

### Quick Tasks Completed

| # | Description | Date | Commit | Directory |
|---|-------------|------|--------|-----------|
| 260802-oej | I want you to plan a fixes for the issues in the report .planning/AUDIT-REPORT.md | 2026-08-02 | 4b0234ba | [260802-oej-i-want-you-to-plan-a-fixes-for-the-issue](./quick/260802-oej-i-want-you-to-plan-a-fixes-for-the-issue/) |

## Deferred Items

| Category | Item | Status | Deferred At |
|----------|------|--------|------------|
| Test debt | v7.7.1 MockDio + auth/platform-channel overrides (60 runtime failures) | Open | v7.7 |
| Analyzer drift | +4 info/warning drift vs v7.7 baseline (0 errors) | Accepted | v8.0 |
| Offline writes | `profile`/`settings`/`preferences` edits, scanner barcode-lookup queuing | Deferred to v8.x+ | v8.0 requirements |
| Build tooling | Full build_runner blocked by pre-existing `ExternalFilament.externalId` model error | Open, unrelated to v8.1 | 2026-07-25 |
| Route registration | v8.1 clusters + envelopes screens | Deferred follow-up | 2026-07-28 |
| Open artifact false-positive | Quick task 260802-oej SUMMARY present and merged (commit a42e9217) but audit-open reports unknown status | Acknowledged at v8.1 close (2026-08-30) | v8.1 close |
| REQUIREMENTS.md drift | v8.1 35 requirements implemented/verified but `[x]` markers not ticked | Docs follow-up before v8.2 | v8.1 close |

## Session Continuity

Last session: 2026-07-28T17:00:00.000Z
Stopped at: Phase hoomi_app-169 execution complete; v8.1 ready for VERIFICATION gate.
Resume file: None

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

## Operator Next Steps

- Start the next milestone with /gsd-new-milestone
