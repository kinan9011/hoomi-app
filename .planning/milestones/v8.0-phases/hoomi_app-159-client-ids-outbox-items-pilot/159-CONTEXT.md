# Phase 159: Client IDs + Outbox (Items Pilot) - Context

**Gathered:** 2026-07-25
**Status:** Ready for planning
**Mode:** Autonomous (yolo mode: user accepts all recommendations)

<domain>
## Phase Boundary

Phase 159 introduces the offline write path, piloted on `items`. It does NOT yet implement the sync engine (Phase 160) or conflict resolution (Phase 161). This phase:

1. Creates a client-ID generator that produces namespaced IDs (UUIDv4 with `client-` prefix + time-ordered suffix).
2. Implements an outbox controller that queues create/update/delete mutations durably in the existing `OutboxEntries` table from Phase 157.
3. Modifies `CachedItemsRepository` mutations to enqueue to outbox instead of (or in addition to) hitting the network.
4. Adds a local-mutation event bus running alongside the existing WebSocket fan-out.
5. Blocks QR/label export, print, and deep-link sharing for unreconciled items.

</domain>

<decisions>
## Implementation Decisions

### Client ID Format
- **Format:** `client-{nanoid}` (12-character URL-safe ID after prefix)
- **Total length:** 19 characters (7 + 12)
- **Collision safety:** Nanoid 12-char gives ~10^17 combinations; server-side IDs are server-generated UUIDs (36 chars) — no collision possible
- **Detection:** Any ID starting with `client-` is a client-generated ID

### Outbox Architecture
- **Storage:** `OutboxEntries` table from Phase 157 schema (v2)
- **Entry format:** `id` (UUID), `group_id` (snapshot), `entity_type` (e.g. 'item'), `operation` (CREATE/UPDATE/DELETE), `payload_json` (full request body), `idempotency_key` (UUID), `session_id` (snapshot), `attempts`, `created_at`
- **Ordering:** FIFO by `created_at` (with `id` as tie-breaker)
- **State machine:** `pending` → `in_flight` → `synced` or `failed` (deferred retry)

### Mutation Flow
- **Phase 159:** Enqueue only — actual sync happens in Phase 160
- **Optimistic local apply:** Apply mutation to local cache immediately
- **Pending sync indicator:** Visible in items list and detail screen
- **Server response:** Mark as `synced` once server returns (Phase 160 wires actual sync)

### Idempotency Keys
- **Generated:** Per-mutation, random UUID
- **Stable:** Same key used across retries (Phase 160)
- **Header:** `Idempotency-Key` HTTP header for write requests (Phase 160 wires actual send)

### Local-Mutation Event Bus
- **Pattern:** New `LocalMutationEvent` extends `EventBus` (existing in `lib/core/events/`)
- **Trigger:** Every outbox enqueue fires `LocalMutationEvent(groupId, entityType, operation)`
- **Listeners:** Items count, dashboard, dependent screens subscribe
- **Coexistence:** Existing WebSocket invalidate+refetch continues to run; not replaced

### QR/Print/Deep-Link Blocking
- **Detection:** Check if entity ID starts with `client-` (unreconciled)
- **UX:** Show "Pending sync — wait for server" message
- **Implementation:** Add a guard in `print_label_service`, `qr_export_service`, `deep_link_service`

### Group/Session Snapshot
- **Snapshot at enqueue time:** Capture `group_id` and `session_id` once
- **Replay context:** Replay uses snapshot, not current session
- **Test:** Switch group/user between enqueue and replay; verify the snapshot wins

### Codebase Patterns to Follow
- **Repository pattern:** Outbox enqueue methods live on `CachedItemsRepository` (decorator)
- **Test pyramid:** Unit tests for outbox ordering, idempotency, snapshot; integration tests for mutation flow
- **Conflict avoid:** Mutate local cache after outbox enqueue (don't wait for sync)

### Claude's Discretion
- Exact nanoid library (or home-rolled 12-char alphabet)
- Whether to use a separate `OutboxController` or fold into `CachedItemsRepository`
- UI component for "pending sync" indicator (badge, color, icon)
- How to dispatch the local-mutation event (sync vs async)

</decisions>

<​code_context>
## Existing Code Insights

### Reusable Assets
- `lib/features/items/data/cached_items_repository.dart` — decorator from Phase 158 (mutation methods delegate to inner)
- `lib/core/offline/hoomi_offline_database.dart` — `OutboxEntries` table from Phase 157
- `lib/core/events/` — `EventBus` for decoupled pub/sub
- `lib/features/items/models/` — `ItemOut`, `ItemCreate`, `ItemUpdate` Freezed models
- `lib/features/printing/printing_label_service.dart` — print label export (needs blocking)
- `lib/features/items/qr_export_service.dart` — QR export (needs blocking)
- `lib/core/routing/` — deep-link handling (needs blocking)

### Established Patterns
- Repository pattern with Riverpod providers
- Freezed + json_serializable for models
- `EventBus` decoupled pub/sub
- WebSocket invalidate+refetch fan-out

### Integration Points
- `CachedItemsRepository` (Phase 158) — add outbox enqueue to mutation methods
- `OutboxEntries` table — outbox storage
- `EventBus` — local-mutation events
- `print_label_service`, `qr_export_service`, `deep_link_service` — add blocking guards

</code_context>

<specifics>
## Specific Ideas

- `client-` prefix is the universal marker for unreconciled IDs
- Group/session snapshot at enqueue means even if user switches group, the queued mutation goes to the right group
- Local-mutation event bus runs ALONGSIDE (not replacing) the WebSocket invalidate+refetch
- QR/print/deep-link blocking is a UX touch, not a security feature — server-side validation is the real source of truth

</specifics>

<deferred>
## Deferred Ideas

- Sync engine (Phase 160) — outbox enqueue only, no actual sync
- Conflict resolution (Phase 161)
- Other modules (Phase 162-163)
- Retry/backoff (Phase 160)

</deferred>
