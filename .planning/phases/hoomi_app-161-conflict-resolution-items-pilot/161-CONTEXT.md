# Phase 161: Conflict Resolution (Items Pilot) - Context

**Gathered:** 2026-07-25
**Status:** Ready for planning
**Mode:** Autonomous smart-discuss (recommended defaults selected)

<domain>
## Phase Boundary

Phase 161 adds deterministic conflict detection and resolution to the Phase 160 push/pull pipeline. General `items` edits use timestamp-based last-write-wins with visible traceability; delete-vs-edit is a distinct conflict class; printing spool weight primitives and utility meter readings use additive delta semantics.

This phase completes the `items` pilot gate. It does not roll offline CRUD out to additional modules, add CRDT/operational-transform machinery, or build the full sync diagnostics experience reserved for Phase 164. Printing and utilities work is limited to the physical-counter mutation paths required by CONFLICT-03.

</domain>

<decisions>
## Implementation Decisions

### Conflict Detection and LWW
- **D-01:** Every queued item update/delete must retain the server baseline `updatedAt` seen when the local mutation was created, alongside the outbox row's local mutation timestamp. Conflict detection compares the current server version with that baseline before blindly replaying the mutation.
- **D-02:** A changed remote version and a pending local mutation constitute a conflict. The newer of remote `updatedAt` and the queued local mutation timestamp wins.
- **D-03:** If the server is newer, accept the server representation, consume the local mutation as resolved rather than failed, refresh the cache, and create a visible conflict trace. If the local mutation is newer, replay it, cache the authoritative server response, and still create a conflict trace.
- **D-04:** Equal, missing, or unparseable timestamps with differing content resolve to the server. This deterministic fallback avoids an unannounced client overwrite and always records a trace.
- **D-05:** Matching baseline/current timestamps or identical content are ordinary sync, not conflicts. Do not create noisy conflict records for converged data.

### Delete-vs-Edit
- **D-06:** Delete wins over edit in both directions, but the losing edit is preserved in the conflict trace. This prevents silent resurrection while keeping the discarded values reviewable.
- **D-07:** A confirmed server 404/missing row while a local edit is pending is a `server_deleted_local_edited` conflict. Soft-delete the local cache row, resolve the outbox row, and retain the local edit payload in the trace.
- **D-08:** A pending local delete against a remotely edited item is a `local_deleted_server_edited` conflict. Apply the delete, retain the server snapshot in the trace, and never hide that newer server content existed.
- **D-09:** Local and server both deleted is convergence, not a conflict. A transient fetch/network failure must never be interpreted as a server deletion.

### Additive Physical Counters
- **D-10:** Additive merge operates on deltas, never by summing absolute totals. The resolver computes `merged = currentServerValue + localDelta` and records both inputs and the result.
- **D-11:** Printing `/use` already carries a consumption delta and must replay that delta exactly once per outbox operation. `/measure` must snapshot the baseline needed to derive its local consumption delta; concurrent server consumption plus that derived local delta are both retained instead of replaying an absolute total that overwrites one side.
- **D-12:** Utility meter reading creates are immutable events: distinct local and server readings both survive. For a conflict on the same logical reading, apply the local change relative to its captured baseline (`localDelta = localValue - baselineValue`) to the current server value. Never sum two absolute cumulative readings.
- **D-13:** Stable operation identity/idempotency keys de-duplicate additive application so a retry cannot add the same delta twice in client state. The backend audit's lack of server idempotency remains a known transport limitation and must be covered by explicit retry/conflict tests rather than hidden.
- **D-14:** Add only the shared outbox/resolver integration required for spool `/use`, spool `/measure`, and meter-reading mutations. Do not retrofit complete offline repositories or UI flows for Printing or Utilities in this phase.

### Persistent Reviewable Trace
- **D-15:** Add one feature-agnostic, group-scoped persistent conflict-record store under `lib/core/offline/`; do not embed conflict metadata into feature model JSON or create per-feature conflict tables. — **Reversibility:** one-way — introducing the store requires a Drift schema migration and preserved migration compatibility.
- **D-16:** Each trace stores conflict kind, group/entity identity, winner, local snapshot or delta, server snapshot or delta, resolved snapshot/value, resolution timestamp, source outbox operation/idempotency key, and review timestamp. Snapshots support a human-readable changed-fields view; raw JSON is not the user-facing presentation.
- **D-17:** Unreviewed item conflicts show a compact `Conflict resolved` marker on surviving item rows/details. The Items screen also shows an unreviewed-conflict banner/count opening a small review sheet so delete-winning conflicts remain accessible even when the item no longer exists.
- **D-18:** Reviewing a trace sets `reviewedAt` and clears its attention marker, but does not delete the record. Phase 164 may reuse these records in sync diagnostics.
- **D-19:** Resolution writes, cache/outbox transitions, and conflict trace insertion must be atomic where they share the local database, then notify existing local-mutation/invalidation paths so visible state updates without restart.

### Verification Contract
- **D-20:** Tests must cover server-newer and local-newer LWW, deterministic timestamp fallback, both delete-vs-edit directions, both-deleted convergence, `/use` and `/measure` concurrent deltas, cumulative meter values without absolute-value summing, retry de-duplication, group isolation, persistent review state, and migration from the current schema with a non-empty outbox fixture.

### Claude's Discretion
- Exact class/widget names and the compact marker's placement within existing item list/detail components.
- The human-readable wording and field-diff formatting, following existing localization and design-system conventions.
- Whether snapshots are stored as separate JSON columns or one structured JSON payload, provided the required query fields remain first-class and group-scoped.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Scope and Requirements
- `.planning/ROADMAP.md` § Phase 161 — phase goal, dependency, and four success criteria.
- `.planning/REQUIREMENTS.md` § CONFLICT — CONFLICT-01 through CONFLICT-04 and the explicit rejection of full CRDT/OT machinery.
- `.planning/PROJECT.md` § Current Milestone v8.0 — offline/sync target architecture and project constraints.
- `.planning/STATE.md` § Accumulated Context — carried-forward LWW, additive-counter, and Phase 160 decisions.

### Prior Offline/Sync Decisions
- `.planning/phases/hoomi_app-160-sync-engine-items-pilot/160-CONTEXT.md` — push-before-pull ordering, full-refetch fallback, and Phase 161 boundary.
- `.planning/phases/hoomi_app-160-sync-engine-items-pilot/160-PATTERNS.md` — established SyncEngine, reconciler, outbox, Drift, and provider integration patterns.
- `.planning/phases/hoomi_app-157-persistence-foundation-backend-dependency-audit/157-BACKEND-AUDIT.md` — no server tombstones/idempotency/delta cursors; partial `updated_at` support; Phase 161 missing-on-server fallback.

### Existing Implementation
- `lib/core/offline/sync_engine.dart` — serialized outbox dispatch, error classification, push/pull ordering, and current pending-row exclusion.
- `lib/core/offline/sync_reconciler.dart` — group-scoped item cache reconciliation and soft-delete behavior.
- `lib/core/offline/outbox_controller.dart` — durable FIFO mutation records, timestamps, status, and idempotency keys.
- `lib/core/offline/hoomi_offline_database.dart` — current feature-agnostic schema and migration baseline.
- `lib/features/items/data/items_repository.dart` — item write endpoints and authoritative response models.
- `lib/features/items/data/cached_items_repository.dart` — optimistic item mutations, cache writes, and local mutation events.
- `lib/features/printing/data/printing_repository.dart` — atomic spool `/use` and `/measure` contracts.
- `lib/features/printing/models/printing_models.dart` — spool delta and gross-measurement request shapes.
- `lib/features/utilities/data/utilities_repository.dart` — meter-reading create/patch/delete contracts.
- `lib/features/utilities/models/utilities_models.dart` — cumulative/delta reading values and timestamps.

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `SyncEngine.flushOutbox()` and `_dispatch()`: single serialized choke point where pre-dispatch conflict checks and resolution outcomes can be integrated once.
- `SyncReconciler`: existing group-scoped cache upsert/soft-delete service; extend rather than create a competing reconciliation path.
- `OutboxController`: already persists mutation time, operation identity, payload, attempts, and status; baseline metadata can travel with the existing payload/record.
- `CachedEntities.deleted`: supports delete-winning item resolution without immediate hard deletion.
- `LocalMutationEvent` and existing invalidation flows: refresh item UI after a resolution is committed.
- Printing atomic `/use` and `/measure` methods plus utilities reading DTOs: narrow physical-counter surfaces required by CONFLICT-03.

### Established Patterns
- Core offline storage is feature-agnostic, JSON-based, and always scoped by `group_id`.
- Push is serialized and happens before pull; concurrent conflict logic must preserve that ordering and shared lock.
- Backend lacks delta cursors and tombstones, so current sync uses full refetch and infers a confirmed missing server item as deletion.
- `updatedAt` is the only available general version marker; item update request bodies do not currently carry a baseline version.
- Drift migrations must preserve populated outbox data.

### Integration Points
- Enqueue paths in `CachedItemsRepository.updateItem`, `patchItem`, and `deleteItem` capture the baseline used by the resolver.
- `SyncEngine` resolves pending mutation vs current server state before dispatch and finalizes outbox/cache/trace state.
- `SyncReconciler` must stop merely excluding all pending IDs and instead route changed pending rows through conflict resolution.
- Items list/detail surfaces consume unreviewed conflict records for markers; an Items-level review sheet covers deleted entities.
- The shared resolver accepts printing and utilities delta operations without expanding their complete repositories into the items pilot.

</code_context>

<specifics>
## Specific Ideas

- Prefer one explicit resolution record over scattered booleans such as `hadConflict` on cached entities.
- A user should be able to answer: what conflicted, which side won, what values differed, and when it was resolved.
- Delete-winning behavior is deliberately conservative: no automatic resurrection, with the edit snapshot retained for review.
- Additive merge means preserving independent physical events; cumulative readings must be converted to deltas before combination.

</specifics>

<deferred>
## Deferred Ideas

- Full sync diagnostics/history screen, retry controls, and app-wide sync-state UX — Phase 164.
- Conflict UI and offline CRUD rollout for modules beyond items and the three required physical-counter paths — later rollout phases.
- Backend idempotency keys, tombstones, monotonic versions, and delta cursors — backend work outside this Flutter milestone.
- CRDT/operational-transform or per-field interactive merge UI — explicitly out of scope.

</deferred>

---

*Phase: 161-conflict-resolution-items-pilot*
*Context gathered: 2026-07-25*
