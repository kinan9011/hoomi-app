# Architecture Research

**Domain:** Offline mode + bidirectional sync retrofit into an existing Flutter app (hoomi_app, 27-repo Dio/Riverpod codebase)
**Researched:** 2026-07-24
**Confidence:** HIGH (all claims grounded in read source files; Drift/offline-pattern claims cross-checked against current web sources — see Sources)

**Supersedes:** the previous version of this file (from the v1.0 MVP milestone, dated 2026-05-08). This is a new research pass for the v8.0 Offline Mode + Sync milestone — not a "what does the ecosystem look like" survey, but an integration analysis against the specific, already-read codebase. Every recommendation below cites the exact file:line it targets or replaces.

## Standard Architecture (target end-state)

```
┌──────────────────────────────────────────────────────────────────────────┐
│  UI (ConsumerWidget) — e.g. item_form_screen.dart                        │
├──────────────────────────────────────────────────────────────────────────┤
│  Controllers (StateNotifier)                                             │
│   ItemsController │ DashboardController │ TaxonomyController │ ...       │
│        ▲ ref.listen(wsEventStreamProvider)   ▲ ref.listen(localMutationBus)│
├────────┴───────────────────────────────────────┴──────────────────────────┤
│  NEW: Decorator repos (per feature, opt-in)   │  NEW: Outbox processor    │
│   CachedItemsRepository(delegate, dao)        │  (drains OutboxEntries)   │
├────────────────────────────────────────────────┴──────────────────────────┤
│  EXISTING: Plain Dio repos (27x, unmodified)   │  NEW: SyncEngine         │
│   ItemsRepository(Dio) → server                │  (push/pull/backoff)    │
├─────────────────────────────────────────────────────────────────────────┤
│  NEW: lib/core/offline/ — Drift AppDatabase (generic entity-store +      │
│  outbox + sync-cursor + id-mapping tables), feature-agnostic             │
├─────────────────────────────────────────────────────────────────────────┤
│  EXISTING: connectivity_service.dart (Stream<bool>) │ websocket_service   │
│  .dart (backoff formula reused, not duplicated)                          │
└─────────────────────────────────────────────────────────────────────────┘
```

### Component Responsibilities

| Component | Responsibility | New or Modified |
|-----------|----------------|------------------|
| `lib/core/offline/database/app_database.dart` | Single Drift DB: generic `CachedEntities`, `OutboxEntries`, `SyncCursors`, `IdMappings` tables | **NEW** |
| `lib/core/offline/read_through.dart` | Generic "read local, background-refresh remote, upsert" helper reused by every feature decorator | **NEW** |
| `lib/features/{f}/data/{f}_offline_repository.dart` | Per-feature decorator wrapping the existing plain repo; same read method signatures | **NEW**, one per rolled-out feature |
| `lib/features/*/data/*_repository.dart` (27 files) | Remote data source — **untouched**, still `Repo(Dio)` | UNCHANGED |
| `lib/core/offline/outbox/outbox_queue.dart` | Persistent ordered mutation queue, idempotency keys | **NEW** |
| `lib/core/offline/sync/sync_engine.dart` | Push outbox → pull deltas → reconcile; reuses WS backoff formula + connectivity stream | **NEW** |
| `lib/core/events/local_mutation_bus.dart` | New `EventBus<LocalMutationEvent>` implementation for optimistic cross-controller fan-out | **NEW**, implements existing `EventBus<T>` interface (`lib/core/events/event_bus.dart:7`) |
| `lib/core/websocket/websocket_service.dart` | Backoff formula extracted to a shared util; WS logic otherwise unchanged | **MODIFIED** (extraction only) |
| `lib/features/items/data/items_controller.dart:139-147` | WS listener — kept, but downstream "refetch" now cache-capable | **UNCHANGED call sites**, behavior changes only via injected repo |
| `lib/features/items/ui/item_form_screen.dart:191-195` | Direct 3-way fan-out on save | **MODIFIED** (Phase 3+): add event-bus publish alongside, then eventually replace |
| `lib/background/background_tasks.dart` | Add a second isolate-safe task for background sync, same bare-dependency pattern as `_runExpiryNotifications` | **MODIFIED** (additive) |

## Recommended Project Structure

```
lib/core/offline/
├── database/
│   ├── app_database.dart        # @DriftDatabase, single connection, schemaVersion + MigrationStrategy
│   ├── tables/
│   │   ├── cached_entities.dart # entityType, entityId, payloadJson, searchText, locationId, updatedAt, deletedAt, syncedAt
│   │   ├── outbox_entries.dart  # id, entityType, entityId(local uuid), op(create/update/delete), payloadJson, idempotencyKey, status, attempts, createdAt
│   │   ├── sync_cursors.dart    # entityType, cursor/updated_since, lastSyncedAt
│   │   └── id_mappings.dart     # entityType, localUuid, serverId
│   └── daos/                    # generic CRUD DAOs, feature-agnostic
├── read_through.dart            # OfflineReadThrough<T> helper (generic, no feature model imports)
├── outbox/
│   ├── outbox_queue.dart        # enqueue/dequeue/mark-synced, idempotency
│   └── outbox_processor.dart    # drains queue against real repos when online
├── sync/
│   ├── backoff.dart             # extracted formula, shared with websocket_service.dart
│   ├── sync_engine.dart         # ValueNotifier<SyncState>, connectivity + workmanager triggers
│   └── conflict_resolver.dart   # version/etag compare, surfaces unresolved conflicts
└── uuid_provider.dart            # wraps `uuid` package for client-side entity IDs

lib/core/events/
└── local_mutation_bus.dart      # new EventBus<LocalMutationEvent> implementation

lib/features/{feature}/data/
└── {feature}_offline_repository.dart   # NEW per-feature decorator (added incrementally, one per rollout phase)
```

### Structure Rationale

- Everything new lives under `lib/core/offline/` and `lib/core/events/` — consistent with the existing rule "features depend on core only, never on each other" (CLAUDE.md, Architecture Decisions). Nothing under `lib/core/` may import a `lib/features/**/models/*` class, or the layering rule breaks and a real circular-import risk appears (see Anti-Patterns).
- Per-feature decorator files live inside the feature's own `data/` folder (next to the existing repo), matching the existing `models/ → data/ → ui/` convention — no new top-level pattern is introduced for callers.
- The 27 existing repository files are **never edited** for the retrofit's foundational phases — this is the central risk-reduction move (see Q1 below).

## Architectural Patterns

### Pattern 1: Decorator around existing Dio repos (not a BaseRepository/mixin)

**What:** A new per-feature class (e.g. `CachedItemsRepository`) that *has-a* `ItemsRepository` (the existing, unmodified class) plus a DAO, and exposes the same read method signatures the controller already calls. It is composed into the provider graph, not inherited into the class hierarchy.

**Why this over a `BaseRepository`/mixin (direct answer to Q1):** There is no existing base class today — shared behavior lives entirely in Dio interceptors (`lib/core/api/interceptors/{auth,group_header,logging,error}_interceptor.dart`, `lib/core/api/api_error_mapper.dart`) plus `dio_cache_interceptor` (`lib/core/api/dio_provider.dart:99-108`). Introducing a base class/mixin *now* would require touching the class declaration line **and constructor** of all 27 repo files simultaneously (`class ItemsRepository extends BaseRepository` or `with CacheAwareMixin`, plus DAO injection into every constructor and every `Provider<Repo>` factory like `itemsRepositoryProvider` at `items_repository.dart:13-15`) before a single line of caching logic exists. That is 27 files of blast radius paid up front, with no ability to land it incrementally.

A decorator, by contrast, is additive: `CachedItemsRepository` is a brand-new file; the existing `ItemsRepository` and its provider are untouched. Only the **controller's** provider wiring changes (one line: swap which provider the controller reads), and only for features being rolled out that phase. This directly matches the scope doc's own phase 6 intent ("some may stay online-only; decide per-feature") — a decorator can be introduced for `items` in isolation, proven, then repeated for `locations`/`tags`/`supplies`/etc. one at a time, while `admin`/`payments`/`reports` never get one at all. A base-class/mixin retrofit has no natural "do 6 of 27 now" checkpoint; it is closer to a big-bang change to the shared type all 27 repos share.

**Trade-off:** Slightly more boilerplate per feature (one new file instead of zero), but each file is small (mostly wiring: which fetch method → which DAO table rows) because the generic logic lives once in `OfflineReadThrough<T>`.

**Example (concrete, targeting `items`):**
```dart
// lib/features/items/data/items_offline_repository.dart — NEW file, ItemsRepository untouched
class CachedItemsRepository {
  CachedItemsRepository(this._delegate, this._dao, this._readThrough);
  final ItemsRepository _delegate;      // existing class, unmodified
  final ItemsDao _dao;                  // generic core DAO, entityType='item'
  final OfflineReadThrough<ItemsPage> _readThrough;

  Future<ItemsPage> fetchItems(ItemsQuery query, {CancelToken? cancelToken}) {
    return _readThrough.read(
      readCache: () => _dao.queryItems(query),               // local-first
      remote: () => _delegate.fetchItems(query, cancelToken: cancelToken), // existing method, verbatim
      writeCache: (page) => _dao.upsertAll(page.items),
    );
  }
  // create/update/delete are NOT decorated here — they go through the outbox (Pattern 3).
}
```

### Pattern 2: Feature-agnostic JSON-blob entity store (avoids a core→features circular dependency)

**What:** `lib/core/offline/` never imports a feature's `@freezed` model class. Instead, one generic Drift table (`CachedEntities`: `entityType TEXT, entityId TEXT, payloadJson TEXT, searchText TEXT, locationId TEXT, updatedAt, deletedAt, syncedAt`) stores every domain entity as its serialized JSON, keyed by `(entityType, entityId)`. Because **all 29 feature models already have `fromJson`/`toJson`** (confirmed in `.planning/PROJECT.md`), each feature's own decorator does the `Model.fromJson(jsonDecode(row.payloadJson))` conversion — `core/` never needs to know the shape.

**Why (direct answer to Q2):** The natural-looking alternative — a Drift `@DriftDatabase` in `core/` whose table list is assembled from per-feature table definitions — would require `core/offline/database/app_database.dart` to `import '../../features/items/models/item_models.dart'` (or the feature's Drift table file) to register that feature's table. That is exactly the circular dependency the question flags: `core` importing `features` while every feature already imports `core`. The JSON-blob-plus-generic-indexed-columns design sidesteps this entirely — `core/offline/` is a self-contained, feature-agnostic key/value+outbox store; features depend on it (as they already depend on `core/api`, `core/websocket`, etc.), never the reverse.

**When to use:** For the ~90% of offline query needs (exact-match filters, prefix/substring search, sort by an indexed column). `searchText` and `locationId` are generic, denormalized columns any feature can populate on upsert (plain strings — no model coupling). For entities needing genuinely relational offline queries later, add more generic indexed columns to `CachedEntities` rather than per-feature tables — keep the schema one table, not 29.

**Trade-off:** Complex offline filtering (e.g. `ItemsQuery`'s `customFieldFilters`, `itemTypes`, `assignedModules` — `items_repository.dart`/`item_models.dart`) may need a `json_extract()` SQL predicate against `payloadJson` for less-common filters, which is slower than a typed column but avoids schema coupling. Pilot this specifically on `items` (the most filter-heavy entity) before assuming it generalizes — see Build Order.

### Pattern 3: Backoff-formula reuse between WebSocket and SyncEngine (not two backoff implementations)

**What:** Extract the existing formula at `lib/core/websocket/websocket_service.dart:161-164` —
```dart
final delaySec = min(pow(2, _reconnectAttempts).toInt(), Env.wsMaxBackoffSeconds);
```
— into `lib/core/offline/sync/backoff.dart` as `int nextDelaySeconds(int attempt, int capSeconds)`. `WebSocketService._scheduleReconnect()` (websocket_service.dart:155-171) calls the shared function instead of inlining it; the new `SyncEngine` does the same with its own attempt counter and its own cap (`Env.syncMaxBackoffSeconds`, a new constant — sync retry cadence need not match WS's 30s cap).

**Why (direct answer to Q3):** `websocket_service.dart` already has three of the exact primitives `SyncEngine` needs, and duplicating them is the higher-risk path (two independently-tuned backoff implementations drift apart over time):
- The doubling-with-cap formula itself (`_scheduleReconnect`, websocket_service.dart:155-171).
- A `ValueNotifier<ConnectionState>`-style externally observable state (`connectionState` at websocket_service.dart:55-57) — `SyncEngine` should expose an equivalent `ValueNotifier<SyncState>` for the extended `network_banner.dart` to render sync status, mirroring how `network_banner.dart` already renders WS state.
- A manual-reset-then-immediate-retry entry point (`manualReconnect()`, websocket_service.dart:191-194) — `SyncEngine.triggerSync()` should reset its attempt counter the same way for a user-initiated "sync now" button.

For triggering, `SyncEngine` should subscribe to `connectivityServiceProvider().isOnline` (`lib/core/network/connectivity_service.dart:35-37`) exactly as `network_banner.dart` already does for UI — on a false→true transition, call `triggerSync(reason: connectivityRestored)` and reset the attempt counter (same idea as `manualReconnect`). On a mid-sync failure, schedule a retry with the shared backoff helper rather than failing silently.

For workmanager-triggered background sync, the existing isolate-constraint pattern in `lib/background/background_tasks.dart:16-19` ("Riverpod ProviderScope is NOT available here — all dependencies are instantiated directly") **must be followed, not the Riverpod-wired `SyncEngine` reused directly** in that isolate. `background_tasks.dart:38-75` (`_runExpiryNotifications`) already shows the required shape: build a bare `Dio` with no interceptors, read the token from `flutter_secure_storage` directly, read the base URL from `SharedPreferences` directly. A new `runBackgroundSyncPass()` top-level function should do the same — bare Dio, bare Drift `AppDatabase` connection, no `ref` — and can literally reuse the extracted `backoff.dart` function since that file has no Riverpod dependency.

### Pattern 4: Optimistic local-apply via an event bus, not direct cross-controller calls

**What:** Replace the imperative 3-call fan-out at `lib/features/items/ui/item_form_screen.dart:191-195` —
```dart
await ref.read(itemsControllerProvider.notifier).refreshAfterItemMutation();
await ref.read(dashboardControllerProvider.notifier).refresh();
await ref.read(taxonomyControllerProvider.notifier).refresh();
```
— with a publish to a new `LocalMutationEvent` bus, and have each of those three controllers subscribe independently.

**Why (direct answer to Q5):** Once `item_form_controller.save()` (currently at `item_form_controller.dart:829`, calling `_repository.createItem`/`updateItem` at lines 885/905 and only returning after the server responds) instead does an **optimistic local Drift write first**, there is no longer a single "server ack" moment to gate the fan-out on. The UI needs a "locally applied" signal that fires immediately (online or offline), and the three downstream controllers need to react to *that*, not to a network response. Point-to-point calls don't scale to this — `item_form_screen.dart` would need to know, synchronously, whether each downstream controller wants the "optimistic" event, the "server confirmed" event, or both, and every future feature added to the fan-out means editing this screen again.

The lower-risk move is that **this exact publish/subscribe shape already exists in the codebase** — `items_controller.dart:139-147` already does `ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, ...)` and reacts by invalidating itself. `core/events/event_bus.dart:1-10`'s own doc comment explicitly frames `EventBus<T>` as a general contract with `wsEventStreamProvider` as just "the canonical implementation... for real-time server events" — i.e., the codebase already anticipated a second bus. Adding `LocalMutationEvent`/`local_mutation_bus.dart` as a second `EventBus<T>` implementation, and having `dashboardControllerProvider`/`taxonomyControllerProvider`/`itemsControllerProvider` add a **second** `ref.listen(...)` block identical in shape to their existing WS listener, is not a new pattern for this codebase — it's one more instance of a pattern already proven at `items_controller.dart:139-147`.

**Minimal-disruption sequencing:** Do NOT delete `item_form_screen.dart:191-195` in the same phase the outbox is introduced. Add the event-bus publish as a **parallel, additive** notification first (fires on optimistic local apply, before/without a server response); keep the existing direct calls firing on server confirmation as they do today. Only once the event-bus subscribers are proven correct (end of the items pilot, before the 27-repo roll-out) should the direct calls be deleted and the bus become the sole path. This avoids rewriting the save flow and the fan-out in the same change.

**Also note:** `savedItemId` (used for navigation at `item_form_screen.dart:143` and `:197`, sourced from `item_form_controller.dart:848-858`) currently comes from the server's create response. Once creates apply optimistically, this must become the client-minted UUID immediately, with silent re-keying if/when the server returns a different ID — this is the same `IdMappings` table from Pattern 2, consumed by the UI layer, not just the sync engine.

## Data Flow

### Read Flow — Before / After

**Before (today):** `ItemsController.load()` (`items_controller.dart:174-180`) → `_repository.fetchItems(query)` (`items_repository.dart:22-35`) → Dio → interceptor chain (auth → group-header → logging → error → `DioCacheInterceptor`, `dio_provider.dart:44-108`) → network. Offline: `hitCacheOnNetworkFailure: true` (`dio_provider.dart:105`) may serve a *stale in-memory* response if one exists from this session, but nothing survives an app restart, and there is no local filter/sort — a fresh query with new filters simply fails offline.

**After:** `ItemsController.load()` calls `CachedItemsRepository.fetchItems(query)` (Pattern 1) → `OfflineReadThrough` returns the Drift-backed cached page **immediately** (works offline, survives restart), then kicks off `_delegate.fetchItems(query)` (the original, unmodified repository method) in the background when online, upserting fresh rows into `CachedEntities` on success and re-emitting to the controller. `ItemsController`'s own state-update code (`items_controller.dart:501-566`) needs no change — it already handles a page arriving asynchronously via `_requestId` guarding.

### Write + Fan-out Flow — Before / After

**Before:** `item_form_screen.dart:126` `controller.save()` → `item_form_controller.dart:829` awaits `_repository.createItem`/`updateItem` (network) → on success, `item_form_screen.dart:191-195` directly invokes 3 other controllers' network-refetch methods, sequentially, still inside the awaited UI callback.

**After:** `controller.save()` → optimistic upsert into `CachedEntities` + `IdMappings` (uuid) + enqueue `OutboxEntries` row (Pattern 2/3) → returns immediately → publishes `LocalMutationEvent` (Pattern 4) → subscribed controllers refresh from cache (fast, offline-safe) → `OutboxProcessor` later drains the queue against the **unmodified** `_repository.createItem`/`updateItem` when online → on success, reconciles the temp UUID to the server ID via `IdMappings` and publishes a second `LocalMutationEvent(source: serverConfirmed)`.

### WS-Event Flow — Before / After (direct answer to Q4)

**Before:** `items_controller.dart:139-147` — `wsEventStreamProvider` emits `WsEvent.itemCreated/Updated/Deleted` (payload is **only an ID** — confirmed at `lib/core/websocket/websocket_event.dart:16-25`, e.g. `WsEvent.itemCreated({required String itemId})`, no entity body) → `ref.invalidateSelf()` → controller rebuilds → `load()` → full network refetch.

**Recommendation — keep the invalidate+refetch *shape*, change what "refetch" means (lowest-risk path):** Because WS events carry only an ID, not a full payload, a true "patch the local datastore directly from the WS event" design is **not achievable without a backend change** (the client would still need a follow-up fetch-by-ID to get the new data either way — direct-patch buys nothing until the backend enriches WS payloads). So: leave `items_controller.dart:139-147` completely unchanged; only the **repository the controller is wired to** changes (per Pattern 1). `ref.invalidateSelf()` still triggers `load()` still calls `fetchItems()` — but that call now goes through `CachedItemsRepository`, so on a WS-driven invalidate, the controller gets a near-instant cache-served response plus a background remote refresh that fetches the single changed record (or the page) and upserts it. This is a genuinely lower-risk migration than rewriting the WS handler, because zero lines in `items_controller.dart`'s WS-listener block need to change — only the injected dependency (already the direct effect of Pattern 1's rollout, not a WS-specific change).

Flag for later (not core scope, defer): once the backend audit (see PROJECT.md) determines whether WS payloads can be enriched with the changed entity body, a genuine direct-patch optimization (splice the single item into `state.items` without any read, local or remote) becomes viable and should be scoped as a Phase 7+ roll-out nice-to-have — do not couple it to the initial sync engine ship.

**Echo-suppression requirement:** once the outbox exists, a WS event can arrive for a mutation *this client itself just pushed* (server broadcasts to all connections including the origin). The WS handler must check the event's ID against in-flight/recently-flushed `OutboxEntries` (matched by idempotency key or a short-lived local mutation log) and skip re-upserting from a stale re-fetch race if the local optimistic state is already newer — otherwise the app briefly "reverts" a user's own edit. This is a required, not optional, part of Pattern 2/4's rollout.

## Scaling Considerations

This retrofit's "scale" axis is rollout breadth (how many of 27 repos are decorated), not user count — reframed accordingly:

| Rollout stage | Architecture state | What to watch |
|-------|--------------------------|---|
| Pilot (1 feature: items) | 1 decorator, 1 outbox consumer, sync engine proven end-to-end | Confirms the JSON-blob + indexed-column query strategy handles `ItemsQuery`'s full filter surface (`locationIds`, `tagIds`, `customFieldFilters`, `itemTypes`, `assignedModules` — the richest query shape in the app) before assuming it generalizes |
| Core tier (6-8 features: locations, tags, supplies, food, shopping, expenses, maintenance) | Decorator pattern repeated per-feature, shared `OfflineReadThrough`/outbox/sync-engine code untouched | Watch `CachedEntities` table growth and index usage; per-entity-type `searchText`/`locationId` columns should stay generic, resist adding feature-specific typed columns |
| Full rollout (remaining features, per-feature decide online-only) | 27 repos: N decorated, (27-N) intentionally left as pure remote repos (admin, payments, reports, auth, security, settings likely candidates for "stays online-only") | Per-feature decision cost should now be small (one new file + provider swap), not a repeat of the pilot's foundational risk |

### Scaling Priorities

1. **First bottleneck:** Query expressiveness against the generic JSON-blob table (Pattern 2) — if items' filter surface can't be served acceptably from `CachedEntities` + a few generic indexed columns, the schema design (not the rollout process) needs revisiting *before* rolling out further, since every subsequent feature inherits the same table.
2. **Second bottleneck:** Outbox replay ordering/idempotency correctness under multi-entity fan-out (e.g. an item edit that also touches lending records or maintenance entries) — verify idempotency keys and ordering guarantees hold before extending the outbox pattern past single-entity mutations.

## Anti-Patterns

### Anti-Pattern 1: Introducing a `BaseRepository`/mixin across all 27 repos as the first step

**What people do:** Reach for the "clean" OOP answer — a shared base class or mixin that every repository extends/uses, mirroring how the Dio interceptor chain is shared.
**Why it's wrong here:** No such base class exists today (confirmed in scope doc and `items_repository.dart`), so adopting one is itself a 27-file structural change with no incremental checkpoint, before any offline behavior is implemented. It also conflicts with the milestone's own stated intent to decide "online-only vs offline" per-feature — a shared base class pushes toward uniform treatment.
**Do this instead:** Decorator classes, composed via Riverpod providers, added one feature at a time (Pattern 1).

### Anti-Pattern 2: Core-level Drift tables that import feature model classes

**What people do:** Define one Drift table per feature entity, typed against that feature's `@freezed` model, assembled into a single `core/offline/database/app_database.dart`.
**Why it's wrong here:** `core/` importing `features/*/models/*` violates the codebase's existing, explicit layering rule ("Features depend on core only, never on each other" — CLAUDE.md) and creates a real circular-import risk once `features/items` also imports `core/offline` for its DAO.
**Do this instead:** One generic, feature-agnostic JSON-blob entity table in `core/`; feature-specific `fromJson`/`toJson` conversion happens in each feature's own decorator file (Pattern 2).

### Anti-Pattern 3: Rewriting the WS-event handler to patch state directly, in the same phase as the sync engine

**What people do:** Assume "optimistic apply + local datastore" means every WS event should now directly splice a patch into controller state instead of invalidate+refetch.
**Why it's wrong here:** `WsEvent.itemCreated/Updated/Deleted` (`websocket_event.dart:16-25`) carry only an entity ID, not a payload — a true direct-patch still requires a fetch-by-ID, so the "optimization" doesn't remove a network call, it just moves it, while adding a new state-merge code path that must be gotten right for every entity type simultaneously. This inflates the sync engine's initial ship risk for a marginal gain.
**Do this instead:** Keep `ref.invalidateSelf()` + refetch unchanged; let the refetch become cache-capable via Pattern 1. Defer true payload-based direct patching to a later phase gated on a backend WS-payload-enrichment change.

### Anti-Pattern 4: Deleting the existing fan-out calls (`item_form_screen.dart:191-195`) in the same change that introduces optimistic apply

**What people do:** Since the event bus is "the right way," rip out the direct `refreshAfterItemMutation()`/`refresh()`/`refresh()` calls immediately.
**Why it's wrong here:** This couples two risky changes (optimistic-apply semantics + a new pub/sub fan-out mechanism) into one atomic change with no fallback if either has a bug, on the app's highest-traffic mutation path (item create/edit).
**Do this instead:** Add the event-bus publish as a parallel, additive path first (Pattern 4); remove the direct calls only after the bus path is proven, ideally after the items pilot completes and before the 27-repo roll-out begins.

## Integration Points

### External Services

| Service | Integration Pattern | Notes |
|---------|---------------------|-------|
| Hoomi Go backend (existing REST API) | Outbox pushes mutations via the **unmodified** existing repo methods (e.g. `ItemsRepository.createItem` at `items_repository.dart:63-76`); sync pulls via existing list endpoints, ideally with `updated_since` cursor params | Backend-dependency audit (delta cursors, idempotency keys, client-ID/ID-mapping support, tombstones, version/etag fields) gates the sync-engine and conflict-resolution phases — see `.planning/PROJECT.md` "Backend-dependency audit" and the scope doc (`~/.claude/plans/i-want-you-to-harmonic-mountain.md`). If the backend cannot change, sync degrades to full-refetch pull + best-effort 409 handling, which the app **already partially has** (`item_form_screen.dart:132-151` conflict snackbar) |
| WebSocket (`/api/v1/ws/events`) | Backoff formula and `ValueNotifier`-style state pattern reused by `SyncEngine` (Pattern 3); WS payload today is ID-only (`websocket_event.dart:16-25`) — a future backend enrichment would unlock true direct-patch (Anti-Pattern 3) | No change to WS wire protocol needed for the initial rollout |
| `connectivity_plus` (already a dep, `pubspec.yaml:60`) | `connectivityServiceProvider().isOnline` (`connectivity_service.dart:35-37`) becomes a real sync trigger, not just a banner input | `network_banner.dart` extended for sync-status display, not replaced |
| `workmanager` (already wired, `pubspec.yaml:67`, `lib/background/background_tasks.dart`) | New isolate-safe background sync task, following the exact bare-dependency pattern already used for `_runExpiryNotifications` (`background_tasks.dart:38-75`) | Cannot reuse the Riverpod-wired `SyncEngine` inside the isolate — must construct a standalone bare-dependency sync pass |

### Internal Boundaries

| Boundary | Communication | Notes |
|----------|---------------|-------|
| `core/offline/` ↔ `features/*/data/*_repository.dart` (27 files) | One-directional: features depend on core; core never imports feature models (Pattern 2) | Existing rule, must hold for the new module too |
| `core/offline` decorator ↔ existing plain repo | Composition (has-a), not inheritance | Pattern 1 |
| Controllers ↔ `local_mutation_bus` | `ref.listen(localMutationBusProvider, ...)`, same shape as the existing `ref.listen(wsEventStreamProvider, ...)` at `items_controller.dart:139-147` | Pattern 4 |
| `item_form_controller.save()` ↔ outbox | Enqueue, don't call repo mutation methods directly, when offline; call directly (bypass queue) when online and outbox is empty, for lowest latency — TBD in phase design, but the outbox's drain logic must be the single code path that calls `_repository.createItem`/`updateItem`/`deleteItem` so idempotency keys are always attached | Avoids two different "how do we call the server" code paths |

## Suggested Build Order (accounts for the 27-repo retrofit being the largest cost item)

1. **Foundation** — `lib/core/offline/database/` (generic `CachedEntities`/`OutboxEntries`/`SyncCursors`/`IdMappings` tables, Drift codegen wiring, `MigrationStrategy`), add `uuid` dep. Run the **backend-dependency audit** in parallel (gates steps 4-5).
2. **Pilot reads on `items` only** — build `OfflineReadThrough<T>` (generic) + `CachedItemsRepository` (Pattern 1) + wire `itemsControllerProvider` to it for reads. Prove offline browse/search/filter/sort works for the single richest-query entity in the app before touching any other repo. This is the phase that validates or invalidates the JSON-blob schema design (Pattern 2) — do not proceed to step 6 until this holds.
3. **Client IDs + outbox + optimistic apply, still `items`-only** — uuid generation, `OutboxEntries` writes, optimistic Drift upsert in `item_form_controller.save()`, `local_mutation_bus` publish **added alongside** (not replacing) the existing fan-out at `item_form_screen.dart:191-195` (Anti-Pattern 4).
4. **Sync engine, still `items`-only** — push/pull/backoff (Pattern 3, reusing `websocket_service.dart:155-171`'s formula), connectivity-triggered + workmanager-triggered (mirroring `background_tasks.dart`'s isolate pattern).
5. **Conflict resolution, still `items`-only** — extend the existing 409-conflict snackbar (`item_form_screen.dart:132-151`) rather than building conflict UI from scratch.
6. **WS-event migration validation + fan-out cutover, still `items`-only** — confirm the invalidate+refetch path now serves from cache (Q4), add echo-suppression, and — only once steps 2-6 are proven — delete the direct fan-out calls at `item_form_screen.dart:191-195` in favor of the bus alone.
7. **Roll out** — repeat the now-templated decorator + outbox wiring across remaining repos in tiers: (a) core inventory-adjacent — locations, tags, supplies, food, shopping, expenses, maintenance; (b) secondary — calendar, recipes, templates, notifications, printing, utilities, subscription_tracker; (c) explicitly decide online-only — admin, payments, reports, auth, profile/security, settings/preferences (sensitive or server-of-record data, low offline value). Per-feature cost should now be small and roughly constant, because the schema, outbox semantics, backoff reuse, conflict UI, and event-bus pattern were all retired against `items` in steps 1-6.
8. **Offline UX polish** — sync-status indicators extending `network_banner.dart`, manual sync trigger, offline settings — last, once enough features are wired that the affordance is meaningful.

## Sources

- Direct codebase reads (HIGH confidence, primary source for all file:line claims): `lib/features/items/data/items_repository.dart`, `lib/features/items/data/items_controller.dart`, `lib/features/items/data/item_form_controller.dart`, `lib/features/items/ui/item_form_screen.dart`, `lib/core/websocket/websocket_service.dart`, `lib/core/websocket/websocket_event.dart`, `lib/core/api/dio_provider.dart`, `lib/core/network/connectivity_service.dart`, `lib/core/events/event_bus.dart`, `lib/background/background_tasks.dart`, `lib/core/env.dart`, `pubspec.yaml`, `.planning/PROJECT.md`, `~/.claude/plans/i-want-you-to-harmonic-mountain.md` (milestone scope doc)
- [Building Offline-First Flutter Apps with Drift — The Complete 2026 Guide](https://flutterstudio.dev/blog/offline-first-flutter-drift.html) — confirms Drift's `MigrationStrategy`/schema-versioning support and outbox-pattern naming (MEDIUM confidence, community source, cross-checked against multiple results)
- [offline_first_sync_drift package](https://pub.dev/packages/offline_first_sync_drift/versions) — confirms outbox + incremental-sync + conflict-resolution is an established pattern on top of Drift specifically (MEDIUM confidence)
- [The Flutter Local Database Landscape in 2026](https://luci-studio.com/blog/the-flutter-local-database-landscape-in-2026-a-maintenance-first-guide-fe6d267c/) — corroborates Drift's active maintenance status as of 2026 (MEDIUM confidence)

---
*Architecture research for: hoomi_app v8.0 Offline Mode + Sync milestone*
*Researched: 2026-07-24*
