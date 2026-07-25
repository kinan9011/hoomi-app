# Phase 160: Sync Engine (Items Pilot) - Research

**Researched:** 2026-07-25
**Domain:** Offline-first mutation sync (outbox flush) + delta/full-refetch pull reconciliation, Flutter/Dio/Drift/WorkManager
**Confidence:** HIGH (codebase-verified architecture; MEDIUM on backend-capability specifics, already documented as Unsupported in Phase 157 audit)

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

**Sync Engine Architecture**
- Service: `SyncEngine` lives in `lib/core/offline/sync_engine.dart`
- Riverpod: `syncEngineProvider` keeps the engine alive for the app's lifetime
- Trigger: `onlineStatusProvider` transition from offline->online
- Two phases: Flush outbox (push), then pull deltas (pull)

**Outbox Flush Serialization**
- Lock: A single `Completer<void>? _flushLock` instance variable
- Flow: Acquire lock -> process one entry -> release lock -> recurse
- 401 handling: Push pauses on 401; resumes after token refresh completes
- Test: Inject a delay before each request; assert sequential order

**Backoff Strategy**
- Extract: Existing WebSocket reconnect backoff in `lib/core/websocket/`
- Reuse: `lib/core/utils/backoff.dart` new utility exposes `computeBackoff(int attempt)`
- Formula: `min(initialDelay * 2^attempt, maxDelay)` with jitter
- Test: Verify same formula for both WS reconnect and sync retry

**Pull Strategy**
- Delta cursor: Use `updated_since` parameter if backend supports (per BEAUDIT-03)
- Fallback: If backend doesn't support deltas, full refetch
- Storage: `SyncCursors` table from Phase 157 stores per-(group_id, entity_type) cursors
- Reconcile: Insert new server items, update changed items, delete tombstones (or mark deleted=true)

**WorkManager Background Task**
- Cadence: Every 15 minutes when device is online
- Topology: Existing `BackgroundTaskService` in `lib/core/background/`
- Action: `BackgroundTaskActions.syncPull` — pull deltas for all known entity types
- Constraint: Respect WorkManager constraints (network, battery)

**Order of Operations**
- On reconnect: Flush outbox FIRST (server may reject if it already has the change), then pull deltas
- On background pull: Pull only (no flush needed offline)

**Backend Capability Integration**
- Audit driver: Read `157-BACKEND-AUDIT.md` to determine which capabilities are confirmed
- Fallback: If `delta cursors` is Unsupported, use full refetch
- Test: Mock both paths (delta + full refetch)

**Codebase Patterns to Follow**
- Existing WebSocket: Reuse `WebSocketBackoff` pattern (already in project)
- Existing BackgroundTaskService: Reuse `lib/core/background/`
- Stream composition: Use `ref.listen` for trigger wiring

> **RESEARCH CORRECTION:** `lib/core/background/` and a `BackgroundTaskService`/`BackgroundTaskActions` class **do not exist** in this codebase. The only WorkManager wiring is `lib/background/background_tasks.dart` (note: `lib/background/`, not `lib/core/background/`), registered directly from `main.dart`. See `## Common Pitfalls` and `## Architecture Patterns` for the corrected integration approach — this phase must either create `lib/core/background/background_task_service.dart` as a thin wrapper, or extend `lib/background/background_tasks.dart` directly. Recommendation: extend the existing file (least churn) and expose a second named task, documented below.

### Claude's Discretion
- Exact WorkManager constraints (battery, charging)
- Whether to flush outbox even when offline (queue the flush for when online)
- Initial backoff delay (1s vs 5s)
- Whether to retry on transient errors (5xx, network) vs permanent (4xx)

### Deferred Ideas (OUT OF SCOPE)
- Conflict resolution (Phase 161)
- Tier 1/Cache-aware reads for other modules (Phase 162)
- Tier 2/Write+Sync for other modules (Phase 163)
- Attachment sync (Phase 164)
</user_constraints>

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| SYNCENG-01 | Pending outbox entries automatically push to the server as soon as connectivity returns, no manual action required | `onlineStatusProvider` transition (offline->online) via `ref.listen`; `SyncEngine.onReconnect()` calls `flush()` then `pull()`. See Architecture Patterns. |
| SYNCENG-02 | Outbox flush is serialized (not concurrent) to avoid racing the existing 401 token-refresh interceptor | `Completer<void>? _flushLock` pattern; `AuthInterceptor` is a `QueuedInterceptor` (already serializes at the Dio layer) but the *outbox* must also serialize entry-by-entry so a second in-flight write can't fire mid-refresh. See Common Pitfalls #1 and Code Examples. |
| SYNCENG-03 | Sync retry reuses the same exponential-backoff pattern as the existing WebSocket reconnect logic | Extract `lib/core/websocket/websocket_service.dart:_scheduleReconnect` formula into `lib/core/utils/backoff.dart`; both `WebSocketService` and `SyncEngine` call `computeBackoff(attempt)`. See Common Pitfalls #3 (jitter vs. existing WS tests). |
| SYNCENG-04 | A background task (WorkManager) periodically pulls deltas so cached data is fresh even before the app is opened | Add a second named periodic task to `lib/background/background_tasks.dart`'s `callbackDispatcher`; register in `main.dart` with `Workmanager().registerPeriodicTask(...)`, 15-minute minimum floor (Android-enforced). iOS requires adding the new identifier to `Info.plist`. See Architecture Patterns + Common Pitfalls #4/#5. |
| SYNCENG-05 | Sync engine pulls server-side changes (delta cursor, or full refetch if backend can't support cursors) and reconciles them into local cache | Per `157-BACKEND-AUDIT.md`, delta cursors are **Unsupported** — pull is a full refetch of `GET /api/v1/items` (paginated), diffed against `CachedEntities` by `updated_at`; rows present locally but absent from the full server list are treated as server-deleted (no tombstones exist yet — full removal, not soft-delete, since Phase 161 owns conflict/tombstone UX). See Architecture Patterns + Runtime notes. |
</phase_requirements>

## Summary

Phase 160 wires the two remaining halves of the offline-sync loop that Phases 157-159 built the plumbing for: pushing the durable `OutboxEntries` queue to the server, and pulling server-side changes back into the `CachedEntities` table. The critical constraint is **duplicate-write avoidance**: `CachedItemsRepository` (Phase 159) currently enqueues to the outbox *and* fires the real network call directly and unawaited in the same method (`createItem`/`updateItem`/`deleteItem`), with a code comment explicitly flagging this as temporary ("Phase 160 lets the sync engine own it; today both run"). Because the backend has **no idempotency-key support** (BEAUDIT-01: Unsupported) and **no client-supplied ID acceptance** (BEAUDIT-02: Unsupported — server always assigns the ID), if Phase 160 adds a flush loop *without* removing the direct call in `CachedItemsRepository`, every mutation will be submitted to the server twice, creating duplicate items with no dedup mechanism to catch it. This is the single most important architectural change in this phase and is not explicitly called out in `CONTEXT.md`.

The second major finding is that `CONTEXT.md`'s assumed `lib/core/background/background_task_service.dart` / `BackgroundTaskActions` classes **do not exist**. The actual WorkManager integration is a single top-level `callbackDispatcher()` in `lib/background/background_tasks.dart` handling one task name (`hoomi.background.notify`), registered once from `main.dart`. Adding periodic delta-pull requires either extending this dispatcher with a second task-name branch (recommended — least churn, matches existing pattern) or introducing a new service layer that CONTEXT.md's phrasing implies but the planner should not assume already exists.

The pull side is simpler than the "delta cursor" framing suggests: since BEAUDIT-03 confirms no `updated_since`/cursor support and BEAUDIT-04 confirms no tombstones, the pull is **always** a full refetch of the group's `items` list for this phase, diffed client-side against `CachedEntities` rows by `id` presence and `updated_at` value. The `SyncCursors` table (already migrated in Phase 157) is used to store a local "last synced at" timestamp per `(group_id, entity_type)` for staleness UI (OFFUX-01, later phase) — not as a server-side query parameter, since the backend doesn't support one yet. This keeps the code forward-compatible: if the backend later ships `?since=`, only the pull implementation's query-building changes, not its call sites or storage shape.

**Primary recommendation:** Build `SyncEngine` as a single Riverpod-scoped class with two public methods (`flushOutbox()`, `pullDeltas()`), wired by `ref.listen(onlineStatusProvider)` for the offline->online trigger and by a WorkManager task for periodic background pulls. Simultaneously, **modify `CachedItemsRepository.createItem/updateItem/patchItem/deleteItem` to stop calling `_inner.*()` directly** — the outbox becomes the only path to the network for those four methods. Extract the WS backoff formula into `lib/core/utils/backoff.dart` with an explicit `Random? random` injection point so both the WS jitter and existing deterministic WS tests can coexist.

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Outbox flush (push pending mutations) | API/Backend client (Dio + `SyncEngine`) | Database/Storage (`OutboxEntries`, status updates) | Network I/O with local queue bookkeeping — owned by `lib/core/offline/sync_engine.dart`, never by UI/controller layer |
| Flush serialization / 401 coordination | API/Backend client | — | Must live at the same layer as the Dio `AuthInterceptor` it must not race; a `Completer` lock inside `SyncEngine` is sufficient, no new Dio-layer changes needed |
| Backoff computation | Shared utility (`lib/core/utils/`) | Browser/Client-agnostic (pure Dart, testable without Flutter bindings) | Used by both `WebSocketService` (Frontend/client realtime tier) and `SyncEngine` (API/Backend tier) — must not import Flutter or Riverpod |
| Periodic background pull | OS-level background task (WorkManager isolate) | Database/Storage | Runs in a separate isolate with no Riverpod/ProviderScope — must construct its own bare `Dio` + `AppDatabase` instance, matching the existing `background_tasks.dart` pattern |
| Pull reconciliation (diff + upsert + delete) | Database/Storage | API/Backend client (fetch) | `CachedEntities` table is the target of the write; the diff logic belongs next to the table it mutates, not in the repository decorator |
| Client-ID -> server-ID remapping (post-create) | Database/Storage + API/Backend client | UI (`PendingSyncRegistry` update) | The `SyncEngine` must own the ID substitution across `CachedEntities` and clear the `PendingSyncRegistry` entry; UI only observes via the registry's existing broadcast stream |

## Standard Stack

### Core
| Library | Version (installed) | Purpose | Why Standard |
|---------|---------|---------|--------------|
| `dio` | ^5.7.0 [VERIFIED: pubspec.yaml] | HTTP client + interceptor chain (`AuthInterceptor`, `ErrorInterceptor`, `GroupHeaderInterceptor`) already wraps all `ItemsRepository` calls | Already the sole HTTP layer in this codebase — no alternative needed |
| `drift` | ^2.20.3 [VERIFIED: pubspec.yaml] | `AppDatabase` (`CachedEntities`, `SyncCursors`, `OutboxEntries`) — local persistence for both outbox and cache | Already the project's SQLite ORM (Phase 157) |
| `workmanager` | ^0.9.0 [VERIFIED: pubspec.yaml] | Periodic background task execution (Android WorkManager / iOS BGTaskScheduler) | Already used for `hoomi.background.notify`; this phase adds a second named task to the same dispatcher |
| `connectivity_plus` | ^7.1.1 [VERIFIED: pubspec.yaml] | `ConnectivityService.isOnline` -> `onlineStatusProvider` — the offline->online trigger for flush+pull | Already wraps the platform connectivity API; `onlineStatusProvider` composes it with the dev force-offline override |
| `flutter_riverpod` | (existing) | `syncEngineProvider`, `ref.listen` wiring | Established state-management pattern across the app |

No new third-party packages are required for this phase — every capability (HTTP, local DB, background scheduling, connectivity) is already a project dependency exercised by Phases 157-159.

### Supporting
| Library | Version | Purpose | When to Use |
|---------|---------|---------|-------------|
| `mocktail` | ^1.0.5 [VERIFIED: pubspec.yaml] | Mocking `ItemsRepository`/`Dio` in `SyncEngine` unit tests | Test-only; matches existing test patterns (`cached_items_repository_outbox_test.dart`) |
| `fake_async` (transitively via `flutter_test`) | bundled | Deterministic testing of `Timer`-based backoff without real delays | Use for `computeBackoff` + flush-retry-timer tests |

### Alternatives Considered
| Instead of | Could Use | Tradeoff |
|------------|-----------|----------|
| Hand-rolled `Completer` flush lock | `synchronized` package (mutex) | Project has zero existing dependency on a mutex package; a single `Completer<void>?` instance variable (per `CONTEXT.md` decision) is simpler, well-understood by the codebase's existing patterns (same idiom Dart uses internally), and avoids adding a dependency for one call site |
| WorkManager for periodic pull | `flutter_background_service` (foreground service) | Rejected: `workmanager` is already integrated and battery-budget-friendly for a 15-min best-effort pull; a foreground service is heavier and would require its own notification channel — disproportionate for a delta-pull-only pilot |
| Full refetch pull (current) | Delta cursor pull | Not available — backend confirmed Unsupported (BEAUDIT-03). Full refetch is the *only* option until the backend adds `?since=` |

**Installation:** No `pubspec.yaml` changes required. Confirm no drift in installed versions before starting:
```bash
flutter pub deps | grep -E "dio |drift |workmanager |connectivity_plus "
```

## Package Legitimacy Audit

No new external packages are introduced in this phase. All libraries used (`dio`, `drift`, `workmanager`, `connectivity_plus`, `mocktail`) are pre-existing project dependencies already vetted and in active use since Phase 157-159. Package Legitimacy Gate is not applicable — skipped per protocol (no installs).

**Packages removed due to [SLOP] verdict:** none (no new packages)
**Packages flagged as suspicious [SUS]:** none (no new packages)

## Architecture Patterns

### System Architecture Diagram

```
                    ┌─────────────────────────────┐
                    │   onlineStatusProvider       │
                    │  (ConnectivityService +      │
                    │   force-offline override)    │
                    └──────────────┬───────────────┘
                                   │ offline -> online transition
                                   │ (ref.listen, edge-triggered)
                                   ▼
                    ┌─────────────────────────────┐
                    │        SyncEngine            │◄──────────────┐
                    │  lib/core/offline/            │                │
                    │  sync_engine.dart             │                │
                    └──────────────┬───────────────┘                │
                                   │                                 │
                    1. flushOutbox()                                 │
                                   │                                 │
                                   ▼                                 │
                    ┌─────────────────────────────┐                 │
                    │  _flushLock (Completer)       │                 │
                    │  acquire -> process ONE entry  │                 │
                    │  -> release -> recurse         │                 │
                    └──────────────┬───────────────┘                 │
                                   │  per entry:                     │
                                   │  OutboxController                │
                                   │   .pendingForActiveGroup()        │
                                   ▼                                 │
                    ┌─────────────────────────────┐                 │
                    │  ItemsRepository (network)     │                 │
                    │  createItem/updateItem/         │                 │
                    │  patchItem/deleteItem            │                 │
                    │  (Dio -> AuthInterceptor          │                 │
                    │   QueuedInterceptor handles        │                 │
                    │   401 -> refresh -> retry)          │                 │
                    └──────────────┬───────────────┘                 │
                        success │        │ 401 (paused by Dio)         │
                                 │        │ 5xx/network (backoff retry) │
                                 ▼        ▼                              │
                    remap client-id   computeBackoff(attempt)            │
                    -> server id;     (lib/core/utils/backoff.dart) ─────┘
                    update            shared with WebSocketService
                    CachedEntities +
                    PendingSyncRegistry;
                    mark OutboxEntries.status='done'
                                   │
                    2. pullDeltas() (after flush completes)
                                   │
                                   ▼
                    ┌─────────────────────────────┐
                    │  Per known entity type        │
                    │  (items only, this phase)       │
                    │  read SyncCursors[group,type]     │
                    │  -> full refetch (paginated)        │
                    │  GET /api/v1/items                   │
                    └──────────────┬───────────────┘
                                   │
                                   ▼
                    ┌─────────────────────────────┐
                    │  Diff vs CachedEntities         │
                    │  - new server id -> insert       │
                    │  - changed updated_at -> update    │
                    │  - local id absent from full list  │
                    │    (and not a pending client- id)   │
                    │    -> delete cache row               │
                    └──────────────┬───────────────┘
                                   │
                                   ▼
                    write SyncCursors[group,type].updatedAt = now


        (Separate isolate, no Riverpod/ProviderScope)
                    ┌─────────────────────────────┐
                    │  WorkManager periodic task     │
                    │  lib/background/                 │
                    │  background_tasks.dart            │
                    │  callbackDispatcher()              │
                    │  new task name branch:              │
                    │   kBackgroundSyncPullTask             │
                    │  -> bare Dio + bare AppDatabase        │
                    │  -> pullDeltas() logic only              │
                    │  (no flush — device may be offline)       │
                    └─────────────────────────────┘
```

### Recommended Project Structure
```
lib/core/
├── utils/
│   └── backoff.dart               # NEW — computeBackoff(attempt), shared by WS + sync
├── offline/
│   ├── sync_engine.dart           # NEW — SyncEngine class
│   ├── sync_engine_provider.dart  # NEW — syncEngineProvider (Riverpod)
│   ├── outbox_controller.dart     # EXISTING (Phase 159) — consumed, not modified
│   ├── hoomi_offline_database.dart# EXISTING — CachedEntities/SyncCursors/OutboxEntries
│   └── pending_sync_registry.dart # EXISTING — updated by SyncEngine on ID remap
├── websocket/
│   └── websocket_service.dart     # MODIFIED — delegate _scheduleReconnect to computeBackoff()
lib/background/
└── background_tasks.dart          # MODIFIED — add second task name + dispatch branch
lib/features/items/data/
└── cached_items_repository.dart   # MODIFIED — remove direct _inner.createItem/updateItem/
                                    #   patchItem/deleteItem calls; outbox-only mutation path
```

### Pattern 1: Serialized Outbox Flush with a Single Completer Lock

**What:** A nullable `Completer<void>? _flushLock` field. `flushOutbox()` checks the lock: if held, awaits it and returns (another in-flight flush will pick up newly enqueued entries via the recursive drain below); if free, creates a new `Completer`, processes exactly one pending entry, completes the lock, and recurses if more entries remain.

**When to use:** Any place multiple call sites (reconnect trigger, manual "retry failed" button, background pull's own flush-adjacent logic) might invoke flush concurrently. Guarantees one network request in flight at a time so a 401-triggered token refresh (which is itself serialized by Dio's `QueuedInterceptor`) never has a second outbox request racing in with a stale token.

**Example:**
```dart
// Source: derived from CONTEXT.md locked decision + existing
// lib/core/api/interceptors/auth_interceptor.dart QueuedInterceptor pattern
class SyncEngine {
  SyncEngine({
    required OutboxController outbox,
    required ItemsRepository itemsRepo,
    required AppDatabase db,
    required int? Function() activeGroupId,
  })  : _outbox = outbox,
        _itemsRepo = itemsRepo,
        _db = db,
        _activeGroupId = activeGroupId;

  final OutboxController _outbox;
  final ItemsRepository _itemsRepo;
  final AppDatabase _db;
  final int? Function() _activeGroupId;

  Completer<void>? _flushLock;
  int _attempt = 0;

  Future<void> flushOutbox() async {
    final existing = _flushLock;
    if (existing != null) {
      // Another flush is in-flight; it will drain everything currently
      // pending because it recurses until the queue is empty.
      return existing.future;
    }

    final lock = Completer<void>();
    _flushLock = lock;
    try {
      final pending = await _outbox.pendingForActiveGroup();
      if (pending.isEmpty) return;

      final entry = pending.first;
      try {
        await _sendOne(entry);
        _attempt = 0;
      } on DioException catch (e) {
        if (e.response?.statusCode == 401) {
          // AuthInterceptor's QueuedInterceptor already serialized the
          // refresh+retry at the Dio layer; if it still surfaces here the
          // refresh failed (forced logout) — stop flushing this cycle.
          return;
        }
        if (_isTransient(e)) {
          _attempt++;
          await Future<void>.delayed(computeBackoff(_attempt));
        } else {
          // Permanent 4xx: mark entry failed, do not retry automatically.
          rethrow;
        }
      }
    } finally {
      lock.complete();
      _flushLock = null;
    }

    // Recurse to drain the next entry (or newly enqueued ones).
    return flushOutbox();
  }
}
```

### Pattern 2: Shared Backoff Utility (extracted from `WebSocketService`)

**What:** A pure-Dart function with no Flutter/Riverpod import, computing `min(initialDelay * 2^attempt, maxDelay)` with jitter, injectable `Random` for deterministic tests.

**When to use:** Both `WebSocketService._scheduleReconnect` and `SyncEngine`'s transient-error retry loop.

**Example:**
```dart
// Source: extracted from lib/core/websocket/websocket_service.dart
// (existing formula) + AWS Architecture Blog "Exponential Backoff And Jitter"
// full-jitter formula: https://aws.amazon.com/blogs/architecture/exponential-backoff-and-jitter/
import 'dart:math';

/// Computes a jittered exponential backoff delay.
///
/// `base` and `cap` are in whole seconds to match the existing
/// [Env.wsMaxBackoffSeconds]-based WS behavior. Full-jitter: picks a
/// uniform random value in `[0, min(cap, base * 2^attempt)]` rather than
/// a fixed delay, so multiple clients reconnecting simultaneously don't
/// retry in lockstep (thundering herd).
///
/// Pass `random` in tests for deterministic assertions (e.g. seed with a
/// fixed-sequence Random, or pass a Random that always returns 1.0's
/// upper bound to assert against the existing non-jittered WS test table).
Duration computeBackoff(
  int attempt, {
  int baseSeconds = 1,
  int capSeconds = 30,
  Random? random,
}) {
  final capped = min(
    baseSeconds * pow(2, attempt).toInt(),
    capSeconds,
  );
  final rng = random ?? Random();
  final jittered = (rng.nextDouble() * capped).ceil();
  return Duration(seconds: jittered.clamp(1, capSeconds));
}
```

### Pattern 3: Full-Refetch Pull Reconciliation (delta cursors Unsupported per BEAUDIT-03)

**What:** Since the backend has no `?since=`/`?cursor=` support, "delta pull" for this phase means: fetch every page of `GET /api/v1/items` for the active group, then diff the full result set against `CachedEntities` rows for `entityType == 'item'` and the same `groupId`.

**When to use:** Called from `SyncEngine.pullDeltas()` after flush completes (foreground reconnect) and from the WorkManager background task (pull-only, no flush).

**Example:**
```dart
// Source: derived from 157-BACKEND-AUDIT.md capability #3 fallback +
// existing lib/features/items/data/cached_items_repository.dart cache shape
Future<void> pullDeltas(int groupId) async {
  final serverIds = <String>{};
  var page = 1;
  const pageSize = 100;
  while (true) {
    final result = await _itemsRepo.fetchItems(
      ItemsQuery(page: page, pageSize: pageSize),
    );
    for (final item in result.items) {
      serverIds.add(item.id);
      await _upsertIfChanged(groupId, item);
    }
    if (result.items.length < pageSize) break;
    page++;
  }

  // Anything cached locally under this group/type that the server no
  // longer returned is server-deleted (no tombstones exist yet — this is
  // a hard delete of the cache row, not a soft-delete marker; Phase 161
  // owns richer delete-vs-edit conflict UX).
  final cachedIds = await (_db.selectOnly(_db.cachedEntities)
        ..addColumns([_db.cachedEntities.entityId])
        ..where(_db.cachedEntities.groupId.equals(groupId) &
            _db.cachedEntities.entityType.equals('item')))
      .map((r) => r.read(_db.cachedEntities.entityId)!)
      .get();

  for (final localId in cachedIds) {
    // Never delete a client-id placeholder still awaiting outbox flush —
    // it hasn't been created server-side yet, so its absence from the
    // server list is expected, not a deletion.
    if (ClientIdGenerator.isClientId(localId)) continue;
    if (!serverIds.contains(localId)) {
      await _deleteCached(groupId, localId);
    }
  }

  await _writeSyncCursor(groupId, 'items', DateTime.now());
}
```

### Pattern 4: Client-ID -> Server-ID Remapping on Successful Create Flush

**What:** Per BEAUDIT-02, the backend assigns its own ID and does not accept a client-supplied one. When the outbox flush successfully creates an item whose local id was a `client-` placeholder, the sync engine must replace every trace of that placeholder id with the server-returned id.

**When to use:** Inside `_sendOne()` for `OutboxOperation.create` entries whose `entityId` is a client-id.

**Example:**
```dart
// Source: derived from lib/core/offline/client_id_generator.dart +
// lib/core/offline/pending_sync_registry.dart + BEAUDIT-02 finding
Future<void> _sendOne(OutboxRecord entry) async {
  switch (entry.operation) {
    case OutboxOperation.create:
      final request = ItemCreateRequest.fromJson(
        entry.payload['request'] as Map<String, dynamic>,
      );
      final serverItem = await _itemsRepo.createItem(request);
      if (ClientIdGenerator.isClientId(entry.entityId)) {
        await _remapClientId(
          groupId: entry.groupId,
          clientId: entry.entityId,
          serverId: serverItem.id,
          payload: serverItem.toJson(),
        );
      }
      _pendingSyncRegistry.clear(entry.entityId);
      break;
    // update / delete: server id is already canonical, no remap needed.
    case OutboxOperation.update:
      // ... call updateItem/patchItem, write-through cache, clear registry
      break;
    case OutboxOperation.delete:
      // ... call deleteItem (already removed from cache in Phase 159)
      break;
  }
  await _outbox.markDone(entry.id); // requires adding markDone() to
                                     // OutboxController (not present yet)
}
```

### Anti-Patterns to Avoid
- **Leaving `CachedItemsRepository`'s direct `_inner.createItem/updateItem/patchItem/deleteItem` calls in place:** This is the exact duplicate-write bug described in the Summary. The comment in the existing code ("Phase 160 lets the sync engine own it; today both run") is an explicit TODO marker for this phase — removing those calls is in-scope work, not an optional cleanup.
- **Adding jitter to the shared backoff without checking `websocket_service_test.dart`:** The existing test file asserts *exact* deterministic values (`min(pow(2, n).toInt(), Env.wsMaxBackoffSeconds)`) with no jitter. Extracting the formula with jitter baked in unconditionally will break those assertions. See Common Pitfalls #3.
- **Assuming `lib/core/background/background_task_service.dart` exists:** It does not. Do not write a plan step that says "extend `BackgroundTaskService`" without first creating it, or (recommended) extend `lib/background/background_tasks.dart` instead and correct the terminology in the plan.
- **Registering a second periodic WorkManager task under 15 minutes:** Android enforces a hard 15-minute floor on `registerPeriodicTask`; anything lower silently gets clamped to 15 minutes by the OS, which will make a "10 minute" cadence claim in a plan misleading.

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Mutex/serialization for flush | A custom counting semaphore or `StreamController`-based queue | Single `Completer<void>?` field (per CONTEXT.md decision) | Dart's `Completer` already gives exactly "one in flight, others await" semantics for a single-slot lock; a semaphore or dedicated queue is unnecessary complexity for concurrency of 1 |
| 401 detection/retry | A second interceptor or manual status-code check duplicated inside `SyncEngine` | Let `AuthInterceptor` (already a `QueuedInterceptor`) handle refresh+retry transparently; `SyncEngine` only needs to catch the *unrecoverable* case (refresh itself failed -> original 401 propagates) | The existing interceptor already queues all in-flight requests during a refresh and retries the failed one with the new token — reimplementing this in `SyncEngine` risks a second retry-of-a-retry bug |
| Jittered backoff math | A bespoke random-delay scheme | `computeBackoff()` full-jitter formula (AWS Architecture Blog canonical form) | Well-established formula, avoids thundering-herd bugs from naive jitter-free exponential backoff, already partially implemented (without jitter) in `WebSocketService` |
| WorkManager task dispatch | A new plugin or a custom platform channel for background execution | Extend the existing `callbackDispatcher()` top-level function with a second task-name branch | `workmanager` already supports multiple named tasks dispatched through one `executeTask` callback; no new isolate-entry-point wiring is needed |

**Key insight:** Every piece of infrastructure this phase needs (HTTP client with 401 handling, local DB, background scheduler, connectivity stream) already exists in the codebase from Phases 157-159. The work is almost entirely *composition* — wiring existing primitives together correctly — plus the one genuinely new piece of logic: full-refetch diffing (Pattern 3) and ID remapping (Pattern 4), both of which are direct consequences of the Phase 157 backend-audit findings, not free choices.

## Common Pitfalls

### Pitfall 1: Duplicate Server Writes (Direct Call + Outbox Both Firing)
**What goes wrong:** `CachedItemsRepository.createItem` (and `updateItem`/`patchItem`/`deleteItem`) currently both enqueue to the outbox AND call `_inner.createItem(...)` directly (unawaited). If Phase 160 adds outbox-flush without removing the direct call, every mutation hits the server twice.
**Why it happens:** Phase 159's code comment explicitly defers this cleanup to Phase 160 ("today both run").
**How to avoid:** As part of this phase's plan, modify all four mutation methods in `cached_items_repository.dart` to enqueue only — remove the `_inner.*()` network call and its `.then()`/`.catchError()` callback. The `SyncEngine` becomes the sole caller of `ItemsRepository`'s write methods for outbox-managed entities.
**Warning signs:** Integration test shows two POST requests for one `createItem()` call; server-side duplicate items with different IDs but identical payload.

### Pitfall 2: `lib/core/background/` Does Not Exist — CONTEXT.md's Assumption Is Wrong
**What goes wrong:** A plan that says "add `BackgroundTaskActions.syncPull` to `BackgroundTaskService`" will fail immediately because neither the file nor the class exists.
**Why it happens:** `CONTEXT.md`'s "Codebase Patterns to Follow" section assumed a service abstraction that was never built; the real WorkManager code is a single file, `lib/background/background_tasks.dart` (note: `lib/background/`, not `lib/core/background/`), with one top-level `callbackDispatcher()`.
**How to avoid:** Extend `callbackDispatcher()`'s `Workmanager().executeTask((taskName, inputData) async { ... })` switch with a new `if (taskName == kBackgroundSyncPullTask)` branch, add `const kBackgroundSyncPullTask = 'hoomi.background.sync_pull';`, and register it from `main.dart` alongside the existing `kBackgroundNotifyTask` registration.
**Warning signs:** Import errors for a nonexistent `background_task_service.dart`; a plan task that can't find the file to edit.

### Pitfall 3: Adding Jitter Breaks Existing Deterministic WebSocket Tests
**What goes wrong:** `test/core/websocket/websocket_service_test.dart` has a `group('Exponential backoff calculation')` block asserting *exact* values: `final delay = min(pow(2, 0).toInt(), Env.wsMaxBackoffSeconds); expect(delay, 1);` etc. If `computeBackoff()` always applies `Random().nextDouble()` jitter, these exact-value assertions fail.
**Why it happens:** `CONTEXT.md` locks in "Formula: `min(initialDelay * 2^attempt, maxDelay)` with jitter" without accounting for the existing test suite's exact-value expectations.
**How to avoid:** Make `computeBackoff()` accept an optional `Random? random` parameter (shown in Pattern 2). Existing WS tests can either (a) be updated to assert a *range* (`delay >= 0 && delay <= expectedCap`) instead of an exact value — the more correct fix, since it tests the actual jittered behavior — or (b) inject a `Random` stub that always returns `1.0` to preserve exact-value assertions during transition. Either way, this requires an explicit plan task to update `websocket_service_test.dart`, not just add `backoff_test.dart`.
**Warning signs:** `flutter test test/core/websocket/websocket_service_test.dart` starts failing after the backoff extraction with no code review catching it, because the failure is in an existing (not new) test file.

### Pitfall 4: WorkManager's 15-Minute Floor Silently Clamps Shorter Intervals
**What goes wrong:** Requesting `frequency: Duration(minutes: 10)` on Android does not error — WorkManager silently enforces its documented 15-minute minimum for `PeriodicWorkRequest`, so the actual cadence differs from what the code appears to request.
**Why it happens:** This is an OS-level constraint in `androidx.work.PeriodicWorkRequest`, not something `workmanager`'s Dart API validates or surfaces.
**How to avoid:** `CONTEXT.md`'s chosen cadence (every 15 minutes) is already at the floor, so this phase is fine as specified — but the plan should explicitly document that 15 minutes is the *minimum possible*, not a tunable choice, so a future "let's sync every 5 minutes" request is understood as infeasible without switching to a foreign background-execution mechanism (foreground service, push-triggered wake, etc.).
**Warning signs:** None at build time — this fails silently. Verify empirically only by observing actual task-fire timestamps on a real Android device over an extended run.

### Pitfall 5: iOS Requires Registering Each New Background Task Identifier in `Info.plist`
**What goes wrong:** `ios/Runner/Info.plist` currently lists only `hoomi.background.notify` under `BGTaskSchedulerPermittedIdentifiers`. If the new sync-pull task uses a different identifier string and it isn't added to this array, `Workmanager().registerPeriodicTask` will silently fail to schedule on iOS (or throw at registration, depending on plugin version) because BGTaskScheduler rejects unregistered identifiers.
**Why it happens:** iOS's `BGTaskScheduler` requires build-time declaration of every permitted background task identifier; this is a platform requirement unrelated to the `workmanager` package's Dart API.
**How to avoid:** Add the new task's string constant to the `<array>` under `BGTaskSchedulerPermittedIdentifiers` in `ios/Runner/Info.plist` in the same plan wave that introduces the new task name.
**Warning signs:** Sync-pull background task works on Android emulator/device but is a no-op on iOS with no error surfaced to Dart.

### Pitfall 6: Background Isolate Has No Riverpod — Direct Instantiation Required
**What goes wrong:** `callbackDispatcher()` runs in a separate Dart isolate spawned by the OS with no `ProviderScope`. Any code path that calls `ref.watch(...)` inside the background task will throw at runtime.
**Why it happens:** This is documented in-code already (`_runExpiryNotifications` comment: "Riverpod ProviderScope is NOT available here — all dependencies are instantiated directly"). The new sync-pull task must follow the exact same pattern: construct a bare `Dio`, a bare `AppDatabase` (via `AppDatabase()` constructor, not the Riverpod `offlineDatabaseProvider`), and read the auth token directly from `flutter_secure_storage`.
**Warning signs:** Background task crashes with a `ProviderScope not found` or similar Riverpod-context error that only reproduces when the app is fully backgrounded/killed (won't show up if triggered manually with the app in foreground during dev testing, since some WorkManager test harnesses execute in-process).

### Pitfall 7: Full-Refetch Pagination Cost Scales with Group Size
**What goes wrong:** Since delta cursors are unsupported, every pull is `O(total items in group)` bandwidth and DB writes, paginated. The 157 audit calls this "acceptable... because active groups are typically <10k items" — but the background WorkManager task runs this every 15 minutes regardless of whether anything changed.
**Why it happens:** No way to ask the server "what changed since X" (BEAUDIT-03 Unsupported).
**How to avoid:** Not a blocker for this phase (audit already accepts the cost for the pilot), but the plan should include a lightweight guard: skip pages that return identical `updated_at` values already in cache to reduce write amplification, and/or make the background task's `pullDeltas()` a no-op if `SyncCursors[group,type].updatedAt` is younger than a short cooldown (e.g. 5 minutes) to avoid double-pulling if both the foreground reconnect trigger and the background task fire close together.
**Warning signs:** Elevated battery/data usage reports once this ships broadly; not observable in unit tests, only in real usage telemetry.

## Code Examples

### WorkManager Dual-Task Registration (main.dart)
```dart
// Source: extends existing lib/main.dart pattern (kBackgroundNotifyTask)
if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
  await Workmanager().initialize(callbackDispatcher);
  await Workmanager().registerPeriodicTask(
    kBackgroundNotifyTask,
    kBackgroundNotifyTask,
    frequency: const Duration(hours: 24),
    existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
  );
  await Workmanager().registerPeriodicTask(
    kBackgroundSyncPullTask,
    kBackgroundSyncPullTask,
    frequency: const Duration(minutes: 15), // Android-enforced floor
    existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
    constraints: Constraints(
      networkType: NetworkType.connected, // CONTEXT.md: "respect network constraint"
    ),
  );
}
```

### Reconnect Trigger Wiring (Riverpod)
```dart
// Source: derived from CONTEXT.md decision "Use ref.listen for trigger wiring"
// + existing lib/core/network/connectivity_service.dart onlineStatusProvider
final syncEngineProvider = Provider<SyncEngine>((ref) {
  final engine = SyncEngine(
    outbox: ref.watch(outboxControllerProvider),
    itemsRepo: ref.watch(itemsRepositoryProvider),
    db: ref.watch(offlineDatabaseProvider),
    activeGroupId: () => ref.read(activeGroupIdProvider),
  );

  bool? wasOnline;
  ref.listen<AsyncValue<bool>>(onlineStatusProvider, (prev, next) {
    final isOnline = next.valueOrNull;
    if (isOnline == true && wasOnline == false) {
      // offline -> online edge: flush THEN pull (order matters, per
      // CONTEXT.md: "server may reject if it already has the change").
      engine.flushOutbox().then((_) => engine.pullDeltas(
        ref.read(activeGroupIdProvider) ?? 0,
      ));
    }
    if (isOnline != null) wasOnline = isOnline;
  }, fireImmediately: true);

  return engine;
});
```

## State of the Art

| Old Approach (Phase 158-159) | Current Approach (Phase 160) | When Changed | Impact |
|--------------|------------------|--------------|--------|
| `CachedItemsRepository` mutations call both outbox.enqueue() AND `_inner.*()` directly | Mutations enqueue ONLY; `SyncEngine` becomes the sole network caller for outbox-managed writes | This phase (explicit TODO from Phase 159) | Removes duplicate-write risk against a backend with no idempotency keys |
| WebSocket reconnect backoff formula lives only in `WebSocketService._scheduleReconnect` (no jitter) | Formula extracted to `lib/core/utils/backoff.dart`, shared by WS reconnect and sync retry, with jitter | This phase | Prevents thundering-herd retries; requires updating `websocket_service_test.dart` assertions from exact-value to range-based |
| Single WorkManager periodic task (`hoomi.background.notify`) | Two periodic tasks in the same `callbackDispatcher` | This phase | iOS `Info.plist` must list both identifiers; Android has no equivalent registration file |
| `SyncCursors` table exists but is unused (migrated, not read/written) | `SyncCursors` used to store local last-pull timestamp per (group, entity_type) — NOT a server cursor value, since none is supported | This phase | Forward-compatible: schema doesn't need to change when the backend eventually adds real cursor support |

**Deprecated/outdated:**
- The "both run" dual-write behavior noted in `cached_items_repository.dart`'s doc comment is explicitly a Phase 159 placeholder, not a design to preserve.

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `computeBackoff()` should default to `baseSeconds: 1, capSeconds: 30` to match `Env.wsMaxBackoffSeconds` exactly | Code Examples / Pattern 2 | If the intended shared cap differs between WS and sync use cases, a single shared constant may need to become two configurable parameters (still shared formula, different config) — low risk, easy to adjust at planning time |
| A2 | Recommend extending `lib/background/background_tasks.dart` rather than creating a new `lib/core/background/background_task_service.dart` abstraction | Common Pitfalls #2, Architecture Patterns | If the team prefers introducing the service-layer abstraction CONTEXT.md implied (for future non-sync background tasks), this is a legitimate alternative — flag for discuss-phase / planner decision, not a hard blocker either way |
| A3 | Full-refetch pull should paginate with `pageSize: 100` and loop until a short page is returned | Pattern 3 | If the actual `ItemsPage` response includes a `total` field enabling a single-shot page-count calculation instead of a "short page = last page" heuristic, the loop could be simplified — verify against `ItemsPage.total` field (present per `item_models.dart:193`) during implementation |
| A4 | Server-deleted item detection (full list no longer contains a previously-cached id) should hard-delete the local cache row rather than mark `deleted=1` in `CachedEntities` | Pattern 3 | `CachedEntities.deleted` column already exists (`IntColumn get deleted`) — planner may choose to use the existing soft-delete column instead of a hard `DELETE`, which would preserve conflict-detection potential for Phase 161. This is a real design choice, not just implementation detail — recommend explicit planner decision, defaulting to using the existing `deleted` column since it already exists in schema (lower risk than assuming schema needs no engagement) |
| A5 | `OutboxController` needs a new `markDone(String id)` (or similar status-transition method) that does not exist yet in the Phase 159 implementation | Pattern 4 | `OutboxController` currently only supports `enqueue()` and `pendingForActiveGroup()` — no status-mutation method exists. This is real, verified-in-codebase gap, not a training-data assumption; the planner MUST add this method as part of Phase 160's outbox-consuming work |

**If this table is empty:** N/A — see entries above.

## Open Questions

1. **Should `computeBackoff()` be shared with an identical cap, or does `SyncEngine` need a different cap than the WebSocket's 30s?**
   - What we know: `CONTEXT.md` says "same formula... not a duplicate" for the *formula*, not necessarily identical constants.
   - What's unclear: Whether sync retries (network writes) should cap lower (users expect writes to resolve faster than a realtime socket reconnect) or use the identical 30s cap.
   - Recommendation: Default to sharing both formula AND constants (`baseSeconds: 1, capSeconds: 30`) for simplicity in this pilot; revisit only if UAT surfaces excessive wait times on flaky-network write retries.

2. **Does `OutboxController` need new methods beyond `enqueue`/`pendingForActiveGroup` for status transitions (`markDone`, `markFailed`, `incrementAttempts`)?**
   - What we know: `OutboxEntries.status` column exists (`'pending'` default) and `OutboxEntries.attempts` column exists but neither is written to by the current `OutboxController`.
   - What's unclear: Exact method signatures the planner should specify — this research recommends at minimum `markDone(String id)` and `incrementAttempts(String id)`, but the exact API surface is a planning decision, not a research finding.
   - Recommendation: Planner should add these as new `OutboxController` methods in this phase (this file is squarely in-scope — it's the only class besides `SyncEngine` itself that touches `OutboxEntries` writes).

3. **Should the WorkManager background pull task also attempt a flush, or strictly pull-only as CONTEXT.md states?**
   - What we know: `CONTEXT.md` explicitly says "On background pull: Pull only (no flush needed offline)" — but the background task runs on a timer regardless of connectivity; if the device happens to be online when the task fires, skipping flush means pending outbox entries wait for the next foreground reconnect event, which could be much later if the user doesn't reopen the app.
   - What's unclear: Whether this delay is acceptable for the pilot or whether the background task should also call `flushOutbox()` when connectivity is confirmed present at task-execution time.
   - Recommendation: Follow `CONTEXT.md` literally for this phase (pull-only) since it's a locked decision — but flag this as a candidate follow-up if UAT shows outbox entries sitting un-flushed for long periods with the app closed.

## Environment Availability

| Dependency | Required By | Available | Version | Fallback |
|------------|------------|-----------|---------|----------|
| `dio` | Outbox flush network calls | Yes | ^5.7.0 | — |
| `drift` | `SyncCursors`/`CachedEntities`/`OutboxEntries` reads+writes | Yes | ^2.20.3 | — |
| `workmanager` | Periodic background pull task | Yes | ^0.9.0 | — |
| `connectivity_plus` | `onlineStatusProvider` trigger | Yes | ^7.1.1 | — |
| `mocktail` | Test mocks for `SyncEngine`/`ItemsRepository` | Yes | ^1.0.5 | — |
| Backend `updated_since`/cursor support | SYNCENG-05 delta pull | No (BEAUDIT-03: Unsupported) | — | Full refetch (documented fallback, already the plan) |
| Backend tombstones/soft-delete | SYNCENG-05 delete propagation | No (BEAUDIT-04: Unsupported) | — | Full-list-diff detects deletes by absence; local hard/soft delete of cache row |
| Backend idempotency keys | Safe outbox replay | No (BEAUDIT-01: Unsupported) | — | Client-id dedup via `ClientIdGenerator` + outbox-side `idempotency_key` (client-generated, not server-enforced) |

**Missing dependencies with no fallback:** None — every missing backend capability has an already-documented, already-planned fallback from the Phase 157 audit.

**Missing dependencies with fallback:** Delta cursors, tombstones, idempotency keys (all backend-side, all with client-side fallbacks already in place from Phases 157-159 and extended by this phase's pull/flush logic).

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | `flutter_test` (bundled) + `mocktail` ^1.0.5 |
| Config file | none — standard `flutter test` discovery of `test/**/*_test.dart` |
| Quick run command | `flutter test test/core/offline/ test/core/websocket/ test/core/utils/ test/features/items/` |
| Full suite command | `flutter test` |

### Phase Requirements -> Test Map
| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| SYNCENG-01 | Offline->online transition triggers flush+pull with no manual action | unit | `flutter test test/core/offline/sync_engine_reconnect_test.dart` | ❌ Wave 0 |
| SYNCENG-02 | Flush processes entries strictly one-at-a-time; no concurrent request overlap during a simulated 401 | unit | `flutter test test/core/offline/sync_engine_flush_serialization_test.dart` | ❌ Wave 0 |
| SYNCENG-03 | `computeBackoff()` produces the same capped-exponential values (within jitter range) for both WS and sync call sites | unit | `flutter test test/core/utils/backoff_test.dart` | ❌ Wave 0 |
| SYNCENG-03 (regression) | Existing WS backoff exact-value assertions updated to range-based after jitter is introduced | unit | `flutter test test/core/websocket/websocket_service_test.dart` | ✅ exists, needs modification |
| SYNCENG-04 | WorkManager periodic task registered with correct name/frequency/constraints; dispatcher routes to sync-pull logic | unit | `flutter test test/background/background_tasks_sync_pull_test.dart` | ❌ Wave 0 |
| SYNCENG-05 | Full-refetch pull upserts changed items and removes locally-cached items absent from the server list | unit | `flutter test test/core/offline/sync_engine_pull_reconciliation_test.dart` | ❌ Wave 0 |
| SYNCENG-05 (mocked paths) | Both delta-cursor code path (if ever enabled) and full-refetch path are exercised via mocks | unit | same file, parameterized | ❌ Wave 0 |

### Sampling Rate
- **Per task commit:** `flutter test test/core/offline/ test/core/utils/ test/core/websocket/`
- **Per wave merge:** `flutter test`
- **Phase gate:** Full suite green before `/gsd-verify-work`

### Wave 0 Gaps
- [ ] `test/core/utils/backoff_test.dart` — covers SYNCENG-03 (new file, new directory `test/core/utils/`)
- [ ] `test/core/offline/sync_engine_flush_serialization_test.dart` — covers SYNCENG-02 (inject artificial delay per entry, assert strictly sequential Dio call timestamps)
- [ ] `test/core/offline/sync_engine_reconnect_test.dart` — covers SYNCENG-01 (fake `onlineStatusProvider` stream, assert flush-then-pull ordering)
- [ ] `test/core/offline/sync_engine_pull_reconciliation_test.dart` — covers SYNCENG-05 (mock `ItemsRepository.fetchItems` paginated responses, assert cache diff)
- [ ] `test/background/background_tasks_sync_pull_test.dart` — covers SYNCENG-04 (new `test/background/` directory; existing `background_tasks.dart` currently has no test coverage at all — verify this gap before assuming a pattern to follow)
- [ ] Modify (not create) `test/core/websocket/websocket_service_test.dart` — update exact-value backoff assertions to range assertions once jitter lands

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | Yes | No new auth logic — `SyncEngine` must not bypass or duplicate `AuthInterceptor`'s 401/refresh handling (Common Pitfall #1 area); it only needs to detect the terminal "refresh failed -> forced logout" case and stop flushing |
| V3 Session Management | Yes (background isolate) | Background WorkManager task reads the auth token directly from `flutter_secure_storage` (matching existing `background_tasks.dart._runExpiryNotifications` pattern) — never logs the token, never persists it outside secure storage |
| V4 Access Control | No new surface | All requests still go through `GroupHeaderInterceptor` (`X-Group-Id` header) — sync engine calls the same `ItemsRepository` methods already subject to existing tenant-scoping; no new access-control logic introduced |
| V5 Input Validation | Yes | Outbox payloads are already validated at enqueue time by feature-layer `toJson()`/freezed models (Phase 159); `SyncEngine` deserializes stored payloads back via the same models — no raw/untyped JSON reaches the network layer |
| V6 Cryptography | No | Not applicable — no new crypto in this phase |

### Known Threat Patterns for this stack

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Replay of a stale outbox entry after a 401-triggered forced logout | Repudiation / Tampering | `SyncEngine` must check for the "refresh failed" terminal case and stop the flush loop entirely (not retry indefinitely against a dead session); already the existing `AuthInterceptor.onError` behavior calls `_onLogout()` on refresh failure — sync engine should observe this rather than reimplement it |
| Thundering-herd reconnect storm (many clients retrying in lockstep after a shared outage) | Denial of Service (self-inflicted, against own backend) | Full-jitter backoff (Pattern 2) — already the exact mitigation researched and documented above |
| Duplicate server records from unguarded double-submission | Tampering (data integrity) | Remove the direct network call from `CachedItemsRepository` (Pitfall 1); rely on outbox-exclusive network ownership |
| Background isolate token leakage via logs | Information Disclosure | Existing `background_tasks.dart` pattern already avoids logging the token (`T-77-05-01` comment); new sync-pull task must follow the identical pattern — do not add logging that includes `Authorization` header values |

## Sources

### Primary (HIGH confidence — codebase-verified)
- `.planning/phases/hoomi_app-157-persistence-foundation-backend-dependency-audit/157-BACKEND-AUDIT.md` — backend capability matrix (idempotency keys, client IDs, delta cursors, tombstones, version fields) — all Unsupported except partial `updated_at` support
- `lib/core/offline/hoomi_offline_database.dart` — `CachedEntities`, `SyncCursors`, `OutboxEntries` schema (v3)
- `lib/core/offline/outbox_controller.dart` — current `OutboxController` API surface (enqueue, pendingForActiveGroup only — no status-mutation methods yet)
- `lib/core/offline/client_id_generator.dart` — `client-{12-char}` ID format and `isClientId()` detection
- `lib/core/websocket/websocket_service.dart` — existing (non-jittered) exponential backoff formula: `min(pow(2, attempts).toInt(), Env.wsMaxBackoffSeconds)`
- `lib/core/network/connectivity_service.dart` — `onlineStatusProvider` composition (real connectivity + dev force-offline override)
- `lib/core/api/interceptors/auth_interceptor.dart` — `QueuedInterceptor`-based 401 refresh/retry, already serializes at the Dio layer
- `lib/background/background_tasks.dart` + `lib/main.dart` — actual (not assumed) WorkManager integration: single `callbackDispatcher`, one registered periodic task, bare-instance pattern for the isolate
- `lib/features/items/data/cached_items_repository.dart` — confirms the dual-write bug (direct `_inner.*()` call alongside outbox enqueue) via in-code comments
- `ios/Runner/Info.plist` — confirms only one `BGTaskSchedulerPermittedIdentifiers` entry currently registered
- `.planning/phases/hoomi_app-159-client-ids-outbox-items-pilot/159-0{1,2,3}-SUMMARY.md` — Phase 159's delivered scope and explicit "Phase 160 owns this" deferrals
- `pubspec.yaml` — confirmed installed versions of `dio`, `drift`, `workmanager`, `connectivity_plus`, `mocktail`

### Secondary (MEDIUM confidence — web-verified against official/canonical sources)
- [AWS Architecture Blog: Exponential Backoff And Jitter](https://aws.amazon.com/blogs/architecture/exponential-backoff-and-jitter/) — canonical full-jitter formula `sleep = random(0, min(cap, base * 2^attempt))`, used as the citation for Pattern 2
- [Android Developers: Define work requests](https://developer.android.com/develop/background-work/background-tasks/persistent/getting-started/define-work) — confirms WorkManager's 15-minute minimum periodic interval enforcement

### Tertiary (LOW confidence — community sources, corroborated but not primary docs)
- [flutter_workmanager GitHub issue #204](https://github.com/fluttercommunity/flutter_workmanager/issues/204) — community confirmation that sub-15-minute frequencies are silently clamped by the `workmanager` Flutter plugin (consistent with the official Android docs above, used only as a secondary corroboration)

## Metadata

**Confidence breakdown:**
- Standard Stack: HIGH — every library is already installed and in active use; versions verified directly from `pubspec.yaml`
- Architecture: HIGH — patterns derived directly from reading the actual `SyncEngine`-adjacent code (outbox, cache repo, WS service, background tasks) rather than from generic offline-sync literature
- Pitfalls: HIGH — every pitfall in this document was found by reading actual code/comments/tests in this repository (duplicate-write TODO comment, missing `background` service, exact-value WS tests, single iOS identifier, 157-audit Unsupported capabilities), not inferred from general offline-sync patterns

**Research date:** 2026-07-25
**Valid until:** 30 days (stable — internal codebase architecture; re-verify the 157-BACKEND-AUDIT.md "Unsupported" rows before this phase ships, per that document's own "Verification plan" section, since a backend change would alter the pull strategy)
