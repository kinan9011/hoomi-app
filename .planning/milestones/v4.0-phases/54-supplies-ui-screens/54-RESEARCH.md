# Phase 54: Supplies UI Screens — Research

**Researched:** 2026-05-21
**Domain:** Flutter / Riverpod / GoRouter — pantry supplies feature UI
**Confidence:** HIGH (all findings from direct codebase inspection)

---

## User Constraints (from CONTEXT.md)

### Locked Decisions
- No separate dashboard — `SuppliesListScreen` is the entry point at `/pantry/supplies`
- List screen shows: stats strip (2 chips) + search bar + filter sheet + paginated list with restock quick-action
- Detail screen: header card + restock button + batch list using `PantryBatchCard` (shared)
- No consume, no barcode, no price history, no warnings section, no expiry chip (supplies don't expire)
- Shared widgets: `PantryBatchCard`, `PantryBatchFormSheet` → `lib/core/pantry/widgets/`
- `SupplyCategoryRow` mirrors `FoodCategoryRow` (supplies-specific, not shared)
- Routes at `/pantry/supplies`, `/pantry/supplies/new`, `/pantry/supplies/categories`, `/pantry/supplies/:id`
- L10n all strings
- Follow Food Phase 52 patterns exactly

### Claude's Discretion
- Widget decomposition within screens
- Batch form sheet fields subset (simpler than Food — no lot/manufacturer/batch-number/expiry for restock)
- Low-stock chip color choice (UI-SPEC: `colors.warning`)

---

## Phase Requirements

| ID | Requirement | Screen |
|----|-------------|--------|
| SUPP-01 | Browse supplies with pagination and category filters | SuppliesListScreen |
| SUPP-02 | Create/edit/delete supplies items (name, desc, category, location, unit, threshold, notes) | SupplyItemCreateScreen, SupplyItemDetailScreen |
| SUPP-03 | Restock supplies items and CRUD batches per item | SupplyItemDetailScreen + PantryBatchFormSheet |
| SUPP-04 | CRUD supplies categories with item counts | SuppliesCategoriesScreen |

---

## Summary

Phase 54 builds all Supplies UI screens by closely mirroring the Food UI from Phase 52. The entire data layer is complete and verified:
- `SuppliesController` (list + pagination + filters)
- `SuppliesDetailController` (detail + delete + restock + batch CRUD)
- `SuppliesCategoriesController` (CRUD + load/retry)
- `SuppliesStatsProvider` (FutureProvider.autoDispose)

**Router stubs already registered** — all 4 supplies routes exist in `app_router.dart` as `_buildPlaceholderScreen`. Only builder lambdas need replacement. Route constants (`AppRoutes.pantrySupplies`, `pantrySuppliesNew`, `pantrySuppliesCategories`, `pantrySuppliesDetail()`) already defined.

**L10n gap**: Only 6 supplies l10n keys exist (`suppliesModule`, `suppliesModuleDescription`, `suppliesItemsTitle`, `suppliesCategoriesTitle`, `suppliesAddItem`, `suppliesRestockAction`). Need ~40 more, mirroring food's key structure.

**Critical architectural finding**: Phase 54 introduces shared pantry batch widgets. `FoodBatchRow` (food-specific, has consume action + expiry) does NOT become the shared widget. Instead, create new shared `PantryBatchCard` in `lib/core/pantry/widgets/` that fits both food and supplies use cases (shows quantity, batch label, optional price, edit button — no consume for supplies). The detail screen for food can optionally adopt it, but the primary scope is creating it and using it in Supplies. Food refactor to use shared widgets is deferred per CONTEXT.md.

---

## Architectural Responsibility Map

| Capability | Primary | Secondary | Rationale |
|------------|---------|-----------|-----------|
| Supplies list + pagination | `SuppliesController` | `SuppliesListScreen` | loadMore/hasMore/applyFilters in controller |
| Stats strip | `suppliesStatsProvider` | `SuppliesStatsStrip` | FutureProvider.autoDispose; watch in screen |
| Local search filter | `SuppliesListScreen` | `SuppliesController` | `SupplyItemQuery.search` exists; use server-side via `applyFilters` |
| Item detail + batch CRUD | `SuppliesDetailController` | `SupplyItemDetailScreen` | All mutations via controller |
| Restock | `SuppliesDetailController.restockItem` | `PantryBatchFormSheet` configured as restock mode |  |
| Category CRUD | `SuppliesCategoriesController` | `SuppliesCategoriesScreen` | create/update/delete in controller |
| Shared batch card | `lib/core/pantry/widgets/pantry_batch_card.dart` | Food + Supplies detail screens | Shared to satisfy SC-3 |

---

## Key Codebase Findings

### Controllers & State
- `suppliesControllerProvider` → `StateNotifierProvider<SuppliesController, SuppliesState>`
  - State: `items`, `total`, `query` (SupplyItemQuery), `status` (SuppliesStatus), `hasMore`, `isLoadingMore`, `appendError`
  - Methods: `load()`, `retry()`, `refresh()`, `loadMore()`, `applyFilters({categoryId, locationId, search})`
- `suppliesDetailControllerProvider(itemId)` → family provider
  - State: `detail` (SupplyItemOut?), `status`, `isRefreshing`, `deleteStatus`, `batchStatus`, `restockStatus`
  - Methods: `load()`, `refresh()`, `deleteItem()`, `restockItem(SupplyRestockRequest)`, `addBatch()`, `updateBatch()`, `deleteBatch()`, `clearDeleteFeedback()`, `clearRestockFeedback()`, `clearBatchFeedback()`
- `suppliesCategoriesControllerProvider` → standard StateNotifierProvider
  - Methods: `load()`, `retry()`, `createCategory()`, `updateCategory()`, `deleteCategory()`, `clearMutationFeedback()`
- `suppliesStatsProvider` → FutureProvider.autoDispose<SupplyStats>

### Models
- **SupplyItemOut**: `id`, `name`, `description`, `quantity` (num), `unit` (PantryUnit), `lowStockThreshold` (int), `notes`, `icon`, `imageURL`, `category?` (SupplyCategoryOut), `location?` (SupplyLocationSummary), `batches` (List<SupplyItemBatchOut>), `createdAt?`, `updatedAt?`
- **SupplyItemBatchOut**: `id`, `quantity`, `price?`, `purchaseDate?`, `notes`, `batchNumber`, `lotNumber`, `manufacturer`, `expiryDate?` (skip expiry display for supplies), `createdAt?`
- **SupplyItemCreate**: name, description, categoryId?, locationId?, unit (PantryUnit), lowStockThreshold (int), notes, icon (empty string default), imageURL (empty string default)
- **SupplyItemBatchCreate**: quantity (num), price?, purchaseDate?, notes, batchNumber, lotNumber, manufacturer, expiryDate?
- **SupplyRestockRequest**: quantity (num, required), notes (required), purchaseDate?
- **SupplyCategoryOut**: id, name, description, itemCount (int)
- **SupplyItemQuery**: categoryId?, locationId?, search?, page?, pageSize?

### Low-stock chip computation
No `isLowStock` boolean on `SupplyItemOut`. Compute in UI: `item.quantity < item.lowStockThreshold` → show chip with `colors.warning` background.

### Router (app_router.dart lines 297–305)
```dart
path: 'supplies',
builder: (c, s) => _buildPlaceholderScreen(c, AppRoutes.pantrySupplies),  // → SuppliesListScreen
routes: [
  GoRoute(path: 'new', builder: ...), // → SupplyItemCreateScreen
  GoRoute(path: 'categories', builder: ...), // → SuppliesCategoriesScreen
  GoRoute(path: ':id', builder: ...), // → SupplyItemDetailScreen(itemId: s.pathParameters['id']!)
    routes: [GoRoute(path: 'batches', ...)]  // keep placeholder
]
```

### L10n (app_en.arb)
Existing supplies keys (line 1685–1690): only 6 keys. Need to add:
- Loading/error/empty states for list, detail, categories
- Create/edit form labels
- Batch section labels
- Filter sheet labels
- Restock sheet labels
- Delete confirmation strings
- Stats strip labels

### Files to Create
**Shared pantry (lib/core/pantry/widgets/):**
- `pantry_batch_card.dart` — new shared widget replacing FoodBatchRow concept; shows batchNumber/label, quantity+unit, optional price, edit action (no consume)
- `pantry_batch_form_sheet.dart` — shared bottom sheet for add/edit batch AND restock operations (mode-driven)

**Supplies screens (lib/features/supplies/ui/):**
- `supplies_list_screen.dart` — mirrors FoodItemsListScreen + stats strip
- `supply_item_detail_screen.dart` — mirrors FoodItemDetailScreen minus consume/price-history/warnings
- `supply_item_create_screen.dart` — mirrors FoodItemCreateScreen minus barcode/batch-fields
- `supplies_categories_screen.dart` — mirrors FoodCategoriesScreen exactly (different controller/models)

**Supplies widgets (lib/features/supplies/ui/widgets/):**
- `supply_item_card.dart` — mirrors FoodItemCard; adds low-stock chip; removes expiry chip
- `supplies_stats_strip.dart` — horizontal 2-chip strip (total items + low-stock count)
- `supplies_filter_sheet.dart` — mirrors FoodFilterSheet; has category + lowStock filters (no expired/expiringSoon)
- `supplies_category_picker_sheet.dart` — mirrors FoodCategoryPickerSheet (uses suppliesCategoriesControllerProvider)
- `supply_category_row.dart` — mirrors FoodCategoryRow (uses SupplyCategoryOut)

### Pattern for PantryBatchFormSheet
Two modes:
1. **add_batch** — fields: quantity, price?, purchaseDate?, notes, batchNumber, lotNumber, manufacturer
2. **restock** — fields: quantity (required), notes, purchaseDate?

Mode-driven via enum param. On submit, calls either `addBatch()` / `updateBatch()` or `restockItem()` via callback passed in.

### Key Difference: SupplyItemCreate fields vs FoodItemCreate
- Supplies create: name, description, categoryId?, locationId?, unit (dropdown), lowStockThreshold (int field), notes, icon (optional text), imageURL (optional text)
- No barcode, no firstBatch section (batches added separately from detail screen)
- `lowStockThreshold` → integer input field with `TextInputType.number`

### Supplies Stats
`suppliesStatsProvider` returns `SupplyStats`. Need to check what fields `SupplyStats` has — likely `totalItems`, `lowStockCount`. Display in `SuppliesStatsStrip` as 2 chips.

---

## Primary Recommendation

Mirror Food Phase 52 structure strictly. Plan in 4 sub-plans:

**Plan 54-01:** Shared pantry batch widgets + l10n foundation
- Create `lib/core/pantry/widgets/pantry_batch_card.dart`
- Create `lib/core/pantry/widgets/pantry_batch_form_sheet.dart`
- Add all supplies l10n keys to `app_en.arb`
- Run `flutter gen-l10n`

**Plan 54-02:** SuppliesListScreen + list widgets
- `supply_item_card.dart` (low-stock chip, restock button)
- `supplies_stats_strip.dart`
- `supplies_filter_sheet.dart` (category + lowStock only)
- `supplies_category_picker_sheet.dart`
- `supplies_list_screen.dart` (ConsumerStatefulWidget, mirrors FoodItemsListScreen)

**Plan 54-03:** SupplyItemDetailScreen + SupplyItemCreateScreen
- `supply_item_detail_screen.dart` (no consume/price-history; uses PantryBatchCard + PantryBatchFormSheet)
- `supply_item_create_screen.dart` (no barcode/batch-section; has lowStockThreshold field)

**Plan 54-04:** SuppliesCategoriesScreen + router wiring
- `supply_category_row.dart`
- `supplies_categories_screen.dart`
- Wire 4 routes in `app_router.dart` (replace _buildPlaceholderScreen)
- `flutter analyze` pass
