# Pitfalls Research

**Domain:** Retrofitting offline mode + bidirectional sync onto a mature, online-only, multi-tenant Flutter app (hoomi_app v8.0)
**Researched:** 2026-07-24
**Confidence:** HIGH for app-specific findings (verified directly against source: `group_header_interceptor.dart`, `active_group_notifier.dart`, `auth_interceptor.dart`, `websocket_service.dart`, `items_repository.dart`, `items_controller.dart`); MEDIUM for general offline-sync engineering wisdom (cross-checked across multiple independent web sources, no single-source claims presented as fact)

This is a **retrofit risk** document, not a generic offline-app pitfalls list. Every pitfall below is anchored to a real mechanism already in this codebase.

> Note: this file supersedes the v1.0 MVP-era pitfalls note (codegen drift, backend shape mismatch, etc.) for the v8.0 Offline Mode + Sync milestone. Those v1.0 concerns remain generally valid engineering hygiene but are no longer the focus of active research; this document is what the v8.0 roadmap should plan against.

---

## Critical Pitfalls

### Pitfall 1: Outbox mutations replay with the *current* `X-Group-Id`, not the group active when they were queued

**What goes wrong:**
`GroupHeaderInterceptor.readGroupId` is a callback invoked **per-request at dispatch time** (`options.headers['X-Group-Id'] = readGroupId()`), reading the live `activeGroupIdProvider` state. It is stateless with respect to when a mutation was originally created. If a user queues an offline edit while Group A is active, then switches to Group B before reconnecting (switching groups does not require connectivity — it only updates `SharedPreferences` + the provider), the outbox will replay that queued mutation with Group B's header when connectivity returns. The write lands in the wrong tenant's data, or 404s/403s against the wrong group and gets silently dropped/retried forever.

**Why it happens:** The interceptor was designed for the online-only world where "the active group" and "the group the request is for" are always the same thing by construction (every request is dispatched immediately, synchronously with the current UI state). An outbox breaks that invariant by introducing a time gap between "user made a change" and "request is sent." Nothing in the current architecture captures group context *at mutation time*.

**How to avoid:**
- Every outbox entry must snapshot `group_id` (and any other ambient per-request context, e.g. active user) **at enqueue time**, stored as a column on the outbox row — not derived from live state at flush time.
- The sync engine must set the `X-Group-Id` header explicitly per outbox item when replaying (e.g. via Dio `options.headers` override on that specific request), bypassing `GroupHeaderInterceptor`'s live-read for outbox traffic, OR extend the interceptor to accept an explicit override that outbox replay always supplies.
- On group switch, the local cache reads should already be partitioned per-group (see Pitfall 2) — the outbox needs the same partitioning discipline.
- Add a guard: if an outbox item's snapshotted `group_id` no longer exists in the user's group list (e.g. they left that group while offline), surface it as a conflict requiring user decision, not a silent replay.

**Warning signs:** Any outbox/sync-engine code that reads `ref.read(activeGroupIdProvider)` (or calls through `dioProvider` without an explicit header override) at *flush* time rather than storing the group id on the queued mutation itself. Integration test: queue an offline edit under Group A, switch to Group B while still offline, reconnect, assert the mutation landed in Group A's data.

**Phase to address:** Outbox/mutation-queue phase (roadmap seed phase 3) — the outbox schema design must include `group_id` as a required column from day one, not bolted on later. Verify in the sync-engine phase (phase 4) with an explicit "switch group with pending outbox" integration test.

---

### Pitfall 2: Local cache is not partitioned by group — stale/cross-tenant reads survive a group switch

**What goes wrong:** Today, switching groups only changes the `X-Group-Id` header for future requests; every screen refetches fresh, so there is no risk of Group A's data being shown under Group B's context. Once a persistent local datastore is introduced, cached rows for `items`, `locations`, `expenses`, etc. must be namespaced by group, or a group switch will show the previous group's cached rows until a refetch completes (or, worse, indefinitely if "read-local-first" serves the cache without a group filter). This is worse than the online-only app's behavior today — it is a regression, not a new risk, that must be explicitly designed against.

**Why it happens:** Retrofitting a cache-aware repository layer treats "which rows belong to this device" as the only partition and forgets "which rows belong to this active group" as a second, orthogonal partition. The Dio layer already scopes requests by header, so it's easy to assume the cache automatically inherits that scoping — it does not, because the cache is keyed by entity id / list query, not by group.

**How to avoid:**
- Every local table needs a `group_id` column and every cache read/write query must filter/scope by the currently active group id, exactly mirroring what the `X-Group-Id` header does for network requests.
- On group switch, either (a) keep multiple groups' data resident and simply re-filter reads by the new group id (preferred — no cache eviction, supports fast switching), or (b) explicitly clear/invalidate all cached rows on switch. Do not rely on "the UI will refetch and overwrite" — with local-first reads, the UI shows cache before any refetch completes.
- Add a repo-layer test matrix: for every retrofitted repo, "list query scoped to Group A must return zero Group B rows even if Group B rows are present in the local DB."

**Warning signs:** A `BaseRepository`/cache mixin whose SQL/Drift queries do not take `group_id` as a mandatory parameter; screens that flash old-group data for a frame after switching groups; QA report of "I switched houses/groups and briefly saw the wrong house's items."

**Phase to address:** Persistence foundation phase (phase 1) — schema must include `group_id` on every domain table from the first migration. Cache-aware reads phase (phase 2) must include the cross-group isolation test before rollout begins.

---

### Pitfall 3: Client-generated IDs collide with the server's own ID space, or leak into UI/URLs before reconciliation

**What goes wrong:** Because every ID today is server-assigned (no `uuid` dependency exists), introducing client-minted IDs for offline creates risks two failure modes: (1) the temp ID format overlaps with a valid server ID format and later collides with a real server-assigned id, or code elsewhere assumes "any string id can be looked up on the server" and 404s on a temp id; (2) a temp ID leaks into a deep link, QR/label export, printed barcode, or another controller's optimistic refetch before the server has reconciled it — since printing/labels/QR already exist as first-class features (item attachments, QR/label export per CLAUDE.md), a temp ID baked into a printed label or shared deep link becomes permanently wrong once the server assigns a different real id.

**Why it happens:** The retrofit naturally starts by asking "how do we let users create things offline," and the obvious fix (add a `uuid` dependency, mint locally) is correct in isolation but incomplete: nothing else in the app currently distinguishes "this is a durable server id" from "this is a client-side placeholder," so every place that stores/displays/exports an id must be audited for this distinction, and this app has many such places (13+ features with detail screens, QR/label generation being one of the riskiest given it produces a physical artifact).

**How to avoid:**
- Use a namespaced/prefixed local ID scheme (e.g. `local:<uuid-v4>`) that is structurally distinguishable from any server ID format at a glance, so no code path can accidentally treat a temp id as a durable server id.
- Maintain an explicit ID-reconciliation/mapping table (`local_id -> server_id`) in the local DB; every place that persists a foreign-key reference to an entity created offline must be updated when reconciliation completes (cascade rewrite), not just the primary row.
- **Block or defer** any feature that produces an externally-durable artifact from an entity id (QR/label export, deep link generation, print jobs) until that entity has a real server id. Show "sync pending" state instead of letting the user print/export a label keyed to a temp id — printed labels are physically un-recallable once out of the app.
- Add a foreign-key rewrite step to the sync engine so that dependent offline-created records (e.g. an item created offline referencing a location also created offline) get their references walked and rewritten in the correct dependency order during reconciliation, not just top-level entities.

**Warning signs:** Any UI that renders a raw entity id to the user (QR payload, share link, label text) without first checking a "pending sync" flag; a reconciliation implementation that renames the primary row's id but doesn't search for foreign-key references to the old id elsewhere in the local DB.

**Phase to address:** Client IDs + outbox phase (phase 3) for the ID scheme and mapping table; roll-out phase (phase 6) must explicitly gate QR/label/printing and deep-linking features behind "entity is server-reconciled" until covered.

---

### Pitfall 4: Outbox replay races the existing 401-refresh-and-retry interceptor, causing duplicate or lost mutations

**What goes wrong:** `AuthInterceptor` (a `QueuedInterceptor`) already retries exactly one failed request after a successful token refresh, using `_dio.fetch(retryOptions)` — a mechanism built for a single in-flight online request, not a burst of dozens of queued offline mutations replaying after a long disconnect. Two concrete failure modes:
1. **Stale-token replay after long offline period:** if the access token expired *while the device was offline* (a plausible multi-day offline scenario, since this is a home-inventory app users may not open daily), the very first outbox item to flush triggers the refresh flow via `AuthInterceptor.onError`. That's handled per-request already (it retries **that** request), but if the outbox flushes multiple mutations **concurrently** rather than serially, several may independently 401 and independently trigger `_refreshToken()` — the interceptor doesn't appear to dedupe concurrent refresh calls beyond `QueuedInterceptor`'s per-connection request queuing, which needs verification once the sync engine's concurrency model is chosen.
2. **Refresh itself fails while stale mutations are queued:** `onError` calls `_onLogout()` if refresh fails, which likely clears local session state — but the outbox itself is independent persistent storage and will still contain the pending mutations. On next login (possibly as a different user, or the same user re-authenticating), a naive sync engine could replay those pending mutations under the *new* session's token/group context, silently attributing the previous session's offline edits to the new login.

**Why it happens:** The 401/refresh interceptor was built and tested against the "one request at a time, server-wait" mutation model this app has always used. An outbox introduces batched, possibly-concurrent replay that this interceptor was never designed or tested against, and nothing today distinguishes "retry this request with a refreshed token" from "abandon this queued mutation because the owning session no longer exists."

**How to avoid:**
- Design the sync engine to flush the outbox **serially** (one in-flight mutation at a time) for the first version — this sidesteps concurrent-refresh races entirely and is consistent with "single-writer-per-device" already stated as the target architecture. Only consider parallelizing once serial flush is proven correct.
- On `_onLogout()` triggering (refresh failure), the outbox must NOT be silently dropped or silently replayed under a new session — tag outbox rows with the `user_id`/session identity that created them, and refuse to replay (surface a conflict/needs-attention state) if the active session at flush time doesn't match the session that created the mutation.
- Before starting a sync flush, proactively check token validity/expiry (not just react to a 401) so a known-expired token triggers refresh before burning through the whole queue's worth of 401 round-trips.
- Add explicit test coverage: "outbox has 5 pending mutations, token refresh fails on the first" must result in all 5 remaining safely queued (not lost, not retried against a dead session), and the user is told sync is blocked pending re-auth.

**Warning signs:** Outbox rows created without a session/user identity stamp; a sync engine that fires multiple outbox HTTP calls with `Future.wait`/concurrently rather than sequentially; no test that exercises "token expires mid-flush."

**Phase to address:** Outbox/mutation-queue phase (phase 3) for the session-stamping schema; sync engine phase (phase 4) for serial-flush design and the token-expiry-mid-flush test. This must be designed before phase 4 is planned, not discovered during phase 4 execution.

---

### Pitfall 5: Idempotency is assumed, not engineered — retries create duplicate server-side records

**What goes wrong:** The backend-dependency audit already flags idempotency keys as an open question ("if backend can't change, sync degrades to... best-effort 409 handling"). If the backend does *not* support idempotency keys on POST, every outbox retry after a timeout/dropped-response (not just a hard failure — a request that succeeded server-side but whose response was lost due to connectivity dropping mid-response) will create a duplicate entity on replay. This is a classic outbox-pattern failure mode and is *guaranteed* to occur at least occasionally for a home-inventory app used in areas with flaky connectivity (the exact profile "goal: usable offline" implies).

**Why it happens:** "The request failed" and "the request's response never arrived" are indistinguishable from the client's point of view without a durable server-side idempotency ledger. A queue that just retries POST bodies on failure, without a stable key the server can dedupe against, cannot tell those two cases apart.

**How to avoid:**
- Generate a stable idempotency key per outbox item (can be the same client-generated entity UUID for creates, or a separate `operation_id` UUID for updates/deletes) at **enqueue time**, and send it on every retry of that item unchanged.
- This is a hard backend dependency — the backend-dependency audit phase must produce a definitive yes/no on idempotency-key support before the sync-engine phase is planned in detail. If the backend cannot support it in time, the fallback (safe for creates specifically) is: check-before-create by querying for an existing entity with the same client id before retrying a create, since the client UUID is already a natural dedup key if it's persisted server-side on the created row.
- For updates/deletes, without idempotency keys, prefer designing them to be naturally idempotent at the semantic level where possible (e.g. "set quantity to N" instead of "increment by 1"; "set status=deleted" instead of a non-idempotent delete-then-error-on-retry).

**Warning signs:** Outbox retry logic that doesn't attach any stable key to a re-sent request; the backend-dependency audit closing without an explicit answer on idempotency key support; a bug report of duplicate items appearing after "spotty wifi" sessions.

**Phase to address:** Backend-dependency audit (parallel workstream, gates phase 4/5) must resolve this first. Outbox/mutation-queue phase (phase 3) implements the key-generation-at-enqueue-time discipline regardless of backend support, so the client side is ready whenever the backend answer lands.

---

### Pitfall 6: Naive last-write-wins silently discards concurrent edits and mishandles delete-vs-edit conflicts

**What goes wrong:** A plain "last `updated_at` wins" strategy — the easiest thing to bolt onto the existing 409-conflict-id handling already present in `item_form_controller.dart` — silently destroys data whenever two edits to different fields of the same entity race (e.g. one device offline-edits an item's quantity while another edits its location; whichever syncs second overwrites the whole record, discarding the first edit even though the fields don't actually overlap). Delete-vs-edit is a distinct, worse case: if one device deletes an item offline while another edits it offline, naive LWW either resurrects a "deleted" item as an edit, or silently discards a user's edits with no acknowledgement that a conflict even occurred.

**Why it happens:** Whole-record LWW is trivial to implement (compare two timestamps, keep the newer) and looks correct in every manual test where only one device edits at a time. It only breaks under genuine concurrent multi-device edits, which are exactly the scenario the milestone is being built for and therefore must be tested for, not assumed away.

**How to avoid:**
- Do field-level (not whole-record) conflict detection where the domain model supports it: track per-field or per-update-set "dirty" markers so that non-overlapping concurrent edits merge cleanly instead of one clobbering the other.
- Treat delete as a first-class conflict type, not a variant of edit: when the pull detects a server-side tombstone/soft-delete for an entity that has local pending edits, surface it explicitly to the user ("this item was deleted elsewhere — keep your edits as a new item, or discard them?") rather than silently applying either outcome.
- Any conflict that cannot be resolved automatically and safely must be surfaced in the offline UX (per-entity sync status / conflict screen already scoped in the milestone) — never resolved silently in a way the user cannot audit or reverse.
- Reuse the existing 409-conflict-id handling in `item_form_controller.dart` as the seam to extend, not replace — it already demonstrates the app is willing to interrupt the save flow on conflict; extend that pattern to cover offline-detected conflicts uniformly instead of inventing a parallel mechanism.

**Warning signs:** A conflict-resolution implementation whose only signal is "compare two `updated_at` timestamps and pick one, dropping the other entirely"; no explicit test for "delete on device A + edit on device B, same entity, both offline" — the milestone's own scope doc's phase 5 verification exactly describes this as a required test ("edit same entity on two clients → sync → assert resolution + UI surfaces conflict"); make sure delete-vs-edit is a second, separate test case alongside edit-vs-edit.

**Phase to address:** Conflict resolution phase (phase 5), but the **data model** decision (field-level dirty tracking vs. whole-record) must be made no later than the persistence foundation phase (phase 1), since retrofitting field-level tracking after schema is fixed is expensive. Flag phase 1 to decide this explicitly, not defer it.

---

### Pitfall 7: Binary attachments/photos queued in the same outbox as JSON mutations bloat the queue and block small mutations behind large uploads

**What goes wrong:** Item attachments/photos and QR/label export are real features today. If attachment uploads are queued as generic outbox entries alongside small JSON create/update/delete mutations, a single large photo upload queued while offline can block the flush of many small, fast mutations behind it (especially under the serial-flush design recommended in Pitfall 4), starving the rest of the queue and making "sync" appear stuck to the user. Separately, if the outbox naively re-uploads the full attachment blob on every retry (rather than checking "did this exact binary already reach the server"), a flaky-connection retry storm burns significant mobile data and battery re-sending multi-megabyte photos repeatedly.

**Why it happens:** The natural implementation path treats "outbox" as one generic queue of "operations to replay," and attachments look like just another mutation (a POST with a body) from that lens — the difference in payload size and retry cost isn't visible until it's tested under realistic conditions (large photo, slow/flaky connection).

**How to avoid:**
- Use two logically separate queues (or at minimum, priority/ordering within one queue) — a fast lane for JSON metadata mutations and a slower, resumable lane for binary uploads — so small mutations for `items`, `expenses`, `locations`, etc. are never blocked behind a multi-megabyte photo upload.
- Content-hash attachments locally before upload; store the hash with the queued upload record so a retry can first check "does the server already have a blob with this hash for this entity" (or use a resumable upload protocol / range-based reattempt) instead of always re-sending the full binary from byte zero.
- Decouple the JSON entity (e.g. the item) from its attachment reference: the item's own sync/reconciliation should not block on the attachment finishing upload — persist a local-only placeholder/thumbnail and update the reference once the binary sync completes, mirroring how the item's own sync-status indicator (already scoped in the milestone) should show "attachment pending" separately from "item pending."
- Cap concurrent/queued attachment upload size or defer attachment sync to Wi-Fi-only by default (configurable), since large binary sync is the single most likely source of user-visible "sync stuck" complaints on cellular.

**Warning signs:** Outbox schema with no `payload_kind` (json vs binary) distinction; no content hash / dedupe key stored with queued uploads; UI sync-status indicator that can't distinguish "attachment still uploading" from "item metadata not yet synced."

**Phase to address:** Outbox/mutation-queue phase (phase 3) must design the dual-lane/priority split from the outset — this is a schema decision, not a later optimization. Roll-out phase (phase 6) should treat "items with attachments" and "printing/QR label export" as their own late-wave rollout candidates given they compound Pitfall 3 (temp IDs) and this pitfall together.

---

### Pitfall 8: Trying to make all 29 feature modules offline-capable in one pass instead of piloting on one vertical slice

**What goes wrong:** With 27 existing repos and **zero shared base class**, a "big bang" retrofit that touches all 29 modules simultaneously multiplies the surface area for every other pitfall in this document by 29x before any of them have been validated once. The milestone's own scope doc already names this risk implicitly (phase 2's "pilot `items`, then core..." and phase 6's "extend the pattern to all 29 features... some may stay online-only") but the risk is real enough to call out explicitly: if the pilot module is skipped or rushed, the base-repository abstraction gets designed against 29 modules' worth of assumptions at once, with no working end-to-end reference implementation to validate against, and mistakes (ID scheme, group-scoping, conflict handling) get baked into the shared base class before they're proven.

**Why it happens:** Pressure to show milestone progress across "all 29 modules" creates temptation to parallelize the retrofit across modules early. Without a fully working, tested single-module offline+sync path first, parallel retrofit work has nothing correct to copy from, and the same bugs (Pitfalls 1–7) get independently reintroduced per module or per developer.

**How to avoid:**
- Pick one module (the scope doc already suggests `items` — reasonable, since it's the app's core domain and richest in edge cases: attachments, QR export, bulk edit, location references) and take it fully through every layer — local persistence, cache-aware reads, client ID + outbox, sync engine, conflict resolution, offline UX — before extending to a second module.
- Only after the pilot module has a passing end-to-end test suite (including the specific tests named in Pitfalls 1, 2, 4, 6 above) should the `BaseRepository`/offline mixin be treated as stable enough to retrofit onto the other 26 repos.
- Explicitly decide, per the scope doc's own suggestion, which modules (admin, payments, reports) should intentionally **stay online-only** rather than forcing every module through the same offline path — payments in particular should almost certainly stay online-only (financial mutations replaying from a stale offline queue against a payment gateway is a materially different risk class than inventory data).
- Sequence rollout by risk: modules without attachments/binary data and without payment/financial side effects first; modules with attachments (Pitfall 7) and externally-durable artifacts like QR/printing (Pitfall 3) last.

**Warning signs:** Roadmap phases that parallelize "retrofit repos A, B, C, D..." across multiple worktrees before a single module has shipped a working offline+sync path; no explicit "modules that stay online-only" decision recorded before roll-out phase begins.

**Phase to address:** Explicit in the roadmap seed already (phases 1–5 pilot `items`, phase 6 rolls out) — the risk is in *execution discipline*, not phase design. The roadmapper should make the pilot-first constraint an explicit gate/checkpoint at the end of phase 5 ("pilot module fully green before phase 6 starts"), and phase 6 should open with the online-only-modules decision as its first task, not an afterthought.

---

### Pitfall 9: Introducing local-first reads silently breaks the existing WS invalidate+refetch pattern (31 call sites)

**What goes wrong:** 31 places across the codebase currently call `ref.invalidateSelf()` (or `ref.invalidate(...)`) in response to WebSocket events, which — under `.autoDispose` Riverpod providers — tears down and rebuilds the provider, triggering a full network refetch. This pattern is correct *today* because "refetch" and "get current truth" are the same operation (there's no cache to be stale against). Once local-first reads exist, `invalidateSelf()` on a WS event needs to mean something more nuanced: apply the incoming WS event as a targeted upsert/patch to the local cache (so the change is visible even if the network refetch that follows is slow or fails), not just "throw away in-memory state and hope a refetch succeeds." If the retrofit doesn't touch all 31 call sites, some controllers will patch their local cache correctly on WS events while others silently keep re-fetching-and-discarding-cache on every WS event, creating inconsistent behavior across modules (some modules feel "instant" on WS updates, others flicker/reload) and, worse, some invalidation call sites may race a concurrent outbox flush for the same entity, with the WS-triggered refetch overwriting an optimistic local edit that hasn't synced yet.

**Why it happens:** `invalidateSelf()` is currently the *only* reaction to a WS event, so it's easy to leave it untouched when introducing the cache layer elsewhere ("the cache will just get refreshed by the same refetch invalidateSelf triggers") — but that reasoning breaks the "instant local read" value proposition the whole milestone exists to deliver, and doesn't address the optimistic-edit race.
Concretely, if a user offline-edits an item's quantity (optimistically applied to cache, queued in outbox), and a WS event related to a *different* field of the same item arrives from another device before the outbox flushes, a naive `invalidateSelf()`-triggered refetch will overwrite the local optimistic value with the server's (still-not-yet-updated-by-this-device) state, appearing to silently revert the user's own unsynced edit.

**How to avoid:**
- Audit all 31 `invalidateSelf`/`ref.invalidate` WS call sites as part of the retrofit for each module (this is explicitly a per-repo retrofit task, not a one-time core change) and replace blind invalidation with: apply the WS event payload as a local cache upsert first (instant, no network round-trip needed), and only fall back to a full invalidate+refetch if the event doesn't carry enough data to patch locally (this also aligns with reusing the WS "reuse pattern for sync-pull" already noted in the scope doc).
- Before applying a WS-driven cache patch, check the outbox for a pending mutation on the same entity id — if one exists, the WS/pull data must not clobber the optimistic local value (either merge, defer applying the remote patch until the outbox item is confirmed, or apply the remote patch only to fields not covered by the pending local mutation).
- Track this as a checklist item per retrofitted repo (27 repos), not a single core-layer fix — since each controller currently owns its own `invalidateSelf()` call directly, per the exemplar in `items_controller.dart`.

**Warning signs:** A retrofitted repo/controller pair where the cache-read path was updated but the WS handler still calls a blind `ref.invalidateSelf()`; a bug report of "my offline edit disappeared right after I made it" while still online but another device pushed an update via WS.

**Phase to address:** Cache-aware reads phase (phase 2) should define the "WS event → cache patch" contract using the pilot module; roll-out phase (phase 6) must include "migrate this module's WS invalidate call sites to cache-patch" as an explicit per-module checklist item, not assumed to come for free from the shared base class.

---

### Pitfall 10: Local DB schema migrations run while the outbox has unflushed data, and a failed/rolled-back migration silently drops or corrupts pending mutations

**What goes wrong:** Once real user data (not just server-mirrored cache but *unsynced, only-exists-locally* creates/edits sitting in the outbox) lives in the local DB, a schema migration on app update becomes higher-stakes than a typical cache-store migration: if a future app version changes the outbox table shape (e.g. adding the session-stamping column from Pitfall 4, or the payload_kind split from Pitfall 7) and the migration has a bug, the user's only copy of their offline-created data can be silently destroyed — there is no server copy to recover from, by definition, for anything still sitting in the outbox unflushed.

**Why it happens:** Schema migration testing for a pure cache/mirror table is low-stakes (worst case: re-fetch from server), so migration discipline is often applied loosely. But the outbox table specifically holds data that exists *only* on the device until it syncs — the same migration bugs that are merely "annoying, re-sync from server" for cached read-model tables are "irreversible data loss" for the outbox table.

**How to avoid:**
- Treat the outbox table's migration path with strictly higher rigor than other local tables: never use a destructive drop-and-recreate strategy for it under any circumstance; every schema version bump must have an explicit, tested `MigrationStrategy` step (Drift's `onUpgrade`) covering the outbox table specifically.
- Before running any migration, if the outbox is non-empty, either (a) force a full sync-flush attempt first when connectivity allows and only migrate once the outbox is empty, or (b) if a migration must run with a non-empty outbox (e.g. no connectivity at update time), migrate outbox rows with the same versioned-step discipline as domain tables and add an explicit test: "app updates from schema version N to N+1 with M pending outbox rows → all M rows still present and replayable after migration."
- Export/snapshot the schema (as Drift's tooling supports) at every version bump and keep migration step tests in CI so a regression in outbox migration is caught before release, not discovered by a user losing data.
- Consider a belt-and-suspenders safeguard: on app startup, before running migrations, back up the outbox table's raw rows to a separate recovery file/table if a migration is about to run and the outbox is non-empty, so there's a fallback if the migration step turns out to be wrong.

**Warning signs:** A migration strategy that doesn't special-case the outbox table; no test in the migration test suite that seeds a non-empty outbox before asserting the migration; the app's release process not gating on "migration tests pass with populated outbox fixtures."

**Phase to address:** Persistence foundation phase (phase 1) must design the migration strategy and test harness with the outbox table in mind from the start (even before the outbox itself exists in phase 3, the schema-versioning discipline should already assume a future high-stakes table will need this). Outbox/mutation-queue phase (phase 3) adds the actual migration tests once the outbox table exists.

---

## Technical Debt Patterns

Shortcuts that seem reasonable but create long-term problems.

| Shortcut | Immediate Benefit | Long-term Cost | When Acceptable |
|----------|--------------------|-----------------|------------------|
| Ship phase 1-5 with whole-record LWW instead of field-level conflict tracking | Faster to build, simpler schema | Retrofitting field-level dirty-tracking after schema is fixed requires a second migration + rewriting the conflict UI | Never for the pilot module — decide the data model up front (Pitfall 6); acceptable only for modules explicitly marked "low-conflict-risk, whole-record ok" after the pilot proves the pattern |
| Flush outbox mutations concurrently instead of serially for "faster sync" | Sync feels faster to the user | Reintroduces the 401-refresh race (Pitfall 4) and DB-lock/race risk (sync-engine correctness) | Never until serial flush is proven correct and a dedicated concurrency-safe refresh/lock design is built and tested |
| Skip the ID-namespace prefix (`local:` vs server format) and just use raw UUIDs everywhere | Slightly simpler ID handling code | A future server ID format change or edge case makes temp vs. real ids indistinguishable, and QR/label/print bugs (Pitfall 3) become much harder to find in production | Only acceptable if server ID format is provably and permanently incompatible with any client UUID format — verify with the backend team, don't assume |
| Treat attachments as "just another outbox JSON entry with a base64 blob" | No new queue/lane infrastructure needed | Small mutations get starved behind large uploads (Pitfall 7); no resumability; wasted mobile data on retries | Acceptable only for a throwaway prototype/spike, never for the shipped pilot module if the pilot module has attachments |
| Force a full app-level cache clear on every group switch instead of group-scoped cache queries | Simple to implement, no schema change | Every group switch pays a full refetch-and-redraw cost, defeating the "instant local read" value proposition; also doesn't fix the *outbox* group-scoping problem (Pitfall 1), so it's an incomplete fix anyway | Acceptable as a temporary phase-1/2 stopgap only if explicitly tracked as debt to remove before phase 6 rollout |

## Integration Gotchas

Common mistakes when connecting to this app's own existing infrastructure.

| Integration | Common Mistake | Correct Approach |
|-------------|-----------------|-------------------|
| `GroupHeaderInterceptor` | Assuming its live `readGroupId()` read is safe for outbox replay traffic | Snapshot `group_id` on the outbox row at enqueue time; override the header explicitly per outbox request rather than relying on ambient state |
| `AuthInterceptor` (401 retry) | Assuming its single-request retry-after-refresh logic generalizes to a batch of queued mutations | Flush outbox serially; stamp outbox rows with session identity; block/surface re-auth needed rather than silently replaying under a new session |
| WebSocket `_scheduleReconnect` backoff | Reusing the backoff timer/logic for sync-engine retries without also reusing/verifying the WS token freshness assumption | WS token is baked in at `WebSocketService` construction (`this.token`) — a long-offline reconnect may need a fresh token before reconnecting the socket, same as the outbox needs a fresh token before flushing; don't assume the existing WS reconnect path already handles token refresh, verify it |
| `ref.invalidateSelf()` on WS events (31 call sites) | Leaving all 31 sites untouched and assuming the new cache layer "just works" underneath | Per-repo retrofit checklist item: replace blind invalidate with WS-payload cache-patch, with an outbox-pending-check guard (Pitfall 9) |
| `workmanager` background sync | Running background sync (Workmanager isolate) and foreground app sync concurrently against the same local DB without a lock/mutex | Use a single sync-owner mechanism (e.g. a DB-backed lock row, or Workmanager-only-when-app-backgrounded gating) so foreground and background sync never run simultaneously against the same SQLite/Drift file |
| Drift schema versioning | Treating schema migration as low-stakes because "it's just a cache" once the outbox table also lives in the same DB | Apply strict, tested, non-destructive migration discipline specifically to the outbox table (Pitfall 10) |

## Performance Traps

Patterns that work at small scale but fail as usage grows.

| Trap | Symptoms | Prevention | When It Breaks |
|------|----------|------------|-----------------|
| Unbounded outbox growth during extended offline periods | App startup/sync slows down proportional to days offline; large flush bursts on reconnect | Cap outbox size or coalesce redundant edits to the same entity (e.g. multiple offline edits to the same item field collapse to one outbox entry) before flush | Multi-day offline use with frequent edits — plausible for this app's actual use case (home inventory, not always-connected) |
| Full-table local queries without `group_id`/index on every cache read | List screens slow down as multiple groups' data accumulates in one local table over device lifetime | Index local tables on `(group_id, updated_at)` at minimum; never do table-wide scans for a group-scoped read | Once a user has been a member of 3+ groups over the app's lifetime and cached data for all of them persists locally |
| Concurrent foreground + background (Workmanager) sync against the same SQLite file | Intermittent DB-lock errors, dropped writes, or Drift stream listeners missing updates | Single sync-owner lock (see Integration Gotchas row above) | As soon as Workmanager's periodic sync and an app-foreground reconnect-triggered sync can overlap — likely from day one of the sync-engine phase, not just "at scale" |
| Attachment/photo blobs stored inline in the same DB file as JSON entity rows | DB file size balloons, backup/restore and migration operations slow down | Store binaries on the filesystem (as the app's existing "on-disk image cache" already does) with the DB holding only a path/hash reference, not blob bytes | Any user with more than a handful of items with photos — this is a near-term concern, not a hypothetical-scale one, given items/attachments/QR labels already exist |

## Security Mistakes

Domain-specific security issues beyond general web security, specific to this app's multi-tenant + offline retrofit.

| Mistake | Risk | Prevention |
|---------|------|------------|
| Persisting decrypted domain data (items, expenses, financial records) in a local DB with no encryption-at-rest beyond OS-level protections | A lost/stolen device exposes full offline-cached inventory and financial data (expenses/wallets/budgets module) beyond what `flutter_secure_storage`'s narrower scope (auth token only) currently protects | Evaluate SQLCipher/Drift's encrypted-at-rest options for the local DB, especially given the Expenses module now stores financial data locally under this milestone — this is a materially larger attack surface than "just cache the item list" |
| Outbox rows retaining another user's/session's pending mutations after logout on a shared device | A second user logging into the same device could have the first user's queued-but-unsynced mutations silently flush under their session/group | Session-stamp outbox rows (Pitfall 4) and explicitly purge or block replay of any outbox rows not owned by the currently authenticated session on logout/login boundary |
| Group-scoped cache not cleared/isolated when the *same* logged-in user is removed from a group by an admin while offline | Stale offline reads/writes for a group the user no longer has access to could still be shown or (worse) still attempt to sync after the fact | On reconnect, validate the user's current group membership list against locally cached group-scoped data and outbox entries; purge/flag data for groups no longer accessible |

## UX Pitfalls

Common user experience mistakes specific to this retrofit.

| Pitfall | User Impact | Better Approach |
|---------|-------------|-------------------|
| Silent conflict resolution with no visible trace | User discovers data loss days later with no explanation of what happened or why | Per-entity sync status (already scoped) must include a distinct "conflict — needs your review" state, not just pending/synced |
| Treating "offline" as binary (green/red banner) when the real state is per-entity (some synced, some pending, some conflicted, some blocked on re-auth) | User can't tell whether it's safe to close the app, switch groups, or trust what they're viewing | Extend `network_banner` per the milestone's own scope, but also surface per-screen/per-entity indicators, not just a single global banner |
| Letting a user print/export a QR label or share a deep link for an entity still pending server reconciliation (Pitfall 3) | A physically printed label or shared link becomes permanently wrong once the real server id is assigned | Block or clearly warn on export/print/share actions for any entity in "pending sync" state |
| No way for the user to force-retry or see *why* an outbox item is stuck (e.g. blocked on re-auth per Pitfall 4) | User perceives the app as "broken" rather than understanding a specific, resolvable blocker | Manual sync trigger (already scoped) should also expose per-item failure reasons, not just a spinner |

## "Looks Done But Isn't" Checklist

Things that appear complete but are missing critical pieces.

- [ ] **Client-side IDs for offline creates:** Often missing a structurally distinct namespace from server IDs — verify temp ids can never be confused with server ids anywhere they're rendered, stored as foreign keys, or exported (QR/print/deep link).
- [ ] **Outbox/mutation queue:** Often missing group_id and session/user-id snapshot columns — verify by writing the "switch group with pending outbox" and "token expires mid-flush" integration tests before considering the queue done.
- [ ] **Cache-aware repository retrofit (27 repos):** Often missing group-scoping on local queries and a corresponding WS-invalidate-to-cache-patch migration — verify every retrofitted repo against both the local-DB group isolation test and the WS-patch checklist, not just "reads work offline."
- [ ] **Conflict resolution:** Often missing the delete-vs-edit case entirely (teams test edit-vs-edit and stop) — verify with an explicit delete-vs-edit-conflict test per the milestone's own phase-5 verification note.
- [ ] **Schema migrations:** Often tested only against empty/cache-only tables — verify migration tests run against fixtures with a non-empty outbox table specifically.
- [ ] **Attachment sync:** Often implemented as "just another outbox entry" — verify a dedicated lane/priority exists so small JSON mutations are never blocked behind a photo upload, and verify a re-upload-avoidance mechanism (content hash) exists.
- [ ] **Background (Workmanager) sync:** Often missing a single-owner lock against concurrent foreground sync — verify with a test that triggers both simultaneously and asserts no DB lock errors / no double-apply.

## Recovery Strategies

When pitfalls occur despite prevention, how to recover.

| Pitfall | Recovery Cost | Recovery Steps |
|---------|----------------|------------------|
| Cross-tenant data leak from stale group-id in outbox replay (Pitfall 1) | HIGH | Server-side: identify and roll back/flag the misattributed mutation by request timestamp + client id; client-side: ship a hotfix forcing outbox flush to require an explicit per-request group override before any further replay; audit logs for other occurrences across users |
| Duplicate records from non-idempotent retry (Pitfall 5) | MEDIUM | Deduplicate server-side by client-generated id (if present) or by content+timestamp heuristic; ship idempotency-key support if not already present; add a client-side reconciliation pass that detects and merges near-duplicate entities created by the same device within a short window |
| Silent data loss from whole-record LWW (Pitfall 6) | HIGH (data is gone unless server has audit/version history) | If the backend retains any version history/audit log, offer a "recover previous version" flow; otherwise, this is unrecoverable — treat as strong motivation to get field-level/tombstone handling right before wide rollout, not after |
| Outbox data lost in a bad schema migration (Pitfall 10) | HIGH (device-only data, likely unrecoverable) | If the belt-and-suspenders backup table (recommended in Pitfall 10) exists, restore from it; otherwise, this is why that backup step is not optional for the outbox table specifically |
| WS invalidate clobbering an unsynced optimistic edit (Pitfall 9) | LOW | Re-apply the local optimistic value from the still-pending outbox row once detected (the outbox is still the source of truth for unsynced changes) and re-queue if needed — recoverable as long as the outbox row itself wasn't also lost |

## Pitfall-to-Phase Mapping

How roadmap phases should address these pitfalls.

| Pitfall | Prevention Phase | Verification |
|---------|-------------------|----------------|
| 1. Stale group-id in outbox replay | Phase 3 (outbox schema: `group_id` column) | Integration test: queue offline edit under Group A, switch to Group B offline, reconnect, assert mutation applied to Group A |
| 2. Cache not partitioned by group | Phase 1 (schema: `group_id` on every table) / Phase 2 (query scoping) | Repo test matrix: Group A query returns zero Group B rows even when both present locally |
| 3. Client ID collision / premature export of temp ids | Phase 3 (namespaced ID scheme + mapping table) / Phase 6 (gate QR/print/deep-link on reconciliation) | Test: create item offline, attempt QR export before sync — must block/warn; test: offline item with offline location reference reconciles both ids and rewrites the FK |
| 4. 401-refresh race with outbox replay | Phase 3 (session-stamp outbox rows) / Phase 4 (serial flush design) | Test: 5 pending mutations, refresh fails on first — remaining 4 preserved, user told to re-auth, no replay under a different session |
| 5. Missing idempotency causing duplicates | Backend-dependency audit (parallel, gates phase 4/5) / Phase 3 (key generation at enqueue) | Backend audit produces explicit yes/no; if no, verify check-before-create fallback works for offline-created entities |
| 6. Naive LWW / delete-vs-edit data loss | Phase 1 (data model decision: field-level vs whole-record) / Phase 5 (resolution + UI) | Two distinct tests: edit-vs-edit (different fields, both survive) and delete-vs-edit (surfaced as conflict, not silently resolved) |
| 7. Attachments starving JSON mutations / re-upload waste | Phase 3 (dual-lane outbox schema) | Test: queue 1 large photo + 5 small JSON mutations offline, reconnect — JSON mutations complete without waiting on the photo; retry of a failed upload does not re-send unchanged bytes (hash check) |
| 8. Big-bang retrofit across all 29 modules | Phases 1–5 (pilot `items` only) / Phase 6 (explicit online-only-modules decision as first task) | Gate: phase 6 does not start until pilot module passes all tests above; phase 6 opening deliverable is the online-only module list, not code |
| 9. WS invalidate breaking local-first reads | Phase 2 (define WS-patch contract on pilot) / Phase 6 (per-module retrofit checklist item) | Test: WS event arrives for an entity with a pending outbox mutation — local optimistic value is not clobbered; per-module checklist tracks all 31 call sites migrated |
| 10. Migration data loss with unflushed outbox | Phase 1 (migration test harness + non-destructive discipline) / Phase 3 (outbox-specific migration tests) | CI test: seed non-empty outbox, run version N→N+1 migration, assert all rows intact and replayable |

## Sources

- Direct codebase inspection (HIGH confidence, verified against source): `lib/core/api/interceptors/group_header_interceptor.dart`, `lib/features/settings/controllers/active_group_notifier.dart`, `lib/core/api/interceptors/auth_interceptor.dart`, `lib/core/websocket/websocket_service.dart`, `lib/features/items/data/items_repository.dart`, `lib/features/items/data/items_controller.dart`, `.planning/PROJECT.md`, `/home/kinan/.claude/plans/i-want-you-to-harmonic-mountain.md` (milestone scope doc)
- [Offline-first mobile app background sync: conflicts, retries, UX (AppMaster)](https://appmaster.io/blog/offline-first-background-sync-conflict-retries-ux)
- [The Hidden Problems of Offline-First Sync: Idempotency, Retry Storms, and Dead Letters (DEV Community)](https://dev.to/salazarismo/the-hidden-problems-of-offline-first-sync-idempotency-retry-storms-and-dead-letters-1no8)
- [Offline-First Done Right: Sync Patterns for Real-World Mobile Networks](https://developersvoice.com/blog/mobile/offline-first-sync-patterns/)
- [Multi-tenant session management: Isolation patterns that actually work (WorkOS)](https://workos.com/blog/multi-tenant-session-management)
- [Preventing Cross-Tenant Data Leakage in Multi-Tenant SaaS Systems (Agnite Studio)](https://agnitestudio.com/blog/preventing-cross-tenant-leakage/)
- [Multi-Tenant Leakage: When "Row-Level Security" Fails in SaaS (Medium/InstaTunnel)](https://medium.com/@instatunnel/multi-tenant-leakage-when-row-level-security-fails-in-saas-da25f40c788c)
- [Client-Generated IDs vs. Server-Generated IDs](https://www.techyourchance.com/client-generated-ids-vs-server-generated-ids/)
- [Client ID — PowerSync docs](https://docs.powersync.com/usage/sync-rules/client-id)
- [Custom Conflict Resolution — PowerSync docs](https://docs.powersync.com/handling-writes/custom-conflict-resolution)
- [SQLite Conflict Resolution for Mobile Sync Engines](https://www.sqliteforum.com/p/building-a-mobile-sync-engine-with-1a2)
- [Sync Conflict Handling in Offline-First PWAs: How to Merge Without Lying to the User (DEV Community)](https://dev.to/crisiscoresystems/sync-conflict-handling-in-offline-first-pwas-how-to-merge-without-lying-to-the-user-59i3)
- [Migrate to Drift — Simon Binder (official Drift docs)](https://drift.simonbinder.eu/guides/migrating_to_drift/)
- [Drift FAQ — Simon Binder (official Drift docs)](https://drift.simonbinder.eu/faq/)

---
*Pitfalls research for: Offline mode + bidirectional sync retrofit onto hoomi_app v8.0*
*Researched: 2026-07-24*
