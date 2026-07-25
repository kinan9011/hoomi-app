# Phase 158: Cache-Aware Reads (Items Pilot) - Context

**Gathered:** 2026-07-25
**Status:** Ready for planning
**Mode:** Autonomous (yolo mode: user accepts all recommendations)

<domain>
## Phase Boundary

Phase 158 introduces the cache-aware repository decorator pattern, piloted on `items`. It does NOT yet implement offline writes (Phase 159), sync engine (Phase 160), or conflict resolution (Phase 161). This phase:

1. Creates a `CachedItemsRepository` decorator that wraps the existing `ItemsRepository`.
2. Routes reads through cache first, then network with background refresh.
3. Stores items in the `CachedEntities` table from Phase 157 with `group_id` discipline.
4. Adds a `connectivity_plus` listener that triggers background refresh when online.
5. Maintains UI responsiveness during refresh (no blocking spinners).

</domain>

<decisions>
## Implementation Decisions

### Decorator Pattern
- **Pattern:** `CachedItemsRepository` implements `ItemsRepository` interface and delegates to the underlying real repository
- **Composition:** Real repository + Drift database + connectivity service
- **Riverpod:** `cachedItemsRepositoryProvider` overrides the default `itemsRepositoryProvider` in `ProviderScope`

### Read Flow
- **Cache-first:** Read from Drift `CachedEntities` table filtered by `group_id`
- **Background refresh:** If online, refresh in background after serving cache
- **Network-only paths:** Mutations (create/update/delete) skip cache and hit the network directly (outbox in Phase 159)
- **No blocking spinner:** UI renders from cache immediately; refresh happens silently

### Cache Storage
- **Table:** `CachedEntities` (existing from Phase 157) with `entity_type = 'item'`
- **Payload:** JSON blob of `ItemOut` (the existing Freezed model)
- **Key:** `entity_id` (server-side ID)
- **Group discipline:** ALL cached entities filtered by `group_id` at query time

### Background Refresh Trigger
- **Trigger:** `ConnectivityService.onlineStream` transition from offline→online
- **Cooldown:** Min 5-second interval between refreshes (debounce)
- **Cache invalidation:** On `group_id` change, the cache is scoped via filter (no row deletion)
- **WebSocket reuse:** WebSocket events already invalidate via WS — the cache refresh listens to the same `EventBus` events

### UI Integration
- **No new UI:** Lists and detail screens already exist; they just need to read from the decorated repository
- **No "Offline" banner changes:** The existing `network_banner` is sufficient
- **Empty cache state:** If no cache and offline, show "Connect to view items" empty state

### Codebase Patterns to Follow
- **Freezed model separation:** `CachedItemsRepository` decodes `ItemOut` from JSON, but doesn't import `ItemOut` directly in `lib/core/offline/` (only in `lib/features/items/`)
- **Test pyramid:** Unit tests for `CachedItemsRepository` (cache hits, network failures, group isolation), widget tests for items list with offline cache
- **Riverpod:** Use `Provider` and `StreamProvider` for cache state

### Claude's Discretion
- Exact cache TTL policy (impacts cold-start UX)
- JSON serialization format for `ItemOut` (use existing `toJson`/`fromJson`)
- Detail screen cache key strategy (item ID vs full URL)
- Whether to cache bulk-fetched lists or paginate cache incrementally

</decisions>

<​code_context>
## Existing Code Insights

### Reusable Assets
- `lib/features/items/data/items_repository.dart` — existing `ItemsRepository` with CRUD methods
- `lib/features/items/models/` — Freezed `ItemOut` model with `toJson`/`fromJson`
- `lib/core/offline/hoomi_offline_database.dart` — `CachedEntities` table from Phase 157
- `lib/core/network/connectivity_service.dart` — `onlineStream` integration
- `lib/core/events/` — `EventBus` for invalidation events
- `lib/app.dart` — `ProviderScope` for dependency overrides

### Established Patterns
- Repository pattern with Riverpod providers
- Feature-first folder structure (`lib/features/items/`)
- Freezed + json_serializable for models
- WebSocket invalidate+refetch fan-out via `EventBus`

### Integration Points
- `ItemsRepository` (`lib/features/items/data/`) — wrap with decorator
- `ProviderScope` overrides in `lib/app.dart` — swap to cached version
- `ConnectivityService.onlineStream` (`lib/core/network/`) — trigger refresh
- `EventBus` invalidate events (`lib/core/events/`) — drive refresh

</code_context>

<specifics>
## Specific Ideas

- Cache must NEVER leak across groups — every read filter on `group_id`
- Background refresh must NEVER block the UI — use `Future.microtask` or detached `Future`
- The decorator pattern is critical because Phase 162-163 will use the same pattern for other modules
- This is the integration test for the cache pattern — if it works on items, it works everywhere

</specifics>

<deferred>
## Deferred Ideas

- Offline writes (Phase 159)
- Sync engine (Phase 160)
- Conflict resolution (Phase 161)
- Cache for other modules (Phase 162-163)

</deferred>
