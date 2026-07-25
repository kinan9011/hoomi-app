# Phase 160: Sync Engine (Items Pilot) - Pattern Map

**Mapped:** 2026-07-25
**Files analyzed:** 5 (new) + 2 (modified)
**Analogs found:** 5 / 5

**Note:** No `160-RESEARCH.md` exists for this phase. Analysis derives entirely from
`160-CONTEXT.md` decisions and direct codebase inspection.

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|--------------------|------|-----------|-----------------|----------------|
| `lib/core/utils/backoff.dart` | utility | transform | `lib/core/websocket/websocket_service.dart` (`_scheduleReconnect`) | exact (logic extraction) |
| `lib/core/offline/sync_engine.dart` | service | event-driven + request-response | `lib/core/websocket/websocket_service.dart` (connection lifecycle + backoff) and `lib/core/offline/outbox_controller.dart` (queue draining) | role-match (composite) |
| `lib/core/offline/sync_engine_provider.dart` | provider | event-driven | `lib/core/websocket/websocket_provider.dart` / `webSocketServiceProvider` in `websocket_service.dart` (lines 210-222) | exact |
| `lib/background/background_tasks.dart` (modified) | service (background) | batch / pub-sub | itself — `callbackDispatcher` + `_runExpiryNotifications` (existing task pattern) | exact (extend existing file) |
| `lib/core/offline/sync_reconciler.dart` (or similar; pull/delta apply logic) | service | CRUD (upsert/delete against cache) | `lib/features/items/data/cached_items_repository.dart` (`_writeJson`/`_deleteCached`, lines 120-143) | role-match |
| `lib/core/websocket/websocket_service.dart` (modified) | service | event-driven | itself — refactor `_scheduleReconnect` to call shared `computeBackoff` | exact |
| `test/core/offline/sync_engine_test.dart` | test | — | `test/` dir conventions (see below) | role-match |

## Pattern Assignments

### `lib/core/utils/backoff.dart` (utility, transform)

**Analog:** `lib/core/websocket/websocket_service.dart`, `_scheduleReconnect` (lines 155-171)

**Core formula to extract** (lines 161-164):
```dart
final delaySec = min(
  pow(2, _reconnectAttempts).toInt(),
  Env.wsMaxBackoffSeconds,
);
```

Generalize to a pure function so both WS and sync reuse it:
```dart
/// Computes exponential backoff with a cap, in seconds (or Duration).
/// attempt is 0-indexed (0 = first retry).
int computeBackoff(int attempt, {int initialDelaySeconds = 1, int maxDelaySeconds = 60}) {
  final raw = initialDelaySeconds * pow(2, attempt).toInt();
  return min(raw, maxDelaySeconds);
}
```
Add jitter per CONTEXT.md decision (`min(initialDelay * 2^attempt, maxDelay)` with jitter) — WS currently has NO jitter, so this is a net-new addition; keep the base formula identical to preserve WS test parity, add jitter as an additive/multiplicative factor with a seeded `Random` param for testability (mirrors `Random.secure()` pattern in `outbox_controller.dart` lines 26-31, 37).

**Refactor `websocket_service.dart`:** replace `_scheduleReconnect`'s inline math with a call to `computeBackoff(_reconnectAttempts, maxDelaySeconds: Env.wsMaxBackoffSeconds)` to guarantee one formula, per CONTEXT.md "Backoff MUST be shared between WS and sync — no duplicate formula".

---

### `lib/core/offline/sync_engine.dart` (service, event-driven + request-response)

**Analogs:**
1. `lib/core/websocket/websocket_service.dart` — connection/lifecycle state machine, `ValueNotifier` state exposure, dispose pattern
2. `lib/core/offline/outbox_controller.dart` — Drift-backed queue read/write, group scoping

**State machine + dispose pattern** (from `websocket_service.dart` lines 17-57, 196-203):
```dart
enum WsConnectionState { disconnected, connecting, connected, reconnecting }
// ...
final connectionState = ValueNotifier<WsConnectionState>(WsConnectionState.disconnected);

void dispose() {
  _disposed = true;
  disconnect();
  _eventController.close();
  connectionState.dispose();
}
```
Mirror this for `SyncEngine`: expose a `SyncState` (idle/flushing/pulling/error) via `ValueNotifier`, and a `dispose()` that cancels stream subscriptions/timers.

**Serialized flush lock (per CONTEXT.md decision):** Use a `Completer<void>? _flushLock` instance field. No existing exact analog in codebase for a completer-based lock; closest conceptual precedent is the reconnect-timer cancellation guard in `websocket_service.dart` (`_reconnectTimer?.cancel()` before scheduling — i.e., always tear down previous async work before starting new). Implement:
```dart
Completer<void>? _flushLock;

Future<void> flushOutbox() async {
  if (_flushLock != null) return _flushLock!.future; // already flushing
  final completer = Completer<void>();
  _flushLock = completer;
  try {
    await _flushOne(); // recurse until outbox empty
  } finally {
    _flushLock = null;
    completer.complete();
  }
}
```

**Queue read pattern** (from `outbox_controller.dart` lines 85-114, `pendingForActiveGroup`):
```dart
final query = _db.select(_db.outboxEntries)
  ..where((t) => t.groupId.equals(groupId))
  ..where((t) => t.status.equals('pending'))
  ..orderBy([
    (t) => OrderingTerm.asc(t.createdAt),
    (t) => OrderingTerm.asc(t.id),
  ]);
```
Reuse `OutboxController.pendingForActiveGroup()` directly rather than re-querying — `SyncEngine` should depend on `OutboxController`, not `AppDatabase` directly, to avoid duplicating query logic (dependency injection style already used throughout, e.g. `OutboxController(db: ..., activeGroupId: ...)` constructor at lines 21-31).

**Trigger wiring (`ref.listen`), per CONTEXT.md "Stream composition: Use ref.listen for trigger wiring":** Analog is `onlineStatusProvider`'s internal `ref.listen<bool>(forceOfflineProvider, ...)` in `lib/core/network/connectivity_service.dart` (lines 138-140):
```dart
ref.listen<bool>(forceOfflineProvider, (prev, next) {
  if (prev != next) overrideCtrl.add(next);
});
```
For `SyncEngine`, listen to `onlineStatusProvider` transitions offline→online:
```dart
ref.listen<AsyncValue<bool>>(onlineStatusProvider, (prev, next) {
  final wasOnline = prev?.valueOrNull ?? false;
  final isOnline = next.valueOrNull ?? false;
  if (!wasOnline && isOnline) {
    engine.flushThenPull();
  }
});
```

**401 handling:** No direct analog exists (interceptor code not read in this pass — CONTEXT.md references "401 token-refresh interceptor" as existing infra in `lib/core/api/`). Planner should grep `lib/core/api/` for the refresh interceptor before implementing pause/resume; treat as "No Analog Found" below for the interceptor coordination piece specifically.

---

### `lib/core/offline/sync_engine_provider.dart` (provider, event-driven)

**Analog:** `webSocketServiceProvider` in `lib/core/websocket/websocket_service.dart` (lines 210-222)

```dart
final webSocketServiceProvider = Provider.autoDispose<WebSocketService>((ref) {
  final baseUrl = ref.watch(currentBaseUrlProvider);
  final token = ref.watch(activeAuthTokenProvider);
  final service = WebSocketService(baseUrl: baseUrl, token: token ?? '');
  if (token != null && token.isNotEmpty) {
    service.connect();
  }
  ref.onDispose(() => service.dispose());
  return service;
});
```

Per CONTEXT.md "`syncEngineProvider` keeps the engine alive for the app's lifetime" — do NOT use `.autoDispose` (unlike the WS provider); use plain `Provider<SyncEngine>` so it survives widget tree changes, matching the "alive for app lifetime" requirement. Still call `ref.onDispose(() => engine.dispose())` for test/hot-restart cleanup, and wire the `ref.listen(onlineStatusProvider, ...)` trigger inside the provider body (as shown above).

---

### `lib/background/background_tasks.dart` (modified — add sync pull task)

**Analog:** itself, `callbackDispatcher` + `_runExpiryNotifications` (full file, lines 1-209)

**Task registration dispatch pattern** (lines 21-35):
```dart
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((taskName, inputData) async {
    if (taskName == kBackgroundNotifyTask) {
      try {
        await _runExpiryNotifications();
      } catch (e) {
        // Swallow all errors — background task must always return true
      }
    }
    return true;
  });
}
```
Add a new `kBackgroundSyncPullTask = 'hoomi.background.sync_pull'` constant and an `else if (taskName == kBackgroundSyncPullTask)` branch calling a new `_runSyncPull()` function, following the exact same try/catch-swallow-return-true contract (WorkManager requires this).

**Isolate constraints reminder** (lines 18-20, 40-41): No Riverpod in this isolate — all plugins/DB connections instantiated directly. `_runSyncPull()` must construct its own `Dio` (lines 71-78) and its own `AppDatabase` connection (NOT via `offline_database_provider.dart`, which is Riverpod-bound) directly via `AppDatabase()` constructor.

**Token + base URL resolution** (lines 54-68):
```dart
const storage = FlutterSecureStorage();
final token = await storage.read(key: 'auth_token');
if (token == null || token.isEmpty) return;

final prefs = await SharedPreferences.getInstance();
final customUrl = prefs.getString('custom_server_url');
final baseUrl = (customUrl != null && customUrl.trim().isNotEmpty)
    ? customUrl.trim()
    : Env.defaultBaseUrl;
```
Reuse verbatim for `_runSyncPull`.

**401/403 swallow pattern** (lines 145-152, 201-207):
```dart
} on DioException catch (e) {
  final status = e.response?.statusCode;
  if (status == 401 || status == 403) {
    return; // Token expired or unauthorised — skip silently
  }
}
```
Reuse for delta-pull HTTP errors.

**Registration cadence:** Per CONTEXT.md "Every 15 minutes when device is online" — find WorkManager `registerPeriodicTask` call in `main.dart` (referenced by grep hit but not read in this pass) for the existing `kBackgroundNotifyTask` registration; mirror its `Constraints(networkType: ...)` setup for the new task, adding `NetworkType.connected`.

---

### `lib/core/offline/sync_reconciler.dart` (service, CRUD upsert/delete against cache)

**Analog:** `lib/features/items/data/cached_items_repository.dart`, cache read/write helpers (lines 111-143)

```dart
Future<void> _writeJson(int groupId, String entityId, String payloadJson) async {
  await db.into(db.cachedEntities).insertOnConflictUpdate(
    CachedEntitiesCompanion.insert(
      id: '$groupId:$_entityType:$entityId',
      groupId: groupId,
      entityType: _entityType,
      entityId: entityId,
      payloadJson: payloadJson,
      updatedAt: _clock().millisecondsSinceEpoch,
    ),
  );
}

Future<void> _deleteCached(int groupId, String entityId) async {
  await (db.delete(db.cachedEntities)
        ..where((t) => t.groupId.equals(groupId))
        ..where((t) => t.entityType.equals(_entityType))
        ..where((t) => t.entityId.equals(entityId)))
      .go();
}
```
Reconciler should reuse these exact `insertOnConflictUpdate` / scoped-delete idioms when applying pulled deltas: upsert changed items, delete/mark-deleted tombstones. Per CONTEXT.md, tombstone handling is a choice: "delete tombstones (or mark deleted=true)" — the `CachedEntities.deleted` column already exists (`hoomi_offline_database.dart` line 22-23: `IntColumn get deleted => integer().withDefault(const Constant(0))()`), so prefer soft-delete (`deleted = 1`) over hard delete to preserve the existing schema contract, then let cache-read paths filter `deleted = 0`.

**Cursor storage** (per CONTEXT.md "`SyncCursors` table from Phase 157"): table already defined in `hoomi_offline_database.dart` (lines 32-40):
```dart
class SyncCursors extends Table {
  TextColumn get key => text()();
  IntColumn get groupId => integer().named('group_id')();
  TextColumn get value => text()();
  IntColumn get updatedAt => integer().named('updated_at')();
  @override
  Set<Column<Object>> get primaryKey => {key, groupId};
}
```
Use `key = 'items:list:updated_since'` (matching the cache-key naming convention already used in `cached_items_repository.dart` lines 80-109, e.g. `'items:list:$groupId:...'`) and `insertOnConflictUpdate` to persist the cursor after each successful pull.

---

## Shared Patterns

### Group scoping (tenancy)
**Source:** `lib/core/offline/outbox_controller.dart` (`_activeGroupId` constructor param, lines 21-33, 43-52) and `lib/features/items/data/cached_items_repository.dart` (`activeGroupId` param, lines 39-42, 78)
**Apply to:** `SyncEngine`, `sync_reconciler.dart` — every query/table row must be scoped by `groupId`; throw `StateError` when no active group (mirrors `outbox_controller.dart` lines 50-52) rather than silently defaulting.

### Drift `insertOnConflictUpdate` for idempotent writes
**Source:** `cached_items_repository.dart` lines 125-134
**Apply to:** cache upserts during pull-reconciliation and cursor persistence.

### Exponential backoff with cap
**Source:** `lib/core/websocket/websocket_service.dart` lines 155-171 (extract to `lib/core/utils/backoff.dart`)
**Apply to:** `SyncEngine` retry scheduling AND refactored `WebSocketService._scheduleReconnect`. CONTEXT.md is explicit that duplicating this formula is disallowed.

### Background isolate constraints (no Riverpod, no UI)
**Source:** `lib/background/background_tasks.dart` lines 18-20, 39-85 (doc comment + `_runExpiryNotifications`)
**Apply to:** new `_runSyncPull()` background task — must build its own `Dio`, `AppDatabase`, `FlutterSecureStorage`, `SharedPreferences` instances; swallow all exceptions and always return `true` from `executeTask`.

### `ref.listen` for cross-provider triggers
**Source:** `lib/core/network/connectivity_service.dart` lines 138-140 (`onlineStatusProvider`'s internal listener composing override state)
**Apply to:** `sync_engine_provider.dart` listening for `onlineStatusProvider` offline→online transitions.

### Provider lifetime (plain vs autoDispose)
**Source:** `webSocketServiceProvider` in `websocket_service.dart` (lines 210-222) uses `Provider.autoDispose`
**Divergence required:** `syncEngineProvider` must NOT autoDispose (per CONTEXT.md "keeps the engine alive for the app's lifetime") — use plain `Provider<SyncEngine>`.

## No Analog Found

| File | Role | Data Flow | Reason |
|------|------|-----------|--------|
| 401 token-refresh pause/resume coordination in `sync_engine.dart` | middleware-adjacent logic | event-driven | The referenced "401 token-refresh interceptor" in `lib/core/api/` was not read in this pass (out of scope files listed by CONTEXT.md but not enumerated as new/modified). Planner/implementer must grep `lib/core/api/*interceptor*.dart` directly before writing this section — no excerpt available here. |
| WorkManager periodic registration call site in `main.dart` | config/bootstrap | batch | `main.dart` was referenced (grep hit for `Workmanager`) but not read for its exact `registerPeriodicTask(...)` call and `Constraints` shape; implementer should read `lib/main.dart` directly for the exact registration pattern to mirror for the new 15-minute sync-pull task. |

## Metadata

**Analog search scope:** `lib/core/offline/`, `lib/core/websocket/`, `lib/core/network/`, `lib/core/events/`, `lib/background/`, `lib/features/items/data/`
**Files scanned:** 8 read directly (websocket_service.dart, outbox_controller.dart, connectivity_service.dart, background_tasks.dart, hoomi_offline_database.dart, cached_items_repository.dart, event_bus.dart, pending_sync_guard.dart) + directory listings of offline/, websocket/, network/, events/, utils/
**Pattern extraction date:** 2026-07-25
**Caveat:** `160-RESEARCH.md` does not exist for this phase; all file-list derivation is from `160-CONTEXT.md` only.
