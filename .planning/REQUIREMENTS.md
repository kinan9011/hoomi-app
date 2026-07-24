# Requirements: Hoomi Flutter App — v8.0 Offline Mode + Sync

**Defined:** 2026-07-24
**Core Value:** Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.
**Research:** `.planning/research/SUMMARY.md`, `STACK.md`, `FEATURES.md`, `ARCHITECTURE.md`, `PITFALLS.md`
**Scope doc:** `/home/kinan/.claude/plans/i-want-you-to-harmonic-mountain.md`

---

## v8.0 Requirements

Offline mode + bidirectional sync, piloted end-to-end on `items` before rolling out tier-by-tier across the rest of the app's 29 feature modules.

### BEAUDIT — Backend-Dependency Audit

- [ ] **BEAUDIT-01**: Audit confirms whether the backend supports idempotency keys on write endpoints (required for safe outbox replay)
- [ ] **BEAUDIT-02**: Audit confirms whether the backend accepts client-provided entity IDs, or returns an ID-mapping on create
- [ ] **BEAUDIT-03**: Audit confirms whether the backend exposes delta-fetch (`updated_since`/cursor) on list endpoints
- [ ] **BEAUDIT-04**: Audit confirms whether the backend exposes tombstones/soft-delete so deletes propagate on pull
- [ ] **BEAUDIT-05**: Audit confirms whether the backend exposes version/`updated_at` fields for conflict detection
- [ ] **BEAUDIT-06**: A full-refetch-degradation fallback is documented for any backend capability found unsupported

### PERSIST — Local Persistence Foundation

- [ ] **PERSIST-01**: App has a persistent local datastore (Drift/SQLite) that survives app restart
- [ ] **PERSIST-02**: Local schema supports non-destructive migrations, verified against a test harness that includes populated/non-empty outbox fixtures
- [ ] **PERSIST-03**: Every local table is scoped by `group_id` (tenant) from its first migration
- [ ] **PERSIST-04**: Local storage lives under `lib/core/offline/` as a feature-agnostic schema that never imports a feature's `@freezed` model

### OFFREAD — Offline-First Reads

- [ ] **OFFREAD-01**: User can browse previously-viewed item lists/details with no network connection
- [ ] **OFFREAD-02**: Cached reads refresh in the background when connectivity returns, without blocking the UI
- [ ] **OFFREAD-03**: Switching the active group/tenant shows only that group's cached data, never stale cross-tenant data
- [ ] **OFFREAD-04**: Cache-aware read path is proven end-to-end on `items` before any other module adopts it
- [ ] **OFFREAD-05**: Cache-aware reads extend to the rest of Tier 1 (`locations`, `tags`, `food`, `supplies`, `shopping`, `expenses`)
- [ ] **OFFREAD-06**: `dashboard` and `reports` show the last-cached result read-only with a visible "as of [time]" staleness marker when offline

### OUTBOX — Client IDs + Mutation Queue

- [ ] **OUTBOX-01**: User can create an entity while offline and it gets a stable client-generated ID immediately
- [ ] **OUTBOX-02**: Client-generated IDs are namespaced distinctly from server IDs and never collide with them
- [ ] **OUTBOX-03**: An entity created offline is blocked from QR/label export, print, or deep-link sharing until it is server-reconciled
- [ ] **OUTBOX-04**: Offline create/edit/delete mutations are recorded in a persistent, ordered outbox queue that survives app restart
- [ ] **OUTBOX-05**: Each outbox entry snapshots the active `group_id` and session identity at the moment it is queued, not at replay time
- [ ] **OUTBOX-06**: Each outbox entry carries a stable idempotency key so a retried replay cannot create a duplicate server record
- [ ] **OUTBOX-07**: Offline mutations apply optimistically to local state immediately, with a visible per-entity pending-sync indicator
- [ ] **OUTBOX-08**: Optimistic local mutations notify dependent screens/controllers via an event bus, added alongside (not replacing) the existing WebSocket invalidate+refetch behavior until proven

### SYNCENG — Sync Engine

- [ ] **SYNCENG-01**: Pending outbox entries automatically push to the server as soon as connectivity returns, with no manual action required
- [ ] **SYNCENG-02**: Outbox flush is serialized (not concurrent) to avoid racing the existing 401 token-refresh interceptor
- [ ] **SYNCENG-03**: Sync retry reuses the same exponential-backoff pattern as the existing WebSocket reconnect logic
- [ ] **SYNCENG-04**: A background task (WorkManager) periodically pulls deltas so cached data is fresh even before the app is opened
- [ ] **SYNCENG-05**: Sync engine pulls server-side changes (delta cursor, or full refetch if the backend can't support cursors) and reconciles them into the local cache

### CONFLICT — Conflict Resolution

- [ ] **CONFLICT-01**: When sync detects a conflicting server-side change, the app resolves it (default last-write-wins) and visibly marks the affected entity so the user knows a conflict occurred
- [ ] **CONFLICT-02**: Delete-vs-edit conflicts are handled as a distinct case, never silently discarding either side
- [ ] **CONFLICT-03**: Filament-weight primitives (printing `/use`, `/measure`) and utility meter readings use additive-merge (sum deltas) conflict resolution instead of overwrite-based last-write-wins
- [ ] **CONFLICT-04**: No conflict is ever auto-resolved without a visible, user-reviewable indicator

### ROLLOUT — Tiered Module Rollout

- [ ] **ROLLOUT-01**: Offline read+write+sync rolls out to Tier 2 modules (`maintenance`, `calendar`, `recipes`, `templates`) only after Tier 1 is proven stable
- [ ] **ROLLOUT-02**: Calendar recurrence expansion computed locally matches server rules exactly (no duplicate/missing recurring events)
- [ ] **ROLLOUT-03**: `payments`, `subscription_tracker`, and `admin` remain explicitly online-only, with a clear "requires connection" message instead of silent failure
- [ ] **ROLLOUT-04**: `reports` regeneration (not viewing) requires connectivity; viewing a cached report works offline

### OFFUX — Offline UX & Differentiators

- [ ] **OFFUX-01**: Connectivity/sync state is clearly distinguished in the UI (offline-viewing-cache / offline-with-pending-changes / syncing / sync-error), extending the existing `network_banner`
- [ ] **OFFUX-02**: User can search/filter/sort previously-cached data fully offline
- [ ] **OFFUX-03**: User can manually trigger a full resync and view a sync-diagnostics screen (pending items, last successful sync, retry failed items)
- [ ] **OFFUX-04**: Attachment/photo sync runs on a separate resumable upload pipeline, never blocking or blocked by the JSON mutation outbox
- [ ] **OFFUX-05**: No screen waits indefinitely on a dead network without falling back to cached data or a clear offline message
- [ ] **OFFUX-06**: Background pre-sync via WorkManager keeps the cache warm even when the app hasn't been opened recently

## Future Requirements (v8.x+ — deferred, not in this roadmap)

### Low-Priority Offline Writes

- **ACCTOFF-01**: `profile`, `settings`, `preferences` support offline edits — low value, fold in mechanically once the Tier 1 pattern is mature
- **SCANOFF-01**: `scanner`'s "add via external barcode database" queues the lookup for when back online, instead of requiring connectivity upfront

## Out of Scope

Explicitly excluded — flagged during requirements definition as a scope amendment against the milestone's original "all 29 modules" framing, confirmed by the user.

| Feature | Reason |
|---------|--------|
| `payments` / `subscription_tracker` offline queuing | IAP/Stripe are platform-level network operations with no supported offline-queue pattern; queuing risks entitlement fraud (granting premium features before payment confirms server-side). No offline-first product researched (Notion, Linear, Todoist, PowerSync) attempts this. |
| `admin` panel offline queuing | Admin actions mutate other tenants'/users' data; offline-queuing creates authority-conflict and audit-trail problems — a security concern, not just a UX one. |
| `reports`/dashboard live aggregate recomputation client-side | Duplicates server-side aggregation logic on-device and risks drift between client/server calculations; some reports aggregate across data the device may not fully cache. Viewing a cached report offline is in scope — regenerating one is not. |
| Full CRDT/operational-transform merge machinery | Linear/Notion's CRDT investment comes from real-time collaborative document editing by many simultaneous users; hoomi's inventory entities are edited by 1-3 household members, rarely at the same literal second. Disproportionate complexity for this app's concurrency profile — start with LWW + visible marker, additive-merge only where physically necessary (CONFLICT-03). |

## Traceability

Populated during roadmap creation.

| Requirement | Phase | Status |
|-------------|-------|--------|
| BEAUDIT-01 to 06 | TBD | Pending |
| PERSIST-01 to 04 | TBD | Pending |
| OFFREAD-01 to 06 | TBD | Pending |
| OUTBOX-01 to 08 | TBD | Pending |
| SYNCENG-01 to 05 | TBD | Pending |
| CONFLICT-01 to 04 | TBD | Pending |
| ROLLOUT-01 to 04 | TBD | Pending |
| OFFUX-01 to 06 | TBD | Pending |

**Coverage:**
- v8.0 requirements: 37 total
- Mapped to phases: 0 (pending roadmap)
- Unmapped: 37 ⚠️ (resolved by `/gsd-roadmapper` next)

---
*Requirements defined: 2026-07-24*
*Last updated: 2026-07-24 after initial v8.0 definition*
