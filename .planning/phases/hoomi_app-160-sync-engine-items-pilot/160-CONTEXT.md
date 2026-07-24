# Phase 160: Sync Engine (Items Pilot) - Context

**Gathered:** 2026-07-25
**Status:** Ready for planning
**Mode:** Autonomous (yolo mode: user accepts all recommendations)

<domain>
## Phase Boundary

Phase 160 implements the sync engine that actually pushes outbox entries to the server and pulls server changes into the local cache. It does NOT yet implement conflict resolution (Phase 161). This phase:

1. Wires outbox flush to the `ConnectivityService.onlineStream` — auto-push on reconnect.
2. Implements serialized flush (one entry at a time) to avoid racing the 401 token-refresh interceptor.
3. Extracts the existing WebSocket reconnect backoff into a shared formula reused by sync retries.
4. Schedules a WorkManager background task for periodic delta pulls.
5. Reconciles pulled server changes into the local cache using delta cursors (or full refetch fallback).

</domain>

<decisions>
## Implementation Decisions

### Sync Engine Architecture
- **Service:** `SyncEngine` lives in `lib/core/offline/sync_engine.dart`
- **Riverpod:** `syncEngineProvider` keeps the engine alive for the app's lifetime
- **Trigger:** `onlineStatusProvider` transition from offline→online
- **Two phases:** Flush outbox (push), then pull deltas (pull)

### Outbox Flush Serialization
- **Lock:** A single `Completer<void>? _flushLock` instance variable
- **Flow:** Acquire lock → process one entry → release lock → recurse
- **401 handling:** Push pauses on 401; resumes after token refresh completes
- **Test:** Inject a delay before each request; assert sequential order

### Backoff Strategy
- **Extract:** Existing WebSocket reconnect backoff in `lib/core/websocket/`
- **Reuse:** `lib/core/utils/backoff.dart` new utility exposes `computeBackoff(int attempt)`
- **Formula:** `min(initialDelay * 2^attempt, maxDelay)` with jitter
- **Test:** Verify same formula for both WS reconnect and sync retry

### Pull Strategy
- **Delta cursor:** Use `updated_since` parameter if backend supports (per BEAUDIT-03)
- **Fallback:** If backend doesn't support deltas, full refetch
- **Storage:** `SyncCursors` table from Phase 157 stores per-(group_id, entity_type) cursors
- **Reconcile:** Insert new server items, update changed items, delete tombstones (or mark deleted=true)

### WorkManager Background Task
- **Cadence:** Every 15 minutes when device is online
- **Topology:** Existing `BackgroundTaskService` in `lib/core/background/`
- **Action:** `BackgroundTaskActions.syncPull` — pull deltas for all known entity types
- **Constraint:** Respect WorkManager constraints (network, battery)

### Order of Operations
- **On reconnect:** Flush outbox FIRST (server may reject if it already has the change), then pull deltas
- **On background pull:** Pull only (no flush needed offline)

### Backend Capability Integration
- **Audit driver:** Read `157-BACKEND-AUDIT.md` to determine which capabilities are confirmed
- **Fallback:** If `delta cursors` is Unsupported, use full refetch
- **Test:** Mock both paths (delta + full refetch)

### Codebase Patterns to Follow
- **Existing WebSocket:** Reuse `WebSocketBackoff` pattern (already in project)
- **Existing BackgroundTaskService:** Reuse `lib/core/background/`
- **Stream composition:** Use `ref.listen` for trigger wiring

### Claude's Discretion
- Exact WorkManager constraints (battery, charging)
- Whether to flush outbox even when offline (queue the flush for when online)
- Initial backoff delay (1s vs 5s)
- Whether to retry on transient errors (5xx, network) vs permanent (4xx)

</decisions>

<​code_context>
## Existing Code Insights

### Reusable Assets
- `lib/core/offline/hoomi_offline_database.dart` — `OutboxEntries`, `CachedEntities`, `SyncCursors` tables
- `lib/core/offline/outbox_controller.dart` (Phase 159) — queue management
- `lib/core/network/connectivity_service.dart` — `onlineStream`
- `lib/core/websocket/` — existing reconnect logic with backoff
- `lib/core/background/background_task_service.dart` — WorkManager integration
- `lib/core/events/` — `EventBus` for invalidation events
- `lib/features/items/data/cached_items_repository.dart` — decorator from Phase 158

### Established Patterns
- WebSocket reconnect with exponential backoff
- Repository pattern with Riverpod providers
- `EventBus` decoupled pub/sub
- Stream composition via `ref.listen`

### Integration Points
- `OutboxController.enqueue()` (Phase 159) — already enqueues mutations
- `onlineStatusProvider` — triggers sync
- `CachedItemsRepository` — receives reconciled cache
- `BackgroundTaskService` — schedules periodic pulls

</code_context>

<specifics>
## Specific Ideas

- Flush order matters: outbox first, then pull (otherwise pull may overwrite optimistic local state)
- Backoff MUST be shared between WS and sync — no duplicate formula
- 401 token-refresh race is the #1 footgun — serialize everything
- WorkManager cadence is a tradeoff: too frequent = battery drain, too rare = stale data

</specifics>

<deferred>
## Deferred Ideas

- Conflict resolution (Phase 161)
- Tier 1/Cache-aware reads for other modules (Phase 162)
- Tier 2/Write+Sync for other modules (Phase 163)
- Attachment sync (Phase 164)

</deferred>
