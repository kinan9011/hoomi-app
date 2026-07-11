# Phase 50: Food Models - Context

**Gathered:** 2026-05-21
**Status:** Ready for planning

<domain>
## Phase Boundary

Define all Freezed data models for the Food domain in a single file at
`lib/features/food/models/food_models.dart`. Models must match the backend
TypeScript DTOs exactly. Run `build_runner` to generate `.freezed.dart` and
`.g.dart`. No UI, no repositories, no controllers in this phase.

Models to implement (from backend `food.ts`):
- `FoodCategoryCreate`, `FoodCategoryUpdate`, `FoodCategoryOut`
- `FoodItemCreate`, `FoodItemUpdate`, `FoodItemOut`
- `FoodItemBatchCreate`, `FoodItemBatchUpdate`, `FoodItemBatchOut`
- `FoodItemQuery`, `FoodItemPaginatedResult`
- `ConsumeRequest`
- `FoodWarningOut`
- `FoodStats`, `LocationCount`
- `FoodAuditLogOut`, `FoodAuditLogPaginatedResult`, `FoodAuditLogQuery`
- `BarcodeSearchResult` (barcode endpoint response — infer from API path if no explicit TS type)

</domain>

<decisions>
## Implementation Decisions

### File Organization
- **D-01:** Single file — `lib/features/food/models/food_models.dart` with all ~18 models. Follows established pattern (`item_models.dart`, `dashboard_models.dart`). One `build_runner` pass.

### Unit Field Typing
- **D-02:** Use `PantryUnit` enum for all `unit` fields on `FoodItemOut`, `FoodItemCreate`, `FoodItemUpdate`, `FoodItemBatchOut`, etc. Apply `@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)` with a private helper `String _pantryUnitToJson(PantryUnit u) => u.toJson()`.

### Claude's Discretion
- DateTime fields: all `expiryDate`, `purchaseDate`, `consumedAt`, `createdAt`, `updatedAt` → `DateTime` / `DateTime?` with standard Freezed serialization (matches `item_models.dart` pattern including `_nullableDateTimeFromJson` helper if needed)
- `firedReminders` on `FoodItemOut`: `@Default([]) List<int>` — optional array of fired reminder day-thresholds
- `FoodItemOut.quantity`, `FoodItemBatchOut.quantity`: `num` to allow both int and decimal values from backend
- `FoodItemOut.price`, `FoodItemBatchOut.price`: `num?` (nullable — not all items have a price)
- `FoodStats.stockValue`, `FoodStats.healthScore`: `num` for decimal values
- `FoodItemOut.category`, `FoodItemOut.location`, `FoodItemOut.warnings`, `FoodItemOut.batches`: all nullable (`?`) — backend sends them only on detail endpoints
- `LocationSummary` for food context: reuse or mirror the pattern from `item_models.dart` (`ItemLocationSummary`) — create `FoodLocationSummary` with `id`, `name`, `description`, `createdAt`, `updatedAt` matching the backend `LocationSummary` TS type
- `FoodItemQuery` maps to query parameters (no `fromJson` needed, just plain fields for building request params)
- `FoodAuditLogQuery` similarly — query param holder, no `fromJson`

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Backend DTO Source of Truth
- `../Hoomi-Test/hoomi/frontend/lib/api/types/food.ts` — Full TypeScript interface definitions for all food domain models. Field names, types, and optionality come from here.
- `../Hoomi-Test/hoomi/modules/pantry/frontend/types/food.ts` — Module-level food types (identical content — cross-check if discrepancies found)

### Existing Model Patterns
- `lib/features/items/models/item_models.dart` — Primary pattern reference: Freezed syntax, `_nullableDateTimeFromJson` helper, `@JsonKey` usage, nullable field conventions
- `lib/features/dashboard/models/dashboard_models.dart` — Secondary pattern: paginated result models, summary models

### Shared Pantry Infrastructure (Phase 49 outputs)
- `lib/core/pantry/pantry_enums.dart` — `PantryUnit` enum with `toJson()`/`fromJson()` — MUST use for all `unit` fields
- `lib/core/api/pantry_api_paths.dart` — Food endpoint paths (reference for naming consistency, not needed in models)

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/features/items/models/item_models.dart` — `_nullableDateTimeFromJson` / `_nullableDateTimeToJson` helpers: copy pattern for all nullable DateTime fields in food models
- `lib/core/pantry/pantry_enums.dart` — `PantryUnit.fromJson(String)` static method: use as `@JsonKey(fromJson: PantryUnit.fromJson)`
- `lib/features/items/models/item_models.dart` — `_nullableNumFromJson` / `_nullableNumToJson` helpers: use for `price` and other nullable `num` fields

### Established Patterns
- File header: `// ignore_for_file: invalid_annotation_target`
- Part directives: `part 'food_models.freezed.dart'; part 'food_models.g.dart';`
- Import: `import 'package:freezed_annotation/freezed_annotation.dart';`
- Also import `lib/core/pantry/pantry_enums.dart` for `PantryUnit`
- All models: `@freezed class X with _$X { const factory X({...}) = _X; factory X.fromJson(Map<String, dynamic> json) => _$XFromJson(json); }`
- Query models (`FoodItemQuery`, `FoodAuditLogQuery`): include `fromJson` for consistency but primarily constructed in code

### Integration Points
- `lib/features/food/` — create `models/` subdirectory (feature directory likely doesn't exist yet; create it)
- Phase 51 (Food Repository) consumes these models — must compile cleanly before Phase 51 can proceed
- `PantryUnit` imported from `lib/core/pantry/pantry_enums.dart`

</code_context>

<specifics>
## Specific Ideas

No specific requirements — open to standard approaches within the decisions above.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>

---

*Phase: 50-Food Models*
*Context gathered: 2026-05-21*
