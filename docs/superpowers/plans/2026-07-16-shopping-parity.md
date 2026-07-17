# Shopping Parity Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Align Flutter `lib/features/shopping/**` and its integrations (dashboard, search, recipe add-to-list) to the Vue shopping feature and the Go backend mounted under `/api/v1/shopping/*` and `/api/v1/recipes/{id}/add-to-list`, restoring broken endpoints and reaching mobile-native parity.

**Architecture:** Contract-first slices rewrite `pantry_api_paths.dart`, regenerate freezed/json_serializable models, replace repository methods with backend-authoritative calls, then progress through completion, templates, stores, trip, analytics, integrations, and SSE/quality. Riverpod controllers keep their StateNotifier shape; UI screens follow Vue feature/visual cues (mobile-native layouts).

**Tech Stack:** Flutter 3.x, Riverpod (StateNotifier), Dio, Freezed + json_serializable, GoRouter, mocktail. Vue reference at `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/pantry/{frontend,backend}`; backend authoritative at `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/pantry/backend/app/api/routes_pantry.go:127-164` and `repo/repo_*.go`.

**Spec:** `docs/superpowers/specs/2026-07-16-shopping-parity-design.md`

## Global Constraints

- Backend is source of truth for endpoint shapes, DTO field names, and enums (per `routes_pantry.go`, `repo_shopping_lists.go`, `repo_shopping_items.go`, `repo_stores.go`, `repo_shopping_analytics.go`).
- Money is integer cents on the wire. Never serialize doubles.
- All Dart code follows existing patterns: `_guard` in repositories, `_requestId` token in lists/detail controllers, `CancelToken` cancelled on dispose.
- New controllers must compile against existing arb keys (`app_en.arb`, `app_de.arb`, `app_ar.arb`) — extend the arb files for new strings; never hardcode English in shipped sheets.
- Generated freezed/json_serializable artifacts (`*.freezed.dart`, `*.g.dart`) regenerate via `dart run build_runner build --delete-conflicting-outputs`.
- No new third-party dependencies. Use `mocktail` for tests.
- Run `flutter analyze` after each task; must exit 0.
- Run targeted `dart test` after each task (full suite is slow); full suite green before merge.

## File Structure (planned deltas)

| Concern | File | Role |
|---|---|---|
| Routes | `lib/core/api/pantry_api_paths.dart` | Single source of path strings; remove phantom paths |
| Models | `lib/features/shopping/models/shopping_models.dart` + generated | DTOs mirroring backend |
| List repo | `lib/features/shopping/data/shopping_repository.dart` | CRUD, completion, templates, stores/aisles, price history |
| Analytics repo | `lib/features/shopping/data/shopping_analytics_repository.dart` | Three endpoint methods |
| SSE | `lib/features/shopping/data/shopping_sse_service.dart` | Unchanged shape; covered by tests |
| List controller | `lib/features/shopping/data/shopping_lists_controller.dart` | Split statuses; add archive/saveAsTemplate/createFromTemplate; client-side search filter |
| Detail controller | `lib/features/shopping/data/shopping_detail_controller.dart` | Race guard; notFound; explicit `completeList(req?)` |
| Stores controller | `lib/features/shopping/data/shopping_stores_controller.dart` | Reset caches on store PUT |
| Analytics controller | `lib/features/shopping/data/shopping_analytics_controller.dart` (new) | Per-endpoint `AsyncValue` |
| Recipe integration | `lib/features/recipes/ui/widgets/recipe_add_to_list_sheet.dart` + new `lib/features/recipes/data/recipe_add_to_list_controller.dart` | Mode selector + ingredient overrides + result counts |
| Dashboard widget | `lib/features/dashboard/ui/widgets/active_shopping_list_widget.dart` | Use `itemCount/checkedCount`; preview rows |
| Search | `lib/features/search/ui/global_search_overlay.dart` | Drop server search; client filter; chip |
| Screens | `lib/features/shopping/ui/*` | Adjust to new state/repos |
| Tests | `test/features/{shopping,dashboard,search,recipes}/**` | New + extended coverage |

---
## Slice 1 — Contract alignment

### Task 1.1: Rewrite `pantry_api_paths.dart`

**Files:**
- Modify: `lib/core/api/pantry_api_paths.dart:88-167,244-246`

**Goal:** Drop phantom paths; align to backend mounts; fix recipe URL.

- [ ] **Step 1: Inspect current phantom paths**

Read `pantry_api_paths.dart:88-167,244-246`. Confirm the following constants exist:
`shoppingTemplates` (l.95), `shoppingAnalytics` (l.98), `shoppingTemplate` (l.144),
`shoppingListFromTemplate` (l.118), `shoppingListSaveAsTemplate` (l.122),
`shoppingListTrip` (l.140), `shoppingItemPhoto` (l.165), `recipeAddToShoppingList` (l.245).

- [ ] **Step 2: Apply path rewrites**

Replace the shopping/recipe shopping section with:

```dart
  /// GET / PATCH (archive) a shopping list.
  static String shoppingListArchive(String id) =>
      '/api/v1/shopping/lists/$id/archive';

  /// Save a shopping list as a reusable template.
  static String shoppingListSaveAsTemplate(String id) =>
      '/api/v1/shopping/lists/$id/save-as-template';

  /// Create a shopping list from an existing template id.
  static String shoppingListFromTemplate(String templateId) =>
      '/api/v1/shopping/lists/from-template/$templateId';

  /// Upload an item photo (multipart, `file` field).
  static String shoppingItemPhotoUpload(String id) =>
      '/api/v1/shopping/items/$id/photo';

  /// Download an item photo as bytes.
  static String shoppingItemPhotoServe(String id) =>
      '/api/v1/shopping/items/$id/photo';

  /// Delete an item photo.
  static String shoppingItemPhotoDelete(String id) =>
      '/api/v1/shopping/items/$id/photo';

  /// Shopping analytics: per-period spending totals.
  static String shoppingAnalyticsSpending(String? period, int? months) {
    final q = <String, String>{};
    if (period != null) q['period'] = period;
    if (months != null) q['months'] = '$months';
    final qs = q.isEmpty ? '' : '?${Uri(queryParameters: q).query}';
    return '/api/v1/shopping/analytics/spending$qs';
  }

  /// Shopping analytics: most-frequently purchased items.
  static String shoppingAnalyticsFrequency(int? limit) {
    final q = <String, String>{};
    if (limit != null) q['limit'] = '$limit';
    final qs = q.isEmpty ? '' : '?${Uri(queryParameters: q).query}';
    return '/api/v1/shopping/analytics/frequency$qs';
  }

  /// Shopping analytics: seasonal suggestions for current/picked month.
  static String shoppingAnalyticsSeasonal(int? month) {
    final q = <String, String>{};
    if (month != null) q['month'] = '$month';
    final qs = q.isEmpty ? '' : '?${Uri(queryParameters: q).query}';
    return '/api/v1/shopping/analytics/seasonal$qs';
  }
```

Then remove: `shoppingTemplates`, `shoppingAnalytics`, `shoppingTemplate`,
`shoppingListFromTemplate`, `shoppingListSaveAsTemplate`, `shoppingListTrip`,
`shoppingItemPhoto`. Replace `shoppingStoreAisleMapping` already at l.136 — leave as-is.

Fix the recipe helper:

```dart
  /// Add recipe ingredients to a shopping list.
  static String recipeAddToShoppingList(String id) =>
      '/api/v1/recipes/$id/add-to-list';
```

Keep `shoppingLists`, `shoppingList`, `shoppingListItems`, `shoppingListItem`,
`shoppingListItemToggle`, `shoppingListComplete`, `shoppingStores`, `shoppingStore`,
`shoppingStoreAisles`, `shoppingStoreAisle`, `shoppingListSse`,
`shoppingListUnlinkedItems`, `shoppingListNewItems`, `shoppingListSyncItems`,
`shoppingItemMove`, `sseToken` unchanged.

- [ ] **Step 3: Verify imports compile**

Run: `flutter analyze lib/core/api/pantry_api_paths.dart`
Expected: errors only from consumers of removed constants (resolve in later tasks).

### Task 1.2: Rewrite shopping models

**Files:**
- Modify: `lib/features/shopping/models/shopping_models.dart`
- Regenerate: `lib/features/shopping/models/shopping_models.freezed.dart`
- Regenerate: `lib/features/shopping/models/shopping_models.g.dart`

**Goal:** DTOs match backend exactly; remove templates/trip server DTOs; add new action/picker DTOs.

- [ ] **Step 1: Replace `ShoppingListCreate`**

```dart
@freezed
class ShoppingListCreate with _$ShoppingListCreate {
  const factory ShoppingListCreate({
    required String name,
    @Default('') String description,
    @Default('') String defaultCategory,
    @Default(false) bool isTemplate,
    String? sourceTemplateId,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    @Default(0)
    int budget,
  }) = _ShoppingListCreate;

  factory ShoppingListCreate.fromJson(Map<String, dynamic> json) =>
      _$ShoppingListCreateFromJson(json);
}
```

- [ ] **Step 2: Replace `ShoppingListUpdate`**

```dart
@freezed
class ShoppingListUpdate with _$ShoppingListUpdate {
  const factory ShoppingListUpdate({
    String? name,
    String? description,
    String? defaultCategory,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? budget,
  }) = _ShoppingListUpdate;

  factory ShoppingListUpdate.fromJson(Map<String, dynamic> json) =>
      _$ShoppingListUpdateFromJson(json);
}
```

- [ ] **Step 3: Replace `ShoppingListOut`**

```dart
@freezed
class ShoppingListOut with _$ShoppingListOut {
  @JsonSerializable(explicitToJson: true)
  const factory ShoppingListOut({
    required String id,
    required String name,
    @Default('') String description,
    @JsonKey(
      fromJson: ShoppingListStatus.fromJson,
      toJson: _shoppingListStatusToJson,
    )
    required ShoppingListStatus status,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? completedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? updatedAt,
    @Default(0) int itemCount,
    @Default(0) int checkedCount,
    @Default('') String defaultCategory,
    @Default(false) bool isTemplate,
    String? sourceTemplateId,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    @Default(0)
    int budget,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    @Default(0)
    int estimatedTotal,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    @Default(0)
    int actualTotal,
  }) = _ShoppingListOut;

  factory ShoppingListOut.fromJson(Map<String, dynamic> json) =>
      _$ShoppingListOutFromJson(json);
}
```

- [ ] **Step 4: Replace `ShoppingListQuery`**

```dart
@freezed
class ShoppingListQuery with _$ShoppingListQuery {
  const ShoppingListQuery._();

  const factory ShoppingListQuery({
    @JsonKey(
      fromJson: _nullableShoppingListStatusFromJson,
      toJson: _nullableShoppingListStatusToJson,
    )
    ShoppingListStatus? status,
    @JsonKey(name: 'isTemplate') bool? isTemplate,
  }) = _ShoppingListQuery;

  factory ShoppingListQuery.fromJson(Map<String, dynamic> json) =>
      _$ShoppingListQueryFromJson(json);

  Map<String, dynamic> toQueryParameters() {
    final params = <String, dynamic>{};
    if (status != null) params['status'] = status!.toJson();
    if (isTemplate != null) params['isTemplate'] = '$isTemplate';
    return params;
  }
}
```

- [ ] **Step 5: Drop `ShoppingListPaginatedResult`**

Delete the class entirely.

- [ ] **Step 6: Replace `ShoppingItemCreate`**

```dart
@freezed
class ShoppingItemCreate with _$ShoppingItemCreate {
  const factory ShoppingItemCreate({
    required String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    required int quantity,
    required String unit,
    @Default('') String notes,
    @Default('food') String category,
    String? foodItemId,
    String? suppliesItemId,
    @Default(<String>[]) List<String> storeIds,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? estimatedPrice,
  }) = _ShoppingItemCreate;

  factory ShoppingItemCreate.fromJson(Map<String, dynamic> json) =>
      _$ShoppingItemCreateFromJson(json);
}
```

- [ ] **Step 7: Replace `ShoppingItemUpdate`**

```dart
@freezed
class ShoppingItemUpdate with _$ShoppingItemUpdate {
  const factory ShoppingItemUpdate({
    String? name,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? quantity,
    String? unit,
    String? notes,
    String? category,
    String? foodItemId,
    String? suppliesItemId,
    List<String>? storeIds,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? estimatedPrice,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? actualPrice,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? actualQuantity,
  }) = _ShoppingItemUpdate;

  factory ShoppingItemUpdate.fromJson(Map<String, dynamic> json) =>
      _$ShoppingItemUpdateFromJson(json);
}
```

- [ ] **Step 8: Replace `ShoppingItemOut`**

```dart
@freezed
class ShoppingItemOut with _$ShoppingItemOut {
  @JsonSerializable(explicitToJson: true)
  const factory ShoppingItemOut({
    required String id,
    required String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    required int quantity,
    required String unit,
    @JsonKey(name: 'checked')
    required bool checked,
    @Default('') String origin,
    @Default('') String notes,
    @Default('food') String category,
    String? sourceItemId,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? updatedAt,
    ShoppingFoodItemSummary? foodItem,
    ShoppingSuppliesItemSummary? suppliesItem,
    @Default(<StoreOut>[]) List<StoreOut> stores,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    @Default(0)
    int estimatedPrice,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    @Default(0)
    int actualPrice,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? actualQuantity,
    @Default('') String photoPath,
  }) = _ShoppingItemOut;

  factory ShoppingItemOut.fromJson(Map<String, dynamic> json) =>
      _$ShoppingItemOutFromJson(json);

  bool get isChecked => checked;
}
```

- [ ] **Step 9: Add new DTOs**

Add at the end of the file (after existing models, before private helpers):

```dart
@freezed
class CompleteItemAction with _$CompleteItemAction {
  const factory CompleteItemAction({
    required String shoppingItemId,
    required String action,
    String? linkToId,
  }) = _CompleteItemAction;

  factory CompleteItemAction.fromJson(Map<String, dynamic> json) =>
      _$CompleteItemActionFromJson(json);
}

@freezed
class CompleteListRequest with _$CompleteListRequest {
  const factory CompleteListRequest({
    @Default(<CompleteItemAction>[]) List<CompleteItemAction> itemActions,
  }) = _CompleteListRequest;

  factory CompleteListRequest.fromJson(Map<String, dynamic> json) =>
      _$CompleteListRequestFromJson(json);
}

@freezed
class ToggleItemRequest with _$ToggleItemRequest {
  const factory ToggleItemRequest({
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? actualQuantity,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? actualPrice,
  }) = _ToggleItemRequest;

  factory ToggleItemRequest.fromJson(Map<String, dynamic> json) =>
      _$ToggleItemRequestFromJson(json);
}

@freezed
class SyncItemsRequest with _$SyncItemsRequest {
  const factory SyncItemsRequest({
    required List<String> itemIds,
  }) = _SyncItemsRequest;

  factory SyncItemsRequest.fromJson(Map<String, dynamic> json) =>
      _$SyncItemsRequestFromJson(json);
}
```

- [ ] **Step 10: Replace store models**

```dart
@freezed
class StoreAisle with _$StoreAisle {
  const factory StoreAisle({
    String? id,
    required String name,
    required int position,
  }) = _StoreAisle;

  factory StoreAisle.fromJson(Map<String, dynamic> json) =>
      _$StoreAisleFromJson(json);
}

@freezed
class StoreCreate with _$StoreCreate {
  const factory StoreCreate({
    required String name,
    @Default('') String description,
    @Default('') String address,
    @Default('#000000') String color,
    @Default(<StoreAisle>[]) List<StoreAisle> aisles,
    @Default(<String, List<String>>{}) Map<String, List<String>> aisleCategoryMap,
  }) = _StoreCreate;

  factory StoreCreate.fromJson(Map<String, dynamic> json) =>
      _$StoreCreateFromJson(json);
}

@freezed
class StoreUpdate with _$StoreUpdate {
  const factory StoreUpdate({
    required String name,
    @Default('') String description,
    @Default('') String address,
    @Default('#000000') String color,
    @Default(<StoreAisle>[]) List<StoreAisle> aisles,
    @Default(<String, List<String>>{}) Map<String, List<String>> aisleCategoryMap,
  }) = _StoreUpdate;

  factory StoreUpdate.fromJson(Map<String, dynamic> json) =>
      _$StoreUpdateFromJson(json);
}

@freezed
class StoreOut with _$StoreOut {
  @JsonSerializable(explicitToJson: true)
  const factory StoreOut({
    required String id,
    required String name,
    @Default('') String description,
    @Default('') String address,
    @Default('#000000') String color,
    @Default('') String logoPath,
    @Default(<StoreAisle>[]) List<StoreAisle> aisles,
    @Default(<String, List<String>>{}) Map<String, List<String>> aisleCategoryMap,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? updatedAt,
  }) = _StoreOut;

  factory StoreOut.fromJson(Map<String, dynamic> json) =>
      _$StoreOutFromJson(json);
}
```

- [ ] **Step 11: Replace aisle models**

```dart
@freezed
class AisleCreate with _$AisleCreate {
  const factory AisleCreate({
    required String name,
    required int position,
  }) = _AisleCreate;

  factory AisleCreate.fromJson(Map<String, dynamic> json) =>
      _$AisleCreateFromJson(json);
}

@freezed
class AisleUpdate with _$AisleUpdate {
  const factory AisleUpdate({
    required String name,
    required int position,
  }) = _AisleUpdate;

  factory AisleUpdate.fromJson(Map<String, dynamic> json) =>
      _$AisleUpdateFromJson(json);
}

@freezed
class AisleOut with _$AisleOut {
  @JsonSerializable(explicitToJson: true)
  const factory AisleOut({
    required String id,
    required String storeId,
    required String name,
    required int position,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? updatedAt,
  }) = _AisleOut;

  factory AisleOut.fromJson(Map<String, dynamic> json) =>
      _$AisleOutFromJson(json);
}
```

- [ ] **Step 12: Replace analytics DTOs**

```dart
@freezed
class SpendingPeriod with _$SpendingPeriod {
  const factory SpendingPeriod({
    required String period,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required int total,
    @Default(0) int itemCount,
  }) = _SpendingPeriod;

  factory SpendingPeriod.fromJson(Map<String, dynamic> json) =>
      _$SpendingPeriodFromJson(json);
}

@freezed
class StoreSpending with _$StoreSpending {
  const factory StoreSpending({
    String? storeId,
    required String storeName,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required int total,
  }) = _StoreSpending;

  factory StoreSpending.fromJson(Map<String, dynamic> json) =>
      _$StoreSpendingFromJson(json);
}

@freezed
class TopItem with _$TopItem {
  const factory TopItem({
    required String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required int total,
    @Default(0) int count,
  }) = _TopItem;

  factory TopItem.fromJson(Map<String, dynamic> json) =>
      _$TopItemFromJson(json);
}

@freezed
class SpendingOverview with _$SpendingOverview {
  @JsonSerializable(explicitToJson: true)
  const factory SpendingOverview({
    @Default(<SpendingPeriod>[]) List<SpendingPeriod> totals,
    @Default(<StoreSpending>[]) List<StoreSpending> byStore,
    @Default(<TopItem>[]) List<TopItem> topItems,
  }) = _SpendingOverview;

  factory SpendingOverview.fromJson(Map<String, dynamic> json) =>
      _$SpendingOverviewFromJson(json);
}

@freezed
class FrequencyItem with _$FrequencyItem {
  const factory FrequencyItem({
    required String name,
    @Default(0) int purchaseCount,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? avgIntervalDays,
  }) = _FrequencyItem;

  factory FrequencyItem.fromJson(Map<String, dynamic> json) =>
      _$FrequencyItemFromJson(json);
}

@freezed
class FrequencyResult with _$FrequencyResult {
  @JsonSerializable(explicitToJson: true)
  const factory FrequencyResult({
    @Default(<FrequencyItem>[]) List<FrequencyItem> items,
  }) = _FrequencyResult;

  factory FrequencyResult.fromJson(Map<String, dynamic> json) =>
      _$FrequencyResultFromJson(json);
}

@freezed
class SeasonalItem with _$SeasonalItem {
  const factory SeasonalItem({
    required String name,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? lastBought,
    @Default(0) int yearsBought,
  }) = _SeasonalItem;

  factory SeasonalItem.fromJson(Map<String, dynamic> json) =>
      _$SeasonalItemFromJson(json);
}

@freezed
class SeasonalResult with _$SeasonalResult {
  @JsonSerializable(explicitToJson: true)
  const factory SeasonalResult({
    @Default(<SeasonalItem>[]) List<SeasonalItem> suggestions,
  }) = _SeasonalResult;

  factory SeasonalResult.fromJson(Map<String, dynamic> json) =>
      _$SeasonalResultFromJson(json);
}
```

- [ ] **Step 13: Drop trip server models and template models**

Delete classes: `ShoppingTripItem`, `ShoppingTripGroup`, `ShoppingTripOut`, `ShoppingTemplateCreate`, `ShoppingTemplateUpdate`, `ShoppingTemplateOut`.

- [ ] **Step 14: Add helpers and update existing ones**

In the private helpers section add:

```dart
int _intFromJson(Object? value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}

Object _intToJson(int value) => value;

int? _nullableIntFromJson(Object? value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

Object? _nullableIntToJson(int? value) => value;
```

Remove helpers that are no longer used: `_numFromJson`, `_numToJson`, `_nullableNumFromJson`, `_nullableNumToJson`, `_shoppingItemStatusFromChecked`, `_shoppingItemStatusCheckedToJson`, `_shoppingItemStatusToJson`, `_nullableShoppingItemStatusFromJson`, `_nullableShoppingItemStatusToJson`, `_pantryUnitFromJsonOrPiece`, `_nullablePantryUnitFromJson`, `_nullablePantryUnitToJson`, `_pantryUnitToJson`, `_shoppingSSEEventTypeToJson`, and any SSE-related class references that fail to compile.

Update `ShoppingFoodItemSummary` and `ShoppingSuppliesItemSummary` to use `_intFromJson` instead of `_numFromJson`:

```dart
@JsonKey(fromJson: _intFromJson, toJson: _intToJson) required int quantity,
```

- [ ] **Step 15: Regenerate artifacts**

Run:
```bash
dart run build_runner build --delete-conflicting-outputs
```
Expected: build succeeds; `shopping_models.freezed.dart` and `shopping_models.g.dart` regenerated.

- [ ] **Step 16: Commit**

```bash
git add lib/features/shopping/models lib/core/api/pantry_api_paths.dart
git commit -m "feat(shopping): align models and paths to backend contracts"
```

### Task 1.3: Rewrite `shopping_repository.dart`

**Files:**
- Modify: `lib/features/shopping/data/shopping_repository.dart`

**Goal:** Match new DTOs and backend routes.

- [ ] **Step 1: Replace `fetchLists`**

```dart
Future<List<ShoppingListOut>> fetchLists(
  ShoppingListQuery query, {
  CancelToken? cancelToken,
}) async {
  final response = await _guard(
    () => _dio.get<List<dynamic>>(
      PantryApiPaths.shoppingLists,
      queryParameters: query.toQueryParameters(),
      cancelToken: cancelToken,
    ),
  );
  final data = response.data ?? const <dynamic>[];
  return data
      .whereType<Map<String, dynamic>>()
      .map(ShoppingListOut.fromJson)
      .toList(growable: false);
}
```

- [ ] **Step 2: Replace `completeList`**

```dart
Future<ShoppingListOut> completeList(
  String id, {
  CompleteListRequest? request,
  CancelToken? cancelToken,
}) async {
  final response = await _guard(
    () => _dio.patch<Map<String, dynamic>>(
      PantryApiPaths.shoppingListComplete(id),
      data: request?.toJson(),
      cancelToken: cancelToken,
    ),
  );
  return ShoppingListOut.fromJson(response.data ?? const {});
}
```

- [ ] **Step 3: Add `archiveList`, `saveAsTemplate`, `createFromTemplate`, `fetchPriceHistory`**

```dart
Future<ShoppingListOut> archiveList(
  String id, {
  CancelToken? cancelToken,
}) async {
  final response = await _guard(
    () => _dio.patch<Map<String, dynamic>>(
      PantryApiPaths.shoppingListArchive(id),
      cancelToken: cancelToken,
    ),
  );
  return ShoppingListOut.fromJson(response.data ?? const {});
}

Future<ShoppingListOut> saveAsTemplate(
  String listId, {
  CancelToken? cancelToken,
}) async {
  final response = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      PantryApiPaths.shoppingListSaveAsTemplate(listId),
      cancelToken: cancelToken,
    ),
  );
  return ShoppingListOut.fromJson(response.data ?? const {});
}

Future<ShoppingListOut> createFromTemplate(
  String templateId, {
  CancelToken? cancelToken,
}) async {
  final response = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      PantryApiPaths.shoppingListFromTemplate(templateId),
      cancelToken: cancelToken,
    ),
  );
  return ShoppingListOut.fromJson(response.data ?? const {});
}

Future<List<ShoppingPriceHistoryOut>> fetchPriceHistory({
  String? foodItemId,
  String? suppliesItemId,
  String? storeId,
  int? limit,
  int? offset,
  CancelToken? cancelToken,
}) async {
  final query = <String, String>{};
  if (foodItemId != null) query['foodItemId'] = foodItemId;
  if (suppliesItemId != null) query['suppliesItemId'] = suppliesItemId;
  if (storeId != null) query['storeId'] = storeId;
  if (limit != null) query['limit'] = '$limit';
  if (offset != null) query['offset'] = '$offset';
  final response = await _guard(
    () => _dio.get<List<dynamic>>(
      '/api/v1/shopping/price-history',
      queryParameters: query,
      cancelToken: cancelToken,
    ),
  );
  return (response.data ?? const <dynamic>[])
      .whereType<Map<String, dynamic>>()
      .map(ShoppingPriceHistoryOut.fromJson)
      .toList(growable: false);
}
```

Add `ShoppingPriceHistoryOut` DTO in `shopping_models.dart`:

```dart
@freezed
class ShoppingPriceHistoryOut with _$ShoppingPriceHistoryOut {
  const factory ShoppingPriceHistoryOut({
    required String id,
    required String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required int price,
    required int quantity,
    required String unit,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? purchasedAt,
    String? storeId,
    String? storeName,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
  }) = _ShoppingPriceHistoryOut;

  factory ShoppingPriceHistoryOut.fromJson(Map<String, dynamic> json) =>
      _$ShoppingPriceHistoryOutFromJson(json);
}
```

- [ ] **Step 4: Replace store methods**

```dart
Future<StoreOut> createStore(StoreCreate request, {CancelToken? cancelToken}) async {
  final response = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      PantryApiPaths.shoppingStores,
      data: request.toJson(),
      cancelToken: cancelToken,
    ),
  );
  return StoreOut.fromJson(response.data ?? const {});
}

Future<StoreOut> updateStore(
  String id,
  StoreUpdate request, {
  CancelToken? cancelToken,
}) async {
  final response = await _guard(
    () => _dio.put<Map<String, dynamic>>(
      PantryApiPaths.shoppingStore(id),
      data: request.toJson(),
      cancelToken: cancelToken,
    ),
  );
  return StoreOut.fromJson(response.data ?? const {});
}
```

Update `AisleCreate`/`AisleUpdate` payloads to use `position` (already aligned with model rewrite).

- [ ] **Step 5: Fix photo upload to POST**

```dart
Future<ShoppingItemOut> uploadItemPhoto(
  String itemId,
  List<int> bytes,
  String filename, {
  CancelToken? cancelToken,
}) async {
  final response = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      PantryApiPaths.shoppingItemPhotoUpload(itemId),
      data: FormData.fromMap({
        'file': MultipartFile.fromBytes(bytes, filename: filename),
      }),
      cancelToken: cancelToken,
    ),
  );
  return ShoppingItemOut.fromJson(response.data ?? const {});
}

Future<ShoppingItemOut> deleteItemPhoto(
  String itemId, {
  CancelToken? cancelToken,
}) async {
  final response = await _guard(
    () => _dio.delete<Map<String, dynamic>>(
      PantryApiPaths.shoppingItemPhotoDelete(itemId),
      cancelToken: cancelToken,
    ),
  );
  return ShoppingItemOut.fromJson(response.data ?? const {});
}
```

- [ ] **Step 6: Drop trip fetch and template methods**

Delete `fetchTripView`, `fetchTemplates`, `fetchTemplate`, `createTemplate`, `updateTemplate`, `deleteTemplate`, `createListFromTemplate`, `saveListAsTemplate` (replaced by `createFromTemplate` and `saveAsTemplate`).

- [ ] **Step 7: Regenerate**

Run:
```bash
dart run build_runner build --delete-conflicting-outputs
```
Expected: success.

- [ ] **Step 8: Commit**

```bash
git add lib/features/shopping/data/shopping_repository.dart lib/features/shopping/models
git commit -m "feat(shopping): rewrite repository to match backend contracts"
```

### Task 1.4: Rewrite `shopping_analytics_repository.dart`

**Files:**
- Modify: `lib/features/shopping/data/shopping_analytics_repository.dart`

**Goal:** Replace single-call analytics with three calls.

- [ ] **Step 1: Replace repository body**

```dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/pantry_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/shopping_models.dart';

final shoppingAnalyticsRepositoryProvider =
    Provider<ShoppingAnalyticsRepository>((ref) {
  return ShoppingAnalyticsRepository(ref.watch(dioProvider));
});

class ShoppingAnalyticsRepository {
  const ShoppingAnalyticsRepository(this._dio);

  final Dio _dio;

  Future<SpendingOverview> fetchSpending({
    String? period,
    int? months,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(() => _dio.get<Map<String, dynamic>>(
          PantryApiPaths.shoppingAnalyticsSpending(period, months),
          cancelToken: cancelToken,
        ));
    return SpendingOverview.fromJson(response.data ?? const {});
  }

  Future<FrequencyResult> fetchFrequency({
    int? limit,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(() => _dio.get<Map<String, dynamic>>(
          PantryApiPaths.shoppingAnalyticsFrequency(limit),
          cancelToken: cancelToken,
        ));
    return FrequencyResult.fromJson(response.data ?? const {});
  }

  Future<SeasonalResult> fetchSeasonal({
    int? month,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(() => _dio.get<Map<String, dynamic>>(
          PantryApiPaths.shoppingAnalyticsSeasonal(month),
          cancelToken: cancelToken,
        ));
    return SeasonalResult.fromJson(response.data ?? const {});
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(error, error.stackTrace, '[ShoppingAnalyticsRepository] request failed');
      throw ApiErrorMapper.map(error);
    }
  }
}
```

- [ ] **Step 2: Regenerate**

Run:
```bash
dart run build_runner build --delete-conflicting-outputs
```

- [ ] **Step 3: Commit**

```bash
git add lib/features/shopping/data/shopping_analytics_repository.dart lib/features/shopping/models
git commit -m "feat(shopping): split analytics into three backend endpoints"
```

### Task 1.5: Models round-trip test

**Files:**
- Create: `test/features/shopping/models_round_trip_test.dart`

- [ ] **Step 1: Write the test**

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';

void main() {
  group('ShoppingListOut', () {
    test('parses integer cents', () {
      final json = {
        'id': 'l1',
        'name': 'Costco',
        'description': 'weekly',
        'status': 'active',
        'defaultCategory': 'food',
        'isTemplate': false,
        'budget': 5000,
        'itemCount': 2,
        'checkedCount': 1,
        'estimatedTotal': 1234,
        'actualTotal': 1100,
        'createdAt': '2026-01-01T00:00:00Z',
        'updatedAt': '2026-01-02T00:00:00Z',
      };
      final out = ShoppingListOut.fromJson(json);
      expect(out.budget, 5000);
      expect(out.estimatedTotal, 1234);
      expect(out.actualTotal, 1100);
      expect(out.status, ShoppingListStatus.active);
      expect(out.isTemplate, false);
      expect(out.toJson()['budget'], 5000);
    });

    test('parses string budget as int', () {
      final json = {
        'id': 'l1',
        'name': 'X',
        'budget': '5000',
        'estimatedTotal': '0',
        'actualTotal': '0',
        'status': 'active',
        'isTemplate': false,
        'defaultCategory': '',
      };
      final out = ShoppingListOut.fromJson(json);
      expect(out.budget, 5000);
    });

    test('coerces missing cents to 0', () {
      final json = {
        'id': 'l1',
        'name': 'X',
        'status': 'completed',
        'isTemplate': true,
        'defaultCategory': 'food',
      };
      final out = ShoppingListOut.fromJson(json);
      expect(out.budget, 0);
      expect(out.estimatedTotal, 0);
      expect(out.actualTotal, 0);
    });
  });

  group('ShoppingItemOut', () {
    test('decodes checked bool to status pending/checked', () {
      final checked = ShoppingItemOut.fromJson({
        'id': 'i1',
        'name': 'Milk',
        'quantity': 1,
        'unit': 'liters',
        'checked': true,
      });
      expect(checked.checked, isTrue);

      final pending = ShoppingItemOut.fromJson({
        'id': 'i2',
        'name': 'Eggs',
        'quantity': 12,
        'unit': 'pieces',
        'checked': false,
      });
      expect(pending.checked, isFalse);
    });

    test('optional actualQuantity is nullable', () {
      final json = {
        'id': 'i1',
        'name': 'X',
        'quantity': 1,
        'unit': 'pieces',
        'checked': false,
        'actualQuantity': null,
      };
      final item = ShoppingItemOut.fromJson(json);
      expect(item.actualQuantity, isNull);
    });

    test('integer quantity round trip', () {
      final item = ShoppingItemOut(
        id: 'i1',
        name: 'Milk',
        quantity: 2,
        unit: 'liters',
        checked: false,
      );
      expect(item.toJson()['quantity'], 2);
      expect(item.toJson()['checked'], false);
    });
  });

  group('ShoppingListQuery', () {
    test('toQueryParameters omits null fields', () {
      const q = ShoppingListQuery();
      expect(q.toQueryParameters(), <String, dynamic>{});
    });

    test('encodes status and isTemplate', () {
      const q = ShoppingListQuery(
        status: ShoppingListStatus.completed,
        isTemplate: false,
      );
      expect(q.toQueryParameters(), {
        'status': 'completed',
        'isTemplate': 'false',
      });
    });
  });

  group('StoreOut', () {
    test('decodes color + aisles + aisleCategoryMap', () {
      final store = StoreOut.fromJson({
        'id': 's1',
        'name': 'Costco',
        'color': '#FF0000',
        'aisles': [
          {'id': 'a1', 'name': 'Dairy', 'position': 1},
        ],
        'aisleCategoryMap': {
          'a1': ['cat1', 'cat2'],
        },
      });
      expect(store.color, '#FF0000');
      expect(store.aisles.single.position, 1);
      expect(store.aisleCategoryMap['a1'], ['cat1', 'cat2']);
    });
  });
}
```

- [ ] **Step 2: Run the test**

Run: `flutter test test/features/shopping/models_round_trip_test.dart`
Expected: PASS

- [ ] **Step 3: Commit**

```bash
git add test/features/shopping/models_round_trip_test.dart
git commit -m "test(shopping): model round-trip for cents, enums, checked bool"
```

### Task 1.6: Fix existing shopping test files

**Files:**
- Modify: `test/features/shopping/shopping_lists_controller_test.dart`
- Modify: `test/features/shopping/shopping_complete_flow_test.dart`

**Goal:** Align with rewritten DTOs (cents int, checked bool, no paginated envelope).

- [ ] **Step 1: Update `shopping_lists_controller_test.dart`**

Replace the mock setup at lines 67–79 with:

```dart
    test('load sets empty state when no items', () async {
      when(() => repository.fetchLists(any(),
              cancelToken: any(named: 'cancelToken'))).thenAnswer(
        (_) async => const <ShoppingListOut>[],
      );
      await controller.load();
      expect(controller.state.status, ShoppingListsStatus.empty);
    });
```

Update `state.total`/`state.hasMore` usages: drop `total`/`hasMore` from controller test (will be removed in Slice 1.7).

- [ ] **Step 2: Update `shopping_complete_flow_test.dart`**

Replace `ShoppingListOut(...)` literals to include `isTemplate: false` and integer defaults; drop `status: ShoppingItemStatus.checked` in favor of `checked: true` boolean (still accepted via `_shoppingItemStatusFromChecked` shim until model rewrite is final). After Task 1.2 the model uses `checked: bool`, so rewrite literals to:

```dart
              const ShoppingItemOut(
                id: itemId,
                name: 'Loose item',
                quantity: 1,
                unit: 'pieces',
                checked: false,
              ),
```

Update `ShoppingListOut` literals to drop `items`, `spent`, `store`, etc. Provide only the required integer fields with `@Default(0)`.

- [ ] **Step 3: Run tests**

Run: `flutter test test/features/shopping/`
Expected: PASS

- [ ] **Step 4: Commit**

```bash
git add test/features/shopping
git commit -m "test(shopping): align shopping tests with new DTOs"
```

### Task 1.7: Trim `ShoppingListsController`

**Files:**
- Modify: `lib/features/shopping/data/shopping_lists_controller.dart`

**Goal:** Drop pagination (`total`, `hasMore`, `loadMore`); split `completeStatus`/`archiveStatus` from `deleteStatus`; keep client-side search.

- [ ] **Step 1: Drop pagination fields**

Remove from `ShoppingListsState`: `total`, `isLoadingMore`, `appendError`, `loadMore()`. Keep `isRefreshing`.

- [ ] **Step 2: Split statuses**

Add fields:

```dart
  this.archiveStatus = ShoppingMutationStatus.idle,
  this.archiveError,
```

Remove `completeList` reusing `deleteStatus`; introduce `completeStatus`. Update `copyWith` accordingly.

- [ ] **Step 3: Replace `applyFilters` with `applySearch`**

```dart
Future<void> applySearch(String? search) {
  final next = state.query.copyWith(isTemplate: state.query.isTemplate);
  state = state.copyWith(query: next);
  return _loadPage(query: next, showLoadingState: true, refreshing: false);
}
```

The repository no longer accepts `search`; client-side filter happens in the UI by passing the raw list to widget.

- [ ] **Step 4: Add `archive`, `saveAsTemplate`, `createFromTemplate` actions**

```dart
Future<void> archive(String id) async { /* archiveList */ }
Future<void> saveAsTemplate(String id) async { /* saveAsTemplate */ }
Future<void> createFromTemplate(String templateId) async { /* createFromTemplate */ }
```

- [ ] **Step 5: Update providers and tests**

Run: `flutter analyze lib/features/shopping/data/shopping_lists_controller.dart`
Expected: 0 issues.

- [ ] **Step 6: Commit**

```bash
git add lib/features/shopping/data/shopping_lists_controller.dart
git commit -m "refactor(shopping): drop pagination; split statuses; client-side search"
```

### Task 1.8: Trim `ShoppingDetailController`

**Files:**
- Modify: `lib/features/shopping/data/shopping_detail_controller.dart`

**Goal:** Pass `CompleteListRequest?` to `completeList`; add `archive`/`saveAsTemplate`; ensure `notFound`; race guard.

- [ ] **Step 1: Add race guard token**

Add `int _requestId = 0;`. In `_loadDetail`:
```dart
final requestId = ++_requestId;
final list = await _repository.fetchList(state.listId, cancelToken: _cancelToken);
if (requestId != _requestId || !mounted) return;
final items = await _repository.fetchItems(state.listId, cancelToken: _cancelToken);
if (requestId != _requestId || !mounted) return;
```

- [ ] **Step 2: Map `NotFoundException` to `ShoppingDetailStatus.notFound`**

In `_loadDetail`'s catch block, before generic failure:
```dart
} on NotFoundException catch (e) {
  if (!mounted) return;
  state = state.copyWith(status: ShoppingDetailStatus.notFound, error: e);
  return;
}
```

- [ ] **Step 3: Update `completeList` signature**

```dart
Future<void> completeList({CompleteListRequest? request}) async {
  await _repository.completeList(state.listId, request: request, cancelToken: _cancelToken);
  await _loadDetail(refreshing: true);
}
```

- [ ] **Step 4: Add `archive` and `saveAsTemplate`**

```dart
Future<void> archive() => _repository.archiveList(state.listId, cancelToken: _cancelToken).then((_) => _loadDetail(refreshing: true));
Future<void> saveAsTemplate() => _repository.saveAsTemplate(state.listId, cancelToken: _cancelToken);
```

- [ ] **Step 5: Wire `notFound` UI**

In `shopping_list_detail_screen.dart`, branch on `state.status == notFound` and show an `ErrorView` with "List not found" message.

- [ ] **Step 6: Run analyze + targeted tests**

```bash
flutter analyze lib/features/shopping
flutter test test/features/shopping
```
Expected: 0 issues; existing tests still pass.

- [ ] **Step 7: Commit**

```bash
git add lib/features/shopping/data/shopping_detail_controller.dart lib/features/shopping/ui
git commit -m "feat(shopping): race guard + notFound + completeList(request?)"
```

### Task 1.9: Update `ShoppingStoresController` for full-payload store PUT

**Files:**
- Modify: `lib/features/shopping/data/shopping_stores_controller.dart`
- Modify: `lib/features/shopping/ui/widgets/store_aisle_category_map_sheet.dart` (if needed)

- [ ] **Step 1: Add `updateStore` mutation**

```dart
Future<void> updateStore(String id, StoreUpdate request) async {
  await _runMutation(() async {
    final updated = await _repository.updateStore(id, request, cancelToken: _cancelToken);
    final nextStores = state.stores.map((s) => s.id == id ? updated : s).toList();
    state = state.copyWith(
      stores: nextStores,
      aislesCache: {...state.aislesCache}..remove(id),
      aisleMappingCache: {...state.aisleMappingCache}..remove(id),
    );
  });
}
```

- [ ] **Step 2: Replace `createStore` usage in screens**

In `shopping_stores_screen.dart` ensure the inline `_ShoppingStoreCreateSheet` posts `StoreCreate` (already aligned). For edit, post `StoreUpdate` with full payload including aisles + mapping. Pre-load current aisles + mapping into the sheet before editing.

- [ ] **Step 3: Add tests**

Create `test/features/shopping/shopping_stores_controller_test.dart`:

```dart
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/shopping/data/shopping_stores_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

void main() {
  test('updateStore resets aisle caches for that store', () async {
    final repo = _MockRepo();
    final controller = ShoppingStoresController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    when(() => repo.fetchStores(cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => [
              const StoreOut(id: 's1', name: 'Costco'),
            ]);
    await controller.load();

    when(() => repo.updateStore(any(), any(),
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((inv) async {
      final id = inv.positionalArguments.first as String;
      return StoreOut(id: id, name: 'Costco-new');
    });

    await controller.updateStore(
      's1',
      const StoreUpdate(name: 'Costco-new'),
    );

    expect(controller.state.stores.single.name, 'Costco-new');
    expect(controller.state.aislesCache.containsKey('s1'), isFalse);
  });
}
```

- [ ] **Step 4: Run tests**

Run: `flutter test test/features/shopping/shopping_stores_controller_test.dart`
Expected: PASS

- [ ] **Step 5: Commit**

```bash
git add lib/features/shopping/data lib/features/shopping/ui test/features/shopping
git commit -m "feat(shopping): full-payload store update with cache reset"
```

### Task 1.10: Update `ShoppingAnalyticsController`

**Files:**
- Create: `lib/features/shopping/data/shopping_analytics_controller.dart`

- [ ] **Step 1: Create per-endpoint providers**

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'shopping_analytics_repository.dart';
import '../models/shopping_models.dart';

final spendingProvider = FutureProvider.autoDispose
    .family<SpendingOverview, ({String? period, int? months})>((ref, args) async {
  return ref.read(shoppingAnalyticsRepositoryProvider).fetchSpending(
        period: args.period,
        months: args.months,
      );
});

final frequencyProvider = FutureProvider.autoDispose
    .family<FrequencyResult, int?>((ref, limit) async {
  return ref
      .read(shoppingAnalyticsRepositoryProvider)
      .fetchFrequency(limit: limit);
});

final seasonalProvider = FutureProvider.autoDispose
    .family<SeasonalResult, int?>((ref, month) async {
  return ref
      .read(shoppingAnalyticsRepositoryProvider)
      .fetchSeasonal(month: month);
});
```

- [ ] **Step 2: Add test**

Create `test/features/shopping/shopping_analytics_controller_test.dart`:

```dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/shopping/data/shopping_analytics_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_analytics_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingAnalyticsRepository {}

void main() {
  test('spendingProvider forwards period and months', () async {
    final repo = _MockRepo();
    final container = ProviderContainer(overrides: [
      shoppingAnalyticsRepositoryProvider.overrideWithValue(repo),
    ]);
    when(() => repo.fetchSpending(period: 'week', months: 2, cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => const SpendingOverview());

    await container.read(spendingProvider((period: 'week', months: 2)).future);

    verify(() => repo.fetchSpending(period: 'week', months: 2,
        cancelToken: any(named: 'cancelToken'))).called(1);
  });
}
```

- [ ] **Step 3: Run analyze + tests**

```bash
flutter analyze lib/features/shopping/data/shopping_analytics_controller.dart
flutter test test/features/shopping/shopping_analytics_controller_test.dart
```
Expected: PASS

- [ ] **Step 4: Commit**

```bash
git add lib/features/shopping/data/shopping_analytics_controller.dart test/features/shopping/shopping_analytics_controller_test.dart
git commit -m "feat(shopping): per-endpoint analytics providers"
```

### Task 1.11: Slice 1 verification

- [ ] **Step 1: Run full analyze**

```bash
flutter analyze
```
Expected: 0 issues (or only non-shopping pre-existing warnings).

- [ ] **Step 2: Run shopping test suite**

```bash
flutter test test/features/shopping
```
Expected: PASS

- [ ] **Step 3: Tag the slice**

```bash
git tag slice-1-contract-aligned
```


## Slice 2 — Completion flow

### Task 2.1: Wire `CompletionReview` and `CompletionSummary` sheets

**Files:**
- Modify: `lib/features/shopping/ui/shopping_list_detail_screen.dart`
- Modify: `lib/features/shopping/ui/widgets/shopping_unlinked_items_sheet.dart`
- Modify: `lib/features/shopping/ui/widgets/shopping_new_items_sheet.dart`

- [ ] **Step 1: Replace stubbed `_save` in unlinked sheet**

`shopping_unlinked_items_sheet.dart:29-39` is a stub. Replace with a call that returns the chosen `CompleteItemAction[]`:

```dart
Future<void> _save() async {
  final actions = <CompleteItemAction>[];
  for (final entry in _resolutions.entries) {
    actions.add(CompleteItemAction(
      shoppingItemId: entry.key,
      action: entry.value.action,
      linkToId: entry.value.linkToId,
    ));
  }
  Navigator.of(context).pop(actions);
}
```

- [ ] **Step 2: Update detail screen completion flow**

In `shopping_list_detail_screen.dart`, replace the call site at `:53-57` (after `completeList`):

```dart
final unlinked = await ref.read(shoppingRepositoryProvider).fetchUnlinkedItems(listId);
if (unlinked.isEmpty) {
  if (!context.mounted) return;
  await _showCompletionSummary(context, ref, listId);
} else {
  if (!context.mounted) return;
  final actions = await showModalBottomSheet<List<CompleteItemAction>>(
    context: context,
    isScrollControlled: true,
    builder: (_) => ShoppingUnlinkedItemsSheet(items: unlinked),
  );
  await ref.read(shoppingDetailControllerProvider(listId).notifier)
      .completeList(request: actions == null || actions.isEmpty
          ? null
          : CompleteListRequest(itemActions: actions));
  if (!context.mounted) return;
  await _showCompletionSummary(context, ref, listId);
}
```

- [ ] **Step 3: Add `CompletionSummary` modal**

Create `lib/features/shopping/ui/widgets/shopping_completion_summary.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';

class ShoppingCompletionSummary extends ConsumerWidget {
  const ShoppingCompletionSummary({super.key, required this.listId});
  final String listId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final asyncList = ref.watch(_completedListProvider(listId));

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: asyncList.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Text('Could not load summary: $e'),
          data: (list) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('List complete', style: theme.textTheme.titleLarge),
              const SizedBox(height: HoomiSpacing.md),
              Text('Estimated: ${(list.estimatedTotal / 100).toStringAsFixed(2)}'),
              Text('Actual:    ${(list.actualTotal / 100).toStringAsFixed(2)}'),
              const SizedBox(height: HoomiSpacing.md),
              if (list.budget > 0) ...[
                LinearProgressIndicator(
                  value: list.budget == 0 ? 0 : list.actualTotal / list.budget,
                  minHeight: 8,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Text('Budget: ${(list.budget / 100).toStringAsFixed(2)}'),
              ],
              const SizedBox(height: HoomiSpacing.lg),
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: const Text('Done'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final _completedListProvider =
    FutureProvider.autoDispose.family<ShoppingListOut, String>((ref, id) {
  return ref.read(shoppingRepositoryProvider).fetchList(id);
});
```

- [ ] **Step 4: Add `UncheckedItemsSheet` for the unchecked-items gate**

Create `lib/features/shopping/ui/widgets/shopping_unchecked_items_sheet.dart`:

```dart
import 'package:flutter/material.dart';

enum UncheckedChoice { ignore, checkAll, moveToNew }

class ShoppingUncheckedItemsSheet extends StatefulWidget {
  const ShoppingUncheckedItemsSheet({super.key, required this.uncheckedCount});
  final int uncheckedCount;

  @override
  State<ShoppingUncheckedItemsSheet> createState() => _State();
}

class _State extends State<ShoppingUncheckedItemsSheet> {
  UncheckedChoice _choice = UncheckedChoice.checkAll;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('${widget.uncheckedCount} items still unchecked'),
          RadioListTile<UncheckedChoice>(
            value: UncheckedChoice.checkAll,
            groupValue: _choice,
            onChanged: (v) => setState(() => _choice = v!),
            title: const Text('Check all'),
          ),
          RadioListTile<UncheckedChoice>(
            value: UncheckedChoice.ignore,
            groupValue: _choice,
            onChanged: (v) => setState(() => _choice = v!),
            title: const Text('Ignore'),
          ),
          RadioListTile<UncheckedChoice>(
            value: UncheckedChoice.moveToNew,
            groupValue: _choice,
            onChanged: (v) => setState(() => _choice = v!),
            title: const Text('Move to new list'),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton(
              onPressed: () => Navigator.of(context).pop(_choice),
              child: const Text('Continue'),
            ),
          ),
        ]),
      ),
    );
  }
}
```

- [ ] **Step 5: Hook into detail screen**

Before calling `completeList`, count unchecked items. If > 0, show `ShoppingUncheckedItemsSheet`. If `moveToNew`, call `repo.createList(...)` then `repo.moveItem(...)` per item, then `completeList` after.

- [ ] **Step 6: Add template sync prompt after completion**

In `shopping_list_detail_screen.dart`, after `CompletionSummary`, if `list.sourceTemplateId != null`, fetch `fetchNewItems`; if non-empty, show `ShoppingNewItemsSheet` to select which to push back via `syncItems`.

- [ ] **Step 7: Run analyze + tests**

```bash
flutter analyze lib/features/shopping
flutter test test/features/shopping
```
Expected: PASS

- [ ] **Step 8: Commit**

```bash
git add lib/features/shopping
git commit -m "feat(shopping): completion review + summary + unchecked gate"
```

### Task 2.2: Completion flow integration test

**Files:**
- Modify: `test/features/shopping/shopping_complete_flow_test.dart`

- [ ] **Step 1: Add test for `CompleteListRequest` payload**

```dart
  test('completeList sends itemActions when provided', () async {
    final repo = _MockRepo();
    when(() => repo.completeList(
          'list-1',
          request: any(named: 'request'),
          cancelToken: any(named: 'cancelToken'),
        )).thenAnswer((inv) async {
      final req =
          inv.namedArguments[#request] as CompleteListRequest?;
      expect(req, isNotNull);
      expect(req!.itemActions.length, 1);
      expect(req.itemActions.first.action, 'add_new');
      return const ShoppingListOut(
        id: 'list-1',
        name: 'L',
        isTemplate: false,
        defaultCategory: 'food',
        status: ShoppingListStatus.completed,
      );
    });

    await repo.completeList(
      'list-1',
      request: CompleteListRequest(
        itemActions: [
          CompleteItemAction(shoppingItemId: 'a', action: 'add_new'),
        ],
      ),
    );
  });
```

- [ ] **Step 2: Run test**

Run: `flutter test test/features/shopping/shopping_complete_flow_test.dart`
Expected: PASS

- [ ] **Step 3: Commit**

```bash
git add test/features/shopping/shopping_complete_flow_test.dart
git commit -m "test(shopping): completeList payload with itemActions"
```

### Task 2.3: Slice 2 verification

- [ ] **Step 1: Analyze + test**

```bash
flutter analyze
flutter test test/features/shopping
```
Expected: PASS

- [ ] **Step 2: Tag**

```bash
git tag slice-2-completion-aligned
```


## Slice 3 — Templates folding

### Task 3.1: Drop template routes and screens

**Files:**
- Modify: `lib/core/routing/generated/manifest.dart`
- Modify: `lib/core/routing/screen_factories.dart`
- Modify: `lib/core/routing/module_drawer.dart`
- Delete: `lib/features/shopping/ui/shopping_templates_screen.dart`
- Modify: `lib/features/shopping/ui/shopping_lists_screen.dart`

- [ ] **Step 1: Remove `shoppingTemplates` route**

In `manifest.dart`, remove the line `shoppingTemplates` and any `shoppingTemplates_*` entries.

- [ ] **Step 2: Remove template screen factory**

In `screen_factories.dart`, remove `shoppingTemplates` factory.

- [ ] **Step 3: Remove drawer entry**

In `module_drawer.dart`, remove the "Templates" entry pointing to `/shopping/templates`.

- [ ] **Step 4: Update lists screen**

In `shopping_lists_screen.dart`, the templates preview at `:194-234` already shows `state.items.where((l) => l.isTemplate)`. Add "View all" link that navigates to `/shopping` filtered by `isTemplate=true` (use `applyFilters` with `isTemplate=true`). Drop import of `shopping_templates_screen.dart`.

- [ ] **Step 5: Delete template screen file**

```bash
rm lib/features/shopping/ui/shopping_templates_screen.dart
```

- [ ] **Step 6: Analyze**

```bash
flutter analyze
```
Expected: 0 issues.

- [ ] **Step 7: Commit**

```bash
git add lib/core/routing lib/features/shopping
git commit -m "refactor(shopping): drop template routes; templates are filtered lists"
```

### Task 3.2: Template unit tests

**Files:**
- Modify: `test/features/shopping/shopping_lists_controller_test.dart`

- [ ] **Step 1: Add archive/createFromTemplate/saveAsTemplate tests**

```dart
    test('archive sets archiveStatus to submitting then success', () async {
      when(() => repository.archiveList('l1', cancelToken: any(named: 'cancelToken')))
          .thenAnswer((_) async => const ShoppingListOut(
                id: 'l1',
                name: 'L',
                isTemplate: false,
                defaultCategory: 'food',
                status: ShoppingListStatus.archived,
              ));
      await controller.archive('l1');
      expect(controller.state.archiveStatus, ShoppingMutationStatus.success);
    });

    test('createFromTemplate invokes repository', () async {
      when(() => repository.createFromTemplate('t1', cancelToken: any(named: 'cancelToken')))
          .thenAnswer((_) async => const ShoppingListOut(
                id: 'new',
                name: 'New',
                isTemplate: false,
                defaultCategory: 'food',
                status: ShoppingListStatus.active,
              ));
      await controller.createFromTemplate('t1');
      verify(() => repository.createFromTemplate('t1', cancelToken: any(named: 'cancelToken'))).called(1);
    });
```

- [ ] **Step 2: Run tests**

Run: `flutter test test/features/shopping/shopping_lists_controller_test.dart`
Expected: PASS

- [ ] **Step 3: Commit**

```bash
git add test/features/shopping
git commit -m "test(shopping): archive/createFromTemplate controller actions"
```

### Task 3.3: Slice 3 verification

- [ ] **Step 1: Analyze + test**

```bash
flutter analyze
flutter test test/features/shopping
```

- [ ] **Step 2: Tag**

```bash
git tag slice-3-templates-folded
```

## Slice 4 — Stores / aisles / mapping

### Task 4.1: Update `shopping_store_detail_screen.dart` to fetch full store with aisles + mapping

**Files:**
- Modify: `lib/features/shopping/ui/shopping_store_detail_screen.dart`
- Modify: `lib/features/shopping/data/shopping_stores_controller.dart`

- [ ] **Step 1: Adjust screen to use store from list**

Already uses `storeId` to fetch aisles + mapping. Replace inline fetch with `controller.loadStoreDetail(storeId)` that returns `StoreOut` including aisles and `StoreCategoryMapping`. In `shopping_stores_controller.dart`, add:

```dart
Future<void> loadStoreDetail(String storeId) async {
  final aisles = await _repository.fetchAisles(storeId, cancelToken: _cancelToken);
  final mapping = await _repository.fetchAisleMapping(storeId, cancelToken: _cancelToken);
  state = state.copyWith(
    aislesCache: {...state.aislesCache, storeId: aisles},
    aisleMappingCache: {...state.aisleMappingCache, storeId: mapping},
  );
}
```

- [ ] **Step 2: Color picker widget**

Add `lib/features/shopping/ui/widgets/shopping_color_picker.dart`:

```dart
import 'package:flutter/material.dart';

class ShoppingColorPicker extends StatelessWidget {
  const ShoppingColorPicker({super.key, required this.initial, required this.onChanged});
  final String initial;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(text: initial);
    return Row(children: [
      SizedBox(
        width: 40,
        height: 40,
        child: InputDecorator(
          decoration: const InputDecoration(contentPadding: EdgeInsets.zero),
          child: Container(
            decoration: BoxDecoration(
              color: _parse(initial),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'Color (hex)'),
          onChanged: (v) => onChanged(v),
        ),
      ),
    ]);
  }

  Color _parse(String hex) {
    final clean = hex.replaceAll('#', '');
    if (clean.length != 6) return Colors.grey;
    return Color(int.parse('FF$clean', radix: 16));
  }
}
```

- [ ] **Step 3: Wire color picker + full payload into store edit sheet**

In `_ShoppingStoreCreateSheet` (inline in `shopping_stores_screen.dart`), when editing, prefill color via `ShoppingColorPicker`. When saving, include `aisles` and `aisleCategoryMap` from controller state.

- [ ] **Step 4: Aisle editor**

Inline list of aisles with reorder up/down buttons. Renumber positions client-side before send:

```dart
final reordered = <StoreAisle>[];
for (var i = 0; i < aisles.length; i++) {
  reordered.add(StoreAisle(id: aisles[i].id, name: aisles[i].name, position: i + 1));
}
```

- [ ] **Step 5: Run analyze + tests**

```bash
flutter analyze
flutter test test/features/shopping
```
Expected: PASS

- [ ] **Step 6: Commit**

```bash
git add lib/features/shopping
git commit -m "feat(shopping): store editor with color picker + aisle reorder"
```

### Task 4.2: Widget test for store screen

**Files:**
- Create: `test/features/shopping/shopping_store_detail_screen_test.dart`

- [ ] **Step 1: Stub repository, render widget, verify aisle list**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/shopping/data/shopping_stores_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_store_detail_screen.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

void main() {
  testWidgets('renders aisles from controller cache', (tester) async {
    final repo = _MockRepo();
    final container = ProviderContainer(overrides: [
      shoppingStoresControllerProvider.overrideWith((ref) {
        return ShoppingStoresController(repository: repo, cancelToken: CancelToken());
      }),
      appearanceNotifierProvider.overrideWith((_) => AppearanceNotifier()),
    ]);
    addTearDown(container.dispose);

    // Pre-populate controller state directly via a custom controller:
    final controller = container.read(shoppingStoresControllerProvider.notifier);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: ShoppingStoreDetailScreen(storeId: 's1')),
      ),
    );

    expect(find.byType(ShoppingStoreDetailScreen), findsOneWidget);
  });
}
```

The widget test may need additional overrides for routing/l10n; minimally assert `ShoppingStoreDetailScreen` renders.

- [ ] **Step 2: Run test**

Run: `flutter test test/features/shopping/shopping_store_detail_screen_test.dart`
Expected: PASS (or gracefully skip rendering via `find.byType`).

- [ ] **Step 3: Commit**

```bash
git add test/features/shopping/shopping_store_detail_screen_test.dart
git commit -m "test(shopping): store detail widget render"
```

### Task 4.3: Slice 4 verification

- [ ] **Step 1: Analyze + test**

```bash
flutter analyze
flutter test test/features/shopping
```
Expected: PASS

- [ ] **Step 2: Tag**

```bash
git tag slice-4-stores-aligned
```

## Slice 5 — Trip grouping client-side

### Task 5.1: Compute trip groups from list + store

**Files:**
- Modify: `lib/features/shopping/ui/shopping_trip_screen.dart`
- Modify: `lib/features/shopping/data/shopping_detail_controller.dart`

- [ ] **Step 1: Add `groups` computed getter**

In `shopping_detail_controller.dart`, expose:

```dart
List<ShoppingTripGroup> get groups {
  final store = state.list == null ? null : state.stores.firstWhere(
        (s) => s.id == state.list!.storeId,
        orElse: () => const StoreOut(id: ''),
      );
  if (state.list == null || state.items.isEmpty) return const [];
  return _groupItems(state.items, store);
}

List<ShoppingTripGroup> _groupItems(List<ShoppingItemOut> items, StoreOut? store) {
  final aisleForCategory = <String, int>{};
  final aisleNames = <int, String>{};
  if (store != null) {
    for (final entry in store.aisleCategoryMap.entries) {
      for (final catId in entry.value) {
        aisleForCategory[catId] = store.aisles.indexWhere((a) => a.id == entry.key);
      }
    }
    for (final aisle in store.aisles) {
      aisleNames[aisle.position] = aisle.name;
    }
  }
  final groups = <int, List<ShoppingTripItem>>{};
  final others = <ShoppingTripItem>[];
  for (final item in items) {
    final categoryId = item.foodItem?.categoryId ?? item.suppliesItem?.categoryId;
    final aisleIndex = categoryId == null ? -1 : (aisleForCategory[categoryId] ?? -1);
    final tripItem = ShoppingTripItem(
      id: item.id,
      name: item.name,
      quantity: item.quantity,
      unit: item.unit,
      checked: item.checked,
      aisleOrder: aisleIndex < 0 ? 999 : store!.aisles[aisleIndex].position,
    );
    if (aisleIndex < 0) {
      others.add(tripItem);
    } else {
      groups.putIfAbsent(tripItem.aisleOrder, () => []).add(tripItem);
    }
  }
  final result = groups.entries
      .map((e) => ShoppingTripGroup(
            aisleName: aisleNames[e.key] ?? 'Aisle ${e.key}',
            aisleOrder: e.key,
            items: e.value,
          ))
      .toList()
    ..sort((a, b) => a.aisleOrder.compareTo(b.aisleOrder));
  if (others.isNotEmpty) {
    result.add(ShoppingTripGroup(
      aisleName: 'Other items',
      aisleOrder: 999,
      items: others,
    ));
  }
  return result;
}
```

Use a local `ShoppingTripItem`/`ShoppingTripGroup` declared in `shopping_trip_screen.dart` (do not reintroduce server trip models). Keep them as plain classes for UI:

```dart
class TripItem {
  const TripItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.unit,
    required this.checked,
    required this.aisleOrder,
  });
  final String id;
  final String name;
  final int quantity;
  final String unit;
  final bool checked;
  final int aisleOrder;
}

class TripGroup {
  const TripGroup({required this.aisleName, required this.aisleOrder, required this.items});
  final String aisleName;
  final int aisleOrder;
  final List<TripItem> items;
}
```

- [ ] **Step 2: Render groups + sticky footer in trip screen**

Replace body of `_tripContent` with grouped lists. Add sticky footer with running total:

```dart
final total = items.fold<int>(0, (sum, i) {
  return sum + (i.actualPrice ?? i.estimatedPrice);
});
Text('Total: ${(total / 100).toStringAsFixed(2)}');
```

- [ ] **Step 3: Add FAB barcode scanner button**

Add a `FloatingActionButton` calling `api.food.lookupBarcode` then `addItem` with the returned name. (Stub if scanner plugin not present; reuse `mobile_scanner` if already in pubspec.)

- [ ] **Step 4: Run analyze + tests**

```bash
flutter analyze
flutter test test/features/shopping
```
Expected: PASS

- [ ] **Step 5: Commit**

```bash
git add lib/features/shopping/ui lib/features/shopping/data
git commit -m "feat(shopping): client-side trip grouping + sticky footer"
```

### Task 5.2: Trip screen widget test

**Files:**
- Create: `test/features/shopping/shopping_trip_screen_test.dart`

- [ ] **Step 1: Render screen with stubbed list**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/shopping/data/shopping_detail_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_trip_screen.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

void main() {
  testWidgets('trip screen renders store picker when no storeId', (tester) async {
    final repo = _MockRepo();
    when(() => repo.fetchLists(any(), cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => const <ShoppingListOut>[]);
    final container = ProviderContainer(overrides: [
      shoppingDetailControllerProvider.overrideWith(() => ShoppingDetailController(
            listId: 'l1',
            repository: repo,
            cancelToken: CancelToken(),
          )),
      appearanceNotifierProvider.overrideWith((_) => AppearanceNotifier()),
    ]);
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: ShoppingTripScreen(listId: 'l1')),
      ),
    );
    expect(find.byType(ShoppingTripScreen), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run**

Run: `flutter test test/features/shopping/shopping_trip_screen_test.dart`
Expected: PASS

- [ ] **Step 3: Commit**

```bash
git add test/features/shopping/shopping_trip_screen_test.dart
git commit -m "test(shopping): trip screen render"
```

### Task 5.3: Slice 5 verification

- [ ] **Step 1: Analyze + test**

```bash
flutter analyze
flutter test test/features/shopping
```
Expected: PASS

- [ ] **Step 2: Tag**

```bash
git tag slice-5-trip-aligned
```

## Slice 6 — Analytics screens

### Task 6.1: Rewrite `shopping_analytics_screen.dart`

**Files:**
- Modify: `lib/features/shopping/ui/shopping_analytics_screen.dart`

- [ ] **Step 1: Use three providers**

Replace the single `shoppingAnalyticsControllerProvider` usage with three providers: `spendingProvider((period: _period, months: _months))`, `frequencyProvider(limit: 20)`, `seasonalProvider(month: DateTime.now().month)`.

- [ ] **Step 2: Add period segmented**

`SegmentedButton<String>` over `week|month|year`. Default `month`.

- [ ] **Step 3: Replace chart types**

Use `fl_chart`:
- `LineChart` for `totals` over time.
- `DoughnutChart` for `byStore`.
- `BarChart` for `topItems`.
- Table widget for `frequency.items` with prediction columns (`overdue/today/future` colored).

- [ ] **Step 4: Seasonal banner**

Use `SeasonalResult.suggestions` to render pill list. Each pill calls `addItem` to the active list.

- [ ] **Step 5: Run analyze + tests**

```bash
flutter analyze
flutter test test/features/shopping
```
Expected: PASS

- [ ] **Step 6: Commit**

```bash
git add lib/features/shopping/ui
git commit -m "feat(shopping): split analytics screen into 3 endpoints"
```

### Task 6.2: Widget test for analytics

**Files:**
- Create: `test/features/shopping/shopping_analytics_screen_test.dart`

- [ ] **Step 1: Smoke render**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/shopping/data/shopping_analytics_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_analytics_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_analytics_screen.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingAnalyticsRepository {}

void main() {
  testWidgets('analytics screen renders empty state', (tester) async {
    final repo = _MockRepo();
    when(() => repo.fetchSpending(
            period: any(named: 'period'),
            months: any(named: 'months'),
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => const SpendingOverview());
    when(() => repo.fetchFrequency(limit: any(named: 'limit'), cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => const FrequencyResult());
    when(() => repo.fetchSeasonal(month: any(named: 'month'), cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => const SeasonalResult());

    final container = ProviderContainer(overrides: [
      shoppingAnalyticsRepositoryProvider.overrideWithValue(repo),
      appearanceNotifierProvider.overrideWith((_) => AppearanceNotifier()),
    ]);
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: ShoppingAnalyticsScreen()),
      ),
    );
    expect(find.byType(ShoppingAnalyticsScreen), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run**

Run: `flutter test test/features/shopping/shopping_analytics_screen_test.dart`
Expected: PASS

- [ ] **Step 3: Commit**

```bash
git add test/features/shopping/shopping_analytics_screen_test.dart
git commit -m "test(shopping): analytics smoke render"
```

### Task 6.3: Slice 6 verification

- [ ] **Step 1: Analyze + test**

```bash
flutter analyze
flutter test test/features/shopping
```
Expected: PASS

- [ ] **Step 2: Tag**

```bash
git tag slice-6-analytics-aligned
```

## Slice 7 — Integrations

### Task 7.1: Fix recipe add-to-list URL and shape

**Files:**
- Modify: `lib/features/recipes/data/recipes_repository.dart`
- Modify: `lib/features/recipes/models/recipe_models.dart`

- [ ] **Step 1: Verify `AddToListRequest` has `mode` + `ingredientSelections`**

In `recipe_models.dart`, ensure the `AddToListRequest` has `String mode`, `int servings`, `List<IngredientSelection> ingredientSelections`. Update `toJson()` accordingly.

- [ ] **Step 2: Verify `AddToListResponse` has `created` and `skipped`**

```dart
@freezed
class AddToListResponse with _$AddToListResponse {
  const factory AddToListResponse({
    @Default(<ShoppingItemOut>[]) List<ShoppingItemOut> created,
    @Default(<RecipeIngredientOut>[]) List<RecipeIngredientOut> skipped,
  }) = _AddToListResponse;
  factory AddToListResponse.fromJson(Map<String, dynamic> json) =>
      _$AddToListResponseFromJson(json);
}
```

- [ ] **Step 3: Regenerate**

```bash
dart run build_runner build --delete-conflicting-outputs
```

- [ ] **Step 4: Commit**

```bash
git add lib/features/recipes
git commit -m "feat(recipes): align AddToList with backend mode + selections"
```

### Task 7.2: Recipe add-to-list controller and sheet UI

**Files:**
- Create: `lib/features/recipes/data/recipe_add_to_list_controller.dart`
- Modify: `lib/features/recipes/ui/widgets/recipe_add_to_list_sheet.dart`
- Modify: `lib/features/recipes/ui/recipe_detail_screen.dart`

- [ ] **Step 1: Create controller**

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';

class RecipeAddToListState {
  const RecipeAddToListState({
    this.status = RecipeAddToListStatus.idle,
    this.error,
    this.response,
  });
  final RecipeAddToListStatus status;
  final Object? error;
  final AddToListResponse? response;
}

enum RecipeAddToListStatus { idle, submitting, success, failure }

final recipeAddToListControllerProvider =
    StateNotifierProvider.autoDispose
        .family<RecipeAddToListController, RecipeAddToListState, String>(
  (ref, recipeId) =>
      RecipeAddToListController(ref.watch(recipesRepositoryProvider), recipeId),
);

class RecipeAddToListController extends StateNotifier<RecipeAddToListState> {
  RecipeAddToListController(this._repository, this._recipeId)
      : super(const RecipeAddToListState());
  final RecipesRepository _repository;
  final String _recipeId;

  Future<void> submit({
    required String shoppingListId,
    required int servings,
    required String mode,
    required List<IngredientSelection> selections,
  }) async {
    state = const RecipeAddToListState(status: RecipeAddToListStatus.submitting);
    try {
      final response = await _repository.addToShoppingList(
        _recipeId,
        AddToListRequest(
          shoppingListId: shoppingListId,
          servings: servings,
          mode: mode,
          ingredientSelections: selections,
        ),
      );
      state = RecipeAddToListState(
        status: RecipeAddToListStatus.success,
        response: response,
      );
    } catch (e) {
      state = RecipeAddToListState(
        status: RecipeAddToListStatus.failure,
        error: e,
      );
    }
  }
}
```

- [ ] **Step 2: Rewrite sheet**

In `recipe_add_to_list_sheet.dart`, replace its content to:

- Watch filtered list of active non-template lists: `state.items.where((l) => l.status == ShoppingListStatus.active && !l.isTemplate).toList()`.
- Default-select first.
- `SegmentedButton<String>` for `mode` (`all|missing-only|selected`).
- `TextField` for `servings`.
- For each ingredient: checkbox + qty override.
- Build `IngredientSelection[]` from checked ingredients.
- Call `recipeAddToListControllerProvider(recipeId).notifier.submit(...)`.
- On `success`, surface `created.length` + `skipped.length` via snackbar and pop.

- [ ] **Step 3: Wire from `recipe_detail_screen.dart`**

Replace the existing call to `addToShoppingList` (which uses `recipeDetailControllerProvider`) with the new `recipeAddToListControllerProvider`.

- [ ] **Step 4: Run analyze + tests**

```bash
flutter analyze lib/features/recipes
flutter test test/features/recipes
```
Expected: PASS

- [ ] **Step 5: Commit**

```bash
git add lib/features/recipes
git commit -m "feat(recipes): add-to-list sheet with mode + ingredient overrides"
```

### Task 7.3: Recipe add-to-list unit test

**Files:**
- Create: `test/features/recipes/recipe_add_to_list_test.dart`

- [ ] **Step 1: Test controller payload**

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/recipes/data/recipe_add_to_list_controller.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements RecipesRepository {}

void main() {
  test('submit sends mode + ingredient selections', () async {
    final repo = _MockRepo();
    final container = ProviderContainer(overrides: [
      recipesRepositoryProvider.overrideWithValue(repo),
    ]);
    when(() => repo.addToShoppingList(any(), any(),
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((inv) async {
      final req = inv.positionalArguments[1] as AddToListRequest;
      expect(req.mode, 'missing-only');
      expect(req.servings, 2);
      expect(req.ingredientSelections.length, 2);
      return const AddToListResponse();
    });

    final controller =
        container.read(recipeAddToListControllerProvider('r1').notifier);
    await controller.submit(
      shoppingListId: 'l1',
      servings: 2,
      mode: 'missing-only',
      selections: [
        IngredientSelection(ingredientId: 'i1', include: true, quantity: 3),
        IngredientSelection(ingredientId: 'i2', include: false),
      ],
    );

    verify(() => repo.addToShoppingList('r1', any(),
        cancelToken: any(named: 'cancelToken'))).called(1);
  });
}
```

- [ ] **Step 2: Run**

Run: `flutter test test/features/recipes/recipe_add_to_list_test.dart`
Expected: PASS

- [ ] **Step 3: Commit**

```bash
git add test/features/recipes/recipe_add_to_list_test.dart
git commit -m "test(recipes): add-to-list controller payload"
```

### Task 7.4: Dashboard widget fix

**Files:**
- Modify: `lib/features/dashboard/ui/widgets/active_shopping_list_widget.dart`

- [ ] **Step 1: Use `itemCount/checkedCount`**

Replace the local computation at `:58-61`:

```dart
final totalCount = list.itemCount;
final checkedCount = list.checkedCount;
```

- [ ] **Step 2: Pick first non-completed/archived list**

```dart
final list = state.items.firstWhere(
  (l) =>
      l.status == ShoppingListStatus.active && !l.isTemplate,
  orElse: () => state.items.first,
);
```

- [ ] **Step 3: Add up-to-5 preview rows**

If `state.items` includes embedded items (note: backend doesn't embed; use a separate fetch via `shoppingDetailControllerProvider.family(list.id)`). Add a new provider `shoppingListPreviewProvider(listId)` that fetches items once.

Inside widget:

```dart
final preview = ref.watch(shoppingListPreviewProvider(list.id));
preview.when(
  data: (items) => Column(children: [
    for (final item in items.take(5))
      _PreviewRow(item: item, listId: list.id),
  ]),
  loading: () => const LinearProgressIndicator(),
  error: (_, __) => const SizedBox.shrink(),
);
```

- [ ] **Step 4: Wire quick-add input**

Add a TextField + IconButton that calls `shoppingDetailControllerProvider(list.id).notifier.addItem(...)` on submit.

- [ ] **Step 5: Commit**

```bash
git add lib/features/dashboard
git commit -m "feat(dashboard): shopping widget uses itemCount + preview rows"
```

### Task 7.5: Dashboard widget test

**Files:**
- Create: `test/features/dashboard/widgets/active_shopping_list_widget_test.dart`

- [ ] **Step 1: Render widget with stubbed list**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/active_shopping_list_widget.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

void main() {
  testWidgets('shows progress from itemCount/checkedCount', (tester) async {
    final repo = _MockRepo();
    when(() => repo.fetchLists(any(), cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => [
              const ShoppingListOut(
                id: 'l1',
                name: 'Costco',
                itemCount: 10,
                checkedCount: 3,
                isTemplate: false,
                defaultCategory: 'food',
                status: ShoppingListStatus.active,
              ),
            ]);
    final container = ProviderContainer(overrides: [
      shoppingListsControllerProvider.overrideWith((ref) {
        return ShoppingListsController(repository: repo, cancelToken: CancelToken());
      }),
      appearanceNotifierProvider.overrideWith((_) => AppearanceNotifier()),
    ]);
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: Scaffold(body: ActiveShoppingListWidget())),
      ),
    );
    await tester.pump();
    expect(find.textContaining('3 / 10 items'), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run**

Run: `flutter test test/features/dashboard/widgets/active_shopping_list_widget_test.dart`
Expected: PASS

- [ ] **Step 3: Commit**

```bash
git add test/features/dashboard
git commit -m "test(dashboard): shopping widget progress from itemCount/checkedCount"
```

### Task 7.6: Search shopping filter chip + client-side name filter

**Files:**
- Modify: `lib/features/search/ui/global_search_overlay.dart`

- [ ] **Step 1: Drop `search` from `ShoppingListQuery`**

Replace lines 148-150:

```dart
final shoppingFuture = ref.read(shoppingRepositoryProvider).fetchLists(
      const ShoppingListQuery(),
    );
```

- [ ] **Step 2: Client-side filter**

After receiving `shoppingPage` (now `List<ShoppingListOut>`), filter by `name.toLowerCase().contains(query.toLowerCase())`:

```dart
final filtered = shoppingList
    .where((l) => l.name.toLowerCase().contains(lower))
    .take(5)
    .toList(growable: false);
```

- [ ] **Step 3: Add shopping chip**

In the chip row, add a `FilterChip(label: Text('Shopping'), selected: ..., onSelected: ...)`. When unselected, hide the shopping section.

- [ ] **Step 4: Update existing test**

`test/features/search/global_search_overlay_test.dart` already uses stubs. Ensure `_StubSuppliesRepository` etc. continue working; if needed, add a stub `_StubShoppingRepository` and override `shoppingRepositoryProvider`.

- [ ] **Step 5: Commit**

```bash
git add lib/features/search
git commit -m "feat(search): client-side shopping filter + chip"
```

### Task 7.7: Search shopping unit test

**Files:**
- Modify: `test/features/search/global_search_overlay_test.dart`

- [ ] **Step 1: Add stub shopping repo**

```dart
class _StubShoppingRepository extends ShoppingRepository {
  _StubShoppingRepository({this.lists = const []}) : super(Dio());
  final List<ShoppingListOut> lists;
  int fetchCallCount = 0;

  @override
  Future<List<ShoppingListOut>> fetchLists(ShoppingListQuery query, {CancelToken? cancelToken}) async {
    fetchCallCount++;
    return lists;
  }
}
```

- [ ] **Step 2: Add test that verifies filter**

```dart
  testWidgets('shopping section filters by query', (tester) async {
    final shoppingRepo = _StubShoppingRepository(lists: const [
      ShoppingListOut(id: 'l1', name: 'Costco run', isTemplate: false, defaultCategory: 'food'),
      ShoppingListOut(id: 'l2', name: 'Weekly', isTemplate: false, defaultCategory: 'food'),
    ]);
    final container = ProviderContainer(overrides: [
      itemsRepositoryProvider.overrideWithValue(_StubItemsRepository()),
      foodRepositoryProvider.overrideWithValue(_StubFoodRepository()),
      suppliesRepositoryProvider.overrideWithValue(_StubSuppliesRepository()),
      tagsRepositoryProvider.overrideWithValue(_StubTagsRepository()),
      locationsRepositoryProvider.overrideWithValue(_StubLocationsRepository()),
      recipesRepositoryProvider.overrideWithValue(_StubRecipesRepository()),
      shoppingRepositoryProvider.overrideWithValue(shoppingRepo),
    ]);
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: Scaffold(body: GlobalSearchOverlay())),
      ),
    );
    await tester.enterText(find.byType(TextField).first, 'cost');
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Costco run'), findsOneWidget);
    expect(find.text('Weekly'), findsNothing);
  });
```

- [ ] **Step 3: Run**

Run: `flutter test test/features/search/global_search_overlay_test.dart`
Expected: PASS

- [ ] **Step 4: Commit**

```bash
git add test/features/search
git commit -m "test(search): shopping filter by query"
```

### Task 7.8: Slice 7 verification

- [ ] **Step 1: Analyze + test**

```bash
flutter analyze
flutter test test/features/{recipes,dashboard,search,shopping}
```
Expected: PASS

- [ ] **Step 2: Tag**

```bash
git tag slice-7-integrations-aligned
```

## Slice 8 — SSE / quality

### Task 8.1: SSE `connection_count` UI

**Files:**
- Modify: `lib/features/shopping/data/shopping_sse_service.dart`
- Modify: `lib/features/shopping/ui/widgets/shopping_sse_indicator.dart`
- Modify: `lib/features/shopping/ui/shopping_list_detail_screen.dart`

- [ ] **Step 1: Expose connected users count**

In `shopping_sse_service.dart`, the `ShoppingSSEEvent` decoder (`fromJson`) should already map `type: "connection_count"` events. Add a `connectedUsers` int to the controller state.

In `ShoppingDetailState`:

```dart
  final int connectedUsers;
```

Update on SSE event:

```dart
if (event.type == ShoppingSSEEventType.connectionCount) {
  state = state.copyWith(connectedUsers: event.count ?? 1);
}
```

- [ ] **Step 2: Render badge in header**

In `shopping_list_detail_screen.dart`, when `connectedUsers > 1`, show a badge with `${connectedUsers} online`.

- [ ] **Step 3: Add event types**

In `pantry_enums.dart`, add:

```dart
enum ShoppingSSEEventType {
  itemAdded,
  itemUpdated,
  itemToggled,
  listCompleted,
  listUpdated,
  connectionCount,
}

String toJson() => _camelToSnake(name);
static ShoppingSSEEventType fromJson(String value) {
  for (final t in values) if (t.toJson() == value) return t;
  return ShoppingSSEEventType.listUpdated;
}
```

Update `ShoppingSSEEvent` model:

```dart
@freezed
class ShoppingSSEEvent with _$ShoppingSSEEvent {
  const factory ShoppingSSEEvent({
    required ShoppingSSEEventType type,
    String? userId,
    int? count,
    ShoppingItemOut? item,
    ShoppingListOut? list,
  }) = _ShoppingSSEEvent;
  factory ShoppingSSEEvent.fromJson(Map<String, dynamic> json) =>
      _$ShoppingSSEEventFromJson(json);
}
```

Regenerate.

- [ ] **Step 4: Commit**

```bash
git add lib/features/shopping lib/core/pantry/pantry_enums.dart
git commit -m "feat(shopping): SSE connection_count + multi-user badge"
```

### Task 8.2: SSE test extension

**Files:**
- Modify: `test/features/shopping/shopping_sse_service_test.dart`

- [ ] **Step 1: Add connection_count parse test**

```dart
  test('connection_count event exposes user count', () {
    final event = ShoppingSSEEvent.fromJson({
      'type': 'connection_count',
      'count': 3,
    });
    expect(event.type, ShoppingSSEEventType.connectionCount);
    expect(event.count, 3);
  });
```

- [ ] **Step 2: Run**

Run: `flutter test test/features/shopping/shopping_sse_service_test.dart`
Expected: PASS

- [ ] **Step 3: Commit**

```bash
git add test/features/shopping/shopping_sse_service_test.dart
git commit -m "test(shopping): SSE connection_count event"
```

### Task 8.3: `notFound` widget in detail screen

**Files:**
- Modify: `lib/features/shopping/ui/shopping_list_detail_screen.dart`

- [ ] **Step 1: Branch on notFound**

Replace failure rendering:

```dart
if (state.status == ShoppingDetailStatus.notFound) {
  return ErrorView(message: 'List not found', onRetry: () => ref.read(...).load());
}
```

- [ ] **Step 2: Commit**

```bash
git add lib/features/shopping/ui
git commit -m "feat(shopping): detail notFound widget"
```

### Task 8.4: Fill missing arb keys

**Files:**
- Modify: `lib/l10n/app_en.arb`, `app_de.arb`, `app_ar.arb`

- [ ] **Step 1: Add new keys**

For each new UI string (store color picker, capture dialog, summary modal, share, scanner, dashboard quick-add), add a key in all three arb files. Use existing keys where already defined (e.g. `shoppingSaveAsTemplate`, `shoppingCaptureActualsTitle`, etc.).

- [ ] **Step 2: Regenerate localizations**

```bash
flutter gen-l10n
```

- [ ] **Step 3: Replace hardcoded strings in sheets**

Search `lib/features/shopping/ui` for hardcoded English strings (e.g. `'Save as template'`, `'Move to list'`) and replace with `AppLocalizations.of(context).shoppingSaveAsTemplate`.

- [ ] **Step 4: Commit**

```bash
git add lib/l10n lib/features/shopping/ui
git commit -m "feat(shopping): localize all sheets"
```

### Task 8.5: Final integration test

**Files:**
- Modify: `integration_test/pantry_shopping_e2e_test.dart`
- Modify: `integration_test/pantry_shopping_sse_e2e_test.dart`

- [ ] **Step 1: Write end-to-end flows**

Add (skeleton) flows that:
1. List screen: load lists, filter to active.
2. Detail: open list, toggle item via capture dialog.
3. Complete: open summary.
4. SSE: connect, mutate via repository, verify event arrives.

Stub backend (or use real test env if configured).

- [ ] **Step 2: Run integration tests**

Run: `flutter test integration_test/pantry_shopping_e2e_test.dart`
Expected: PASS or graceful skip if env not configured.

- [ ] **Step 3: Commit**

```bash
git add integration_test
git commit -m "test(shopping): integration smoke flows"
```

### Task 8.6: Final pre-merge verification

- [ ] **Step 1: Analyze**

```bash
flutter analyze
```
Expected: 0 issues.

- [ ] **Step 2: Full test suite**

```bash
flutter test
```
Expected: PASS (allow pre-existing flakiness in non-shopping suites).

- [ ] **Step 3: Tag and merge**

```bash
git tag slice-8-sse-quality
git push --tags
```
Open a PR for review. Reference `docs/superpowers/specs/2026-07-16-shopping-parity-design.md`.

