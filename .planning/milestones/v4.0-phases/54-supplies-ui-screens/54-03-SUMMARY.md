---
phase: 54-supplies-ui-screens
plan: "03"
subsystem: pantry/supplies-ui
tags: [ui, supplies, detail, create, riverpod, flutter]
dependency_graph:
  requires:
    - "54-01 (PantryBatchCard, PantryBatchFormSheet, l10n keys)"
    - "lib/features/supplies/data/supplies_detail_controller.dart"
    - "lib/features/supplies/data/supplies_controller.dart"
    - "lib/features/supplies/data/supplies_categories_controller.dart"
    - "lib/features/supplies/models/supplies_models.dart"
    - "lib/core/widgets/confirm_delete_sheet.dart"
    - "lib/core/widgets/section_header.dart"
  provides:
    - "SupplyItemDetailScreen — item header + batch list + restock/edit/delete flows"
    - "SupplyItemCreateScreen — create form with category picker, unit, lowStockThreshold"
    - "SuppliesCategoryPickerSheet stub (functional) — required by create screen import"
  affects:
    - "Plans 54-04+ (router wiring for these screens)"
tech_stack:
  added: []
  patterns:
    - "ConsumerWidget (SupplyItemDetailScreen) — detail screen pattern"
    - "ConsumerStatefulWidget (SupplyItemCreateScreen) — create form pattern"
    - "Private ConsumerWidget wrappers (_RestockSheetWrapper, _EditBatchSheetWrapper) — bottom sheet Riverpod access without ProviderScope.parent"
    - "ref.listen on mutation status — delete navigation, no double-pop"
    - ".then() fire-and-forget after ConfirmDeleteSheet onConfirm (VoidCallback constraint)"
key_files:
  created:
    - lib/features/supplies/ui/supply_item_detail_screen.dart
    - lib/features/supplies/ui/supply_item_create_screen.dart
    - lib/features/supplies/ui/widgets/supplies_category_picker_sheet.dart
  modified: []
decisions:
  - "Private ConsumerWidget wrappers instead of ProviderScope(parent:) — ProviderScope.parent is deprecated in Riverpod 2.6; ConsumerWidget in bottom sheet builder context has natural access to parent ProviderContainer"
  - "SupplyItemBatchUpdate fields batchNumber/lotNumber/manufacturer default to empty string — PantryBatchFormSheet only captures quantity, notes, purchaseDate (same simplification as addBatch)"
  - "Initial stock ExpansionTile data is NOT sent in create request — Supplies backend does not support firstBatch on create; documented with comment in _doSubmit"
  - "SuppliesCategoryPickerSheet stub created as Rule 3 blocker fix — 54-02 parallel plan not yet merged; stub is functional (watches suppliesCategoriesControllerProvider, renders category list)"
  - "Location field shown as disabled InputDecorator (no picker) — no location list provider for create; _selectedLocationId stays null pending future plan"
metrics:
  duration: "~20 minutes"
  completed: "2026-05-21"
  tasks_completed: 2
  tasks_total: 2
  files_created: 3
  files_modified: 0
---

# Phase 54 Plan 03: Supply item detail + create screens Summary

SupplyItemDetailScreen (header card + batch list with PantryBatchCard/PantryBatchFormSheet) and SupplyItemCreateScreen (create form with category picker, unit dropdown, lowStockThreshold) — both compile clean with zero errors.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Create SupplyItemDetailScreen | 112253a | lib/features/supplies/ui/supply_item_detail_screen.dart, lib/features/supplies/ui/widgets/supplies_category_picker_sheet.dart |
| 2 | Create SupplyItemCreateScreen | 032b86b | lib/features/supplies/ui/supply_item_create_screen.dart |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] ProviderScope.parent deprecated in Riverpod 2.6**

- **Found during:** Task 1 verification (dart analyze)
- **Issue:** Plan spec used `ProviderScope(parent: ProviderScope.containerOf(context), child: ...)` wrapping for bottom sheet ConsumerWidget wrappers. This triggers `deprecated_member_use` info for `parent` parameter.
- **Fix:** Removed `ProviderScope` wrapper entirely. ConsumerWidget subclasses placed directly in the bottom sheet builder get natural access to the parent ProviderContainer through Flutter's widget tree (same pattern used in `_AddBatchSheet` in food_item_detail_screen.dart). Zero info for this in final analyze.
- **Files modified:** supply_item_detail_screen.dart

**2. [Rule 3 - Blocking] SuppliesCategoryPickerSheet missing (54-02 not yet merged)**

- **Found during:** Task 2 planning — create screen imports `supplies_category_picker_sheet.dart`
- **Issue:** Plan 54-02 runs in parallel and was not yet merged. The import would cause `dart analyze` to fail with a missing file error.
- **Fix:** Created a functional `SuppliesCategoryPickerSheet` widget at `lib/features/supplies/ui/widgets/supplies_category_picker_sheet.dart`. Implementation mirrors `FoodCategoryPickerSheet`, uses `suppliesCategoriesControllerProvider`. When 54-02 merges, its version will either match or can be reconciled.
- **Files created:** lib/features/supplies/ui/widgets/supplies_category_picker_sheet.dart

## Known Stubs

**Location picker field (supply_item_create_screen.dart)**

- File: `lib/features/supplies/ui/supply_item_create_screen.dart`
- Lines: ~113-127 (InputDecorator showing "None" for location)
- Reason: No location list provider exists for the create screen; `_selectedLocationId` stays null. This matches the plan spec which explicitly calls this out as intentional ("show a disabled InkWell") and defers a real picker to a future plan.
- Impact: Location is always sent as `null` in `SupplyItemCreate.locationId` — backend accepts null (optional field).

**Initial stock ExpansionTile fields not submitted (supply_item_create_screen.dart)**

- File: `lib/features/supplies/ui/supply_item_create_screen.dart`
- Comment in `_doSubmit` documents this explicitly.
- Reason: Supplies backend does not support `firstBatch` on create (unlike Food). UI shows the fields per UI-SPEC but data is not sent. User is expected to add stock from the detail screen after creation.

## Threat Mitigations Applied

| Threat | Status |
|--------|--------|
| T-54-03-A: name field tampering | Mitigated — validator: null/empty check before createItem() |
| T-54-03-B: lowStockThreshold tampering | Mitigated — int.tryParse with fallback 0 |
| T-54-03-C: deleteItem() no undo | Mitigated — ConfirmDeleteSheet requires explicit user confirmation |
| T-54-03-D: restockItem/addBatch quantity | Mitigated — PantryBatchFormSheet validates qty > 0 (Plan 54-01) |

## Verification Results

- `dart analyze lib/features/supplies/ui/supply_item_detail_screen.dart` — 0 errors, 0 warnings
- `dart analyze lib/features/supplies/ui/supply_item_create_screen.dart` — 0 errors, 0 warnings (1 info: pre-existing DropdownButtonFormField.value deprecation, same in food_item_create_screen.dart)
- `grep -c "class SupplyItemDetailScreen"` → 1
- `grep -c "PantryBatchCard"` → 1
- `grep -c "PantryBatchFormSheet"` → 2
- `grep -c "class SupplyItemCreateScreen"` → 1
- `grep -c "createItem"` → 1

## Threat Flags

None — no new network endpoints, auth paths, or schema changes introduced. All mutations go through existing controller methods.

## Self-Check: PASSED

- lib/features/supplies/ui/supply_item_detail_screen.dart: FOUND
- lib/features/supplies/ui/supply_item_create_screen.dart: FOUND
- lib/features/supplies/ui/widgets/supplies_category_picker_sheet.dart: FOUND
- Commits 112253a, 032b86b: present in git log
