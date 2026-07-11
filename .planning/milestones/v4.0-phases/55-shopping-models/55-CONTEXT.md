# Phase 55: Shopping Models - Context

**Gathered:** 2026-05-21
**Status:** Ready for planning

<domain>
## Phase Boundary

All Freezed data models for the Shopping domain: stores (with aisles + category mapping), shopping lists (with status/budget/template), shopping items (with optional food/supply cross-domain links), templates, analytics (spending/frequency/seasonal), and SSE event types for real-time list collaboration. No repository, no controllers, no UI — models and generated code only.

</domain>

<decisions>
## Implementation Decisions

### Model File Structure
- **D-01:** Single file `lib/features/shopping/models/shopping_models.dart` — mirrors food/supplies single-file pattern.
- **D-02:** Feature directory: `lib/features/shopping/` (parallel to `lib/features/food/` and `lib/features/supplies/`).
- **D-03:** Sub-directories `models/`, `data/`, `ui/` created in this phase for models only; data and ui populated in phases 56–57.

### Enum Placement
- **D-04:** `ShoppingListStatus` already exists in `lib/core/pantry/pantry_enums.dart` (active, completed, archived) — do NOT redefine.
- **D-05:** New `ShoppingSSEEventType` enum goes in `pantry_enums.dart` (shared core enum, consistent with existing placement).
- **D-06:** `ShoppingItemStatus` enum (pending, checked, skipped) goes in `pantry_enums.dart`.

### Cross-Domain Item Linking
- **D-07:** Shopping items reference pantry items via two optional nullable fields: `String? linkedFoodItemId` and `String? linkedSupplyItemId` — separate explicit fields, not a polymorphic union. Cleaner JSON serialization and avoids type-switcher complexity for phase 56 repository.

### SSE Event Model
- **D-08:** Single `ShoppingSSEEvent` Freezed class with `ShoppingSSEEventType type` field (enum: `itemAdded`, `itemUpdated`, `itemToggled`, `listCompleted`, `memberJoined`) and optional payload: `ShoppingItemOut? item`, `ShoppingListOut? list`.

### Analytics Model Shape
- **D-09:** Three separate models matching the three analytics sub-endpoints:
  - `ShoppingSpendingAnalytics` — total spend, by category, by month
  - `ShoppingFrequencyAnalytics` — most purchased items, reorder intervals
  - `ShoppingSeasonalSuggestions` — seasonal item suggestions list
  - Wrapped in `ShoppingAnalyticsOut` parent that holds all three optionally.

### Trip Mode Models
- **D-10:** `ShoppingTripGroup` (aisle name + List<ShoppingTripItem>) and `ShoppingTripItem` (item id, name, quantity, unit, checked, aisle order). `ShoppingTripOut` is List<ShoppingTripGroup>. Returned by `shoppingListTrip(listId, storeId)`.

### Store + Aisle Models
- **D-11:** `StoreOut`, `StoreCreate`, `StoreUpdate` for stores. `AisleOut`, `AisleCreate`, `AisleUpdate` for aisles. `StoreCategoryMapping` for the category→aisle mapping endpoint response.

### Query / Pagination
- **D-12:** `ShoppingListQuery` (status filter, search, page/pageSize) mirrors `FoodItemQuery` pattern.
- **D-13:** `ShoppingListPaginatedResult` (items: List<ShoppingListOut>, total, page, pageSize) mirrors `FoodItemPaginatedResult`.

### Claude's Discretion
Pure infrastructure phase — all field names, nullable vs required decisions, and JSON key mappings are at Claude's discretion following the established food/supplies patterns (explicit `_nullableDateTimeFromJson`/`_numFromJson` helpers, `@JsonKey` where needed, `_camelToSnake` via `toJson()`).

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Primary Patterns (must mirror exactly)
- `lib/features/food/models/food_models.dart` — Primary pattern: `@freezed` class structure, `_nullableDateTimeFromJson`/`_nullableDateTimeToJson` helpers, `_numFromJson`/`_numToJson`, `part` directives, `// ignore_for_file: invalid_annotation_target`
- `lib/features/supplies/models/supplies_models.dart` — Secondary pattern (simpler, closer analog)

### Shared Enums and Paths
- `lib/core/pantry/pantry_enums.dart` — `ShoppingListStatus` already defined; add `ShoppingSSEEventType` and `ShoppingItemStatus` here
- `lib/core/api/pantry_api_paths.dart` — All shopping API paths already defined (lines 72–129): `shoppingLists`, `shoppingStores`, `shoppingTemplates`, `shoppingAnalytics`, and all parameterized helpers including SSE path `shoppingListSse(id)`

### Phase Roadmap
- `.planning/ROADMAP.md` §"Phase 55: Shopping Models" — success criteria and plan scope

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `_nullableDateTimeFromJson` / `_nullableDateTimeToJson`: already in food_models.dart — copy the same private helpers into shopping_models.dart
- `_numFromJson` / `_numToJson` / `_nullableNumFromJson` / `_nullableNumToJson`: same copy pattern
- `PantryUnit`: shared enum in `pantry_enums.dart` — used on `ShoppingItemCreate` for unit field

### Established Patterns
- Every model file starts with `// ignore_for_file: invalid_annotation_target`
- `part 'shopping_models.freezed.dart'` and `part 'shopping_models.g.dart'` required
- `@JsonSerializable(explicitToJson: true)` on factories that have nested Freezed objects
- Batch generate with `dart run build_runner build --delete-conflicting-outputs`

### Integration Points
- Phase 56 (ShoppingRepository) reads all models defined here
- Phase 57 (Shopping UI) reads models + controllers from phase 56
- Phase 61 (Cross-Domain Integration) uses `linkedFoodItemId`/`linkedSupplyItemId` fields for pantry cross-linking

</code_context>

<specifics>
## Specific Ideas

- Trip mode grouping by aisle is key for SHOP-06 (store-optimized shopping). `ShoppingTripGroup` must carry `aisleOrder: int` for UI sort.
- SSE events drive real-time checklist in SHOP-04 detail screen — `ShoppingSSEEvent` must be minimal and fast to parse.

</specifics>

<deferred>
## Deferred Ideas

- Photo attachments on shopping items (`ShoppingItemPhotoOut`) — referenced in phase 56 plan (22 endpoints includes item photos). Model will be added in phase 56 if needed by repository; if trivial, planner may include here.
- Budget alerts / notifications model — deferred to phase 61 (cross-domain integration).

</deferred>

---

*Phase: 55-Shopping-Models*
*Context gathered: 2026-05-21*
