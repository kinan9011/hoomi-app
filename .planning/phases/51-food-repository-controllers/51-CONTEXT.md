# Phase 51: Food Repository + Controllers - Context

**Gathered:** 2026-05-21
**Status:** Ready for planning

<domain>
## Phase Boundary

Full data layer for the Food domain: `FoodRepository` wrapping all 17 Food API endpoints using the `_guard()` pattern, plus three Riverpod StateNotifier controllers — `FoodController` (paginated list with full query/filter/sort support), `FoodDetailController` (item detail state + batch CRUD + consume action), and `FoodCategoriesController` (category list + CRUD). No UI. No new models. Flutter analyze must pass.

</domain>

<decisions>
## Implementation Decisions

### Consume Action Ownership
- **D-01:** `consumeItem()` is a method on `FoodDetailController` — not called directly from Phase 52 UI via repository. All item-level mutations (consume, batch CRUD) go through a single controller.
- **D-02:** After `consumeItem()` succeeds, call `fetchItem()` to re-fetch the full item from backend (no optimistic update). Guarantees consistency when backend recalculates quantity from batches.

### FoodController Query Breadth
- **D-03:** FoodController exposes the **full** `FoodItemQuery` model — all fields including category, location, status, search text, sort (by expiry/name/purchase date), pageSize, page. Phase 52 UI can filter/sort without needing controller changes.
- **D-04:** Barcode lookup stays **repository-only** — `FoodRepository.lookupBarcode(barcode)`. No barcode-specific method on FoodController. Phase 52 scanner screen calls the repository directly.

### Batch Ops Scope
- **D-05:** `FoodDetailController` owns ALL batch CRUD: `addBatch()`, `updateBatch()`, `deleteBatch()`, and `consume()`. After each mutation, re-fetch full item to stay in sync. No separate `FoodBatchController`.
- **D-06:** Provider shape: `StateNotifierProvider.family<FoodDetailController, FoodDetailState, String>` — keyed by `itemId`. Safe for multiple items simultaneously; consistent with Riverpod `.family` convention used elsewhere.

### Claude's Discretion
- File structure: separate files per controller in `lib/features/food/data/` — `food_repository.dart`, `food_controller.dart`, `food_detail_controller.dart`, `food_categories_controller.dart`
- `FoodCategoriesController`: no pagination (categories are a small, bounded list). Simple list + CRUD state (loading/loaded/error + mutation submitting/error).
- Safety alerts (`foodSafetyAlerts`) and audit log (`foodAuditLog`) endpoints: repository methods only in this phase. No dedicated controllers — leave controller wiring to Phase 52 or a later phase.
- Error state structure: per-controller error field (`Object? error`) with optional mutation-specific error field (e.g., `Object? consumeError`, `Object? batchError`) — same pattern as `ItemsState`.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Pattern Reference — Repository
- `lib/features/items/data/items_repository.dart` — Primary `_guard()` pattern: method shape, import set, provider declaration, error propagation. Mirror exactly.

### Pattern Reference — List Controller
- `lib/features/items/data/items_controller.dart` — Primary pagination + infinite scroll + pull-to-refresh + filter state pattern. `ItemsState`, `ItemsStatus` enum, `_loadPage()` helper, `loadMore()`, `refresh()`, `updateQuery()` — mirror this structure for `FoodController`.

### Pattern Reference — Detail Controller
- `lib/features/items/data/item_detail_controller.dart` — Detail state + action methods pattern. Use as template for `FoodDetailController`.

### Food Domain — Models
- `lib/features/food/models/food_models.dart` — All 20 Food Freezed models (input, output, query types). The repository and controllers consume these exclusively.

### Food Domain — API Paths
- `lib/core/api/pantry_api_paths.dart` — All 17 Food API endpoints (static constants + methods). MUST use `PantryApiPaths.*` — no inline strings.

### Food Domain — Enums
- `lib/core/pantry/pantry_enums.dart` — `PantryUnit`, `FoodItemStatus`, `FoodItemWarningType` and other shared enums used in query/filter fields.

### Dashboard Models (secondary reference)
- `lib/features/dashboard/models/dashboard_models.dart` — Example of paginated result model patterns (`FoodPageResult`-style if needed).

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `_guard()` helper: defined inside `items_repository.dart` — copy the exact implementation (Dio error → `ApiError` mapping via `api_error_mapper.dart`)
- `dioProvider`: `ref.read(dioProvider)` — same injection pattern for `FoodRepository`
- `StateNotifierProvider` + `.family`: already used throughout `features/` — no new packages needed

### Established Patterns
- Repository: `Provider<Repo>((ref) => Repo(ref.read(dioProvider)))` — one-liner provider at top of file
- Controller status enum: `enum FoodStatus { initial, loading, loaded, empty, failure }` — mirror `ItemsStatus`
- Pagination: `_loadPage({required query, required showLoadingState, required bool refreshing})` private method handles append vs replace logic
- `hasMore` getter: `items.length < total` — same boolean guard before `loadMore()`
- Request ID pattern (`_requestId`): prevents stale responses from overwriting newer state — copy from `items_controller.dart`

### Integration Points
- Phase 52 Food UI screens will consume: `foodControllerProvider`, `foodDetailControllerProvider(itemId)`, `foodCategoriesControllerProvider`
- `PantryApiPaths` already covers all 17 Food endpoints — no path string work needed
- `pantry_enums.dart` covers all enum types for query filters

</code_context>

<specifics>
## Specific Ideas

No specific UI references — this is a pure data layer phase. All implementation follows the `items` feature as the canonical pattern.

</specifics>

<deferred>
## Deferred Ideas

- `FoodStatsController` / `FoodStatsProvider` for the stats endpoint — deferred to Phase 52 (UI will decide how stats surface)
- `FoodSafetyAlertsController` — deferred; Phase 52 or later phase determines if a dedicated stream controller is needed
- `FoodAuditLogController` with pagination — deferred to Phase 52 or Phase 61 (cross-domain integration)

</deferred>

---

*Phase: 51-Food Repository + Controllers*
*Context gathered: 2026-05-21*
