---
phase: 55-shopping-models
plan: "02"
subsystem: shopping-models
tags: [freezed, models, codegen, shopping]
dependency_graph:
  requires:
    - 55-01  # ShoppingItemStatus + ShoppingSSEEventType enums in pantry_enums.dart
  provides:
    - lib/features/shopping/models/shopping_models.dart
    - lib/features/shopping/models/shopping_models.freezed.dart
    - lib/features/shopping/models/shopping_models.g.dart
  affects:
    - Phase 56 (ShoppingRepository) — imports all models
    - Phase 57 (Shopping UI) — reads models via controllers
tech_stack:
  added: []
  patterns:
    - Freezed v2 with json_serializable
    - nullable enum JsonKey helpers (_nullable*FromJson/*ToJson pattern)
    - explicitToJson: true on factories with nested Freezed objects
key_files:
  created:
    - lib/features/shopping/models/shopping_models.dart
    - lib/features/shopping/models/shopping_models.freezed.dart
    - lib/features/shopping/models/shopping_models.g.dart
  modified: []
decisions:
  - "Used _nullableShoppingListStatusFromJson/ToJson, _nullableShoppingItemStatusFromJson/ToJson, _nullablePantryUnitFromJson/ToJson for nullable enum fields — json_serializable requires the toJson function argument type to match the field type exactly (nullable vs non-nullable)"
metrics:
  duration: ~15m
  completed: 2026-05-21
  tasks_completed: 2
  files_created: 3
---

# Phase 55 Plan 02: Shopping Models — 26 Freezed Classes + Codegen Summary

All 26 Freezed shopping domain models generated with zero dart analyze errors and successful build_runner codegen.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Create shopping_models.dart with all 26 Freezed classes | 951ab38 | lib/features/shopping/models/shopping_models.dart |
| 2 | Run build_runner and verify generated files | 951ab38 | shopping_models.freezed.dart, shopping_models.g.dart |

## Classes Created (26 total)

**Store + Aisle (8):** StoreCreate, StoreUpdate, StoreOut, AisleCreate, AisleUpdate, AisleOut, AisleCategoryEntry, StoreCategoryMapping

**Shopping List (5):** ShoppingListCreate, ShoppingListUpdate, ShoppingListOut, ShoppingListPaginatedResult, ShoppingListQuery

**Shopping Item (3):** ShoppingItemCreate, ShoppingItemUpdate, ShoppingItemOut

**Template (3):** ShoppingTemplateCreate, ShoppingTemplateUpdate, ShoppingTemplateOut

**Trip Mode (3):** ShoppingTripItem, ShoppingTripGroup, ShoppingTripOut

**Analytics (8):** SpendingByCategory, SpendingByMonth, ShoppingSpendingAnalytics, FrequentItem, ShoppingFrequencyAnalytics, SeasonalSuggestion, ShoppingSeasonalSuggestions, ShoppingAnalyticsOut

**SSE (1):** ShoppingSSEEvent

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Added nullable enum JsonKey helpers for nullable fields**
- **Found during:** Task 2 (build_runner run)
- **Issue:** json_serializable rejects `toJson` with non-nullable argument type when field is nullable. `ShoppingListUpdate.status`, `ShoppingListQuery.status`, `ShoppingItemUpdate.unit` and `ShoppingItemUpdate.status` all use nullable types but the plan spec pointed to non-nullable toJson helpers.
- **Fix:** Added `_nullableShoppingListStatusFromJson/ToJson`, `_nullableShoppingItemStatusFromJson/ToJson`, `_nullablePantryUnitFromJson/ToJson` helpers and updated the relevant `@JsonKey` annotations.
- **Files modified:** lib/features/shopping/models/shopping_models.dart
- **Commit:** 951ab38

## Verification Results

- `dart analyze lib/features/shopping/` — No issues found
- `shopping_models.freezed.dart` — generated (9000+ lines)
- `shopping_models.g.dart` — generated with all fromJson/toJson methods
- `ShoppingListQuery.toQueryParameters()` — compiles and callable
- `ShoppingListStatus` NOT defined in shopping_models.dart (imported from pantry_enums.dart)
- `linkedFoodItemId` / `linkedSupplyItemId` present on ShoppingItemCreate, ShoppingItemUpdate, ShoppingItemOut

## Self-Check: PASSED

- `lib/features/shopping/models/shopping_models.dart` — EXISTS
- `lib/features/shopping/models/shopping_models.freezed.dart` — EXISTS
- `lib/features/shopping/models/shopping_models.g.dart` — EXISTS
- Commit `951ab38` — FOUND
