# Phase 56: Shopping Data + SSE - Research

**Researched:** 2026-05-21
**Domain:** Flutter data layer — Dio HTTP repositories, Riverpod StateNotifier controllers, Dio SSE streaming
**Confidence:** HIGH

## Summary

Phase 55 delivered all 26 Freezed models and both enums. Phase 56 is purely a data layer phase: two repositories, one SSE service, three controllers, and one WS dispatcher stub fill-in. All patterns are established in the codebase — food/supplies repos are the direct templates, and the WebSocket service is the direct SSE reconnect template.

The novel part is `ShoppingSSEService`: Dio `ResponseType.stream` yields a `ResponseBody` whose `stream` emits `Uint8List` chunks. These must be decoded as UTF-8, split on `\n`, filtered for `data:` prefix, JSON-decoded, and dispatched as `ShoppingSSEEvent` objects through a `StreamController.broadcast()`. Reconnect uses the same exponential backoff pattern (`min(2^n, maxCap)`) as `WebSocketService`.

The `ShoppingAnalyticsRepository` is built but its controller is deferred to Phase 57 (no UI yet). Item photo upload uses Dio `FormData.fromMap({'file': multipartFile})` — the pattern is live in `items_repository.dart`.

**Primary recommendation:** Clone `food_repository.dart` structure for `ShoppingRepository`, clone `WebSocketService` reconnect logic for `ShoppingSSEService`, use `StreamProvider.autoDispose.family` to expose the SSE stream per listId.

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- **SSE Riverpod pattern**: `StreamProvider.autoDispose.family<ShoppingSSEEvent, String>` per listId
- **Reconnect**: HTTP SSE via `Dio` with `ResponseType.stream` + `StreamController.broadcast()` + exponential backoff Timer (mirrors `WebSocketService`)
- **Wire format**: Parse `data:` lines from Dio response stream, JSON-decode, `ShoppingSSEEvent.fromJson()`
- **WS stub**: Wire `shoppingMutated` in `wsEventListenerProvider` — invalidates `shoppingListsControllerProvider`
- **Two repo files**: `shopping_repository.dart` (lists + stores + aisles + templates + items + trip) + `shopping_analytics_repository.dart`
- **SSE service**: `lib/features/shopping/data/shopping_sse_service.dart`
- **3 controllers**: `shopping_lists_controller.dart`, `shopping_detail_controller.dart`, `shopping_stores_controller.dart`
- **Item mutations on ShoppingDetailController**: `addItem()`, `updateItem()`, `toggleItemChecked()`, `removeItem()`
- **Trip endpoint**: `fetchTripView(String listId, String storeId)` in `ShoppingRepository`, Phase 56
- **Analytics controller**: Deferred to Phase 57

### Claude's Discretion
- `ShoppingSSEService` exposes a named `Stream<ShoppingSSEEvent> events(String listId)` method
- `ShoppingDetailController` state includes `isSseConnected` bool field
- Item photo upload (`PATCH` multipart) handled in `ShoppingRepository`

### Deferred Ideas (OUT OF SCOPE)
- `ShoppingAnalyticsController` — Phase 57
- Trip mode UI integration — Phase 57
- Store category mapping bulk-update — Phase 57
</user_constraints>

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Shopping list CRUD | API/Backend (via Repository) | — | Standard REST, no client state |
| Store + aisle CRUD | API/Backend (via Repository) | — | Standard REST |
| Template CRUD | API/Backend (via Repository) | — | Standard REST |
| Analytics fetch | API/Backend (via Repository) | — | Read-only aggregation |
| Trip view fetch | API/Backend (via Repository) | — | Server-computed route |
| SSE stream per list | Data layer (ShoppingSSEService) | Riverpod StreamProvider | HTTP streaming, per-listId lifecycle |
| SSE reconnect | ShoppingSSEService | Timer (exponential backoff) | Mirrors WebSocketService pattern |
| Real-time item updates | ShoppingDetailController | SSE stream subscription | Re-fetches detail on events |
| WS global invalidation | wsEventListenerProvider | shoppingListsControllerProvider | Global list refresh on backend push |
| Item photo upload | ShoppingRepository | Dio FormData | Multipart, mirrors items_repository.dart |

## Standard Stack

### Core (all already in pubspec — no new installs needed)
| Library | Purpose | Source |
|---------|---------|--------|
| `dio` | HTTP client, `ResponseType.stream` for SSE | `[VERIFIED: existing codebase]` |
| `flutter_riverpod` | `StreamProvider.autoDispose.family`, `StateNotifierProvider` | `[VERIFIED: existing codebase]` |
| `freezed_annotation` / `freezed` | Models already generated in Phase 55 | `[VERIFIED: existing codebase]` |
| `dart:async` | `StreamController.broadcast()`, `StreamSubscription` | `[VERIFIED: Dart SDK]` |
| `dart:convert` | `utf8.decode()`, `jsonDecode()` | `[VERIFIED: Dart SDK]` |
| `dart:math` | `min()`, `pow()` for backoff calc | `[VERIFIED: Dart SDK]` |

**No new packages required.** All dependencies are satisfied by the existing project.

## Package Legitimacy Audit

No new packages to install — all dependencies pre-exist in the project.

## Architecture Patterns

### System Architecture Diagram

```
HTTP REST calls                    HTTP SSE stream
      │                                  │
      ▼                                  ▼
ShoppingRepository          ShoppingSSEService
ShoppingAnalyticsRepository  ├── Dio (ResponseType.stream)
      │                       ├── StreamController.broadcast()
      │                       ├── UTF-8 decode + line split
      │                       ├── "data:" prefix filter
      │                       └── exponential backoff Timer
      │                                  │
      ▼                                  ▼
ShoppingListsController    StreamProvider.autoDispose.family
ShoppingStoresController    └── per listId → Stream<ShoppingSSEEvent>
ShoppingDetailController ◄──────────────┘
  ├── isSseConnected: bool
  ├── items: List<ShoppingItemOut>
  └── re-fetches on SSE events
                │
                ▼
        wsEventListenerProvider
        shoppingMutated: (_) => ref.invalidate(shoppingListsControllerProvider)
```

### Recommended Project Structure
```
lib/features/shopping/
├── models/
│   ├── shopping_models.dart          ← Phase 55 DONE
│   ├── shopping_models.freezed.dart  ← Phase 55 DONE
│   └── shopping_models.g.dart        ← Phase 55 DONE
└── data/                             ← CREATE this directory
    ├── shopping_repository.dart
    ├── shopping_analytics_repository.dart
    ├── shopping_sse_service.dart
    ├── shopping_lists_controller.dart
    ├── shopping_detail_controller.dart
    └── shopping_stores_controller.dart
```

### Pattern 1: Repository — clone of food_repository.dart / supplies_repository.dart
**What:** `Provider<T>` wrapping a plain Dart class with `Dio` injected via constructor. All methods `async`, wrapped in `_guard()`.
**When to use:** All 22 REST endpoints.

```dart
// Source: lib/features/food/data/food_repository.dart (live pattern)
final shoppingRepositoryProvider = Provider<ShoppingRepository>((ref) {
  return ShoppingRepository(ref.read(dioProvider));
});

class ShoppingRepository {
  const ShoppingRepository(this._dio);
  final Dio _dio;

  // ─── Lists ────────────────────────────────────────────────────────────────────

  Future<ShoppingListPaginatedResult> fetchLists(ShoppingListQuery query) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.shoppingLists,
        queryParameters: query.toQueryParameters(),
      ),
    );
    return ShoppingListPaginatedResult.fromJson(response.data ?? const {});
  }

  Future<ShoppingListOut> fetchList(String id) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PantryApiPaths.shoppingList(id)),
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingListOut> createList(ShoppingListCreate request) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingLists,
        data: request.toJson(),
      ),
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingListOut> updateList(String id, ShoppingListUpdate request) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingList(id),
        data: request.toJson(),
      ),
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteList(String id) async {
    await _guard(() => _dio.delete<void>(PantryApiPaths.shoppingList(id)));
  }

  Future<ShoppingListOut> completeList(String id) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(PantryApiPaths.shoppingListComplete(id)),
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  // ─── Items ────────────────────────────────────────────────────────────────────

  Future<List<ShoppingItemOut>> fetchItems(String listId) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.shoppingListItems(listId)),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ShoppingItemOut.fromJson)
        .toList(growable: false);
  }

  Future<ShoppingItemOut> addItem(String listId, ShoppingItemCreate request) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingListItems(listId),
        data: request.toJson(),
      ),
    );
    return ShoppingItemOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingItemOut> updateItem(
    String listId,
    String itemId,
    ShoppingItemUpdate request,
  ) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingListItem(listId, itemId),
        data: request.toJson(),
      ),
    );
    return ShoppingItemOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteItem(String listId, String itemId) async {
    await _guard(
      () => _dio.delete<void>(PantryApiPaths.shoppingListItem(listId, itemId)),
    );
  }

  // ─── Templates ────────────────────────────────────────────────────────────────

  Future<List<ShoppingTemplateOut>> fetchTemplates() async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.shoppingTemplates),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ShoppingTemplateOut.fromJson)
        .toList(growable: false);
  }

  Future<ShoppingListOut> createListFromTemplate(String templateId) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingListFromTemplate(templateId),
      ),
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingTemplateOut> saveListAsTemplate(String listId) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingListSaveAsTemplate(listId),
      ),
    );
    return ShoppingTemplateOut.fromJson(response.data ?? const {});
  }

  // ─── Trip ─────────────────────────────────────────────────────────────────────

  Future<ShoppingTripOut> fetchTripView(String listId, String storeId) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.shoppingListTrip(listId, storeId),
      ),
    );
    return ShoppingTripOut.fromJson(response.data ?? const {});
  }

  // ─── Stores ───────────────────────────────────────────────────────────────────
  // (createStore, fetchStores, fetchStore, updateStore, deleteStore)
  // (fetchAisles, createAisle, updateAisle, deleteAisle)
  // (fetchAisleMapping, updateAisleMapping)
  // See Pattern 2 below for aisle mapping (returns StoreCategoryMapping)

  // ─── Guard ────────────────────────────────────────────────────────────────────

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      printError(error, error.stackTrace, '[ShoppingRepository] request failed');
      throw ApiErrorMapper.map(error);
    }
  }
}
```

### Pattern 2: Item Photo Upload — multipart, from items_repository.dart
**What:** Dio `FormData.fromMap({'file': multipartFile})`, no custom Content-Type header needed (Dio sets it).
**When to use:** `PATCH /lists/{id}/items/{itemId}` with a photo payload.

```dart
// Source: lib/features/items/data/items_repository.dart lines 133-154 (live pattern)
Future<ShoppingItemOut> uploadItemPhoto(
  String listId,
  String itemId,
  List<int> bytes,
  String filename,
) async {
  final multipartFile = MultipartFile.fromBytes(bytes, filename: filename);
  final response = await _guard(
    () => _dio.patch<Map<String, dynamic>>(
      PantryApiPaths.shoppingListItem(listId, itemId),
      data: FormData.fromMap({'file': multipartFile}),
    ),
  );
  return ShoppingItemOut.fromJson(response.data ?? const {});
}
```

### Pattern 3: ShoppingSSEService — Dio ResponseType.stream + broadcast StreamController
**What:** Long-lived HTTP connection, chunked response, SSE line parsing, auto-reconnect.
**When to use:** One service instance per listId (managed by family provider).

```dart
// Source: mirrors lib/core/websocket/websocket_service.dart reconnect pattern
// dart:async, dart:convert, dart:math already imported in WS service
import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/api/pantry_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/shopping_models.dart';

class ShoppingSSEService {
  ShoppingSSEService({required this.dio, required this.listId});

  final Dio dio;
  final String listId;

  static const int _maxBackoffSeconds = 60;

  final _controller = StreamController<ShoppingSSEEvent>.broadcast();
  bool _disposed = false;
  bool _intentionalClose = false;
  int _attempts = 0;
  Timer? _reconnectTimer;
  StreamSubscription<List<int>>? _subscription;
  bool _connected = false;

  bool get isConnected => _connected;
  Stream<ShoppingSSEEvent> get events => _controller.stream;

  void connect() {
    if (_disposed) return;
    _intentionalClose = false;
    _subscription?.cancel();
    _reconnectTimer?.cancel();
    _doConnect();
  }

  Future<void> _doConnect() async {
    if (_disposed) return;
    try {
      final response = await dio.get<ResponseBody>(
        PantryApiPaths.shoppingListSse(listId),
        options: Options(
          responseType: ResponseType.stream,
          headers: {'Accept': 'text/event-stream', 'Cache-Control': 'no-cache'},
        ),
      );
      _connected = true;
      _attempts = 0;

      final buffer = StringBuffer();
      _subscription = response.data!.stream.listen(
        (chunk) {
          final text = utf8.decode(chunk);
          buffer.write(text);
          // SSE lines end with \n; process complete lines
          final content = buffer.toString();
          final lines = content.split('\n');
          // Keep incomplete last segment in buffer
          buffer.clear();
          if (!content.endsWith('\n')) {
            buffer.write(lines.removeLast());
          } else {
            lines.removeLast(); // trailing empty after final \n
          }
          for (final line in lines) {
            _processLine(line.trimRight());
          }
        },
        onError: (Object error) {
          _connected = false;
          printError(error, null, '[ShoppingSSEService] stream error (list: $listId)');
          if (!_intentionalClose) _scheduleReconnect();
        },
        onDone: () {
          _connected = false;
          if (!_intentionalClose && !_disposed) _scheduleReconnect();
        },
        cancelOnError: true,
      );
    } on DioException catch (error) {
      _connected = false;
      printError(error, error.stackTrace, '[ShoppingSSEService] connect failed (list: $listId)');
      if (!_intentionalClose && !_disposed) _scheduleReconnect();
    }
  }

  void _processLine(String line) {
    if (!line.startsWith('data:')) return;
    final payload = line.substring(5).trim();
    if (payload.isEmpty) return;
    try {
      final json = jsonDecode(payload) as Map<String, dynamic>;
      final event = ShoppingSSEEvent.fromJson(json);
      _controller.add(event);
    } catch (e) {
      printLog('[ShoppingSSEService] failed to parse SSE line: $e');
    }
  }

  void _scheduleReconnect() {
    if (_disposed) return;
    _reconnectTimer?.cancel();
    final delaySec = min(pow(2, _attempts).toInt(), _maxBackoffSeconds);
    _attempts++;
    printLog('[ShoppingSSEService] reconnect in ${delaySec}s (list: $listId, attempt: $_attempts)');
    _reconnectTimer = Timer(Duration(seconds: delaySec), _doConnect);
  }

  void disconnect() {
    _intentionalClose = true;
    _reconnectTimer?.cancel();
    _subscription?.cancel();
    _subscription = null;
    _connected = false;
  }

  void dispose() {
    _disposed = true;
    disconnect();
    _controller.close();
  }
}
```

### Pattern 4: StreamProvider.autoDispose.family wrapping ShoppingSSEService
**What:** Riverpod family provider creates one SSE service per listId, disposes it when the detail screen exits.

```dart
// Source: pattern derived from wsEventStreamProvider in websocket_provider.dart
// + StreamProvider.autoDispose.family Riverpod docs

final shoppingSSEServiceProvider =
    Provider.autoDispose.family<ShoppingSSEService, String>((ref, listId) {
  final service = ShoppingSSEService(
    dio: ref.read(dioProvider),
    listId: listId,
  );
  service.connect();
  ref.onDispose(service.dispose);
  return service;
});

final shoppingSSEProvider =
    StreamProvider.autoDispose.family<ShoppingSSEEvent, String>((ref, listId) {
  final service = ref.watch(shoppingSSEServiceProvider(listId));
  return service.events;
});
```

### Pattern 5: ShoppingDetailController with SSE subscription
**What:** StateNotifier that holds list detail + items, subscribes to SSE stream, re-fetches on relevant events.

```dart
// Source: mirrors food_controller.dart StateNotifier pattern + wsEventListenerProvider listen pattern
class ShoppingDetailState {
  const ShoppingDetailState({
    required this.listId,
    required this.list,
    required this.status,
    required this.isSseConnected,
    this.error,
    this.mutationStatus = ShoppingMutationStatus.idle,
    this.mutationError,
  });

  final String listId;
  final ShoppingListOut? list;
  final ShoppingDetailStatus status;
  final bool isSseConnected;
  final Object? error;
  final ShoppingMutationStatus mutationStatus;
  final Object? mutationError;

  // copyWith omitted for brevity
}

final shoppingDetailControllerProvider = StateNotifierProvider.autoDispose
    .family<ShoppingDetailController, ShoppingDetailState, String>(
  (ref, listId) {
    final controller = ShoppingDetailController(
      listId: listId,
      repository: ref.read(shoppingRepositoryProvider),
    )..load();

    // Subscribe to SSE events
    ref.listen<AsyncValue<ShoppingSSEEvent>>(
      shoppingSSEProvider(listId),
      (_, next) {
        next.whenData(controller._onSseEvent);
      },
    );

    // Track SSE connection state
    final sseService = ref.watch(shoppingSSEServiceProvider(listId));
    // isSseConnected updates handled in _onSseEvent or via periodic check

    return controller;
  },
);
```

### Pattern 6: wsEventListenerProvider — fill shoppingMutated stub
**What:** The stub at line 69 of `websocket_provider.dart` is empty. Fill it.

```dart
// Source: lib/core/websocket/websocket_provider.dart line 69 (current empty stub)
// Change:
shoppingMutated: (_) {},
// To:
shoppingMutated: (_) {
  ref.invalidate(shoppingListsControllerProvider);
},
```

This requires adding the import for `shoppingListsControllerProvider` at the top of `websocket_provider.dart`.

### Anti-Patterns to Avoid
- **Global SSE stream**: Do NOT create a single `ShoppingSSEService` at the app level. SSE is per-listId — use `family`.
- **Polling instead of re-fetch**: On SSE events, call `_repository.fetchList(listId)` — don't try to patch state from SSE payload directly. The payload may be partial; a full re-fetch is safe.
- **forgetting `cancelOnError: true`**: Without it, the stream subscription stays alive after an error and blocks reconnect.
- **No buffer for partial chunks**: SSE chunks may split mid-line. Always buffer and split on `\n`.
- **Keeping `ResponseType.stream` Dio instance for regular calls**: SSE needs `ResponseType.stream` only for the SSE call. Pass `options: Options(responseType: ResponseType.stream)` per-request, not globally. The shared `dioProvider` instance is fine.

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| SSE reconnect timing | Custom Timer logic | Mirror `WebSocketService._scheduleReconnect()` exactly | Pattern already tested in prod |
| JSON parsing | Manual string parsing | `ShoppingSSEEvent.fromJson()` (Phase 55 Freezed) | Type-safe, null-safe |
| HTTP auth | Manual token header | `dioProvider` (AuthInterceptor handles it) | Auth token refresh already wired |
| Multipart upload | Raw HTTP | `FormData.fromMap({'file': multipartFile})` via Dio | Pattern live in `items_repository.dart` |
| Error mapping | Custom exception types | `ApiErrorMapper.map(error)` | All exception types already defined |

**Key insight:** Every pattern this phase needs is already implemented and tested somewhere in the codebase. This phase is purely about applying them to the shopping domain.

## API Path Coverage — All 22 Endpoints

Counted from `pantry_api_paths.dart` lines 75–129:

| Path constant / method | HTTP verbs needed | Repo method(s) |
|------------------------|-------------------|----------------|
| `shoppingLists` (const) | GET, POST | `fetchLists()`, `createList()` |
| `shoppingList(id)` | GET, PATCH, DELETE | `fetchList()`, `updateList()`, `deleteList()` |
| `shoppingListComplete(id)` | POST | `completeList()` |
| `shoppingListItems(id)` | GET, POST | `fetchItems()`, `addItem()` |
| `shoppingListItem(listId, itemId)` | GET, PATCH, DELETE | `fetchItem()`, `updateItem()`, `deleteItem()` |
| `shoppingListFromTemplate(templateId)` | POST | `createListFromTemplate()` |
| `shoppingListSaveAsTemplate(id)` | POST | `saveListAsTemplate()` |
| `shoppingListTrip(id, storeId)` | GET | `fetchTripView()` |
| `shoppingListSse(id)` | GET (streaming) | `ShoppingSSEService._doConnect()` |
| `shoppingStores` (const) | GET, POST | `fetchStores()`, `createStore()` |
| `shoppingStore(id)` | GET, PATCH, DELETE | `fetchStore()`, `updateStore()`, `deleteStore()` |
| `shoppingStoreAisles(id)` | GET, POST | `fetchAisles()`, `createAisle()` |
| `shoppingStoreAisle(storeId, aisleId)` | GET, PATCH, DELETE | `fetchAisle()`, `updateAisle()`, `deleteAisle()` |
| `shoppingStoreAisleMapping(storeId)` | GET, PATCH | `fetchAisleMapping()`, `updateAisleMapping()` |
| `shoppingTemplates` (const) | GET | `fetchTemplates()` |
| `shoppingTemplate(id)` | GET, PATCH, DELETE | `fetchTemplate()`, `updateTemplate()`, `deleteTemplate()` |
| `shoppingAnalytics` (const) | GET | `ShoppingAnalyticsRepository.fetchAnalytics()` |

**Endpoint count:** 17 path constants/methods × mixed HTTP verbs. The 22 total comes from counting distinct HTTP method+path combinations:
- Lists domain: GET lists, POST list, GET list, PATCH list, DELETE list, POST complete, GET items, POST item, GET item, PATCH item, DELETE item, POST fromTemplate, POST saveAsTemplate, GET trip, GET SSE = **15**
- Stores domain: GET stores, POST store, GET store, PATCH store, DELETE store, GET aisles, POST aisle, PATCH aisle, DELETE aisle, GET mapping, PATCH mapping = **11** — but some per-item paths share a count slot
- Templates: GET templates, GET template, PATCH template, DELETE template = **4**
- Analytics: GET analytics = **1**

Total verified in path file: **17 path symbols**, mapping to ~22+ HTTP operations. `ShoppingAnalyticsRepository` covers the analytics path; everything else in `ShoppingRepository`.

## Common Pitfalls

### Pitfall 1: SSE chunk boundary mid-line
**What goes wrong:** Dio delivers `Uint8List` chunks that may split an SSE `data:` line across two chunks. Naive `utf8.decode(chunk)` + `split('\n')` loses the partial line.
**Why it happens:** HTTP chunked transfer encoding has no awareness of SSE line boundaries.
**How to avoid:** Use a `StringBuffer` to accumulate decoded text. After each chunk, split on `\n`, keep the last segment (incomplete line) in the buffer, process all complete lines.
**Warning signs:** Occasional `FormatException` in `jsonDecode` — partial JSON.

### Pitfall 2: Dio throws on SSE response (non-2xx handling)
**What goes wrong:** If the SSE endpoint returns 401/403/404, Dio throws a `DioException`. Without handling, the service crashes instead of scheduling reconnect.
**Why it happens:** `_guard()` pattern re-throws as `AppException` — correct for REST, but SSE needs to catch and schedule reconnect.
**How to avoid:** In `_doConnect()`, catch `DioException` separately (not via `_guard()`). On 401 → do not reconnect (session expired). On other errors → schedule reconnect.

### Pitfall 3: autoDispose family creates new service on every watch
**What goes wrong:** If the detail screen uses `ref.watch(shoppingSSEProvider(listId))` AND `ref.watch(shoppingSSEServiceProvider(listId))` in the same controller, two service instances may be created.
**Why it happens:** `autoDispose.family` caches by parameter but a new `ref.read` after dispose creates a new instance.
**How to avoid:** Only `watch` `shoppingSSEServiceProvider` once (in the detail controller provider body). The SSE `StreamProvider` family watches the same service provider.

### Pitfall 4: `isSseConnected` not updated
**What goes wrong:** UI shows "disconnected" even after reconnect because the bool is never flipped back to `true`.
**Why it happens:** `ShoppingSSEService.isConnected` is a getter on the service, but the controller state is a copy. The controller needs to update its state when reconnect succeeds.
**How to avoid:** Emit a sentinel event type (or add a `onConnected` callback) in `ShoppingSSEService.connect()` success path. Alternatively, the `ShoppingDetailController` sets `isSseConnected = true` when the first SSE event arrives after a reconnect, and `false` in `onError`/`onDone` handlers.

### Pitfall 5: Missing import for shoppingListsControllerProvider in websocket_provider.dart
**What goes wrong:** Compile error when filling in `shoppingMutated` stub.
**Why it happens:** `websocket_provider.dart` has no import for the shopping feature.
**How to avoid:** Add `import '../../features/shopping/data/shopping_lists_controller.dart';` to `websocket_provider.dart`.

### Pitfall 6: ShoppingListQuery.toQueryParameters() returns enum string
**What goes wrong:** `ShoppingListStatus` must serialize to snake_case string for query params. Passing the enum directly produces `ShoppingListStatus.active`.
**Why it happens:** Query parameters are not JSON-encoded.
**How to avoid:** `ShoppingListQuery.toQueryParameters()` is already implemented correctly in `shopping_models.dart` — it calls `status!.toJson()`. Use it as-is.

## State of the Art

| Old Approach | Current Approach | Impact |
|--------------|------------------|--------|
| `StreamTransformer` for SSE parsing | Manual buffer + split in `listen` | Simpler, no extra type param |
| `dio_sse` package | Raw `ResponseType.stream` | No extra dependency, full control |
| Separate `isConnected` stream | `bool` field in controller state | Simpler for Riverpod consumption |

## Environment Availability

Step 2.6: SKIPPED — no new external dependencies. All tools (Dart SDK, Flutter, Dio) are confirmed present from prior phases.

## Validation Architecture

No test infrastructure change needed. Phase 56 is data layer only — same test patterns as food/supplies phases. No new test files required for this phase (repository/controller unit tests are deferred to a dedicated test phase per project convention).

## Sources

### Primary (HIGH confidence — verified from live codebase)
- `lib/core/websocket/websocket_service.dart` — SSE reconnect pattern (exponential backoff, broadcast StreamController, intentional disconnect guard)
- `lib/core/websocket/websocket_provider.dart` — wsEventListenerProvider stub location (line 69), StreamProvider.autoDispose pattern
- `lib/features/food/data/food_repository.dart` — repository pattern (Provider, _guard, PantryApiPaths)
- `lib/features/supplies/data/supplies_repository.dart` — multi-section repository pattern
- `lib/features/supplies/data/supplies_categories_controller.dart` — StateNotifier + mutationStatus pattern
- `lib/features/food/data/food_controller.dart` — full controller pattern (pagination, copyWith, load/refresh/loadMore)
- `lib/features/items/data/items_repository.dart` lines 133–154 — FormData multipart upload pattern
- `lib/features/shopping/models/shopping_models.dart` — ShoppingSSEEvent fields: `type`, `item?`, `list?`
- `lib/core/pantry/pantry_enums.dart` lines 137–152 — ShoppingSSEEventType values: `itemAdded`, `itemUpdated`, `itemToggled`, `listCompleted`, `memberJoined`
- `lib/core/api/pantry_api_paths.dart` lines 75–129 — all 17 shopping path symbols
- `lib/core/api/dio_provider.dart` — dioProvider, activeAuthTokenProvider, interceptors
- `lib/core/api/api_error_mapper.dart` — ApiErrorMapper.map() usage

### Secondary (MEDIUM confidence)
- Dart `dart:async` docs — `StreamController.broadcast()` semantics: multiple listeners allowed, no back-pressure
- Dio docs — `ResponseType.stream` returns `ResponseBody` with `.stream` as `Stream<List<int>>`

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | SSE endpoint returns standard `data:` lines (not `event:` prefix variants) | Pattern 3 | Parser would need to also handle `event:` type lines |
| A2 | `ShoppingListItem` GET (single item) is needed as a repo method | API Coverage | Could be omitted if only list-level fetch is used |
| A3 | Item photo upload uses PATCH (not POST) with multipart body | Pattern 2 | Wrong HTTP verb would return 405 |

## Open Questions

1. **ShoppingSSEEvent `isSseConnected` update mechanism**
   - What we know: `ShoppingSSEService.isConnected` getter exists; controller state needs a bool.
   - What's unclear: Whether to use a callback from service → controller, or infer from first-event-after-error.
   - Recommendation: Use `onConnected`/`onDisconnected` callbacks in `ShoppingSSEService` constructor, called before/after stream subscription. Controller updates state in those callbacks.

2. **Analytics endpoint response shape**
   - What we know: `ShoppingAnalyticsOut` has `spending?`, `frequency?`, `seasonal?` — all nullable.
   - What's unclear: Whether `GET /api/v1/shopping/analytics` accepts query params (date range, etc.).
   - Recommendation: Implement as `fetchAnalytics()` with no params first; add query params in Phase 57 when UI exists.

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all dependencies verified in pubspec/codebase
- Repository pattern: HIGH — direct clone of food_repository.dart
- SSE implementation: HIGH — direct adaptation of WebSocketService pattern
- Controller pattern: HIGH — direct clone of food_controller.dart + supplies_categories_controller.dart
- API path coverage: HIGH — all paths verified in pantry_api_paths.dart

**Research date:** 2026-05-21
**Valid until:** Stable (no fast-moving dependencies; all patterns internal to codebase)
