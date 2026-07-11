# Phase 50: Food Models - Pattern Map

**Mapped:** 2026-05-21
**Files analyzed:** 1 (new file — all Food domain Freezed models)
**Analogs found:** 3 / 1 (multiple analogs for the single target file)

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|---|---|---|---|---|
| `lib/features/food/models/food_models.dart` | model | request-response + CRUD | `lib/features/items/models/item_models.dart` | exact |

---

## Pattern Assignments

### `lib/features/food/models/food_models.dart` (model, request-response + CRUD)

**Primary analog:** `lib/features/items/models/item_models.dart`
**Secondary analog:** `lib/features/dashboard/models/dashboard_models.dart`
**Enum dependency:** `lib/core/pantry/pantry_enums.dart`

---

### File Header and Imports (copy verbatim, adapt paths)

From `lib/features/items/models/item_models.dart` lines 1–6:

```dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'food_models.freezed.dart';
part 'food_models.g.dart';
```

Also add — not in analog but required by D-02:

```dart
import 'package:hoomi/core/pantry/pantry_enums.dart';
```

---

### Basic Freezed Model Pattern (no nullable DateTime, no custom JsonKey)

From `lib/features/items/models/item_models.dart` lines 9–17 (`ItemLocationSummary`):

```dart
@freezed
class ItemLocationSummary with _$ItemLocationSummary {
  const factory ItemLocationSummary({
    required String id,
    required String name,
  }) = _ItemLocationSummary;

  factory ItemLocationSummary.fromJson(Map<String, dynamic> json) =>
      _$ItemLocationSummaryFromJson(json);
}
```

Use this skeleton for simple flat models:
- `FoodCategoryCreate` — name + description, both required String
- `FoodCategoryUpdate` — same fields as Create
- `FoodLocationSummary` — id, name, description, createdAt, updatedAt (all required)
- `ConsumeRequest` — single `required num quantity`
- `LocationCount` — locationId, locationName, count
- `FoodStats` — totalItems (int), expiringSoon (int), stockValue (num), healthScore (num)
- `FoodBarcodeResult` — barcode, name, description, brand, quantity (String), imageURL

---

### Paginated Result Pattern

From `lib/features/items/models/item_models.dart` lines 206–216 (`ItemsPage`):

```dart
@freezed
class ItemsPage with _$ItemsPage {
  const factory ItemsPage({
    required int page,
    required int pageSize,
    required int total,
    required List<ItemSummary> items,
  }) = _ItemsPage;

  factory ItemsPage.fromJson(Map<String, dynamic> json) =>
      _$ItemsPageFromJson(json);
}
```

Apply to:
- `FoodItemPaginatedResult` — backend fields are `items: FoodItemOut[]` + `total: number` (no page/pageSize — backend omits them per TS DTO)
- `FoodAuditLogPaginatedResult` — backend fields are `entries: FoodAuditLogOut[]` + `total: number`

Note: these two use flat total-only shape, not the 4-field page/pageSize shape. Match TS DTO exactly:

```dart
@freezed
class FoodItemPaginatedResult with _$FoodItemPaginatedResult {
  const factory FoodItemPaginatedResult({
    required List<FoodItemOut> items,
    required int total,
  }) = _FoodItemPaginatedResult;

  factory FoodItemPaginatedResult.fromJson(Map<String, dynamic> json) =>
      _$FoodItemPaginatedResultFromJson(json);
}
```

---

### Nullable DateTime Field Pattern

From `lib/features/items/models/item_models.dart` lines 53–57 (inside `ItemSummary`):

```dart
@JsonKey(
  fromJson: _nullableDateTimeFromJson,
  toJson: _nullableDateTimeToJson,
)
DateTime? warrantyExpires,
```

With `includeIfNull: false` for request bodies (write-direction), from lines 416–420 (inside `ItemUpdateRequest`):

```dart
@JsonKey(
  fromJson: _nullableDateTimeFromJson,
  toJson: _nullableDateTimeToJson,
  includeIfNull: false,
)
DateTime? insuranceStartDate,
```

Apply nullable DateTime pattern to:
- `FoodItemBatchCreate`: `expiryDate`, `purchaseDate` — use `includeIfNull: false` (request body)
- `FoodItemBatchUpdate`: same fields — use `includeIfNull: false`
- `FoodItemBatchOut`: `expiryDate`, `purchaseDate`, `consumedAt?`, `createdAt`, `updatedAt` — response, no `includeIfNull`
- `FoodItemOut`: `expiryDate`, `consumedAt?`, `createdAt`, `updatedAt` — response, no `includeIfNull`
- `FoodAuditLogOut`: `createdAt` — response, no `includeIfNull`
- `FoodWarningOut`: `publishedDate` — response, no `includeIfNull`
- `FoodCategoryOut`: `createdAt`, `updatedAt` — response, no `includeIfNull`
- `FoodLocationSummary`: `createdAt`, `updatedAt` — response, no `includeIfNull`

---

### Nullable Num Field Pattern

From `lib/features/items/models/item_models.dart` lines 41–44 (inside `ItemSummary`):

```dart
@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
num? purchasePrice,
```

Apply to:
- `FoodItemOut.price` — `num?` (backend sends `number` but not all items have a price per D-02)
- `FoodItemBatchOut.price` — `num?`
- `FoodItemBatchCreate.price` — `num?`
- `FoodItemBatchUpdate.price` — `num?`

For non-nullable num (`FoodStats.stockValue`, `FoodStats.healthScore`, `FoodItemOut.quantity`, `FoodItemBatchOut.quantity`), use `_numFromJson`:

From `lib/features/items/models/item_models.dart` line 362 (inside `MaintenanceEntrySummary`):

```dart
@JsonKey(fromJson: _numFromJson, toJson: _numToJson) @Default(0) num cost,
```

---

### PantryUnit Enum JsonKey Pattern

Decision D-02 requires a private helper. There is no existing analog in the codebase for this helper, but the `PantryUnit.fromJson` static method exists at `lib/core/pantry/pantry_enums.dart` lines 38–43:

```dart
static PantryUnit fromJson(String value) {
  for (final unit in PantryUnit.values) {
    if (unit.toJson() == value) return unit;
  }
  throw ArgumentError('Unknown PantryUnit value: $value');
}
```

Declare a file-private toJson helper and apply `@JsonKey` as follows:

```dart
// Private helper at top of file (near other helpers)
String _pantryUnitToJson(PantryUnit u) => u.toJson();

// Usage on any unit field:
@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
required PantryUnit unit,
```

Apply to `unit` field on: `FoodItemCreate`, `FoodItemUpdate`, `FoodItemOut`, `FoodItemBatchCreate`, `FoodItemBatchUpdate`, `FoodItemBatchOut`, `FoodAuditLogOut`.

---

### Default List Pattern

From `lib/features/items/models/item_models.dart` line 49:

```dart
@Default(<ItemTagSummary>[]) List<ItemTagSummary> tags,
```

Apply to `FoodItemOut.firedReminders` per D-02:

```dart
@Default(<int>[]) List<int> firedReminders,
```

---

### Nullable Nested Object Pattern

From `lib/features/items/models/item_models.dart` lines 49, 165 (inside `ItemSummary` / `ItemDetail`):

```dart
ItemLocationSummary? location,
```

Apply to `FoodItemOut`:

```dart
FoodCategoryOut? category,
FoodLocationSummary? location,
@Default(<FoodWarningOut>[]) List<FoodWarningOut> warnings,
@Default(<FoodItemBatchOut>[]) List<FoodItemBatchOut> batches,
```

Note: warnings and batches use `@Default([])` not `?` per D-02 decision (send empty list when absent).

---

### Query Model Pattern (toQueryParameters helper method)

From `lib/features/items/models/item_models.dart` lines 231–289 (`ItemsQuery`):

```dart
@freezed
class ItemsQuery with _$ItemsQuery {
  const ItemsQuery._();   // <-- private const constructor for custom methods

  const factory ItemsQuery({
    @Default('') String search,
    ...
    @JsonKey(includeIfNull: false) String? parentId,
  }) = _ItemsQuery;

  Map<String, dynamic> toQueryParameters() {
    final query = <String, dynamic>{'page': page, 'pageSize': pageSize};
    // conditional field inclusion
    return query;
  }
}
```

Apply to `FoodItemQuery` and `FoodAuditLogQuery`. Both have only optional fields (all nullable); provide `toQueryParameters()` that skips null values. Backend TS fields:

- `FoodItemQuery`: `categoryId?`, `expired?`, `expiringSoon?`, `lowStock?`, `locationId?`, `limit?`, `offset?`
- `FoodAuditLogQuery`: `limit?`, `offset?`

Use `const ClassName._();` private constructor to enable the helper method.

---

### @JsonSerializable(explicitToJson: true) Pattern

From `lib/features/items/models/item_models.dart` lines 406–407 (`ItemUpdateRequest`):

```dart
@freezed
class ItemUpdateRequest with _$ItemUpdateRequest {
  @JsonSerializable(explicitToJson: true)
  const factory ItemUpdateRequest({
```

Apply `@JsonSerializable(explicitToJson: true)` to any Food model that has nested Freezed objects in request bodies (e.g., `FoodItemCreate` which contains `FoodItemBatchCreate firstBatch`).

---

### Helper Functions (copy verbatim from item_models.dart)

From `lib/features/items/models/item_models.dart` lines 680–728:

```dart
DateTime? _nullableDateTimeFromJson(Object? value) {
  if (value == null) {
    return null;
  }

  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty ||
        trimmed == '0001-01-01T00:00:00Z' ||
        trimmed == '0001-01-01T00:00:00.000Z' ||
        trimmed == '0001-01-01T00:00:00+00:00' ||
        trimmed == '0001-01-01T00:00:00.000+00:00' ||
        trimmed == '0001-01-01') {
      return null;
    }

    return DateTime.parse(trimmed);
  }

  return null;
}

String? _nullableDateTimeToJson(DateTime? value) => value?.toIso8601String();

num? _nullableNumFromJson(Object? value) {
  if (value == null) {
    return null;
  }

  if (value is num) {
    return value;
  }

  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    return num.tryParse(trimmed);
  }

  return null;
}

Object? _nullableNumToJson(num? value) => value;

num _numFromJson(Object? value) => _nullableNumFromJson(value) ?? 0;

Object _numToJson(num value) => value;
```

Copy all six helpers verbatim into `food_models.dart`. Place them at the bottom of the file, before the `_pantryUnitToJson` helper.

---

## Shared Patterns

### File Header Comment
**Source:** `lib/features/items/models/item_models.dart` line 1
**Apply to:** `food_models.dart`
```dart
// ignore_for_file: invalid_annotation_target
```

### Freezed Class Skeleton
**Source:** `lib/features/items/models/item_models.dart` lines 8–17
**Apply to:** every model class in `food_models.dart`
```dart
@freezed
class ClassName with _$ClassName {
  const factory ClassName({...}) = _ClassName;
  factory ClassName.fromJson(Map<String, dynamic> json) => _$ClassNameFromJson(json);
}
```

### DateTime Serialization Helpers
**Source:** `lib/features/items/models/item_models.dart` lines 680–702
**Apply to:** all DateTime? fields in food models — copy helpers verbatim (do not re-implement)

### Num Serialization Helpers
**Source:** `lib/features/items/models/item_models.dart` lines 704–728
**Apply to:** `price` (nullable num) and `quantity`/`stockValue`/`healthScore` (non-nullable num) fields

---

## Backend TS DTO → Dart Type Mapping

| TS Type | Dart Type | Notes |
|---|---|---|
| `string` (required) | `required String` | direct |
| `string` (optional `?`) | `String?` | nullable |
| `number` (required) | `required num` with `_numFromJson` if backend may send string | quantity, totals |
| `number` (optional `?`) | `num?` with `_nullableNumFromJson` | price fields |
| `string` (ISO date, required) | `required DateTime` or `DateTime?` with `_nullableDateTimeFromJson` | use nullable helper even for "required" dates since Go backend may send zero-time |
| `string` (ISO date, optional `?`) | `DateTime?` with `_nullableDateTimeFromJson` | consumedAt, purchaseDate |
| `number[]` | `@Default(<int>[]) List<int>` | firedReminders |
| `FoodItemOut[]` | `@Default(<FoodItemOut>[]) List<FoodItemOut>` | batches, warnings |
| `string` enum | `PantryUnit` with custom `@JsonKey` | unit fields only |

---

## No Analog Found

| File | Role | Data Flow | Reason |
|---|---|---|---|
| N/A | — | — | All patterns covered by existing analogs |

The `PantryUnit` `@JsonKey` bridge helper (`_pantryUnitToJson`) is new but trivial — one line. No analog exists in the codebase yet; implement as specified in D-02.

---

## Metadata

**Analog search scope:** `lib/features/items/models/`, `lib/features/dashboard/models/`, `lib/core/pantry/`
**Files scanned:** 3 analog files + 1 TS DTO source
**Pattern extraction date:** 2026-05-21
