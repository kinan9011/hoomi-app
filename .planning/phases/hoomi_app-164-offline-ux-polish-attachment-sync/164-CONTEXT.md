# Phase 164: Offline UX Polish + Attachment Sync - Context

**Gathered:** 2026-07-25
**Status:** Ready for planning
**Mode:** Autonomous smart-discuss (requirements and recommended defaults selected)

<domain>
## Phase Boundary

Phase 164 completes v8.0 by making the offline infrastructure from Phases 157-163 understandable and dependable to users. It adds one app-wide four-state network/sync banner, preserves the existing online search/filter/sort UI against cached data, adds manual full resync and diagnostics, moves photos and attachments to an independent resumable upload pipeline, extends WorkManager pre-sync to keep caches warm, and bounds dead-network waits so every screen reaches cached content or a clear offline state.

This phase does not alter conflict semantics, add new offline modules, make payments/subscriptions/admin available offline, or require backend features ruled unavailable by the Phase 157 audit.

</domain>

<decisions>
## Implementation Decisions

### App-wide Sync Feedback
- **D-01:** Extend the existing `NetworkBanner` at the app root rather than adding per-screen banners. It remains visible across all main screens and derives one state from connectivity, `SyncEngine.state`, pending outbox/upload counts, and the latest sync error.
- **D-02:** The mutually exclusive presentation states are: `offlineViewingCache` when offline with no pending local work; `offlinePendingChanges` when offline with pending JSON mutations or attachments; `syncing` only while push, pull, or attachment work is actively progressing; and `syncError` after a bounded attempt fails. Idle online state hides the banner.
- **D-03:** Syncing must always terminate into hidden/idle or sync-error. No indeterminate spinner survives a completed, timed-out, or failed attempt. The banner uses existing design-system colors, compact height, localized copy, and accessible semantics.
- **D-04:** Attachment progress is shown in the same banner while active (`uploaded/total` or determinate progress), but attachment failure never changes JSON outbox ordering or blocks JSON sync.

### Offline Search, Filter, and Sort
- **D-05:** Existing screen controls and query models remain unchanged online and offline. Cached repository reads apply the same search text, filters, and sort ordering locally; no separate offline search UI is introduced.
- **D-06:** Search/filter/sort operate only over previously cached rows for the active group, excluding soft-deleted rows. Empty filtered results use existing empty states while the app-wide banner explains offline status.

### Manual Resync and Diagnostics
- **D-07:** Add a manual resync action in the banner error/pending affordance and a dedicated diagnostics screen reachable from it and Settings. Manual resync runs the existing push-before-pull cycle plus the independent attachment queue, with a single-flight guard.
- **D-08:** Diagnostics show current connectivity and engine state, last successful sync, last error with retryability, pending/failed JSON mutations, pending/failed attachments with progress, and per-module cache/sync timestamps. They expose retry-all and retry-one-failed-item actions where safe.
- **D-09:** Diagnostics are operational, not a raw-log viewer: human-readable entity/module labels and failure summaries are shown; payload JSON, auth data, and secrets are never displayed.

### Resumable Attachment Pipeline
- **D-10:** Add a separate Drift-backed attachment upload queue and controller under `lib/core/offline/`; attachments never enter `OutboxEntries`. — **Reversibility:** one-way — persistence requires a schema migration whose data must survive upgrades.
- **D-11:** Each queued upload persists group/session identity, local file reference, target entity, byte size, uploaded offset or completed chunk set, retry count, status, and stable upload identity. Resume starts from persisted progress after process death or reconnect.
- **D-12:** Use backend-supported chunk semantics discovered during implementation. If the API lacks chunk/range support, persist file-level progress and retry the whole file without pretending byte-level resume exists; JSON mutations still remain independent.
- **D-13:** Uploads retry transient failures with bounded exponential backoff, mark permanent failures for explicit retry, and process with conservative concurrency. Missing local files become visible permanent diagnostics failures rather than blocking other uploads.
- **D-14:** JSON mutations needed to create/identify an attachment's parent may be modeled as an explicit dependency, but the attachment worker never holds the JSON outbox flush lock. Unrelated JSON mutations continue immediately.

### Background Pre-sync and Dead-network Bounds
- **D-15:** Extend the existing WorkManager sync task; do not create a competing scheduler. In its isolate it performs authenticated, group-scoped cache pulls and then resumes eligible attachment uploads, honoring force-offline and platform constraints.
- **D-16:** Background work remains best-effort and returns cleanly for missing auth/group, offline state, or expired sessions. It updates persisted diagnostics timestamps/errors for the foreground UI.
- **D-17:** All foreground network refreshes use finite connect/receive timeouts and cache-first behavior. A dead network cannot hold a screen loading indefinitely; cached content wins immediately, and cache misses resolve to an existing empty/offline/requires-connection state.

### Verification
- **D-18:** Tests cover all four banner states and spinner termination, offline search/filter/sort parity, manual single-flight resync and diagnostics retry, attachment independence/resume/retry/process-restart persistence, WorkManager pre-sync, group isolation, and dead-network timeout fallback.

### Claude's Discretion
- Exact banner iconography, color-token mapping, animation duration, diagnostic row layout, attachment chunk size, and bounded upload concurrency, following existing design-system and backend contracts.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Scope and Requirements
- `.planning/ROADMAP.md` § Phase 164 — phase goal, dependencies, and success criteria.
- `.planning/REQUIREMENTS.md` § OFFUX — OFFUX-01 through OFFUX-06 and traceability.
- `.planning/PROJECT.md` § Current Milestone v8.0 — offline target architecture and constraints.
- `.planning/STATE.md` § Accumulated Context — prior offline decisions and known debt.

### Prior Offline Decisions
- `.planning/phases/hoomi_app-157-persistence-foundation-backend-dependency-audit/157-BACKEND-AUDIT.md` — backend capability limits governing resumability and sync fallback.
- `.planning/phases/hoomi_app-160-sync-engine-items-pilot/160-CONTEXT.md` — push-before-pull, retries, WorkManager, and full-refetch behavior.
- `.planning/phases/hoomi_app-161-conflict-resolution-items-pilot/161-CONTEXT.md` — persistent conflict records reused by diagnostics.
- `.planning/phases/hoomi_app-162-tier-1-read-rollout-online-only-decision/162-CONTEXT.md` — cached-read and online-only screen behavior.
- `.planning/phases/hoomi_app-163-tier-2-write-sync-rollout/163-CONTEXT.md` — app-wide pending state and generalized module sync.

### Existing Implementation
- `lib/core/network/network_banner.dart` — existing app-wide banner to extend.
- `lib/app.dart` — root `NetworkBanner` integration.
- `lib/core/offline/sync_engine.dart` — lifecycle state, serialized JSON outbox flush, pull coordination, and retry behavior.
- `lib/core/offline/sync_engine_provider.dart` — foreground engine wiring.
- `lib/core/offline/outbox_controller.dart` — JSON mutation queue that attachments must remain separate from.
- `lib/core/offline/hoomi_offline_database.dart` — Drift schema and migration baseline.
- `lib/core/offline/conflict_record_store.dart` — persistent conflict information for diagnostics.
- `lib/background/background_tasks.dart` — existing WorkManager dispatcher and pre-sync task.
- `lib/core/network/connectivity_service.dart` — connectivity source of truth.
- `lib/core/offline/requires_connection_screen.dart` — bounded offline fallback for online-only screens.
- `lib/l10n/app_en.arb` — English localization source.

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `NetworkBanner`: already wraps the entire router, so one extension covers all main screens.
- `SyncEngine.state`: existing observable idle/flushing/pulling/error lifecycle; enrich rather than replace it.
- `OutboxController`: pending/failed persisted status provides JSON diagnostics counts.
- `AppDatabase`: feature-agnostic Drift foundation suitable for a separate attachment queue table.
- `runSyncPull` and `callbackDispatcher`: testable core plus WorkManager isolate pattern for background pre-sync.
- Existing cached repositories: cache-first reads are the base for local search/filter/sort and dead-network fallback.

### Established Patterns
- Riverpod StateNotifier/providers, GoRouter, ARB localization, and feature-first UI with shared core infrastructure.
- Group/session identity is captured at enqueue time; all diagnostics and uploads must remain group-scoped.
- Push is serialized before pull, while transient failures use bounded backoff.
- Backend lacks general delta cursors, tombstones, and server idempotency; do not imply stronger guarantees than available.

### Integration Points
- Extend `NetworkBanner` and its providers at the app root.
- Add diagnostics route and Settings/banner navigation entry.
- Add attachment queue schema/controller/worker without modifying `OutboxEntries` semantics.
- Extend foreground sync orchestration and `background_tasks.dart` while preserving independent locks.
- Apply local query transforms in cached repository paths already used by existing screens.

</code_context>

<specifics>
## Specific Ideas

- The banner must communicate the difference between merely reading cache and having unsynced user work.
- Manual retry should produce immediate, determinate feedback and never launch duplicate sync cycles.
- Diagnostics should answer “what is waiting, what failed, and when did sync last work?” without exposing raw payloads.
- Attachment progress survives app restart; attachment trouble cannot stall ordinary edits.

</specifics>

<deferred>
## Deferred Ideas

- Backend chunk-upload, tombstone, idempotency, or delta-cursor changes remain outside this Flutter phase.
- Making payments, subscription tracking, or admin available offline remains out of scope.
- Rich raw sync logs/export and user-authored conflict merge tools are future work.

</deferred>

---

*Phase: 164-offline-ux-polish-attachment-sync*
*Context gathered: 2026-07-25*
