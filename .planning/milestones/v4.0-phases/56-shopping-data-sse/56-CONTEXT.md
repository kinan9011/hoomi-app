# Phase 56: Shopping Data + SSE - Context

**Gathered:** 2026-05-21
**Status:** Ready for planning

<domain>
## Phase Boundary

Full data layer for Shopping (22 endpoints) plus first SSE real-time integration in the Flutter app. Depends on Phase 55 (shopping_models.dart with 26 Freezed classes already complete).

</domain>

<decisions>
## Implementation Decisions

### SSE Integration Architecture
- **Riverpod pattern**: `StreamProvider.autoDispose.family<ShoppingSSEEvent, String>` per listId — Riverpod-native, auto-disposes when list detail screen exits
- **Reconnect**: HTTP SSE via `Dio` with `ResponseType.stream` + `StreamController.broadcast()` wrapping + exponential backoff Timer — mirrors the existing `WebSocketService` approach in `lib/core/websocket/websocket_service.dart`
- **Wire format**: Parse `data:` lines from Dio response stream, JSON-decode each line, dispatch via `ShoppingSSEEvent.fromJson()` — standard SSE protocol
- **WS integration**: Wire `shoppingMutated` in `wsEventListenerProvider` (`lib/core/websocket/websocket_provider.dart`) now — invalidates `shoppingListsControllerProvider`. Closes the empty stub from Phase 49.

### Repository File Structure
- **Two files**: `shopping_repository.dart` (lists + stores + aisles + templates + items + trip, ~20 endpoints) + `shopping_analytics_repository.dart` (analytics endpoints)
- **SSE service**: `lib/features/shopping/data/shopping_sse_service.dart` — within feature data layer (shopping-specific, not shared infra)
- **Templates**: In `ShoppingRepository` with `// ─── Templates ───` section divider — templates are tightly coupled to lists

### Controller Granularity
- **3 controllers**: `shopping_lists_controller.dart` (list of lists, pagination, CRUD), `shopping_detail_controller.dart` (single list + items + SSE subscription), `shopping_stores_controller.dart` (stores + aisles CRUD)
- **Item mutations**: On `ShoppingDetailController` — `addItem()`, `updateItem()`, `toggleItemChecked()`, `removeItem()` — single source of truth for list+items state
- **SSE consumed now**: `ShoppingDetailController` subscribes to `ShoppingSSEService` stream, re-fetches detail on `item_added`, `item_updated`, `item_deleted`, `list_completed` events

### API Contract Edge Cases
- **Trip mode**: `fetchTripView(String listId, String storeId)` implemented in `ShoppingRepository` in Phase 56 — standard GET, no deferred work
- **Analytics controller**: Deferred to Phase 57 — `ShoppingAnalyticsRepository` is built now but controller wiring waits until UI screens exist

</decisions>

<code_context>
## Existing Code Insights

### Established Patterns
- **Repository**: Single Dio class + `Provider<T>`, uses `_guard()` helper, `PantryApiPaths` constants. See `lib/features/food/data/food_repository.dart` (template) and `lib/features/supplies/data/supplies_repository.dart` (207 lines, multiple sections)
- **Controller**: `StateNotifierProvider<ControllerClass, StateClass>` with status enum + copyWith state. See `lib/features/food/data/food_controller.dart` and `lib/features/supplies/data/supplies_categories_controller.dart`
- **WS service**: `lib/core/websocket/websocket_service.dart` — exponential backoff, `StreamController.broadcast()`, `ValueNotifier<WsConnectionState>`. Mirror for SSE reconnect.
- **WS dispatcher**: `lib/core/websocket/websocket_provider.dart` — `wsEventListenerProvider` has empty `shoppingMutated: (_) {}` stub to fill

### Shopping Models (Phase 55, complete)
- `lib/features/shopping/models/shopping_models.dart` — 26 Freezed classes: StoreOut, AisleOut, StoreCategoryMapping, ShoppingListOut, ShoppingListCreate/Update, ShoppingItemOut, ShoppingItemCreate/Update, ShoppingTemplateOut, ShoppingAnalyticsOut, ShoppingSSEEvent, etc.
- `ShoppingSSEEventType` enum in `lib/core/pantry/pantry_enums.dart`

### API Paths (all defined in pantry_api_paths.dart)
Shopping paths already defined: `shoppingLists`, `shoppingStores`, `shoppingTemplates`, `shoppingAnalytics`, `shoppingList(id)`, `shoppingListItems(id)`, `shoppingListItem(listId, itemId)`, `shoppingListComplete(id)`, `shoppingListFromTemplate(templateId)`, `shoppingListSaveAsTemplate(id)`, `shoppingStore(id)`, `shoppingStoreAisles(id)`, `shoppingStoreAisle(storeId, aisleId)`, `shoppingStoreAisleMapping(storeId)`, `shoppingListTrip(id, storeId)`, `shoppingTemplate(id)`, `shoppingListSse(id)` — 22 endpoints total.

### Feature Directory
`lib/features/shopping/` exists with `models/` subdir only. Need to add `data/` subdir.

</code_context>

<specifics>
## Specific Ideas

- `ShoppingSSEService` should expose a named `Stream<ShoppingSSEEvent> events(String listId)` method (or family provider) — not a global stream — since SSE is per-list
- The `ShoppingDetailController` state should include an `isSseConnected` bool field for Phase 57 UI to show a connectivity indicator
- Item photo upload (`PATCH /lists/{id}/items/{itemId}` with multipart) — handle in `ShoppingRepository` alongside other item operations

</specifics>

<deferred>
## Deferred Ideas

- `ShoppingAnalyticsController` — built in Phase 57 when charts/dashboard screen exists
- Trip mode UI integration — Phase 57
- Store category mapping bulk-update — Phase 57 (admin-level operation)

</deferred>
