# Shopping Parity Design — Flutter vs Vue/Backend

Status: Approved (Design 1–4) · Date: 2026-07-16 · Mode: build

Authoritative sources:
- Backend: `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/pantry/backend/app/api/routes_pantry.go:127-164`
- Backend DTOs: `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/pantry/backend/repo/{repo_shopping_lists,repo_shopping_items,repo_stores}.go`
- Backend analytics: `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/pantry/backend/repo/repo_shopping_analytics.go`
- Backend handler: `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/pantry/backend/handlers/v1_ctrl_shopping.go`
- Vue API: `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/pantry/frontend/api/{shopping,food,recipe}.ts`
- Vue types: `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/pantry/frontend/types/shopping.ts`
- Vue UI: `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/pantry/frontend/pages/shopping/**` and `components/Shopping/**`
- Flutter: `/home/kinan/Other/Develope/hoomi_app/lib/features/shopping/**` and integration sites (dashboard, search, recipe, shell)

Parity authority: backend contracts are source of truth; Vue defines feature/visual behavior; Flutter keeps Riverpod + Dio + Freezed + GoRouter.

## 1. Scope and authority

In scope:
- Shopping pages (`/shopping`, `/shopping/:id`, `/shopping/:id/trip/:storeId`, `/shopping/stores`, `/shopping/analytics`, `/shopping/templates`)
- Stores, aisles, aisle↔category mapping
- Templates (fold into lists via `isTemplate=true`)
- Items, toggles, capture dialogs, completion review/summary, sync new items
- SSE real-time on detail + trip
- Dashboard shopping widget
- Global search shopping source
- Quick create
- Recipe → shopping list (mode + ingredient overrides)
- Navigation/drawer, module enable check, premium gate

Out of scope (parity of absence or already removed):
- Notifications (no shopping hooks on either side)
- Meal-plan → shopping (paths removed in both codebases per `pantry_api_paths.dart:262-268`)
- Currency symbol (Vue inconsistent; defer to locale-aware `intl` later)
- Voice input (Vue-only; Flutter adds later if needed)

## 2. Endpoint matrix (final)

Backend mounts (per `routes_pantry.go:127-164`) and the matching Flutter repository methods.

### Lists
| Method | Path | Flutter method | Query/Body | Notes |
|---|---|---|---|---|
| GET | `/shopping/lists` | `fetchLists(ShoppingListQuery)` | `status?`, `isTemplate?` | Raw array. Drop page/search params; no backend support. |
| POST | `/shopping/lists` | `createList` | `ShoppingListCreate` | `defaultCategory`, `isTemplate`, `sourceTemplateId`, `budget` (int64 cents) |
| GET | `/shopping/lists/{id}` | `fetchList` | — | `itemCount`, `checkedCount`, `estimatedTotal`, `actualTotal` from backend |
| PUT | `/shopping/lists/{id}` | `updateList` | `ShoppingListUpdate` | `defaultCategory`, `budget` |
| DELETE | `/shopping/lists/{id}` | `deleteList` | — | — |
| PATCH | `/shopping/lists/{id}/complete` | `completeList(id, CompleteListRequest?)` | `itemActions[]` | Optional body supported |
| PATCH | `/shopping/lists/{id}/archive` | `archiveList` | — | New |
| POST | `/shopping/lists/{id}/save-as-template` | `saveAsTemplate` | — | New (Vue parity) |
| POST | `/shopping/lists/from-template/{id}` | `createFromTemplate` | — | New |
| GET | `/shopping/lists/{id}/unlinked-items` | `fetchUnlinkedItems` | — | Used after complete |
| GET | `/shopping/lists/{id}/new-items` | `fetchNewItems` | — | Used after complete on template-sourced lists |
| PATCH | `/shopping/lists/{id}/sync-items` | `syncItems(listId, itemIds)` | `{itemIds:[]}` | — |

### Items
| Method | Path | Flutter method | Body | Notes |
|---|---|---|---|---|
| GET | `/shopping/lists/{list_id}/items` | `fetchItems` | — | — |
| POST | `/shopping/lists/{list_id}/items` | `createItem` | `ShoppingItemCreate` | integer `quantity`, `unit` enum, `category` enum, `storeIds[]` |
| GET | `/shopping/lists/{list_id}/items/{id}` | `fetchItem` | — | — |
| PUT | `/shopping/lists/{list_id}/items/{id}` | `updateItem` | `ShoppingItemUpdate` | — |
| DELETE | `/shopping/lists/{list_id}/items/{id}` | `deleteItem` | — | — |
| PATCH | `/shopping/lists/{list_id}/items/{id}/toggle` | `toggleItem(listId, itemId, {actualQuantity?, actualPrice?})` | `ToggleRequest` | body may be empty |
| PATCH | `/shopping/items/{id}/move` | `moveItem(id, targetListId)` | `{targetListId}` | item-scoped path |
| GET | `/shopping/items/{id}/photo` | `fetchItemPhotoBytes` | — | bytes |
| POST | `/shopping/items/{id}/photo` | `uploadItemPhoto` | multipart | Fix from PATCH |
| DELETE | `/shopping/items/{id}/photo` | `deleteItemPhoto` | — | — |

### Stores / aisles / mapping
| Method | Path | Flutter method | Notes |
|---|---|---|---|
| GET | `/shopping/stores` | `fetchStores` | — |
| GET | `/shopping/stores/{id}` | `fetchStore` | — |
| POST | `/shopping/stores` | `createStore` | full `StoreCreate` |
| PUT | `/shopping/stores/{id}` | `updateStore` | full `StoreUpdate` (PUT semantics; replaces aisles + mapping) |
| DELETE | `/shopping/stores/{id}` | `deleteStore` | — |
| GET | `/shopping/stores/{id}/aisles` | `fetchAisles` | — |
| POST | `/shopping/stores/{id}/aisles` | `createAisle` | — |
| PUT | `/shopping/stores/{storeId}/aisles/{aisleId}` | `updateAisle` | — |
| DELETE | `/shopping/stores/{storeId}/aisles/{aisleId}` | `deleteAisle` | — |
| GET | `/shopping/stores/{storeId}/category-mapping` | `fetchAisleMapping` | — |
| PATCH | `/shopping/stores/{storeId}/category-mapping` | `updateAisleMapping` | full mapping |

### Price history / SSE / analytics
| Method | Path | Flutter method | Notes |
|---|---|---|---|
| GET | `/shopping/price-history` | `fetchPriceHistory({foodItemId?, suppliesItemId?, storeId?, limit?, offset?})` | limit/offset only |
| POST | `/sse/token` | `ShoppingSSEService._resolveSseToken` | — |
| GET | `/shopping/lists/{id}/sse` | `ShoppingSSEService._doConnect` | `?access_token=` |
| GET | `/shopping/analytics/spending` | `fetchAnalyticsSpending(period?, months?)` | Replace single analytics call |
| GET | `/shopping/analytics/frequency` | `fetchAnalyticsFrequency(limit?)` | New |
| GET | `/shopping/analytics/seasonal` | `fetchAnalyticsSeasonal(month?)` | New |
| POST | `/recipes/{id}/add-to-list` | `RecipeRepository.addToShoppingList` | Fix URL (`add-to-shopping` → `add-to-list`) |

Food API uses (existing): `getItems` for inventory link picker; `lookupBarcode` for scanner (only shopping-relevant calls from `food.ts:45-47,89-91`).

## 3. Model contract

### `ShoppingListCreate`
`name:string` required, `description:string` optional, `defaultCategory:string` ("food"|"supplies"|"mixed"), `isTemplate:bool`, `sourceTemplateId?:string`, `budget:int` (cents). Replace Flutter fields: drop Flutter-only `templateId`, ensure JSON keys match `repo_shopping_lists.go:20-27`.

### `ShoppingListUpdate`
`name?, description?, defaultCategory?, budget?`. Drop Flutter `status`/`storeId` (status change goes through `archive`; storeId is set via `updateList` server-side or kept client-side).

### `ShoppingListOut`
`id, name, description, status (active|completed|archived), completedAt?, createdAt, updatedAt, itemCount, checkedCount, defaultCategory, isTemplate, sourceTemplateId?, budget, estimatedTotal, actualTotal`. Drop Flutter `items[]` (server never embeds), drop `spent` (server returns `actualTotal`), drop `storeId/store` (use separate fetch). Drop `ShoppingListPaginatedResult`.

### `ShoppingListQuery`
`status?, isTemplate?`. Drop `search/page/pageSize` (not supported); client-side filter for search.

### `ShoppingItemCreate`
`name, quantity:int, unit:PantryUnit, notes, category?:"food"|"supplies", foodItemId?, suppliesItemId?, storeIds[], estimatedPrice?`. Drop Flutter `categoryId` (server uses `category` enum), drop `linkedFoodItemId/linkedSupplyItemId` (server uses `foodItemId/suppliesItemId`).

### `ShoppingItemUpdate`
`name?, quantity?, unit?, notes?, category?, foodItemId?, suppliesItemId?, storeIds?, estimatedPrice?, actualPrice?, actualQuantity?`. Drop Flutter `status` (handled via `/toggle`); drop `categoryId`.

### `ShoppingItemOut`
`id, name, quantity:int, unit, checked:bool, origin, notes, category, sourceItemId?, createdAt, updatedAt, foodItem?:FoodItemSummary, suppliesItem?:SuppliesItemSummary, stores:[StoreOut], estimatedPrice, actualPrice, actualQuantity?, photoPath`. Drop Flutter `listId/aisleId`; decode `checked` bool → `ShoppingItemStatus` (already implemented at `shopping_models.dart:351-354,664-673`).

### `StoreCreate/Update/Out`
Add `color:string`; add `aisles:[{id,name,position}]`; add `aisleCategoryMap:Record<aisleId, categoryIds[]>`; add `logoPath?`. Match `repo_stores.go:18-54`.

### `AisleCreate/Update/AisleOut`
`name, position` (was `order`). Add `storeId` to `AisleOut`. Match backend shape.

### `StoreCategoryMapping`
`storeId, mappings:[{aisleId, aisleName, categoryIds[]}]`. Already aligned.

### `ShoppingTrip*`
Removed. Trip computed client-side.

### Templates
Removed (fold into `ShoppingListOut.isTemplate`).

### Analytics
Three separate DTOs matching `repo_shopping_analytics.go:23-67`:
- `SpendingOverview { totals:[{period,total,itemCount}], byStore:[{storeId?,storeName,total}], topItems:[{name,total,count}] }`
- `FrequencyResult { items:[FrequencyItem] }`
- `SeasonalResult { suggestions:[SeasonalItem{name,lastBought,yearsBought}] }`

### SSE event
`{type:"list_updated"|"connection_count"|"item_added"|..., userId?, count?, item?, list?}` — extend Flutter decoder accordingly.

### Recipe add-to-list request
`{shoppingListId, servings, mode:"all"|"missing-only"|"selected", ingredientSelections:[{ingredientId, include, quantity?}]}`. Response `{created:[ShoppingItemOut], skipped:[RecipeIngredientOut]}` — surface counts to user.

## 4. Repository rewrites

`shopping_repository.dart`:
- Replace phantom template methods with `saveAsTemplate`/`createFromTemplate` (POST).
- Switch `updateStore` PUT to full payload including `aisles` + `aisleCategoryMap` + `color`.
- Switch `uploadItemPhoto` to POST.
- Add `archiveList` (PATCH `/archive`).
- Drop `fetchTripView` (computed client-side from list + store).
- Drop phantom `/api/v1/shopping/analytics` call.
- Update `toggleItem` to accept `actualQuantity`/`actualPrice` (already correct).

`shopping_analytics_repository.dart`:
- Replace single `fetchAnalytics` with three methods.

`pantry_api_paths.dart`:
- Remove: `shoppingTemplates`, `shoppingTemplate`, `shoppingListFromTemplate`, `shoppingListSaveAsTemplate`, `shoppingAnalytics`, `shoppingListTrip`.
- Add: `shoppingListArchive`.
- Switch `shoppingItemPhoto` POST path semantics (rename helper to clarify method).
- Fix `recipeAddToShoppingList` to `/api/v1/recipes/$id/add-to-list`.

## 5. UI parity

### Lists hub
- Mobile-native list with status section headers; trailing dashed "Add New List" card; status filter pills; analytics banner; templates section with "View all" link.

### List detail
- Header: name + status badge + description + checked counter + SSE indicator (badge when `connectedUsers > 1`).
- Action cluster: Save as template, Share menu (text/CSV/native), Complete (active), Archive (active/completed), Delete.
- Filters row: default-category Select, store-filter Select.
- Budget bar (above items).
- Shop-at-Store buttons (one per store).
- Seasonal banner via analytics endpoint.
- Inline add row (name + barcode/voice + qty + unit + est. price + category + stores + inventory link).
- Items list (slivers): sortable on name/qty/origin; per-row move/edit/delete/photo.
- Edit dialog: name/qty/unit/category/notes/store multi/price/photo.
- Move dialog: target list from `status=active && isTemplate=false`.
- Unchecked gate dialog (ignore/check/move) → `CompletionReview` → `CompletionSummary` → optional template sync.

### Templates screen
- Drop standalone template routes; templates are lists with `isTemplate=true`.

### Stores
- Add color picker (native + hex + clear).
- Add aisle editor: add/remove/reorder; cross-aisle category mutex; positions renumbered client-side.
- Aisle↔category mapping sheet already present.

### Trip
- Compute groups: from `store.aisleCategoryMap` + `foodItem.categoryId`/`suppliesItem.categoryId`; fallback "Other"; collapsible "Not at this store".
- Sticky footer: running total + budget bar.
- FAB barcode scanner.
- Inline qty/price editor on expand.

### Analytics
- Period segmented (week/month/year) drives spending query.
- Three charts (spending line, per-store doughnut, top-items bar) + frequency table with prediction columns (overdue/today/future colored).
- Seasonal banner consumes `SeasonalResult`.

### Dashboard widget
- Use `list.itemCount`/`list.checkedCount` (fix).
- Pick first non-completed/non-archived list.
- Add up-to-5 preview items with inline checkbox toggle + quick-add input.
- Add skeleton state.

### Global search
- Drop server `search` param; pass `pageSize=5` only; client-side name filter.
- Add shopping filter chip.

### Recipe add-to-list
- Correct URL.
- Mode selector (all/missing-only/selected).
- Ingredient table with checkbox + qty override.
- Dropdown restricted to active lists.
- Auto-select first list.
- Surface `created_count`/`skipped_count`.

## 6. State, errors, cancel/concurrency

- `ShoppingListsState`: separate `completeStatus`, `archiveStatus`, `deleteStatus` from generic `submitting`.
- `ShoppingDetailState`: explicit `notFound` widget; `_requestId` tagged loads to defeat SSE/user race.
- `ShoppingStoresState`: caches `aislesCache` + `aisleMappingCache`; reset on store PUT.
- `ShoppingAnalyticsState`: `AsyncValue` per endpoint.
- Errors: `ErrorView` w/ retry on top-level screens; sheets snackbar on generic failure; `ApiErrorMapper.map` for all repos.
- Cancel: per-controller `CancelToken` cancelled on dispose; SSE retries use single shared token.

## 7. Tests and verification

Unit:
- `test/features/shopping/models_round_trip_test.dart` (cents, enums, checked bool, actualQuantity nullable).
- `shopping_lists_controller_test.dart` (extend with archive, saveAsTemplate, createFromTemplate, status/isTemplate forwarding).
- `shopping_complete_flow_test.dart` (verify request payload + `addToListResult` propagation).
- `shopping_detail_controller_test.dart` (new; toggle optimistic + revert, not-found, race guard).
- `shopping_stores_controller_test.dart` (new; PUT full payload, aisle/mapping cache reset).
- `shopping_analytics_controller_test.dart` (new; three endpoints, period/limit forwarding).
- `shopping_sse_service_test.dart` (extend; `connection_count`, refresh-token on 401).
- `shopping_price_history_test.dart` (new; limit/offset).
- `dashboard/active_shopping_list_widget_test.dart` (new; uses `itemCount/checkedCount`).
- `search/global_search_overlay_test.dart` (new; client-side filter, chip).
- `recipes/recipe_add_to_list_test.dart` (new; mode + ingredient selections).

Widget:
- `shopping_lists_screen_test.dart`, `shopping_list_detail_screen_test.dart`, `shopping_store_detail_screen_test.dart`, `shopping_trip_screen_test.dart`, `shopping_analytics_screen_test.dart`.

Integration:
- `integration_test/pantry_shopping_e2e_test.dart` (lists CRUD → detail → completion).
- `integration_test/pantry_shopping_sse_e2e_test.dart` (connection, mutate, refresh).

Mock: `mocktail`. No new test framework.

## 8. Migration order (contract-first slices)

1. **Contract**: rewrite `pantry_api_paths.dart`, regenerate models, rewrite both repositories, extend unit tests.
2. **Completion**: `CompleteListRequest`/`CompleteItemAction`, `CompletionReview`/`CompletionSummary` sheets, separate `completeStatus`.
3. **Templates**: fold templates into lists; drop template routes/files.
4. **Stores**: full-payload PUT, aisle editor, color picker, mapping sheet UX.
5. **Trip**: client-side grouping, sticky footer, running total.
6. **Analytics**: split endpoints, period segmented, charts.
7. **Integrations**: recipe URL fix, recipe controller + sheet, dashboard widget progress, search chip.
8. **SSE/quality**: `connection_count` UI, race guard, not-found widget, arb keys.

## 9. Risks

- Wire-format drift (cents vs decimal, `foodItemId` vs `linkedFoodItemId`, `position` vs `order`): guarded by model round-trip tests.
- Aisle PUT replaces full set: mutation must reset cache and re-fetch store on success.
- Photo POST vs PATCH: call-site bug fixed; verify in repository test.
- Pagination removal: grep `ShoppingListPaginatedResult` and `fetchLists.*pageSize` before deletion; remove in same PR.
- Phantom paths (`/shopping/templates`, `/shopping/templates/{id}`, `/shopping/templates/{templateId}/create-list`, `/shopping/lists/{listId}/save-template`, `/shopping/lists/{id}/trip/{storeId}`, `/shopping/analytics`, `/recipes/{id}/add-to-shopping`): remove in same PR.
- Vue SSE inconsistency (`/sse` detail vs `/events` trip): backend only mounts `/sse`; Flutter trip uses same path; document divergence.
- Currency inconsistency (Vue uses `€` everywhere except trip `$`): defer to locale-aware `intl` later.
- Localization gap: existing sheets hardcode English; assert l10n keys exist for new strings.
- Recipe add-to-list: backend `ShoppingListQuery.IsTemplate` already supported; Flutter must forward `isTemplate=false` to keep completed lists out.
- Auto-add `food.stock.low` handled in backend; Flutter does not subscribe — already correct.

## 10. Documentation

- Update `lib/features/shopping/README.md` (if present).
- Add divergence note for SSE path mismatch and Vue currency inconsistency.
- Note `last-write-wins` guarantee in `ShoppingDetailController` doc comment.

## 11. Out of scope

Notifications, meal-plan → shopping, currency symbol, voice input, scanner UI shell (backend endpoint already used).