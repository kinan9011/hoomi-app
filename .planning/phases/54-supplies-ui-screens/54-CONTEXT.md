# Phase 54 Context: Supplies UI Screens

## Domain
Supplies UI — 3 screens (list, detail, categories) + shared `PantryBatchCard`/`PantryBatchFormSheet` widgets. Mirrors Food UI (Phase 52) but simpler: no dashboard, no barcode, no consume/warnings/expiry.

## Decisions

### Shared Batch Widgets
- New shared widgets go in `lib/core/pantry/widgets/` (mirrors existing `lib/core/pantry/pantry_enums.dart`)
- `FoodBatchRow` stays as-is — no replacement/rename. `PantryBatchCard` is a NEW widget.
- `PantryBatchFormSheet` is a new add/edit batch sheet; does NOT replace `FoodConsumeSheet` (food-specific)
- No shared filter sheet — Supplies gets its own `SuppliesFilterSheet` (category, location differ)

**Shared widgets to create:**
- `lib/core/pantry/widgets/pantry_batch_card.dart` — shows batch quantity, notes, purchase date; edit/delete actions
- `lib/core/pantry/widgets/pantry_batch_form_sheet.dart` — add/edit batch modal (quantity, notes, purchase date)
- `lib/core/pantry/widgets/pantry_category_row.dart` — inline CRUD row for categories (reusable between Food categories and Supplies categories)

### Supplies List Screen
- No separate dashboard — list screen is the entry point for `/pantry/supplies`
- Restock quick-action: `Restock` icon button inside `SupplyItemCard` (same card as item actions in Food)
- Low-stock: badge/chip in warning color on item card
- Stats strip: compact 2-item strip at top (total items count + low-stock count)
- Filters: `SuppliesFilterSheet` bottom sheet (category, location, sort by name/quantity/last-restocked)

### Supplies Detail Screen
- Header: item name + current quantity prominently + low-stock warning chip if applicable
- Restock action: prominent button → opens `PantryBatchFormSheet` configured as "restock" (calls `restockItem`)
- Batch section: uses `PantryBatchCard` (shared) for each batch; edit calls `PantryBatchFormSheet`
- Category shown on detail (display-only, no picker on edit screen — edit via separate form)
- No consume, no warnings section, no price history, no barcode field

### Routes & Navigation
- List: `/pantry/supplies` — entry screen
- Detail: `/pantry/supplies/:id`
- Create: `/pantry/supplies/new`
- Categories: `/pantry/supplies/categories` — pushed from list AppBar action

**Router wiring:** Add routes to `app_router.dart` — follow exact Food route pattern.

## Code Context

### Files to mirror from Food (Phase 52)
- `food_items_list_screen.dart` → `supplies_list_screen.dart`
- `food_item_detail_screen.dart` → `supply_item_detail_screen.dart`
- `food_categories_screen.dart` → `supplies_categories_screen.dart`
- `food_item_create_screen.dart` → `supply_item_create_screen.dart`
- `food_item_card.dart` → `supply_item_card.dart`
- `food_filter_sheet.dart` → `supplies_filter_sheet.dart`
- `food_category_picker_sheet.dart` → `supplies_category_picker_sheet.dart`

### Drop from Food (Supplies doesn't need)
- `food_dashboard_screen.dart` — no dashboard
- `food_barcode_scan_screen.dart` — no barcode
- `food_barcode_field.dart` — no barcode
- `food_consume_sheet.dart` — replaced by `PantryBatchFormSheet` for restock
- `food_warning_banner.dart` — no warnings
- `food_expiry_alert_row.dart` — no expiry
- `food_price_history_section.dart` — no price history
- `food_recent_items_section.dart` — no dashboard
- `food_stats_grid.dart` — replaced by compact 2-stat strip widget

### Established patterns (from Phase 52)
- Colors: `Theme.of(context).extension<HoomiColors>()!`
- Spacing: `HoomiSpacing.sm/md/lg/xl`
- Typography: `Theme.of(context).extension<HoomiTypography>()!`
- State widgets: `ConsumerStatefulWidget` (list, create), `ConsumerWidget` (detail, categories)
- Loading/error/empty: `LoadingView`, `ErrorView`, `EmptyStateView` from core/widgets
- Provider access: `ref.watch(suppliesControllerProvider)` + `ref.read(suppliesControllerProvider.notifier)`
- Detail provider: `ref.watch(suppliesDetailControllerProvider(itemId))`
- mounted check: use `mounted` (State.mounted) not `context.mounted` after async gaps
- clearFeedback() before Navigator.pop() to prevent stale state on re-open

### L10n
- Add supplies-specific keys to `lib/l10n/app_en.arb` (and matching files)
- Key prefix: `pantrySupplies*`

### Target file locations
```
lib/features/supplies/ui/
  supplies_list_screen.dart
  supply_item_detail_screen.dart
  supply_item_create_screen.dart
  supplies_categories_screen.dart
  widgets/
    supply_item_card.dart
    supplies_filter_sheet.dart
    supplies_category_picker_sheet.dart
    supplies_stats_strip.dart
lib/core/pantry/widgets/
  pantry_batch_card.dart
  pantry_batch_form_sheet.dart
  pantry_category_row.dart
```

## Specifics
- `SupplyItemCard` must show: name, category badge, quantity + unit, low-stock chip, restock button
- `SuppliesStatsStrip` shows: total items count + low-stock count (2 chips, horizontal)
- `SupplyItemDetailScreen` restock button calls `ref.read(suppliesDetailControllerProvider(id).notifier).restockItem(request)`
- Create form fields: name, description, category picker, location picker, unit, lowStockThreshold, notes, icon/imageURL (optional)
- Categories screen: inline CRUD (same pattern as FoodCategoriesScreen) using shared `PantryBatchCard` not needed here — uses `SupplyCategoryRow` which mirrors `FoodCategoryRow`

## Deferred
- Shared `PantryBatchCard` will be used by Food Detail in a future cleanup phase (not in Phase 54)
- Shopping/Recipe UI → Phases 57, 60
