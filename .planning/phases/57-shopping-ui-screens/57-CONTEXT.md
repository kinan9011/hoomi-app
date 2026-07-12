# Phase 57: Shopping UI Screens - Context

## Phase Boundary

**Delivers:** 5 shopping screens + ~16 widgets + `ShoppingAnalyticsController` + full router wiring for all `/shopping/*` routes.

**In scope:** ShoppingListsScreen, ShoppingListDetailScreen (SSE real-time), ShoppingTripScreen, ShoppingAnalyticsScreen, ShoppingStoresScreen + store detail, ShoppingTemplatesScreen, all widgets, analytics controller, route wiring.

**Out of scope:** New models, repository changes, any non-shopping UI.

**Dependencies (all complete):**
- Phase 56: `shoppingListsControllerProvider`, `shoppingDetailControllerProvider` (family, SSE wired), `shoppingStoresControllerProvider`, `shoppingAnalyticsRepositoryProvider`, `shoppingSSEProvider`
- Phase 52/54: Food/Supplies UI patterns to mirror (ConsumerStatefulWidget, state guards, LoadingView/ErrorView/EmptyStateView)

---

## Implementation Decisions

### D-01: Analytics Controller (Phase 56 deferred)
- [auto] Create `shopping_analytics_controller.dart` — `AsyncNotifier<ShoppingAnalyticsOut>` wrapping `shoppingAnalyticsRepositoryProvider.fetchAnalytics()`.
- Provider: `shoppingAnalyticsControllerProvider` (autoDispose).
- Pattern: mirrors food_stats_provider (AsyncNotifier, fetch on build, retry method).
- File: `lib/features/shopping/data/shopping_analytics_controller.dart`

### D-02: Tab Structure on ShoppingListsScreen
- [auto] `DefaultTabController` with 3 tabs: **Active / Completed / Archived**.
- Each tab passes `ShoppingListQuery(status: ShoppingListStatus.active/completed/archived)` to controller.
- Controller already supports status filtering via `ShoppingListQuery`.
- Tabs rendered via `TabBarView` with `ShoppingListCard` list per tab.

### D-03: Templates Section Placement
- [auto] "Templates" shown as collapsible bottom section on **Active tab** of ShoppingListsScreen (max 3 preview `ShoppingTemplateCard` widgets + "See all" → `/shopping/templates`).
- `ShoppingTemplatesScreen` at `/shopping/templates` shows full paginated template list.
- Satisfies SHOP-04 without requiring user to navigate away to discover templates.

### D-04: SSE Connection Indicator
- [auto] Small `ShoppingSSEIndicator` chip in `ShoppingListDetailScreen` AppBar actions.
- `isSseConnected = true` → green dot + "Live" label.
- `isSseConnected = false` → grey dot + "Connecting" label.
- Non-blocking — detail screen works even when SSE disconnected (manual refresh available).

### D-05: Create List Form
- [auto] `ShoppingCreateListSheet` — modal bottom sheet (matches Food/Supplies create pattern).
- Fields: name (required), store (optional picker → ShoppingStoresController), budget (optional numeric).
- "From template" toggle reveals template picker (calls `createListFromTemplate`).
- Launched via FAB on ShoppingListsScreen or "New list" button.

### D-06: Complete List Flow (SHOP-03)
- [auto] `ShoppingCompleteSheet` — bottom sheet triggered by "Complete" action in detail screen.
- Lists all unchecked items. Per item: radio options → "Add to Food" / "Add to Supplies" / "Skip".
- After user resolves all items, calls `shoppingDetailController.completeList()`.
- Resolving items (Add to Food/Supplies) calls existing food/supplies create APIs via `shoppingRepository.completeListItem(...)`.

### D-07: Analytics Charts (SHOP-07)
- [auto] `fl_chart ^0.70.2` (already in pubspec) — no new dependencies.
- `ShoppingSpendingChart` widget: `BarChart` with monthly spending data from `ShoppingSpendingAnalytics`.
- Frequency table: `ListView` with `ListTile` rows (item name + purchase count + last bought).
- Seasonal suggestions: `Card` grid with suggestion text and recommended items.

### D-08: Trip Mode Grouping (SHOP-06)
- [auto] `ShoppingTripScreen` uses `shoppingRepository.fetchTripView(listId, storeId)` (already in repo).
- Items grouped by aisle → `SliverList` with `SectionHeader` per aisle (reuse `core/widgets/section_header.dart`).
- Check-off mode: `Checkbox` per item, calls `toggleItem` on `shoppingDetailControllerProvider(listId)`.
- Store picker shown if no storeId param → bottom sheet listing stores from `shoppingStoresControllerProvider`.

### D-09: Stores Screen (SHOP-05)
- [auto] `ShoppingStoresScreen` at `/shopping/stores` — `ConsumerStatefulWidget` watching `shoppingStoresControllerProvider`.
- `ShoppingStoreCard` with store color/logo avatar, name, aisle count.
- Store detail at `/shopping/stores/:id` — shows store info + aisle list with CRUD.
- Aisle management: inline `ExpansionTile` per aisle with category mappings.

### D-10: Router Wiring
- [auto] Replace all 9 `_buildPlaceholderScreen(...)` calls for shopping routes in `app_router.dart`.
- Route→Screen mapping:
  - `/shopping` → `ShoppingListsScreen()`
  - `/shopping/new` → trigger sheet (redirect back to lists with `showCreateSheet=true` param, or push sheet from lists)
  - `/shopping/stores` → `ShoppingStoresScreen()`
  - `/shopping/stores/new` → redirect + sheet
  - `/shopping/stores/:id` → `ShoppingStoreDetailScreen(storeId: s.pathParameters['id']!)`
  - `/shopping/templates` → `ShoppingTemplatesScreen()`
  - `/shopping/analytics` → `ShoppingAnalyticsScreen()`
  - `/shopping/:id` → `ShoppingListDetailScreen(listId: s.pathParameters['id']!)`
  - `/shopping/:id/trip` → `ShoppingTripScreen(listId: s.pathParameters['id']!, storeId: s.uri.queryParameters['storeId'])`

---

## Existing Code Insights

### Controllers Available (Phase 56, all verified)
- `shoppingListsControllerProvider` — `ShoppingListsState` with paginated items, createList, createListFromTemplate, deleteList, completeList
- `shoppingDetailControllerProvider(listId)` — `ShoppingDetailState` with SSE wired, `isSseConnected`, item CRUD
- `shoppingStoresControllerProvider` — stores + aisles CRUD, cache
- `shoppingAnalyticsRepositoryProvider` — `fetchAnalytics()` → `ShoppingAnalyticsOut` (create controller in Phase 57)
- `shoppingSSEProvider(listId)` — `StreamProvider.autoDispose.family<ShoppingSSEEvent, String>`

### Established Patterns (mirror exactly)
- `ConsumerStatefulWidget` + state guards: loading/failure/empty → LoadingView/ErrorView/EmptyStateView
- Pull-to-refresh: `RefreshIndicator` wrapping `CustomScrollView`
- Pagination: `ItemsPaginationFooter` at list bottom
- FAB for create action
- Modal sheets for create/edit forms
- `AppRoutes.*` constants for all navigation
- `HoomiColors`, `HoomiSpacing` for all styling
- `AppLocalizations.of(context)!` for all strings

### Key Model Classes
- `ShoppingListOut` — id, name, status: `ShoppingListStatus`, budgetAmount?, storeId?, items: `List<ShoppingItemOut>`
- `ShoppingItemOut` — id, name, quantity, isChecked, linkedFoodItemId?, linkedSupplyItemId?
- `StoreOut` — id, name, color?, logoUrl?, aisles: `List<AisleOut>`
- `AisleOut` — id, name, sortOrder, categories: `List<AisleCategoryEntry>`
- `ShoppingAnalyticsOut` — spending: `ShoppingSpendingAnalytics`, frequency: `ShoppingFrequencyAnalytics`, seasonal: `ShoppingSeasonalSuggestions`
- `ShoppingListStatus` enum — active, completed, archived

### Route Constants (all defined in AppRoutes)
- `AppRoutes.shopping` = `/shopping`
- `AppRoutes.shoppingNew` = `/shopping/new`
- `AppRoutes.shoppingStores` = `/shopping/stores`
- `AppRoutes.shoppingStoreNew` = `/shopping/stores/new`
- `AppRoutes.shoppingTemplates` = `/shopping/templates`
- `AppRoutes.shoppingAnalytics` = `/shopping/analytics`
- `AppRoutes.shoppingListDetail(id)` = `/shopping/$id`
- `AppRoutes.shoppingListTrip(id)` = `/shopping/$id/trip`
- `AppRoutes.shoppingStoreDetail(id)` = `/shopping/stores/$id`

---

## Target File Locations

```
lib/features/shopping/
  data/
    shopping_analytics_controller.dart     ← NEW (Phase 57)
  ui/
    shopping_lists_screen.dart             ← NEW
    shopping_list_detail_screen.dart       ← NEW
    shopping_trip_screen.dart              ← NEW
    shopping_analytics_screen.dart         ← NEW
    shopping_stores_screen.dart            ← NEW
    shopping_store_detail_screen.dart      ← NEW
    shopping_templates_screen.dart         ← NEW
    widgets/
      shopping_list_card.dart              ← NEW
      shopping_item_tile.dart              ← NEW
      shopping_budget_bar.dart             ← NEW
      shopping_sse_indicator.dart          ← NEW
      shopping_create_list_sheet.dart      ← NEW
      shopping_complete_sheet.dart         ← NEW
      shopping_add_item_sheet.dart         ← NEW
      shopping_store_card.dart             ← NEW
      shopping_trip_aisle_section.dart     ← NEW
      shopping_template_card.dart          ← NEW
      shopping_spending_chart.dart         ← NEW
lib/core/routing/app_router.dart           ← UPDATE (replace 9 placeholders)
```

---

## Canonical References

- Primary patterns: `lib/features/food/ui/food_items_list_screen.dart`, `lib/features/food/ui/food_dashboard_screen.dart`
- Supplies mirror: `lib/features/supplies/ui/supplies_list_screen.dart`
- Core widgets: `lib/core/widgets/section_header.dart`, `lib/core/widgets/empty_state_view.dart`, `lib/core/widgets/loading_view.dart`, `lib/core/widgets/error_view.dart`
- Router: `lib/core/routing/app_router.dart` (all routes pre-declared, just replace builders)
- fl_chart: `^0.70.2` in `pubspec.yaml` — use `BarChart` for spending
- Models: `lib/features/shopping/models/shopping_models.dart`
- Controllers: `lib/features/shopping/data/shopping_*_controller.dart`
- Phase roadmap: `.planning/ROADMAP.md` (Phase 57 details)

---

## Deferred

- Push notifications for SSE events when app is backgrounded → Phase 61
- Offline mode / local cache for shopping lists → out of v4.0 scope
- Receipt scanning → out of v4.0 scope
