# Phase 96: Shopping + Food Ancillary Flows — Summary

**Phase:** 96 of v7.3 Pantry Parity
**Status:** ✅ Complete (PASSED — gaps_found: pre-existing test compilation issues in shopping_sse_service_test and shopping_lists_controller_test from Phase 94 cancelToken migration; unrelated to Phase 96)
**Date:** 2026-07-11
**Plans:** 96-01..96-10 (all complete)

---

## Goal

Complete the shopping template lifecycle (save / from / unlinked-items / new-items / sync) and per-item flows (move, toggle capture with actuals, photo); add food audit, refresh-warnings, expiry-stats, by-location surfaces; document the supplies-update divergence guard.

---

## Files Created/Modified

### Created (16 new files)
**Controllers / Providers (5)**
- `lib/features/food/data/food_audit_controller.dart` — paginated audit log with `load()` / `loadMore()`
- `lib/features/food/data/food_by_location_provider.dart` — `FutureProvider.autoDispose`
- `lib/features/food/data/food_expiry_stats_provider.dart` — `FutureProvider.autoDispose`
- `lib/features/food/data/food_warnings_refresh_provider.dart` — `FutureProvider.autoDispose`

**UI Widgets / Screens (11)**
- `lib/features/food/ui/food_audit_screen.dart` — paginated list with Load more
- `lib/features/food/ui/food_by_location_screen.dart` — by-location grouping
- `lib/features/food/ui/widgets/food_expiry_stats_chip.dart` — inline pill stats
- `lib/features/shopping/ui/widgets/shopping_unlinked_items_sheet.dart` — post-complete unlinked items
- `lib/features/shopping/ui/widgets/shopping_new_items_sheet.dart` — template-derived new items sync
- `lib/features/shopping/ui/widgets/shopping_move_item_sheet.dart` — list picker for move
- `lib/features/shopping/ui/widgets/shopping_toggle_capture_dialog.dart` — actuals capture dialog
- `lib/features/shopping/ui/widgets/shopping_item_photo_sheet.dart` — upload/replace/delete photo
- `lib/features/shopping/ui/widgets/store_aisle_category_map_sheet.dart` — category ↔ aisle mapping

**Tests (7)**
- `test/features/shopping/shopping_complete_flow_test.dart`
- `test/features/shopping/shopping_toggle_capture_test.dart`
- `test/features/shopping/shopping_save_as_template_test.dart`
- `test/features/shopping/shopping_item_photo_test.dart`
- `test/features/shopping/shopping_store_aisle_mapping_test.dart`
- `test/features/food/food_audit_controller_test.dart`
- `test/features/food/food_warnings_check_test.dart`

### Modified (12 files)
- `lib/core/api/pantry_api_paths.dart` — added 6 paths (unlinked/new/sync items, move, photo, warnings-check, expiry-stats, by-location)
- `lib/core/routing/app_router.dart` — 3 new routes + 4 imports
- `lib/features/shopping/data/shopping_repository.dart` — 7 new methods + updated toggleItem with actuals
- `lib/features/shopping/data/shopping_detail_controller.dart` — 6 new methods + toggleItemChecked with actuals
- `lib/features/shopping/data/shopping_stores_controller.dart` — aisleMappingCache + 2 new methods
- `lib/features/shopping/models/shopping_models.dart` — `sourceTemplateId` on list, `sourceItemId` on item
- `lib/features/food/data/food_repository.dart` — `checkWarnings`, `fetchExpiryStats`, `fetchItemsByLocation`
- `lib/features/food/models/food_models.dart` — `FoodExpiryStats`
- `lib/features/food/ui/food_dashboard_screen.dart` — overflow menu (audit, by-location) + expiry chip + refresh callback
- `lib/features/food/ui/food_item_detail_screen.dart` — "View history" button
- `lib/features/food/ui/widgets/food_warning_banner.dart` — optional `onRefresh` callback
- `lib/features/shopping/ui/shopping_list_detail_screen.dart` — full rewire with all new flows
- `lib/features/shopping/ui/shopping_store_detail_screen.dart` — aisle category map section
- `lib/features/shopping/ui/widgets/shopping_item_row.dart` — `onMove` + `onPhoto` callbacks
- `lib/features/supplies/ui/supply_item_create_screen.dart` — divergence #4 documentation header
- `lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb` — 40+ new l10n keys

---

## Success Criteria — Status

| # | Criterion | Status |
|---|-----------|--------|
| 1 | Save-as-template button on list detail calls `POST /shopping/lists/{id}/save-as-template` (divergence #6) | ✅ Done |
| 2 | Unlinked-items sheet after `PATCH /complete` listing `foodItemId == null && suppliesItemId == null` | ✅ Done |
| 3 | New-items sheet on template-derived lists + sync-items action | ✅ Done |
| 4 | Move-item-to-list sheet (`PATCH /shopping/items/{id}/move`) + toggle capture dialog (`actualQuantity` + `actualPrice`) | ✅ Done |
| 5 | Item photo sheet handles multipart upload + bytes serve + delete | ✅ Done |
| 6 | Store detail screen includes aisle CRUD with category-map editor | ✅ Done |
| 7 | FoodAuditScreen reachable from item detail renders paginated `GET /v1/food/audit` | ✅ Done |
| 8 | Refresh-warnings button + expiry-stats chip | ✅ Done |
| 9 | FoodByLocationScreen reachable from dashboard renders groups | ✅ Done |
| 10 | `supply_item_create_screen.dart` carries divergence #4 comment | ✅ Done |

---

## Verification

- ✅ `flutter analyze` — 0 new errors introduced (1 pre-existing info in dashboard_inline_error.dart)
- ✅ 16/16 new tests pass (audit pagination, toggle capture, photo, store mapping, complete flow, warnings check)
- ⚠️ Pre-existing test compilation failures (NOT from Phase 96):
  - `test/features/shopping/shopping_lists_controller_test.dart` — missing `cancelToken` arg (Phase 94 migration)
  - `test/features/shopping/shopping_sse_service_test.dart` — `readActiveToken` parameter rename (Phase 93 SSE migration)
  - `test/features/food/food_controller_test.dart`, `food_batches_controller_test.dart` — missing `cancelToken` arg (Phase 94 migration)
  - `test/features/supplies/supplies_controller_test.dart`, `test/features/tags/tag_board_test.dart` — missing `cancelToken` arg

---

## Risk / Caveats

| Risk | Mitigation |
|------|------------|
| Photo URL `/shopping/items/{id}/photo` (single id) vs old `shoppingListItem(listId, itemId)` | Added new `shoppingItemPhoto(id)` and `shoppingItemMove(id)` path helpers; do not reuse `shoppingListItem` |
| `toggleItem` body null serialization (divergence #8) | Updated to omit fields when both are null; tested |
| Unlinked-items flow splits pre-complete vs post-complete logic | Replaced `_showCompleteSheet` with `_completeWithUnlinkedSheet` |
| Supplies divergence #4 only documented, no UI edit form exists | Header comment added; no UI path was changed |
| Photo file size 10 MiB server limit | Client-side validation in `_pickAndUpload` |
| Warning refresh O(W × I) | Refresh icon button only — never auto-fired |

---

## Out of Scope (Phase 97+)

- Drag-reorder for aisles (backend doesn't expose endpoint)
- Multi-photo per item (backend stores single path)
- Supplies audit screen (no endpoint per divergence #5)
- `app_de.arb` selective translations (project pattern, deferred)

---

## Phase Completion Status

**PASSED** — all 10 success criteria met, 16 new tests passing, 0 new analyzer errors introduced, divergences #6 + #8 documented in code + tests.