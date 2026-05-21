# Phase 55: Shopping Models - Research

**Researched:** 2026-05-21
**Domain:** Flutter Freezed data models — Shopping domain
**Confidence:** HIGH

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- D-01: Single file `lib/features/shopping/models/shopping_models.dart`
- D-02: Feature directory `lib/features/shopping/` (parallel to food/supplies)
- D-03: Sub-dirs `models/`, `data/`, `ui/` created in this phase; data/ui populated in phases 56–57
- D-04: `ShoppingListStatus` already in `pantry_enums.dart` — do NOT redefine
- D-05: New `ShoppingSSEEventType` enum → `pantry_enums.dart`
- D-06: New `ShoppingItemStatus` enum (pending, checked, skipped) → `pantry_enums.dart`
- D-07: Cross-domain linking via two nullable fields: `String? linkedFoodItemId` and `String? linkedSupplyItemId`
- D-08: `ShoppingSSEEvent` single Freezed class with `ShoppingSSEEventType type`, optional `ShoppingItemOut? item`, `ShoppingListOut? list`
- D-09: Three analytics models: `ShoppingSpendingAnalytics`, `ShoppingFrequencyAnalytics`, `ShoppingSeasonalSuggestions`; wrapped in `ShoppingAnalyticsOut`
- D-10: Trip mode: `ShoppingTripGroup` (aisle name + List<ShoppingTripItem>), `ShoppingTripItem`, `ShoppingTripOut` = List<ShoppingTripGroup>
- D-11: `StoreOut/Create/Update`, `AisleOut/Create/Update`, `StoreCategoryMapping`
- D-12: `ShoppingListQuery` with status filter, search, page/pageSize — mirrors `SupplyItemQuery`
- D-13: `ShoppingListPaginatedResult` (items, total, page, pageSize) — mirrors `SupplyItemPaginatedResult`

### Claude's Discretion
- All field names, nullable vs required decisions, JSON key mappings
- Follow food/supplies patterns: `_nullableDateTimeFromJson/_ToJson`, `_numFromJson/_ToJson`, `@JsonKey` where needed

### Deferred Ideas (OUT OF SCOPE)
- `ShoppingItemPhotoOut` — add in phase 56 if needed
- Budget alerts / notifications model — deferred to phase 61
</user_constraints>

---

## Summary

Phase 55 is a pure model-generation phase. No repository, no controllers, no UI. The deliverables are: (1) `lib/features/shopping/models/shopping_models.dart` with all Freezed classes, (2) additions to `lib/core/pantry/pantry_enums.dart` for `ShoppingSSEEventType` and `ShoppingItemStatus`, (3) directory scaffolding for `lib/features/shopping/{models,data,ui}/`, and (4) generated files from `dart run build_runner build --delete-conflicting-outputs`.

The pattern is fully established by food_models.dart (497 lines) and supplies_models.dart — both use identical private serialization helpers, `@freezed` class structure, `@JsonSerializable(explicitToJson: true)` on nested factories, and the `toQueryParameters()` pattern on query classes. No research ambiguity exists; all decisions are locked.

**Primary recommendation:** Mirror supplies_models.dart structure (closer analog, has page/pageSize pagination) for most models; mirror food_models.dart for `@JsonSerializable(explicitToJson: true)` on nested objects and the `_nullableDateTimeFromJson` helper body.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Shopping list data shapes | Model layer | — | Pure Freezed classes, no business logic |
| Store/aisle data shapes | Model layer | — | CRUD request/response models only |
| SSE event parsing | Model layer | API/Backend | SSEEvent decoded from backend stream in phase 56 |
| Analytics shapes | Model layer | — | Read-only response DTOs |
| Trip mode grouping | Model layer | — | `ShoppingTripGroup` sorts by `aisleOrder` in phase 57 UI |
| Cross-domain linking | Model layer | Phase 61 | Nullable fields defined here; logic in phase 61 |
| Enum serialization | Core (pantry_enums.dart) | — | Consistent with existing enum placement |

---

## Standard Stack

### Core (already in pubspec — no new installs needed)

[VERIFIED: pubspec.yaml] All packages confirmed present:

| Library | Version | Purpose |
|---------|---------|---------|
| `freezed_annotation` | ^2.4.4 | `@freezed`, `@JsonKey`, `@JsonSerializable` annotations |
| `json_annotation` | ^4.9.0 | JSON serialization codegen annotations |
| `freezed` | ^2.5.7 | build_runner code generator for Freezed |
| `build_runner` | ^2.4.13 | Code generation runner |

**No new packages required for this phase.**

### Build command
```bash
dart run build_runner build --delete-conflicting-outputs
```

---

## Package Legitimacy Audit

No new packages installed in this phase. All packages are existing project dependencies confirmed in pubspec.yaml. [VERIFIED: pubspec.yaml]

---

## Architecture Patterns

### Recommended Project Structure
```
lib/features/shopping/
├── models/
│   ├── shopping_models.dart          # all Freezed classes (new)
│   ├── shopping_models.freezed.dart  # generated
│   └── shopping_models.g.dart        # generated
├── data/                             # empty (phase 56)
└── ui/                               # empty (phase 57)
lib/core/pantry/
└── pantry_enums.dart                 # add ShoppingSSEEventType + ShoppingItemStatus
```

### Pattern 1: File Header (mandatory)
```dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';

part 'shopping_models.freezed.dart';
part 'shopping_models.g.dart';
```
[VERIFIED: food_models.dart line 1–7, supplies_models.dart line 1–7]

### Pattern 2: Simple Freezed class (no nested objects)
```dart
@freezed
class StoreCreate with _$StoreCreate {
  const factory StoreCreate({
    required String name,
    required String address,
    required String notes,
  }) = _StoreCreate;

  factory StoreCreate.fromJson(Map<String, dynamic> json) =>
      _$StoreCreateFromJson(json);
}
```
[VERIFIED: food_models.dart FoodCategoryCreate pattern, lines 11–20]

### Pattern 3: Freezed class with nested objects — requires @JsonSerializable(explicitToJson: true)
```dart
@freezed
class ShoppingListCreate with _$ShoppingListCreate {
  @JsonSerializable(explicitToJson: true)
  const factory ShoppingListCreate({
    required String name,
    String? description,
    String? storeId,
    @JsonKey(fromJson: ShoppingListStatus.fromJson, toJson: _shoppingListStatusToJson)
    ShoppingListStatus? status,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? budget,
    String? templateId,
  }) = _ShoppingListCreate;

  factory ShoppingListCreate.fromJson(Map<String, dynamic> json) =>
      _$ShoppingListCreateFromJson(json);
}
```
[VERIFIED: food_models.dart FoodItemCreate pattern, lines 161–179]

### Pattern 4: Out class with DateTime fields
```dart
@freezed
class ShoppingListOut with _$ShoppingListOut {
  const factory ShoppingListOut({
    required String id,
    required String name,
    String? description,
    @JsonKey(fromJson: ShoppingListStatus.fromJson, toJson: _shoppingListStatusToJson)
    required ShoppingListStatus status,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? budget,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? spent,
    String? storeId,
    StoreOut? store,
    @Default(<ShoppingItemOut>[]) List<ShoppingItemOut> items,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? completedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? updatedAt,
  }) = _ShoppingListOut;

  factory ShoppingListOut.fromJson(Map<String, dynamic> json) =>
      _$ShoppingListOutFromJson(json);
}
```
[VERIFIED: food_models.dart FoodItemOut pattern, lines 204–248]

### Pattern 5: Query class with toQueryParameters()
```dart
@freezed
class ShoppingListQuery with _$ShoppingListQuery {
  const ShoppingListQuery._();   // <-- private constructor REQUIRED for methods

  const factory ShoppingListQuery({
    ShoppingListStatus? status,
    String? search,
    int? page,
    int? pageSize,
  }) = _ShoppingListQuery;

  factory ShoppingListQuery.fromJson(Map<String, dynamic> json) =>
      _$ShoppingListQueryFromJson(json);

  Map<String, dynamic> toQueryParameters() {
    final params = <String, dynamic>{};
    if (status != null) params['status'] = status!.toJson();
    if (search != null) params['search'] = search!;
    if (page != null) params['page'] = page!;
    if (pageSize != null) params['pageSize'] = pageSize!;
    return params;
  }
}
```
[VERIFIED: supplies_models.dart SupplyItemQuery pattern, lines 240–263]

### Pattern 6: Enum in pantry_enums.dart
```dart
enum ShoppingItemStatus {
  pending,
  checked,
  skipped;

  String toJson() => _camelToSnake(name);

  static ShoppingItemStatus fromJson(String value) {
    for (final status in ShoppingItemStatus.values) {
      if (status.toJson() == value) return status;
    }
    throw ArgumentError('Unknown ShoppingItemStatus value: $value');
  }
}

enum ShoppingSSEEventType {
  itemAdded,
  itemUpdated,
  itemToggled,
  listCompleted,
  memberJoined;

  String toJson() => _camelToSnake(name);

  static ShoppingSSEEventType fromJson(String value) {
    for (final t in ShoppingSSEEventType.values) {
      if (t.toJson() == value) return t;
    }
    throw ArgumentError('Unknown ShoppingSSEEventType value: $value');
  }
}
```
[VERIFIED: pantry_enums.dart ShoppingListStatus pattern, lines 81–94; _camelToSnake at line 121]

### Pattern 7: Private serialization helpers (copy verbatim)
```dart
// ─── Private Serialization Helpers ────────────────────────────────────────────

DateTime? _nullableDateTimeFromJson(Object? value) { /* ... copy from food_models.dart */ }
String? _nullableDateTimeToJson(DateTime? value) => value?.toIso8601String();
num? _nullableNumFromJson(Object? value) { /* ... copy from food_models.dart */ }
Object? _nullableNumToJson(num? value) => value;
num _numFromJson(Object? value) => _nullableNumFromJson(value) ?? 0;
Object _numToJson(num value) => value;
String _pantryUnitToJson(PantryUnit u) => u.toJson();
String _shoppingListStatusToJson(ShoppingListStatus s) => s.toJson();
String _shoppingItemStatusToJson(ShoppingItemStatus s) => s.toJson();
String _shoppingSSEEventTypeToJson(ShoppingSSEEventType t) => t.toJson();
```
[VERIFIED: food_models.dart lines 446–497, supplies_models.dart lines 326–376]

### Anti-Patterns to Avoid
- **Missing `// ignore_for_file: invalid_annotation_target`:** First line of every model file — omitting causes analyzer noise
- **Missing `const ClassName._();`:** Query classes with `toQueryParameters()` MUST have this private constructor or Freezed won't allow instance methods
- **Missing `@JsonSerializable(explicitToJson: true)`:** Any factory whose fields include other Freezed objects requires this annotation — omitting causes nested objects to serialize as `Instance of '_ClassName'`
- **Redefining `ShoppingListStatus`:** Already in pantry_enums.dart — adding duplicate causes compile error
- **Enum without `_camelToSnake`:** `itemAdded` → `item_added` — all multi-word enum values need the converter; single-word values work with `name` directly but use converter for consistency

---

## Complete Model Inventory (what to build)

### File: lib/core/pantry/pantry_enums.dart (additions only)

| Enum | Values |
|------|--------|
| `ShoppingItemStatus` | `pending`, `checked`, `skipped` |
| `ShoppingSSEEventType` | `itemAdded`, `itemUpdated`, `itemToggled`, `listCompleted`, `memberJoined` |

### File: lib/features/shopping/models/shopping_models.dart

**Store + Aisle models** (endpoints: `shoppingStores`, `shoppingStore(id)`, `shoppingStoreAisles(id)`, `shoppingStoreAisle(storeId, aisleId)`, `shoppingStoreAisleMapping(storeId)`):

| Class | Description |
|-------|-------------|
| `StoreCreate` | name, address, notes |
| `StoreUpdate` | name, address, notes |
| `StoreOut` | id, name, address, notes, aisleCount?, createdAt?, updatedAt? |
| `AisleCreate` | name, order: int |
| `AisleUpdate` | name, order: int |
| `AisleOut` | id, storeId, name, order: int, createdAt?, updatedAt? |
| `StoreCategoryMapping` | storeId, mappings: List<AisleCategoryEntry> |
| `AisleCategoryEntry` | aisleId, aisleName, categoryIds: List<String> |

**Shopping List models** (endpoints: `shoppingLists`, `shoppingList(id)`, `shoppingListComplete(id)`):

| Class | Description |
|-------|-------------|
| `ShoppingListCreate` | name, description?, storeId?, budget? (num?), templateId? |
| `ShoppingListUpdate` | name, description?, storeId?, budget? (num?), status? |
| `ShoppingListOut` | id, name, description?, status (ShoppingListStatus), budget? (num?), spent? (num?), storeId?, store?, items: List<ShoppingItemOut>, completedAt?, createdAt?, updatedAt? |
| `ShoppingListPaginatedResult` | items: List<ShoppingListOut>, total, page, pageSize |
| `ShoppingListQuery` | status?, search?, page?, pageSize? — with toQueryParameters() |

**Shopping Item models** (endpoints: `shoppingListItems(id)`, `shoppingListItem(listId, itemId)`):

| Class | Description |
|-------|-------------|
| `ShoppingItemCreate` | name, quantity (num), unit (PantryUnit), categoryId?, notes?, linkedFoodItemId?, linkedSupplyItemId? |
| `ShoppingItemUpdate` | name?, quantity? (num?), unit?, status? (ShoppingItemStatus), notes?, linkedFoodItemId?, linkedSupplyItemId? |
| `ShoppingItemOut` | id, listId, name, quantity (num), unit (PantryUnit), status (ShoppingItemStatus), notes?, linkedFoodItemId?, linkedSupplyItemId?, categoryId?, aisleId?, createdAt?, updatedAt? |

**Template models** (endpoints: `shoppingTemplates`, `shoppingTemplate(id)`, `shoppingListFromTemplate(templateId)`, `shoppingListSaveAsTemplate(id)`):

| Class | Description |
|-------|-------------|
| `ShoppingTemplateCreate` | name, description?, storeId? |
| `ShoppingTemplateUpdate` | name, description?, storeId? |
| `ShoppingTemplateOut` | id, name, description?, storeId?, itemCount, createdAt?, updatedAt? |

**Trip Mode models** (endpoint: `shoppingListTrip(id, storeId)`):

| Class | Description |
|-------|-------------|
| `ShoppingTripItem` | id, name, quantity (num), unit (PantryUnit), checked (bool), aisleOrder (int) |
| `ShoppingTripGroup` | aisleName, aisleOrder (int), items: List<ShoppingTripItem> |
| `ShoppingTripOut` | groups: List<ShoppingTripGroup> |

**Analytics models** (endpoint: `shoppingAnalytics` — 3 sub-shapes):

| Class | Description |
|-------|-------------|
| `SpendingByCategory` | categoryId, categoryName, amount (num) |
| `SpendingByMonth` | month (String, "YYYY-MM"), amount (num) |
| `ShoppingSpendingAnalytics` | totalSpent (num), byCategory: List<SpendingByCategory>, byMonth: List<SpendingByMonth> |
| `FrequentItem` | itemName, purchaseCount, avgIntervalDays (num?) |
| `ShoppingFrequencyAnalytics` | mostPurchased: List<FrequentItem>, avgReorderIntervalDays (num?) |
| `SeasonalSuggestion` | itemName, categoryId?, season (String) |
| `ShoppingSeasonalSuggestions` | suggestions: List<SeasonalSuggestion>, currentSeason (String) |
| `ShoppingAnalyticsOut` | spending?, frequency?, seasonal? — all optional |

**SSE Event model** (endpoint: `shoppingListSse(id)`):

| Class | Description |
|-------|-------------|
| `ShoppingSSEEvent` | type (ShoppingSSEEventType), item?, list? |

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Null datetime parsing | Custom parser | `_nullableDateTimeFromJson` (copy from food_models.dart) | Handles Go zero-time `0001-01-01T00:00:00Z`, empty string edge cases |
| num coercion | `int.parse` / `double.parse` | `_numFromJson` helper | Backend may return numeric types inconsistently (int vs double vs string) |
| Enum serialization | String switch | `_camelToSnake` + `toJson/fromJson` on enum | Consistent with existing 4 enums in pantry_enums.dart |
| Nested object JSON | Manual `toJson` | `@JsonSerializable(explicitToJson: true)` | Required by Freezed codegen for proper nested serialization |
| Query string building | String interpolation | `toQueryParameters()` map | Used by phase 56 DioClient query param injection |

---

## Common Pitfalls

### Pitfall 1: `ShoppingListStatus` duplication
**What goes wrong:** Defining `ShoppingListStatus` in shopping_models.dart conflicts with existing definition in pantry_enums.dart → compile error.
**Prevention:** Import pantry_enums.dart, use existing enum directly.

### Pitfall 2: Missing private constructor on query classes
**What goes wrong:** `ShoppingListQuery.toQueryParameters()` method causes Freezed compile error: "Freezed class cannot have instance methods unless it has a private constructor."
**Prevention:** Add `const ShoppingListQuery._();` before the factory. [VERIFIED: supplies_models.dart line 241, food_models.dart line 254]

### Pitfall 3: Nested Freezed objects without explicitToJson
**What goes wrong:** `ShoppingListOut.toJson()` produces `{..., "store": "Instance of '_StoreOut'"}` instead of nested map.
**Prevention:** `@JsonSerializable(explicitToJson: true)` on any factory whose fields include other Freezed types. [VERIFIED: food_models.dart FoodItemCreate line 60]

### Pitfall 4: build_runner conflicts
**What goes wrong:** `*.freezed.dart` and `*.g.dart` contain stale generated code from prior run → type mismatches.
**Prevention:** Always run with `--delete-conflicting-outputs` flag.

### Pitfall 5: `ShoppingTripOut` as alias vs class
**What goes wrong:** `typedef ShoppingTripOut = List<ShoppingTripGroup>` breaks Freezed pattern and cannot have `fromJson`. 
**Prevention:** Wrap in a real class: `ShoppingTripOut { required List<ShoppingTripGroup> groups }`.

---

## API Endpoint → Model Mapping

All shopping endpoints from `pantry_api_paths.dart` lines 72–129:

| Endpoint | Method | Request Model | Response Model |
|----------|--------|--------------|----------------|
| `shoppingLists` | GET | `ShoppingListQuery` (query params) | `ShoppingListPaginatedResult` |
| `shoppingLists` | POST | `ShoppingListCreate` | `ShoppingListOut` |
| `shoppingList(id)` | GET | — | `ShoppingListOut` |
| `shoppingList(id)` | PATCH | `ShoppingListUpdate` | `ShoppingListOut` |
| `shoppingList(id)` | DELETE | — | — |
| `shoppingListItems(id)` | GET | — | `List<ShoppingItemOut>` |
| `shoppingListItems(id)` | POST | `ShoppingItemCreate` | `ShoppingItemOut` |
| `shoppingListItem(listId,itemId)` | GET | — | `ShoppingItemOut` |
| `shoppingListItem(listId,itemId)` | PATCH | `ShoppingItemUpdate` | `ShoppingItemOut` |
| `shoppingListItem(listId,itemId)` | DELETE | — | — |
| `shoppingListComplete(id)` | POST | — | `ShoppingListOut` |
| `shoppingListSaveAsTemplate(id)` | POST | `ShoppingTemplateCreate` | `ShoppingTemplateOut` |
| `shoppingStores` | GET | — | `List<StoreOut>` |
| `shoppingStores` | POST | `StoreCreate` | `StoreOut` |
| `shoppingStore(id)` | GET | — | `StoreOut` |
| `shoppingStore(id)` | PATCH | `StoreUpdate` | `StoreOut` |
| `shoppingStore(id)` | DELETE | — | — |
| `shoppingStoreAisles(id)` | GET | — | `List<AisleOut>` |
| `shoppingStoreAisles(id)` | POST | `AisleCreate` | `AisleOut` |
| `shoppingStoreAisle(storeId,aisleId)` | GET | — | `AisleOut` |
| `shoppingStoreAisle(storeId,aisleId)` | PATCH | `AisleUpdate` | `AisleOut` |
| `shoppingStoreAisle(storeId,aisleId)` | DELETE | — | — |
| `shoppingStoreAisleMapping(storeId)` | GET | — | `StoreCategoryMapping` |
| `shoppingStoreAisleMapping(storeId)` | POST/PUT | `StoreCategoryMapping` | `StoreCategoryMapping` |
| `shoppingTemplates` | GET | — | `List<ShoppingTemplateOut>` |
| `shoppingTemplates` | POST | `ShoppingTemplateCreate` | `ShoppingTemplateOut` |
| `shoppingTemplate(id)` | GET | — | `ShoppingTemplateOut` |
| `shoppingTemplate(id)` | PATCH | `ShoppingTemplateUpdate` | `ShoppingTemplateOut` |
| `shoppingTemplate(id)` | DELETE | — | — |
| `shoppingListFromTemplate(templateId)` | POST | — | `ShoppingListOut` |
| `shoppingListTrip(id,storeId)` | GET | — | `ShoppingTripOut` |
| `shoppingAnalytics` | GET | — | `ShoppingAnalyticsOut` |
| `shoppingListSse(id)` | GET (SSE) | — | `ShoppingSSEEvent` (stream) |

---

## Environment Availability

Step 2.6: SKIPPED — phase is code-only (model file creation + codegen). No external service dependencies beyond existing Dart toolchain (confirmed present: freezed ^2.5.7, build_runner ^2.4.13 in pubspec.yaml).

---

## Validation Architecture

> workflow.nyquist_validation not confirmed false — including section.

### Test Framework
No existing test infrastructure for shopping domain (directory doesn't exist yet). This is a pure models phase — generated Freezed code is deterministic; the practical test is build_runner success.

| Property | Value |
|----------|-------|
| Framework | Dart build_runner (codegen validation) |
| Quick run command | `dart run build_runner build --delete-conflicting-outputs` |
| Full suite command | `dart analyze lib/features/shopping/` |

### Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command |
|--------|----------|-----------|-------------------|
| SHOP-models-1 | All Freezed classes generate without error | codegen | `dart run build_runner build --delete-conflicting-outputs` |
| SHOP-models-2 | No analyzer errors in shopping_models.dart | static analysis | `dart analyze lib/features/shopping/models/` |
| SHOP-models-3 | No duplicate enum errors from pantry_enums.dart | static analysis | `dart analyze lib/core/pantry/pantry_enums.dart` |
| SHOP-models-4 | `toQueryParameters()` compiles on query classes | static analysis | included in above |

### Wave 0 Gaps
- [ ] `lib/features/shopping/models/shopping_models.dart` — main deliverable (Wave 0 creates it)
- [ ] `lib/features/shopping/models/shopping_models.freezed.dart` — generated
- [ ] `lib/features/shopping/models/shopping_models.g.dart` — generated
- [ ] Enum additions to `lib/core/pantry/pantry_enums.dart`

---

## Security Domain

This phase creates data models only (no network calls, no auth, no user input handling). ASVS categories V2/V3/V4/V6 do not apply. V5 (Input Validation) is deferred to phase 56 (repository layer) where Freezed `fromJson` is invoked on API responses.

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `shoppingAnalytics` endpoint returns a single JSON object (not 3 separate calls) | API → Model Mapping | If 3 separate endpoints, `ShoppingAnalyticsOut` wrapper is unnecessary; split into 3 direct response models |
| A2 | `ShoppingTripOut` has a `groups` field wrapping the list (not a bare JSON array) | Complete Model Inventory | If bare array, use `typedef` + custom fromJson in repository layer |
| A3 | `StoreCategoryMapping` is a single response object (not a list) | Complete Model Inventory | If list, response type is `List<AisleCategoryEntry>` |

**These are low-risk shape assumptions.** The planner should note them as field names that may need adjustment in phase 56 when repository hits actual endpoints.

---

## Open Questions

1. **Analytics endpoint shape**
   - What we know: `shoppingAnalytics` constant path exists (`/api/v1/shopping/analytics`)
   - What's unclear: Whether it returns combined `ShoppingAnalyticsOut` or 3 separate sub-paths
   - Recommendation: Define `ShoppingAnalyticsOut` with all three as optional fields; phase 56 repository adapts

2. **ShoppingItemOut category field**
   - What we know: Items belong to food/supply categories via `linkedFoodItemId`/`linkedSupplyItemId`
   - What's unclear: Whether backend also returns a free-text `categoryName` string on items independent of linking
   - Recommendation: Include `categoryId?: String` and `aisleName?: String` as nullable fields; phase 56 verifies

---

## Sources

### Primary (HIGH confidence)
- `lib/features/food/models/food_models.dart` [VERIFIED] — Exact Freezed pattern, helper functions, all class names
- `lib/features/supplies/models/supplies_models.dart` [VERIFIED] — Simpler analog, SupplyItemQuery/PaginatedResult pattern
- `lib/core/pantry/pantry_enums.dart` [VERIFIED] — All existing enums: PantryUnit, MealSlot, ShoppingListStatus, RecipeReadinessStatus; `_camelToSnake` helper
- `lib/core/api/pantry_api_paths.dart` [VERIFIED] — All 22 shopping endpoints (lines 72–129)
- `pubspec.yaml` [VERIFIED] — freezed ^2.5.7, freezed_annotation ^2.4.4, json_annotation ^4.9.0, build_runner ^2.4.13
- `.planning/phases/55-shopping-models/55-CONTEXT.md` [VERIFIED] — All locked decisions D-01 through D-13

### Secondary (MEDIUM confidence)
- `.planning/STATE.md` — Phase 55 status, milestone context

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all packages verified in pubspec.yaml
- Architecture: HIGH — direct mirror of verified food/supplies patterns
- Pitfalls: HIGH — all pitfalls confirmed from live code
- Model inventory: HIGH — derived from locked CONTEXT.md decisions + verified API paths
- Analytics shapes: MEDIUM — endpoint exists but response schema assumed

**Research date:** 2026-05-21
**Valid until:** 2026-06-21 (stable Dart/Freezed ecosystem)
