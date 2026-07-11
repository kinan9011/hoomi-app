---
phase: 57-shopping-ui-screens
plan: "05"
subsystem: shopping
tags: [stores, aisles, crud, ui]
key-files:
  created:
    - lib/features/shopping/ui/widgets/shopping_store_card.dart
    - lib/features/shopping/ui/widgets/shopping_store_header_card.dart
    - lib/features/shopping/ui/widgets/shopping_aisle_row.dart
    - lib/features/shopping/ui/shopping_stores_screen.dart
    - lib/features/shopping/ui/shopping_store_detail_screen.dart
decisions:
  - Adapted to actual StoreOut model (address/notes required, no color/logoUrl/aisles list)
  - Aisles loaded from aislesCache via loadAisles(storeId) on detail screen init
  - StoreCreate/StoreUpdate include address+notes (required by freezed model)
  - AisleCreate/AisleUpdate use order field (not sortOrder as plan stated)
  - ShoppingMutationStatus imported from shopping_lists_controller (re-exported by stores controller)
  - SectionHeader only accepts actionLabel (String) — used Row+IconButton for aisle section header
metrics:
  completed: "2026-05-21"
  tasks: 3
  files: 5
---

# Phase 57 Plan 05: ShoppingStoresScreen + ShoppingStoreDetailScreen + store widgets Summary

Stores management screens with full aisle CRUD, adapted to actual model shape.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Widget files | 2cfefd6 | shopping_store_card.dart, shopping_store_header_card.dart, shopping_aisle_row.dart |
| 2 | ShoppingStoresScreen | 20519d3 | shopping_stores_screen.dart |
| 3 | ShoppingStoreDetailScreen | abe0e7f | shopping_store_detail_screen.dart |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Model mismatch — actual StoreOut/AisleOut differ from plan spec**
- **Found during:** Task 1
- **Issue:** Plan spec shows StoreOut with color/logoUrl/aisles fields, AisleOut with sortOrder/categories — actual freezed models have address/notes (required), aisleCount (nullable int), and AisleOut has order (not sortOrder), no categories
- **Fix:** Used actual model fields throughout; ShoppingStoreCard uses aisleCount, ShoppingStoreHeaderCard accepts optional aisleCount parameter, AisleRow shows order not categories count
- **Files modified:** All 5 files

**2. [Rule 1 - Bug] ShoppingMutationStatus not exported from stores controller**
- **Found during:** Task 2/3
- **Issue:** Plan references ShoppingMutationStatus as if it's in the stores controller file — it's imported there from shopping_lists_controller via show clause
- **Fix:** Added `import 'shopping_lists_controller.dart' show ShoppingMutationStatus'` to both screen files

**3. [Rule 2 - Missing] SectionHeader does not accept widget action**
- **Found during:** Task 3
- **Issue:** Plan says `SectionHeader(action: IconButton(...))` — actual SectionHeader only has actionLabel (String) and onAction (VoidCallback)
- **Fix:** Used Row with Expanded(SectionHeader) + IconButton for the Aisles header

## Known Stubs

None — all CRUD operations wired to real controller methods.

## Self-Check: PASSED

- All 5 files exist
- 0 flutter analyze errors on all files
- Commits: 2cfefd6, 20519d3, abe0e7f
