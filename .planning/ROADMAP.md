# Roadmap: Hoomi Flutter App

**Created:** 2026-05-08
**Source:** `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`

## Milestones

- [x] **v1.0 MVP** — Phases 1-31 (shipped 2026-05-17)
- [x] **v2.0 UI Redesign** — Phases 33-40 (shipped 2026-05-20)
- [x] **v3.0 Complete Web Frontend Parity** — Phases 41-48 (shipped 2026-05-21) — [archive](.planning/milestones/v3.0-ROADMAP.md)
- [x] **v4.0 Pantry Module** — Phases 49-61 (shipped 2026-05-21)
- [x] **v5.0 Extended Modules** — Phases 62-65 (shipped 2026-05-22)
- [x] **v6.0 Production Hardening** — Phases 66-77 (shipped 2026-06-14) — [archive](.planning/milestones/v6.6-ROADMAP.md)
- [x] **v7.0 Module Expansion** — Phases 78-87 (shipped 2026-07-11)
- [x] **v7.1 Printing Expansion** — Phases 88-92 (shipped 2026-07-06) — [archive](.planning/milestones/v7.1-ROADMAP.md)
- [x] **v7.2 Utilities Parity** — Phase 85 (shipped 2026-07-11) — [archive](.planning/milestones/v7.2-ROADMAP.md)
- [x] **v7.3 Printing Module Compliance** — Phases 95-100 (shipped 2026-07-11)
- [x] **v7.4 App-Wide Compliance Cluster** — Phases 113-120 (shipped 2026-07-12) — [archive](.planning/milestones/v7.4-ROADMAP.md)
- [x] **v7.5 Stability & UX Audit** — Phases 121-128 (shipped 2026-07-12) — [archive](.planning/milestones/v7.5-ROADMAP.md)
- [x] **v7.5.1 Onboarding & Module Personalization** — Phases 129-138 (shipped 2026-07-13) — [archive](.planning/milestones/v7.5.1-ROADMAP.md)
- [x] **v7.6 App Correctness & Real Testing** — Phases 140-144 (shipped-with-known-debt 2026-07-13) — [archive](.planning/milestones/v7.6-ROADMAP.md)
- [x] **v7.7 Test Infrastructure Modernization** — Phases 145-148 (executed-with-known-debt 2026-07-13) — [archive](.planning/milestones/v7.7-ROADMAP.md)
- [ ] **v7.7.1 Test Mocks Completion** — Recommended follow-up to address 60 remaining runtime failures (~1-2 days)
- [x] **v7.8 Printing v1.3 Frontend** — Phases 149-156 (shipped-with-known-debt 2026-07-22) — [archive](.planning/milestones/v7.8-ROADMAP.md)
- [ ] **v8.0 Offline Mode + Sync** — Phases 157-164 (in progress)

## Phases

### 🚧 v8.0 Offline Mode + Sync (In Progress)

**Milestone Goal:** Make hoomi_app fully usable offline — browse, search, create, edit, delete — piloted end-to-end on `items`, then rolled out tier-by-tier across the rest of the app's feature modules, and sync bidirectionally with the cloud backend on reconnect.

- [x] **Phase 157: Persistence Foundation + Backend-Dependency Audit** - Group-scoped, migration-safe Drift datastore plus a definitive backend-capability audit that gates every later sync phase; includes a developer-only Settings toggle to force offline mode for manual testing (completed 2026-07-25)
- [x] **Phase 158: Cache-Aware Reads (Items Pilot)** - `items` lists/details are readable offline and refresh silently in the background, group-scoped (completed 2026-07-25)
- [x] **Phase 159: Client IDs + Outbox (Items Pilot)** - Offline creates on `items` get stable namespaced client IDs and queue durably in a persistent outbox (completed 2026-07-25)
- [ ] **Phase 160: Sync Engine (Items Pilot)** - Outbox auto-pushes and deltas auto-pull on reconnect and in the background, reusing the WebSocket backoff pattern
- [ ] **Phase 161: Conflict Resolution (Items Pilot)** - Sync conflicts on `items` resolve predictably (LWW + visible marker, distinct delete-vs-edit handling, additive-merge for physical counters) and are never silently discarded
- [ ] **Phase 162: Tier 1 Read Rollout + Online-Only Decision** - Cache-aware reads extend to `locations`/`tags`/`food`/`supplies`/`shopping`/`expenses` and cached dashboard/reports; `payments`/`subscription_tracker`/`admin` explicitly stay online-only
- [ ] **Phase 163: Tier 2 Write+Sync Rollout** - `maintenance`/`calendar`/`recipes`/`templates` get full offline read+write+sync using the proven items pattern, with calendar recurrence matching server rules exactly
- [ ] **Phase 164: Offline UX Polish + Attachment Sync** - Differentiated sync-state UI, offline search/filter/sort, manual resync + diagnostics, and a resumable attachment pipeline that never blocks JSON mutations

### Prior Milestones (Archived)

*(Current phase before v8.0: none — milestone v7.8 closed. Recommended-but-unscheduled follow-up: v7.7.1 Test Mocks Completion.)*

For complete phase details of shipped milestones, see their archives:

- [v7.8-ROADMAP.md](milestones/v7.8-ROADMAP.md) — phase goals, success criteria, decisions, debt
- [v7.8-REQUIREMENTS.md](milestones/v7.8-REQUIREMENTS.md) — 84 requirements with traceability

## Phase Details

### Phase 157: Persistence Foundation + Backend-Dependency Audit

**Goal**: The app has a persistent, group-scoped, migration-safe local datastore, and every backend capability the sync phases will need (idempotency keys, client IDs, delta cursors, tombstones, version fields) has a definitive documented answer — supported, or a full-refetch-degradation fallback. Developers can also force offline behavior from Settings for repeatable manual testing.
**Depends on**: Nothing (first phase of v8.0 milestone)
**Requirements**: BEAUDIT-01, BEAUDIT-02, BEAUDIT-03, BEAUDIT-04, BEAUDIT-05, BEAUDIT-06, PERSIST-01, PERSIST-02, PERSIST-03, PERSIST-04
**Success Criteria** (what must be TRUE):

  1. A written backend-dependency audit exists answering all five capability questions (idempotency keys, client-provided IDs, delta-fetch cursors, tombstones/soft-delete, version/`updated_at` fields), each marked confirmed-supported or paired with a documented full-refetch-degradation fallback.
  2. The app boots with a local SQLite (Drift) database whose contents survive a full app kill + relaunch.
  3. Every local table carries a `group_id` column from its first migration, verified by a test that seeds two groups' data and confirms no cross-group leakage.
  4. A migration test suite runs schema upgrades against fixtures containing a non-empty outbox without data loss.
  5. `lib/core/offline/` holds all local storage code, and no file there imports a feature's `@freezed` model.
   6. In non-release builds, Settings exposes a developer-only “Force offline mode” switch that persists locally, overrides automatic connectivity for the app's offline/sync services, and can be returned to automatic connectivity; its state and propagation are covered by tests.

**Plans**: TBD

### Phase 158: Cache-Aware Reads (Items Pilot)

**Goal**: Users can browse previously-viewed `items` data with no network connection, and the cache refreshes silently in the background without ever leaking another tenant's data.
**Depends on**: Phase 157
**Requirements**: OFFREAD-01, OFFREAD-02, OFFREAD-03, OFFREAD-04
**Success Criteria** (what must be TRUE):

  1. User can open the Items list and an item detail screen with no network connection and see the last-cached data.
  2. When connectivity returns, the items cache refreshes silently in the background — no blocking spinner, no interruption to the user's current screen.
  3. Switching the active group/tenant while offline shows only that group's cached items, never another group's cached rows.
  4. The cache-aware read path (`CachedItemsRepository` decorator) is proven end-to-end on `items` and integration-tested before any other module's repository adopts the pattern.

**Plans**: TBD
**UI hint**: yes

### Phase 159: Client IDs + Outbox (Items Pilot)

**Goal**: Users can create, edit, and delete `items` while offline; mutations get a durable identity immediately and queue safely for later replay without leaking into durable exports before reconciliation.
**Depends on**: Phase 158
**Requirements**: OUTBOX-01, OUTBOX-02, OUTBOX-03, OUTBOX-04, OUTBOX-05, OUTBOX-06, OUTBOX-07, OUTBOX-08
**Success Criteria** (what must be TRUE):

  1. User can create a new item while offline; it appears immediately with a stable, client-generated, namespaced ID (never colliding with server IDs) and a visible pending-sync indicator.
  2. The offline-created item is blocked from QR/label export, print, or deep-link sharing until it is server-reconciled.
  3. The outbox queue survives an app restart, replaying entries in the same order they were created.
  4. Each outbox entry snapshots the active `group_id` and session identity at enqueue time (not replay time) and carries a stable idempotency key, verified by tests that switch group/user between enqueue and replay and retry the same entry twice.
  5. Dependent screens (item counts, dashboard) update immediately when an item mutates offline, via a new local-mutation event bus running alongside the existing WebSocket invalidate+refetch fan-out.

**Plans**: TBD
**UI hint**: yes

### Phase 160: Sync Engine (Items Pilot)

**Goal**: Pending `items` mutations automatically push to the server on reconnect, server-side changes automatically pull in, and none of this races the existing 401 token-refresh interceptor.
**Depends on**: Phase 159
**Requirements**: SYNCENG-01, SYNCENG-02, SYNCENG-03, SYNCENG-04, SYNCENG-05
**Success Criteria** (what must be TRUE):

  1. Reconnecting after being offline automatically pushes all pending item mutations with no manual action required.
  2. Outbox flush is serialized (one entry at a time), verified by a test showing no concurrent 401 token-refresh race during a multi-entry flush.
  3. Sync retries follow the same exponential-backoff schedule already used by the WebSocket reconnect logic (a shared, extracted formula — not a duplicate).
  4. A WorkManager background task periodically pulls item deltas even while the app is closed, so reopening shows fresher-than-last-session data.
  5. The sync engine reconciles pulled server changes into the local items cache, using delta cursors where the backend supports them or a full refetch where it doesn't.

**Plans**: 2/5 plans executed

- [x] 160-01-PLAN.md
- [x] 160-02-PLAN.md
- [ ] 160-03-PLAN.md
- [ ] 160-04-PLAN.md
- [ ] 160-05-PLAN.md

### Phase 161: Conflict Resolution (Items Pilot)

**Goal**: Sync conflicts on `items` (and the physical-counter primitives that need additive merging) resolve predictably and are never silently discarded.
**Depends on**: Phase 160
**Requirements**: CONFLICT-01, CONFLICT-02, CONFLICT-03, CONFLICT-04
**Success Criteria** (what must be TRUE):

  1. When the server has a newer version of an item than a pending local edit, the app applies last-write-wins and visibly marks the item as conflict-resolved — never merges silently.
  2. Delete-vs-edit conflicts (item deleted server-side while edited locally, or vice versa) are detected and handled as their own distinct case, never silently dropping the edit or resurrecting a deleted item unannounced.
  3. Filament-weight primitives (printing `/use`, `/measure`) and utility meter readings resolve conflicts via additive-merge (summing deltas from both sides) instead of overwrite-based last-write-wins, verified by unit tests simulating concurrent local+server deltas.
  4. Every conflict resolution, of any type, leaves a user-reviewable trace — never resolved invisibly.

**Plans**: TBD

### Phase 162: Tier 1 Read Rollout + Online-Only Decision

**Goal**: Cache-aware reads extend to the rest of Tier 1, dashboard/reports show a clearly-labeled cached snapshot offline, and billing/admin explicitly stay online-only rather than failing silently.
**Depends on**: Phase 161 (items pilot must be fully proven before any rollout begins)
**Requirements**: OFFREAD-05, OFFREAD-06, ROLLOUT-03, ROLLOUT-04
**Success Criteria** (what must be TRUE):

  1. Locations, tags, food, supplies, shopping, and expenses lists/details are browsable offline using the same cache-aware read pattern proven on items.
  2. Dashboard and Reports show the last-cached result with a visible "as of [time]" staleness marker when offline, read-only.
  3. Requesting a new report while offline is blocked with a clear connectivity-required message; a previously viewed report remains viewable offline.
  4. Opening Payments, Subscription Tracker, or Admin screens while offline shows a clear "requires connection" message instead of a spinner, error, or silent failure.

**Plans**: TBD
**UI hint**: yes

### Phase 163: Tier 2 Write+Sync Rollout

**Goal**: `maintenance`, `calendar`, `recipes`, and `templates` get full offline read+write+sync using the proven items pattern, with calendar recurrence matching server behavior exactly.
**Depends on**: Phase 162
**Requirements**: ROLLOUT-01, ROLLOUT-02
**Success Criteria** (what must be TRUE):

  1. User can create, edit, and delete maintenance entries, calendar events, recipes, and templates while offline, with the same outbox + pending-sync + conflict behavior proven on items.
  2. Calendar recurrence rules expanded locally while offline produce the exact same occurrence set the server would generate — no duplicate or missing recurring events after sync.
  3. This rollout only began after the items pilot (Phases 158-161) passed its full gate, confirmed against the same integration tests proven on items.

**Plans**: TBD

### Phase 164: Offline UX Polish + Attachment Sync

**Goal**: Users get clearly differentiated sync-state feedback, full offline search, manual sync control, and a resilient attachment pipeline — no screen ever hangs on a dead network.
**Depends on**: Phase 163
**Requirements**: OFFUX-01, OFFUX-02, OFFUX-03, OFFUX-04, OFFUX-05, OFFUX-06
**Success Criteria** (what must be TRUE):

  1. The network/sync banner clearly distinguishes offline-viewing-cache, offline-with-pending-changes, syncing, and sync-error states, and no screen ever spins indefinitely on a dead network — every screen falls back to cached data or a clear message instead.
  2. User can search, filter, and sort previously-cached data fully offline, using the same UI as online.
  3. User can manually trigger a full resync and open a sync-diagnostics screen showing pending items, last successful sync time, and retry-failed-items controls.
  4. Photo/attachment uploads run on their own resumable pipeline — a slow or failed attachment upload never blocks, and is never blocked by, pending JSON mutations in the outbox.
  5. Background pre-sync via WorkManager keeps the cache warm even when the app hasn't been opened recently, verified by checking cache freshness after a background-only period.

**Plans**: 4/6 plans executed

- [x] 164-01-PLAN.md
- [x] 164-02-PLAN.md
- [x] 164-03-PLAN.md
- [x] 164-04-PLAN.md
- [ ] 164-05-PLAN.md
- [ ] 164-06-PLAN.md

**UI hint**: yes

## Progress

**Execution Order (v8.0):**
Phases execute in numeric order: 157 → 158 → 159 → 160 → 161 → 162 → 163 → 164

| Phase | Plans Complete | Status | Completed |
|-------|----------------|--------|-----------|
| 157. Persistence Foundation + Backend-Dependency Audit | 3/0 | Complete    | 2026-07-25 |
| 158. Cache-Aware Reads (Items Pilot) | 2/2 | Complete    | 2026-07-25 |
| 159. Client IDs + Outbox (Items Pilot) | 3/3 | Complete    | 2026-07-25 |
| 160. Sync Engine (Items Pilot) | 2/5 | In Progress|  |
| 161. Conflict Resolution (Items Pilot) | 0/TBD | Not started | - |
| 162. Tier 1 Read Rollout + Online-Only Decision | 0/TBD | Not started | - |
| 163. Tier 2 Write+Sync Rollout | 0/TBD | Not started | - |
| 164. Offline UX Polish + Attachment Sync | 4/6 | In Progress|  |

---

*Roadmap updated: 2026-07-25 (Phase 164 Plan 04 attachment pipeline completed)*
