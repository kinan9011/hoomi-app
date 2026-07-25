# Phase 163: Tier 2 Write+Sync Rollout - Context

**Gathered:** 2026-07-25
**Status:** Ready for planning
**Mode:** Autonomous smart-discuss (recommended defaults selected)

<domain>
## Phase Boundary

Phase 163 extends the offline read+write+sync pattern proven on `items` (Phases 158-161) to four Tier 2 modules: `maintenance`, `calendar`, `recipes`, and `templates`. Each module gets a `Cached{Feature}Repository` decorator that owns the Drift-backed cache, routes writes through the `OutboxController` for durable queueing, and lets the `SyncEngine` push and pull mutations against the same backend endpoints that the original repositories already use. Conflict resolution is the same LWW + delete-vs-edit + additive-delta machinery the items pilot shipped in Phase 161.

This phase does NOT add a new sync architecture, does NOT introduce CRDT/OT machinery, does NOT change the conflict trace format, does NOT add manual resync / diagnostics UX (that is Phase 164), and does NOT extend the pattern to `payments`, `subscription_tracker`, `admin`, or any other module that is explicitly online-only. The four modules in scope are the only ones whose repository surface is mutated by users and whose content is meaningful to view offline.

`calendar` is special: the calendar view aggregates `maintenance` entries and `subscription_tracker` billing dates into one per-day event map, and recurring maintenance entries (`recurringIntervalDays > 0`) are expanded into multiple occurrences for the visible month. The local expansion must produce the exact same set of (entry, date) pairs the server would, so that going offline and back produces no duplicate or missing events.

</domain>

<decisions>
## Implementation Decisions

### Module Coverage and Reuse
- **D-01:** Apply the items pilot pattern (Phase 158-161) to the four modules mechanically. One `Cached{Feature}Repository` decorator per module wrapping the existing repository; one entity_type per module in the `CachedEntities` table; one provider override per module in `lib/main.dart`. No new architecture, no new conflict kinds.
- **D-02:** The four modules' existing repositories (`MaintenanceRepository`, `CalendarRepository`, `RecipesRepository`, `TemplatesRepository`) are kept verbatim. The decorators add cache + outbox + sync on top. If a repository method is not currently called by any UI or controller, it does not need a cached variant.
- **D-03:** `CalendarRepository.fetchMonthEvents` aggregates `maintenance` (scheduled + completed) and `subscription_tracker` calendar data. After Phase 163 lands, the `subscription_tracker` portion stays online-only (it is `payments`-adjacent and explicitly carved out as such in Phase 162), while the `maintenance` portion is served from the new `CachedMaintenanceRepository`. The calendar decorator therefore only caches and syncs the maintenance half; subscription data continues to require connectivity, and offline calendar mode shows "subscriptions unavailable offline" inside the same screen.
- **D-04:** `recipes` is treated as a regular CRUD module. The `meal_plan_calendar` controller continues to read maintenance + subscription data for its grouped agenda; it does NOT get offline CRUD. `recipe_add_to_list` is a write that creates a shopping list item, which is a `shopping` mutation; it is out of scope for Phase 163 (shopping stays read-only-offline per Phase 162). Recipes CRUD + tag CRUD + favourite toggle are in scope.
- **D-05:** `templates` is read-mostly but does have create/edit/delete. Treat it as a regular CRUD module with the same outbox + conflict path as the other three.

### Cache Key Strategy
- **D-06:** Entity types: `maintenance_entry` for individual maintenance entries, `recipe` for full recipe details, `template` for individual templates. List shapes are cached as composite-key rows using the same `entity_id = "{module}:list:{groupIdHash}:{filters}"` convention Phase 158 established for items, with the module prefix swapped in.
- **D-07:** Group isolation is enforced at every read and write via `group_id` filter on `CachedEntities`, exactly as the items pilot does. No cross-group leakage. Tests cover this for each of the four new modules.

### Outbox and Sync Engine Generalization
- **D-08:** Extend the existing `OutboxEntries.payload_json` and `entity_type` to carry the new module shapes. No new outbox table is needed; the existing schema already discriminates on `entity_type` and stores arbitrary JSON.
- **D-09:** Generalize `SyncEngine._dispatch()` to handle the four new entity types alongside `items`. The dispatch table maps `(entity_type, operation)` to the correct inner-repository method (e.g. `maintenance_entry` + `update` -> `MaintenanceRepository.updateEntry`). The items-specific dispatch logic remains and is not rewritten.
- **D-10:** Generalize `SyncEngine.pullDeltas()` and `SyncReconciler` to dispatch by `entity_type`. Each module gets a `pull{Module}()` method that fetches the canonical server list, writes through to `CachedEntities`, and updates the `SyncCursors` row for that module. Reconciler soft-delete-missing sweep is feature-agnostic and works unchanged.
- **D-11:** Conflict resolver dispatch generalizes the same way: the resolver selects behavior by `entity_type`. Items, printing, utilities, and additive-counter semantics are preserved; the four new modules use the standard LWW + delete-vs-edit semantics (no additive counters, no cumulative readings). The shared `ConflictResolver` and `ConflictRecordStore` from Phase 161 are reused as-is.
- **D-12:** Outbox operation identity and idempotency keys are generated the same way as items: stable per mutation, captured at enqueue time, replay-safe under retry.

### Calendar Recurrence (the central non-mechanical decision)
- **D-13:** A maintenance entry with `recurringIntervalDays > 0` and a non-null `scheduledDate` represents a recurring rule. The server's expansion of that rule for a visible month range is the set of all `scheduledDate + k * recurringIntervalDays` (k >= 0) that fall within that range, MINUS any dates where the server already has a stored entry from a prior completion (the server creates a new entry on each completion, so a stored entry at `scheduledDate + k*N` is the server's authoritative answer for that k, not a synthetic one). — **Reversibility:** one-way — once the local expansion algorithm is encoded in `CalendarRepository.fetchMonthEvents` and tested, downstream users may rely on the exact form for offline display.
- **D-14:** The local recurrence expansion is implemented as a pure function `expandMaintenanceOccurrences(entry, rangeStart, rangeEnd) -> List<DateTime>` in `lib/features/calendar/data/recurrence_expander.dart`. Pure function, no I/O, fully unit-testable against a known server fixture (the math is `DateTime.add(Duration(days: N * k))` plus a stored-entry dedup; the server's stored entries are exactly the ones `CachedMaintenanceRepository` returns).
- **D-15:** When a maintenance entry is marked complete locally while offline, the outbox queues the `markComplete` mutation with the existing entry id. The local cache is updated to set `completedDate = now()`. The next-scheduled occurrence is NOT synthesized locally as a new row — it is the server's job to create it on completion, and Phase 163 does not pre-empt that. This means the calendar view between "marked complete offline" and "sync runs" shows the entry on its current scheduled date with a completed marker, and the future occurrence only appears after sync has completed. (See D-20 for the test that proves no duplicate/missing events after a sync round-trip.)
- **D-16:** A `recurringIntervalDays <= 0` entry produces exactly one occurrence at its `scheduledDate` (or its `completedDate` for the completed tab), the same as today. The current behavior is preserved.
- **D-17:** A maintenance entry whose `recurringIntervalDays > 0` and `scheduledDate` is null is filtered out of the calendar view (no occurrences can be computed). This matches what the server would do (no base date -> no expansion).
- **D-18:** Recurrence expansion runs at the `CalendarRepository` layer, NOT in the cache layer. The cache stores raw entries as they came from the server; expansion is a view concern applied when the calendar reads them. This keeps the cache authoritative and matches the server's data model.
- **D-19:** The expansion is deterministic: same entry, same range, same answer, on every device, in every locale. No time-zone conversion is performed on the recurring dates (the stored `scheduledDate` is a UTC date with no time component; expansion stays in UTC).
- **D-20:** Verification covers: (a) a known recurring entry produces the exact occurrence set a server fixture would, for a visible month; (b) after offline mark-complete + sync, the calendar shows no duplicate of the completed entry AND shows the server-created next entry at the correct date; (c) changing `recurringIntervalDays` on a stored entry changes the future expansion accordingly on the next pull; (d) a recurring entry created offline (queued in outbox) expands consistently with how the server will create the next occurrence once it processes the create.

### Group / Session / Connectivity Discipline
- **D-21:** Each module's outbox mutation captures `group_id` and `session_id` at enqueue time, exactly as the items pilot does. Group/session switches do not repoint a queued mutation.
- **D-22:** Each new `cached{Feature}RepositoryProvider` is wired into `lib/main.dart`'s `ProviderScope` overrides in the same shape as `cachedItemsRepositoryProvider`. No call-site changes at controllers or screens because every existing `ref.watch(xRepositoryProvider)` resolves to the decorator transparently.
- **D-23:** `SyncEngine` reads `onlineStatusProvider` and the 5s cooldown the same way it does for items. Each module's background refresh fires only when online and outside the cooldown.

### UI Surface
- **D-24:** No new UI hint is required for any of the four modules. The existing `network/sync` banner from Phase 162 surfaces pending state for ALL modules uniformly. The user does not see a per-module "this one is offline" indicator.
- **D-25:** Controllers and screens do not need to change shape. They call the same `repository.fetchX()` / `repository.updateX()` etc. as today; the decorator handles cache + outbox transparently. `PendingSyncGuard` already covers all four modules because it is keyed on `entity_type` and the outbox now has those entries.
- **D-26:** No new conflict-trace UI for these modules in this phase. The trace rows written under `entity_type` of `maintenance_entry`, `recipe`, or `template` are visible via the existing Phase 161 conflict-record API; their UI surface in the items/marketscope is deferred to Phase 164 diagnostics work.

### Tests
- **D-27:** One `cached_{module}_repository_test.dart` per module (4 files), mirroring `cached_items_repository_test.dart`'s shape but ADDING write-and-sync coverage: cache hit, cache miss -> network, group isolation, background refresh fires only when online, optimistic update enqueues to outbox, queue drain pushes the mutation, conflict detection fires the resolver, and a clean conflict trace is recorded.
- **D-28:** One `recurrence_expander_test.dart` covering the D-13 algorithm: zero interval, one occurrence; non-zero interval within range; non-zero interval spanning range boundaries; null scheduledDate; stored-entry dedup; UTC normalization.
- **D-29:** One `sync_engine_tier2_test.dart` covering: outbox dispatch for each of the four new entity types, pull reconciliation for each, group isolation across modules, FIFO ordering preserved when mixed with items outbox rows, and a single end-to-end scenario that proves "no duplicate or missing recurring events after sync" by recreating the offline mark-complete -> sync -> calendar display sequence.
- **D-30:** Existing module tests (maintenance, calendar, recipes, templates) continue to pass. They were written against the inner `*Repository` classes, which the decorators delegate to; no test changes required for backward compatibility.

### Claude's Discretion
- Exact entity_id encoding for list shapes (mirror items' `{module}:list:{groupIdHash}:{filterHash}` form; pick filters per module).
- Pull-pagination strategy per module (reuse whatever the existing repository already does — the sync engine is not a place to revisit pagination).
- The exact dispatch table inside `SyncEngine._dispatch()` for the new entity types, provided each entry routes to the correct inner-repository method.
- Whether to factor the four new decorators through a shared `CachedReadWriteMixin` or keep them as standalone classes (the items pilot kept them standalone; match that).

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Scope and Requirements
- `.planning/ROADMAP.md` § Phase 163 — phase goal, dependency on Phase 162, three success criteria, and the explicit `calendar recurrence matches server rules` requirement.
- `.planning/REQUIREMENTS.md` § ROLLOUT — ROLLOUT-01 and ROLLOUT-02 with traceability.
- `.planning/PROJECT.md` § v8.0 — offline/sync target architecture and project constraints.
- `.planning/STATE.md` § Accumulated Context — items pilot, persistence, and Phase 162 read-rollout decisions.

### Prior Offline/Sync Decisions (the proven pattern)
- `.planning/phases/hoomi_app-158-cache-aware-reads-items-pilot/158-CONTEXT.md` — decorator pattern, cache key strategy, `group_id` discipline, background refresh wiring.
- `.planning/phases/hoomi_app-158-cache-aware-reads-items-pilot/158-01-PLAN.md` — `CachedItemsRepository` decorator implementation.
- `.planning/phases/hoomi_app-158-cache-aware-reads-items-pilot/158-02-PLAN.md` — background refresh + connectivity listener wiring.
- `.planning/phases/hoomi_app-159-client-ids-outbox-items-pilot/159-CONTEXT.md` — outbox schema, idempotency keys, group/session capture.
- `.planning/phases/hoomi_app-160-sync-engine-items-pilot/160-CONTEXT.md` and `160-PATTERNS.md` — push-before-pull ordering, full-refetch fallback, error classification, reconciler design.
- `.planning/phases/hoomi_app-161-conflict-resolution-items-pilot/161-CONTEXT.md` — LWW rules, delete-vs-edit, additive counters, conflict trace schema.
- `.planning/phases/hoomi_app-162-tier-1-read-rollout-online-only-decision/162-CONTEXT.md` — Tier 1 decorator pattern, `RequiresConnectionScreen` for online-only modules, provider override pattern, `CachedDashboardRepository` and `CachedReportsRepository` examples.

### Persistence and Backend Constraints
- `.planning/phases/hoomi_app-157-persistence-foundation-backend-dependency-audit/157-BACKEND-AUDIT.md` — no server tombstones/idempotency/delta cursors; partial `updated_at` support; full-refetch fallback in use.

### Existing Implementation
- `lib/core/offline/sync_engine.dart` — serialized outbox dispatch, push/pull ordering, items-specific dispatch table to generalize.
- `lib/core/offline/sync_reconciler.dart` — group-scoped cache reconciliation and soft-delete behavior.
- `lib/core/offline/outbox_controller.dart` — durable FIFO mutation records, timestamps, status, and idempotency keys.
- `lib/core/offline/conflict_resolver.dart` — LWW + delete-vs-edit + additive-delta resolution.
- `lib/core/offline/conflict_record_store.dart` — feature-agnostic persistent conflict trace.
- `lib/core/offline/hoomi_offline_database.dart` — `CachedEntities`, `SyncCursors`, `OutboxEntries`, `ConflictRecords` tables; current schema baseline.
- `lib/core/offline/cached_read_decorator_mixin.dart` — read-caching helpers reused by decorators.
- `lib/core/offline/group_id_hash.dart` — group-id hashing helper.
- `lib/features/items/data/cached_items_repository.dart` — the canonical pattern this phase replicates for four new modules.
- `lib/features/items/data/items_repository.dart` — the inner repository the decorator wraps.
- `lib/features/maintenance/data/maintenance_repository.dart` — inner maintenance repository (create, update, delete, markComplete, snooze, fetch).
- `lib/features/maintenance/data/maintenance_controller.dart` — controller that uses the repository; no changes needed if decorator is transparent.
- `lib/features/calendar/data/calendar_repository.dart` — aggregates maintenance + subscription; the `fetchMonthEvents` shape is what the new decorator caches.
- `lib/features/calendar/data/calendar_controller.dart` — calendar state and load.
- `lib/features/calendar/models/calendar_event.dart` — `CalendarEventMaintenance` and `CalendarEventSubscription` event shapes.
- `lib/features/recipes/data/recipes_repository.dart` — inner recipes repository.
- `lib/features/recipes/data/recipe_*.dart` — recipes controllers; no changes needed if decorator is transparent.
- `lib/features/templates/data/templates_repository.dart` — inner templates repository.
- `lib/features/templates/data/templates_controller.dart` and `template_detail_controller.dart` — controllers; no changes needed if decorator is transparent.
- `lib/features/items/models/item_models.dart` — `MaintenanceEntrySummary`, `MaintenanceEntryCreate`, `MaintenanceEntryUpdate` (carries `recurringIntervalDays` and `scheduledDate`).
- `lib/main.dart` — `ProviderScope` overrides where each new `cached{Feature}RepositoryProvider` is wired.

### Recurrence Spec Reference
- `lib/features/items/models/item_models.dart` — `recurringIntervalDays` field shape and defaults.
- The server's recurrence semantics: each completion of a recurring entry creates a new entry at `oldScheduledDate + recurringIntervalDays` (UTC date with no time component). See the existing calendar research in `.planning/milestones/v3.0-phases/48-calendar-maintenance-analytics/48-RESEARCH.md` for the original snooze/recurrence math (Dart `DateTime(y, m+1, d)` for month math; matches the web frontend).

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `CachedItemsRepository`: the canonical pattern. `Cached{Feature}Repository` decorators for maintenance, recipes, and templates should mirror its constructor (`{required {Module}Repository inner, required AppDatabase db, required int? Function() activeGroupId, required OutboxController outboxController, ...}`), its read methods (cache-first, background refresh via `scheduleMicrotask`), its write methods (optimistic update + outbox enqueue), and its background-refresh surface (`refreshTrackedKeys`, `invalidate{Module}`).
- `CachedReadDecoratorMixin`: shared read helpers; reuse where applicable.
- `SyncEngine._dispatch()`: the single serialized choke point where module-specific dispatch is added. Generalize the existing items-specific branch to a `Map<String, _DispatchHandler>` keyed by `(entity_type, operation)`.
- `SyncReconciler`: feature-agnostic cache upsert + soft-delete; works unchanged.
- `OutboxController.enqueue()`: already accepts arbitrary `entity_type` and `payload_json`; no schema change needed.
- `ConflictResolver`: feature-agnostic LWW + delete-vs-edit logic; dispatch the standard semantics for the four new entity types.
- `ConflictRecordStore`: already keyed on `entity_type`; new types flow through without code change.
- `PendingSyncGuard` and `PendingSyncRegistry`: feature-agnostic; new entity types register themselves.
- `groupIdHash` helper: reused for cache keys.

### Established Patterns
- Core offline storage is feature-agnostic, JSON-based, and always scoped by `group_id`.
- Push is serialized and happens before pull; concurrent logic must preserve that ordering and shared lock.
- Backend lacks delta cursors and tombstones, so sync uses full refetch and infers a confirmed missing server item as deletion.
- `updatedAt` is the only available general version marker.
- Drift migrations must preserve populated outbox + cache data.
- The items pilot's pattern for `lib/main.dart` provider overrides is the template for the four new decorators.
- `local_mutation_event.dart` invalidates UI caches after a write; new modules hook the same event.

### Integration Points
- The four decorators compose: `CachedMaintenanceRepository` is consumed by `CachedCalendarRepository` (which also consumes `subscriptionTrackerRepositoryProvider` directly because subscription data is online-only). `CachedRecipesRepository` and `CachedTemplatesRepository` are consumed by their existing controllers.
- `SyncEngine` is extended (not forked) to dispatch the four new entity types through the same `flushOutbox`/`pullDeltas` cycle.
- `lib/main.dart` `ProviderScope` adds four new `cachedXRepositoryProvider` overrides, and `SyncEngine`'s constructor now takes the four new inner repositories.
- `CalendarRepository.fetchMonthEvents` becomes the one place where `recurrence_expander.expandMaintenanceOccurrences` is applied to the cached maintenance list.
- The 5s cooldown and `onlineStatusProvider` listener are reused; the four new decorators plug into the same provider.

</code_context>

<specifics>
## Specific Ideas

- The phase is "mechanical extension with one careful exception": the calendar recurrence expansion (D-13..D-20). Everything else is pattern replication.
- The recurrence expansion is a pure function so it can be tested with a known server fixture independent of network, dio, Drift, or Riverpod.
- The "no duplicate or missing recurring events after sync" success criterion is a single, focused integration test: offline mark-complete -> sync -> calendar shows the new entry on the right date and the completed entry stays on its old date. This test is the single source of truth for D-13.
- The existing calendar screen keeps working unchanged because the decorator returns the same `Map<DateTime, List<CalendarEvent>>` shape from the same `fetchMonthEvents` method.
- Provider overrides are additive; nothing in the existing override list changes shape.

</specifics>

<deferred>
## Deferred Ideas

- Full sync diagnostics / history screen, retry controls, app-wide sync-state UX — Phase 164.
- Conflict UI (markers + review sheets) for maintenance, recipes, templates — Phase 164.
- Offline CRUD on `meal_plan_calendar`, `recipe_add_to_list`, `payments`, `subscription_tracker`, `admin` — out of scope.
- Backend idempotency keys, tombstones, monotonic versions, delta cursors — backend work outside this Flutter milestone.
- CRDT/operational-transform or per-field interactive merge UI — explicitly out of scope.
- Local "create next occurrence" when marking a recurring maintenance complete offline — defer until the backend has explicit recurrence-creation support; today, the server is the single source of truth for new occurrences (D-15).
- Date-range filter and snooze UI changes for maintenance — already shipped in milestone v3.0 phase 48; no changes in this phase.

</deferred>

---
*Phase: 163-tier-2-write-sync-rollout*
*Context gathered: 2026-07-25*
