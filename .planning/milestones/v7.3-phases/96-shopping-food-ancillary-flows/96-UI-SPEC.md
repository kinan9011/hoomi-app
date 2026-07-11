# Phase 96: Shopping + Food Ancillary Flows — UI Design Contract

**Phase:** 96 of v7.3 Pantry Parity
**Status:** Approved (autonomous — no UI-researcher subagent available; defaults applied from CONTEXT.md and existing widget patterns from Phases 94-95)
**Date:** 2026-07-11

---

## Purpose

Lock the visual + interaction contracts for the shopping template lifecycle (save / from / unlinked / new / sync), per-item flows (move / toggle capture / photo), store aisle editor (categories map), and food ancillary surfaces (audit, refresh-warnings, expiry-stats, by-location). Document the supplies-update divergence guard.

---

## 1. Existing System Tokens (locked — reuse, do not redefine)

All spacing/typography/color come from existing Hoomi design tokens. No new tokens.

### Spacing (`HoomiSpacing`)
- `xs` 4, `sm` 8, `md` 12, `lg` 16, `xl` 24, `xxl` 32

### Typography (Material TextTheme)
- `titleLarge` (22/w700) — page titles, sheet titles
- `titleMedium` (16/w700) — section titles, card titles
- `bodyLarge` (16/w400) — body content
- `bodyMedium` (14/w400) — secondary body
- `bodySmall` (12.5/w400) — captions, meta
- `labelLarge` (14/w600) — button labels

### Color (`HoomiColors`)
- `surface` / `surfaceAlt` — backgrounds
- `ink` / `inkSoft` / `inkMuted` — text hierarchy
- `accent` / `accentSoft` / `accentInk` — primary actions
- `success`, `warning`, `danger`, `info` — semantic
- `hairlineSoft` — borders, dividers

### Components (reuse existing)
- `LoadingView` / `ErrorView` / `EmptyStateView`
- `SectionHeader` (uppercase label + optional action)
- `ConfirmDeleteSheet`
- `HoomiCard`, `HoomiNetworkImage`
- `ImagePicker` (image_picker_for_web package)
- `ShoppingAddItemSheet`, `ShoppingCompleteSheet` (extend, do not duplicate)
- `FoodWarningBanner` (already exists)

---

## 2. Shopping: Save-as-Template Button

### Location
`ShoppingListDetailScreen` AppBar `PopupMenuButton` — second item, between "Complete list" and "Delete list".

### Layout
PopupMenuItem only — no inline preview. Result is automatic navigate-to-templates after success.

```
┌──────────────────────────────────────┐
│ ⋮  Complete list                     │
│ ⋮  Save as template          ← NEW  │
│ ⋮  Delete list                       │
└──────────────────────────────────────┘
```

### Visual Contracts

| Aspect | Decision |
|--------|----------|
| Label | `Save as template` |
| Icon | `Icons.bookmark_add_outlined` |
| Confirmation | None — one-tap action; show snackbar on success/failure |
| Success | SnackBar `"Saved as template. Open Templates to rename."` + stay on detail screen |
| Failure | SnackBar `"Could not save template. Try again."` |
| API | `POST /api/v1/shopping/lists/{id}/save-as-template` with empty body (divergence #6 — server ignores body, uses source-list name) |
| Repository | `ShoppingRepository.saveListAsTemplate(listId)` already exists |

---

## 3. Shopping: From-Template (verify existing)

### Location
`ShoppingTemplatesScreen` — already has entry point; verify the action calls `POST /api/v1/shopping/templates/{id}/create-list` via existing `createListFromTemplate(templateId)`.

### Visual Contracts

| Aspect | Decision |
|--------|----------|
| Pre-condition | No changes — existing entry point works |
| Success | Navigate to new list detail screen (`pushReplacement(AppRoutes.shoppingListDetail(newList.id))`) |
| Failure | SnackBar `"Could not create list from template."` |
| Verification test | Assert `repository.createListFromTemplate` called with correct id; navigation occurs |

---

## 4. Shopping: Unlinked-Items Sheet (after Complete)

### Trigger
After `PATCH /shopping/lists/{id}/complete` succeeds, fetch unlinked items via `GET /shopping/lists/{id}/unlinked-items`. If non-empty, show as bottom sheet.

### Layout
```
┌──────────────────────────────────────────┐
│ ─                                        │  ← drag handle
│ Unlinked items                           │  ← titleLarge
│ These items weren't linked to your       │
│ pantry. Resolve them now.                │
│ ─                                        │
│ ┌─ Olive oil ──────────────────────────┐ │
│ │ [Add to food] [Add to supplies] [Link]│ │  ← per-item row
│ │ [Skip]                                │ │
│ └──────────────────────────────────────┘ │
│ ┌─ Sponges ─────────────────────────────┐ │
│ │ [Add to food] [Add to supplies] [Link]│ │
│ │ [Skip]                                │ │
│ └──────────────────────────────────────┘ │
│ [Skip all]            [Save selections]  │  ← footer
└──────────────────────────────────────────┘
```

### Visual Contracts

| Aspect | Decision |
|--------|----------|
| Component | `ShoppingUnlinkedItemsSheet` (new) — ConsumerStatefulWidget |
| Filter | Items where `foodItemId == null && suppliesItemId == null` (server pre-filtered) |
| Per-item row | Reuse `ShoppingCompleteItemRow` with `CompleteAction` enum (already exists) |
| Action mapping | `addToFood` → POST /food/items; `addToSupplies` → POST /supplies/items; `linkExisting` → open link picker; `skip` → ignore |
| Skip all | Closes sheet, snackbar `"Skipped. Items remain unlinked."` |
| Save selections | Iterates resolutions, calls appropriate API per action. Aggregated result in single snackbar |
| Empty response | No sheet — show success snackbar only |
| Cancel | Sheet dismissible; no destructive impact |
| Sheet height | `isScrollControlled: true`, max height = 80% screen |

---

## 5. Shopping: New-Items Sheet (template-derived lists only)

### Trigger
On `ShoppingListDetailScreen` open, if `list.sourceTemplateId != null` AND `GET /shopping/lists/{id}/new-items` returns non-empty, show a snackbar with action button:

```
┌──────────────────────────────────────────┐
│ 3 new items since template              │  ← SnackBar
│ [Review]                                  │  ← action button
└──────────────────────────────────────────┘
```

Tapping "Review" opens the new-items sheet.

### Layout
```
┌──────────────────────────────────────────┐
│ ─                                        │
│ New items since template                 │
│ These items weren't on the original      │
│ template. Sync them back?                │
│ ─                                        │
│ [□] Avocado (3 pieces)                   │  ← checkbox row
│ [□] Coconut milk (2 liters)              │
│ [□] Ginger (50 g)                        │
│ ─                                        │
│ [Close]                  [Sync to template] │ ← action
└──────────────────────────────────────────┘
```

### Visual Contracts

| Aspect | Decision |
|--------|----------|
| Component | `ShoppingNewItemsSheet` (new) — ConsumerStatefulWidget |
| Trigger | `sourceTemplateId != null` only (avoid noise on standalone lists) |
| Fetch | `GET /api/v1/shopping/lists/{id}/new-items` on list open |
| Selection | Checkbox list — multi-select enabled |
| Sync | `PATCH /api/v1/shopping/lists/{id}/sync-items` with `{itemIds: [...]}` body |
| Empty | No snackbar; no sheet |
| Success | SnackBar `"Synced N items to template."` |
| Failure | SnackBar `"Could not sync items. Try again."` |

---

## 6. Shopping: Sync-Items Action Placement

Per CONTEXT.md discretion, place in **list detail overflow menu** (third item):

```
┌──────────────────────────────────────┐
│ ⋮  Complete list                     │
│ ⋮  Save as template                  │
│ ⋮  Sync new items to template        │  ← NEW (visible only if list.sourceTemplateId != null)
│ ⋮  Delete list                       │
└──────────────────────────────────────┘
```

### Visual Contracts

| Aspect | Decision |
|--------|----------|
| Visibility | Only show item when `list.sourceTemplateId != null` |
| Tap | Loads new-items, opens `ShoppingNewItemsSheet` |
| Label | `Sync new items to template` |
| Icon | `Icons.upload_outlined` |

---

## 7. Shopping: Move-Item-to-List Sheet

### Trigger
`ShoppingItemRow` overflow menu — new item: "Move to list".

### Layout
```
┌──────────────────────────────────────────┐
│ ─                                        │
│ Move to list                             │
│ ─                                        │
│ [Search lists...]                        │
│ ┌─ Weekly groceries ───────────────────┐ │
│ │ 12 items • Current                  │ │  ← current disabled
│ └──────────────────────────────────────┘ │
│ ┌─ Monthly stock ─────────────────────┐ │
│ │ 30 items • 2026-06-12              │ │  ← tap to select
│ └──────────────────────────────────────┘ │
└──────────────────────────────────────────┘
```

### Visual Contracts

| Aspect | Decision |
|--------|----------|
| Component | `ShoppingMoveItemSheet` (new) — ConsumerStatefulWidget |
| Search | Filter lists by name as user types |
| Current list | Disabled (greyed, "Current" badge) |
| API | `PATCH /api/v1/shopping/items/{itemId}/move` with `{targetListId: ...}` |
| Success | SnackBar `"Moved to {listName}."` + pop detail screen |
| Failure | SnackBar `"Could not move item. Try again."` |
| Empty state | "No other lists. Create one first." |

---

## 8. Shopping: Toggle Capture (actuals on check-on)

### Trigger
When user checks an item (transitioning `pending → checked`), open a modal dialog to capture `actualQuantity` + `actualPrice`. On uncheck, no dialog (server clears actuals automatically per divergence #8).

### Layout
```
┌──────────────────────────────────────────┐
│ Capture actuals                          │
│ Olive oil                               │
│ Planned: 1 liter • Est. 850             │
│ ─                                        │
│ Actual quantity [  1   ] liter          │
│ Actual price    [ 850  ]                │
│ ─                                        │
│ [Skip]              [Save]               │
└──────────────────────────────────────────┘
```

### Visual Contracts

| Aspect | Decision |
|--------|----------|
| Component | `ShoppingToggleCaptureDialog` (new) — ConsumerStatefulWidget |
| Pre-fill | quantity defaults to item.quantity; price defaults to item.estimatedPrice (if set) |
| Validation | Numeric, non-negative; both fields optional (empty = null on wire) |
| On Save | POST `PATCH /api/v1/shopping/lists/{listId}/items/{itemId}/toggle` with `{actualQuantity: int, actualPrice: int}` — both nullable in JSON |
| Skip | Send `{actualQuantity: null, actualPrice: null}` to omit-and-clear (divergence #8) — explicitly null the fields |
| Uncheck | Server ignores body, clears actuals automatically; no UI dialog |
| Optimistic | Update UI immediately on toggle; backend re-fetch on response |
| Cancel | Revert toggle (treat as user cancelled capture) |

### Repository Change

Update `toggleItem` to accept optional `actualQuantity` + `actualPrice`:

```dart
Future<ShoppingItemOut> toggleItem(
  String listId,
  String itemId, {
  int? actualQuantity,
  int? actualPrice,
  CancelToken? cancelToken,
});
```

When both are null → omit field from body (omitting triggers server's "no value" path on check-on; on check-off server ignores anyway).

---

## 9. Shopping: Item Photo Sheet

### Trigger
`ShoppingItemRow` overflow menu — new item: "Photo".

### Layout
```
┌──────────────────────────────────────────┐
│ ─                                        │
│ Item photo                              │
│ ─                                        │
│ ┌────────────────────────────────────┐  │
│ │ [photo preview 200x200]            │  │  ← HoomiNetworkImage or placeholder
│ │ Replace | Delete                   │  │  ← when photo present
│ └────────────────────────────────────┘  │
│ [Upload from camera]  [Upload from files]│ ← when no photo
│ ─                                        │
│ [Close]                                  │
└──────────────────────────────────────────┘
```

### Visual Contracts

| Aspect | Decision |
|--------|----------|
| Component | `ShoppingItemPhotoSheet` (new) — ConsumerStatefulWidget |
| API paths | `POST /api/v1/shopping/items/{itemId}/photo` (multipart), `GET /api/v1/shopping/items/{itemId}/photo` (bytes), `DELETE /api/v1/shopping/items/{itemId}/photo` |
| Repository methods | `uploadItemPhoto(itemId, bytes, filename)`, `fetchItemPhotoBytes(itemId)`, `deleteItemPhoto(itemId)` — new |
| Existing path `uploadItemPhoto(listId, itemId, ...)` is wrong shape — replace with itemId-only version |
| ImagePicker | Use existing `image_picker_for_web` package (already in pubspec) |
| Filename | Auto-derived from extension (`.jpg`, `.jpeg`, `.png`, `.webp`, `.gif`) |
| Max size | 10 MiB (server limit) — show validation error if larger |
| Preview | HoomiNetworkImage when `item.photoPath != null`; otherwise empty placeholder |
| Delete | ConfirmDeleteSheet confirmation |
| Success | SnackBar + close sheet + reload list |

### Repository methods to add

```dart
Future<ShoppingItemOut> uploadItemPhotoById(String itemId, List<int> bytes, String filename);
Future<List<int>> fetchItemPhotoBytes(String itemId);
Future<ShoppingItemOut> deleteItemPhoto(String itemId);
```

### Path helper additions

```dart
static String shoppingItemMove(String id) => '/api/v1/shopping/items/$id/move';
static String shoppingItemPhoto(String id) => '/api/v1/shopping/items/$id/photo';
```

---

## 10. Shopping: Store Aisle Category-Map Editor

### Location
`ShoppingStoreDetailScreen` — new section below existing aisles list:

```
┌──────────────────────────────────────────┐
│ Aisles                          [+] Add │
│ ─                                        │
│ Dairy          [edit] [delete]          │
│ Produce        [edit] [delete]          │
│ ─                                        │
│ ─────────────────────────────────────── │
│ Category ↔ Aisle mapping      [Edit]    │  ← new section
│ Dairy → Dairy                            │
│ Produce → Produce                        │
│ Snacks → (none)                          │
└──────────────────────────────────────────┘
```

### Visual Contracts

| Aspect | Decision |
|--------|----------|
| Component | `StoreAisleCategoryMapSheet` (new) — ConsumerStatefulWidget |
| API | `GET /api/v1/shopping/stores/{id}/category-mapping`, `PATCH /api/v1/shopping/stores/{id}/category-mapping` with `StoreCategoryMapping` body |
| Editor | Bottom sheet — list of categories with dropdown per row to pick aisle |
| "None" option | First dropdown option — clears the mapping for that category |
| Empty state | "No categories to map. Add some first." |
| Save | PATCH with full mapping; close sheet; refresh store detail |
| Cancel | Discard changes |

### Repository / model

`StoreCategoryMapping` already exists in shopping_models.dart. Add controller methods to `ShoppingStoresController`:
- `loadAisleMapping(storeId)` → updates state.aisleMappingCache
- `updateAisleMapping(storeId, mapping)` → PATCH + reload

---

## 11. Food: FoodAuditScreen

### Location
Reachable from `FoodItemDetailScreen` header card — new "View history" button (text button below description).

Also accessible from `FoodDashboardScreen` AppBar overflow — "Audit log" item.

### Layout
```
┌──────────────────────────────────────────┐
│ ← Food audit log                         │
│ ───────────────────────────────────────  │
│ 2026-07-11 14:23                         │
│ Consumed 2 liters of Olive oil           │
│ Pantry → Olive oil                       │
│ ───────────────────────────────────────  │
│ 2026-07-10 09:15                         │
│ Added 1 bag of Flour                     │
│ Pantry → Flour                           │
│ ───────────────────────────────────────  │
│ 2026-07-09 18:42                         │
│ Deleted Yogurt                           │
│ ───────────────────────────────────────  │
│           [Load more]                    │  ← pagination
└──────────────────────────────────────────┘
```

### Visual Contracts

| Aspect | Decision |
|--------|----------|
| Component | `FoodAuditScreen` (new) — ConsumerStatefulWidget |
| Route | `/pantry/food/audit` (global audit) — accessible from dashboard |
| Per-item | `/pantry/food/:id/audit` — accessible from item detail |
| API | `GET /api/v1/food/audit?limit=20&offset=N` (default limit=5 per backend, override to 20 for usability) |
| Pagination | "Load more" button at bottom — appends to list |
| Per-row format | `createdAt` (locale string), `action` (bold), `itemName`, `quantity + unit`, `categoryName + locationName` |
| Empty state | "No audit entries yet." |
| Loading | Initial LoadingView; subsequent loads show small inline progress |

### Repository / controller

New controller `foodAuditControllerProvider.family(itemId?)`:
- `loadMore()` — increments offset by limit, appends entries
- `refresh()` — reset offset, reload

### Route additions

```dart
static String pantryFoodAudit(String id) => '/pantry/food/$id/audit';
static const String pantryFoodAuditGlobal = '/pantry/audit';
```

---

## 12. Food: Refresh-Warnings Button

### Location
`FoodDashboardScreen` — small refresh icon next to the warning banner; also on `FoodItemDetailScreen` warning banner area.

### Layout

Inline icon button on the right of the warning banner header:

```
┌─────────────────────────────────────────┐
│ ⚠ Safety recall: {warningTitle}    [↻]  │  ← Refresh button
│ Tap to read more...                      │
└─────────────────────────────────────────┘
```

### Visual Contracts

| Aspect | Decision |
|--------|----------|
| Icon | `Icons.refresh_outlined` |
| Tooltip | "Re-check warnings" |
| Loading | Icon spins (`CircularProgressIndicator` overlay) while request in flight |
| API | `POST /api/v1/food/warnings/check` — no body |
| On success | Reload warnings via `foodSafetyAlertsProvider` (existing) |
| On failure | SnackBar `"Could not refresh warnings."` |
| Controller | New `foodWarningsRefreshControllerProvider` (FutureProvider) |

---

## 13. Food: Expiry-Stats Badge

### Location
`FoodDashboardScreen` — small chip in the AppBar trailing area OR inline next to the FoodStatsGrid. Inline placement preferred (visible alongside existing stats).

### Layout

```
[Total items: 24]  [Expiring soon: 5]  [Stock value: 1.2k]  [Health: 87%]
                                              ↑
                          Tiny chip: [Expired: 2 • Soon: 5]
```

### Visual Contracts

| Aspect | Decision |
|--------|----------|
| Component | `FoodExpiryStatsChip` (new) — ConsumerWidget |
| API | `GET /api/v1/food/expiry-stats` returns `{expiredCount, expiringSoonCount}` |
| Provider | `foodExpiryStatsProvider` (FutureProvider.autoDispose) |
| Visual | Two pills inline: red "Expired: N" + amber "Soon: N" |
| Tap | None (informational only) |
| Loading | Subtle shimmer or null values; never blocks dashboard |

---

## 14. Food: FoodByLocationScreen

### Location
Reachable from `FoodDashboardScreen` AppBar overflow — "By location" item.

### Layout
```
┌──────────────────────────────────────────┐
│ ← Items by location                      │
│ ───────────────────────────────────────  │
│ Kitchen cabinet (12 items)               │  ← expand to list
│   ↓ [view 12 items]                      │
│ ───────────────────────────────────────  │
│ Fridge (8 items)                         │
│   ↓ [view 8 items]                       │
│ ───────────────────────────────────────  │
│ No Location (3 items)                    │
│   ↓ [view 3 items]                       │
└──────────────────────────────────────────┘
```

### Visual Contracts

| Aspect | Decision |
|--------|----------|
| Component | `FoodByLocationScreen` (new) — ConsumerWidget |
| Route | `/pantry/food/by-location` |
| API | `GET /api/v1/food/items/by-location` returns `LocationCount[]` sorted by count DESC |
| Per-row | `locationName` (titleMedium), `count` (bodySmall, right-aligned) |
| Tap | Navigate to `FoodItemsListScreen` with `locationId` query param |
| Empty location | "No Location" bucket (synthetic, backend-provided) |
| Empty state | "No locations in use yet." |

---

## 15. Supplies: SuppliesItemUpdate Guard (divergence #4)

### Documentation-only change
Add a comment block at the top of `lib/features/supplies/ui/supply_item_create_screen.dart` documenting divergence #4. Already noted in code comments; expand with explicit guard.

### Action items
1. Add header comment explaining divergence #4 (server ignores `quantity`/`expiryDate`/`price` on PUT)
2. Verify no UI path lets user "edit stock" via PUT — currently only "create item" form, no edit form exists
3. Add a regression test asserting that `SupplyItemCreate` does not include `quantity`/`expiryDate`/`price` fields

### Visual Contracts

| Aspect | Decision |
|--------|----------|
| Comment location | Top of `supply_item_create_screen.dart` |
| Comment format | Multi-line, references `divergences.md` line numbers |
| Existing comment in `_doSubmit` (line 270-273) — keep + expand above |

---

## 16. L10n Keys (locked)

Add to `lib/l10n/app_en.arb` (and mirror in `app_ar.arb`; `app_de.arb` selectively):

### Shopping
| Key | English |
|-----|---------|
| `shoppingSaveAsTemplate` | `Save as template` |
| `shoppingSyncToTemplate` | `Sync new items to template` |
| `shoppingMoveToList` | `Move to list` |
| `shoppingUploadPhoto` | `Upload photo` |
| `shoppingReplacePhoto` | `Replace photo` |
| `shoppingDeletePhoto` | `Delete photo` |
| `shoppingDeletePhotoConfirmTitle` | `Delete photo?` |
| `shoppingDeletePhotoConfirmBody` | `The photo will be removed from this item.` |
| `shoppingCaptureActualsTitle` | `Capture actuals` |
| `shoppingActualQuantity` | `Actual quantity` |
| `shoppingActualPrice` | `Actual price` |
| `shoppingCaptureSkip` | `Skip` |
| `shoppingCaptureSave` | `Save` |
| `shoppingMoveCurrentList` | `Current` |
| `shoppingNoOtherLists` | `No other lists. Create one first.` |
| `shoppingUnlinkedItemsTitle` | `Unlinked items` |
| `shoppingUnlinkedItemsBody` | `These items weren't linked to your pantry. Resolve them now.` |
| `shoppingUnlinkedItemsSkipAll` | `Skip all` |
| `shoppingUnlinkedItemsSave` | `Save selections` |
| `shoppingNewItemsTitle` | `New items since template` |
| `shoppingNewItemsBody` | `These items weren't on the original template. Sync them back?` |
| `shoppingNewItemsSnackbar` | `{count} new items since template` |
| `shoppingNewItemsSync` | `Sync to template` |
| `shoppingAisleCategoryMapTitle` | `Category ↔ Aisle mapping` |
| `shoppingAisleCategoryMapEdit` | `Edit` |
| `shoppingAisleCategoryMapNone` | `(none)` |
| `shoppingAisleCategoryMapSave` | `Save mapping` |
| `shoppingAisleCategoryMapEmpty` | `No categories to map. Add some first.` |

### Food
| Key | English |
|-----|---------|
| `foodAuditTitle` | `Food audit log` |
| `foodAuditLoadMore` | `Load more` |
| `foodAuditEmpty` | `No audit entries yet.` |
| `foodRefreshWarnings` | `Re-check warnings` |
| `foodRefreshWarningsFailed` | `Could not refresh warnings.` |
| `foodExpiryStatsExpired` | `Expired: {count}` |
| `foodExpiryStatsSoon` | `Soon: {count}` |
| `foodByLocationTitle` | `Items by location` |
| `foodByLocationEmpty` | `No locations in use yet.` |
| `foodByLocationNoLocation` | `No Location` |
| `foodViewHistory` | `View history` |
| `foodAuditGlobal` | `Audit log` |

---

## 17. Test Additions

| File | Coverage |
|------|----------|
| `test/features/shopping/shopping_complete_flow_test.dart` | complete → unlinked-items sheet → move → sync (mocked repo) |
| `test/features/shopping/shopping_toggle_capture_test.dart` | actuals dialog, null-omit equivalence (divergence #8) |
| `test/features/shopping/shopping_save_as_template_test.dart` | save-as-template button invokes correct endpoint with empty body |
| `test/features/shopping/shopping_item_photo_test.dart` | photo upload (multipart), bytes serve, delete |
| `test/features/shopping/shopping_store_aisle_mapping_test.dart` | aisle category map fetch + update |
| `test/features/food/food_audit_controller_test.dart` | pagination (offset/limit) |
| `test/features/food/food_warnings_check_test.dart` | check refresh + active set reload |
| `test/features/food/food_expiry_stats_test.dart` | chip renders counts |
| `test/features/food/food_by_location_test.dart` | by-location groups |

---

## 18. Out of Scope

- Recipe/menu plan integration with shopping sync (Phase 95 territory)
- Supplies audit (no endpoint exists per divergence #5)
- Drag-reorder for aisles (not in backend contract)
- Multi-photo support per shopping item (backend only stores one)
- Aisle → category bidirectional mapping editor (backend only stores one direction)

---

## 19. Risk + Caveats

| Risk | Mitigation |
|------|------------|
| `/shopping/items/{id}/move` URL diverges from existing `shoppingListItem` path | Add new path helper `shoppingItemMove(id)`; do not reuse `shoppingListItem` |
| `/shopping/items/{id}/photo` URL diverges from existing `shoppingListItem` path | Add new path helper `shoppingItemPhoto(id)`; do not reuse `shoppingListItem` |
| `toggleItem` body serialization | `actualQuantity: null` must omit field; current code always sends `{}`; update to handle nullable body params |
| Unlinked-items sheet shows ALL unchecked items (current) vs only those without links (new) | Refactor to accept `unlinkedItems` list from server; existing `completeList` resolves the unchecked gate; add new API call to fetch unlinked items post-complete |
| Supplies `SupplyItemUpdate` divergence #4 | Document only — no UI edit form exists, so no path to fix; comment header is sufficient |
| Photo file size limit (10 MiB server) | Validate client-side; show snackbar if exceeded |
| Warning refresh is O(W × I) on backend | Refresh icon button only — no auto-refresh; user-initiated |
| Multipart upload on web uses bytes, mobile uses file | ImagePicker returns XFile; convert to bytes for multipart; works on all platforms |

---

## 20. Implementation Plan Summary

10 plans derived from 10 success criteria:

| Plan | Scope | Success criteria |
|------|-------|------------------|
| 96-01 | Repository + path fixes + model additions | All new endpoints + paths |
| 96-02 | Shopping: save-as-template button | #1 |
| 96-03 | Shopping: unlinked-items sheet + from-template verify | #2, verify #3 base |
| 96-04 | Shopping: new-items sheet + sync-items action | #3 |
| 96-05 | Shopping: move-item-to-list + toggle capture | #4 |
| 96-06 | Shopping: item photo sheet | #5 |
| 96-07 | Shopping: store aisle category map editor | #6 |
| 96-08 | Food: FoodAuditScreen + refresh-warnings + expiry-stats | #7, #8 |
| 96-09 | Food: FoodByLocationScreen + View history button | #9 |
| 96-10 | Supplies guard comment + tests + l10n + final wiring | #10 |