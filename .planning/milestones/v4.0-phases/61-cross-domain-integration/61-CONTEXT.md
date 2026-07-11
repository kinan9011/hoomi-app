# Phase 61: Cross-Domain Integration - Context

**Gathered:** 2026-05-21
**Status:** Ready for planning

<domain>
## Phase Boundary

Wire the 4 cross-domain integration points that connect Food/Supplies/Shopping/Recipe domains to each other and to the main app shell:
1. **PINT-01**: Dashboard pantry widgets — food expiry widget + active shopping list widget
2. **PINT-02**: Cross-domain search — extend GlobalSearchOverlay to include food, supplies, recipes, shopping lists
3. **PINT-03**: WebSocket invalidation — fill empty `foodMutated`/`suppliesMutated`/`recipeMutated` handlers in `wsEventListenerProvider`
4. **Deep links** (criterion 5): verify all `/pantry/*`, `/shopping/*`, `/recipes/*` routes navigate correctly
5. **Premium gate** (criterion 6): block free-tier users from pantry modules

All code lives in existing files or new widget files. No new repositories or controllers needed.

</domain>

<decisions>
## Implementation Decisions

### PINT-01: Dashboard Pantry Widgets

**Placement**: New "Pantry Snapshot" section added to `DashboardScreen` after `RecentItemsSection`, before `MaintenanceAlertsSection`. Two cards side-by-side (Row) or stacked (Column) using existing card pattern.

**Food expiry widget** (`PantryExpiryWidget`):
- Reads `foodControllerProvider` — same `state.items.where((i) => i.expiryDate != null)` pattern as `FoodDashboardScreen`
- Shows count of items expiring within 7 days + 3 preview rows (`FoodExpiryAlertRow` reused)
- Taps navigate to `AppRoutes.pantryFood`

**Shopping list widget** (`ActiveShoppingListWidget`):
- Reads `shoppingListsControllerProvider` — finds first list where `state.items` has in-progress/active status
- Shows list name + progress (checked/total items)
- Taps navigate to `AppRoutes.shoppingListDetail(list.id)`

**Premium gate**: Both widgets wrapped in `SubscriptionGuard(requiredTier: SubscriptionTier.premium, featureName: 'Pantry', child: ...)` — free users see upgrade prompt instead of widget content.

### PINT-02: Cross-Domain Search

**Approach**: Extend `GlobalSearchOverlay` to show pantry results in a second section below existing items results. Single search call triggers 4 concurrent searches. Results grouped by domain with section headers.

**Domains searched**: items (existing), food items, recipes, shopping lists. Supplies omitted (low priority, reduces API calls).

**Implementation**: 
- Add 3 parallel searches in `_executeSearch()` alongside existing items search: `foodRepositoryProvider.fetchFoodItems()`, `recipesRepositoryProvider.fetchRecipes()`, `shoppingRepositoryProvider.fetchShoppingLists()`
- New `PantrySearchSection` widget renders category-labeled rows
- Tap on food → `AppRoutes.pantryFoodDetail(id)`, recipe → `AppRoutes.recipeDetail(id)`, shopping → `AppRoutes.shoppingListDetail(id)`
- Each pantry result shows icon + name (no complex tile needed)

### PINT-03: WebSocket Invalidation

**File**: `lib/core/websocket/websocket_provider.dart` (already has empty handlers for pantry events)

**Handler mapping**:
```
foodMutated → ref.invalidate(foodControllerProvider)
              ref.invalidate(recipeListControllerProvider)  // food changes → recipe readiness
suppliesMutated → ref.invalidate(suppliesControllerProvider)
recipeMutated → ref.invalidate(recipeListControllerProvider)
shoppingMutated → ref.invalidate(shoppingListsControllerProvider)  // already done
```

**foodMutated invalidates recipeListControllerProvider** because recipe readiness depends on food availability counts — this is the cross-domain invalidation PINT-03 specifically requires.

### Deep Links (criterion 5)

All `/pantry/*`, `/shopping/*`, `/recipes/*` routes are already registered in `app_router.dart`. Deep link verification = add a code comment block confirming the route tree is complete + run `flutter analyze` to confirm no route compilation errors. No manifest changes needed (deep link URI scheme was set up in Phase 49 Shared Pantry Infrastructure).

### Premium Gate (criterion 6)

**Router-level redirect** in `app_router.dart`: Add `redirect` callbacks to the `/pantry`, `/shopping`, `/recipes` top-level routes that check `subscriptionStatusNotifierProvider`. Free users are redirected to `/subscriptions` with a `?from=` param.

Pattern (mirrors existing auth redirect):
```dart
redirect: (context, state) {
  final sub = ProviderScope.containerOf(context).read(subscriptionStatusNotifierProvider);
  final tier = sub.valueOrNull?.tier;
  if (tier != null && !tier.hasAccess(SubscriptionTier.premium)) {
    return AppRoutes.subscriptions;
  }
  return null;
},
```

### Claude's Discretion

- `PantryExpiryWidget` and `ActiveShoppingListWidget`: new files in `lib/features/dashboard/ui/widgets/`
- `PantrySearchSection`: new private class inside `global_search_overlay.dart` (not a separate file — search overlay owns its layout)
- `flutter analyze` must pass with zero issues before phase complete
- New l10n keys: `pantrySnapshotTitle`, `pantryExpiryWidgetTitle`, `pantryExpiryEmpty`, `activeShoppingListTitle`, `activeShoppingListEmpty` — add to `app_localizations_en.dart` as hardcoded English (matching existing pattern)

</decisions>

<code_context>
## Existing Code Insights

### wsEventListenerProvider (websocket_provider.dart:68-73) — stubs to fill
```dart
foodMutated: (_) {},       // EMPTY — fill with foodControllerProvider + recipeListControllerProvider
suppliesMutated: (_) {},   // EMPTY — fill with suppliesControllerProvider
recipeMutated: (_) {},     // EMPTY — fill with recipeListControllerProvider
shoppingMutated: (_) {
  ref.invalidate(shoppingListsControllerProvider); // already done
},
```

### SubscriptionGuard pattern (subscription_guard.dart:11-36)
```dart
SubscriptionGuard(
  requiredTier: SubscriptionTier.premium,
  featureName: 'Pantry',
  child: PantryExpiryWidget(),
)
```

### FoodExpiryAlertRow — reuse in PantryExpiryWidget
Already exists at `lib/features/food/ui/widgets/food_expiry_alert_row.dart`

### Provider names
- `foodControllerProvider` — `FoodState` with `List<FoodItemOut> items` (each has `expiryDate`)
- `suppliesControllerProvider` — `SuppliesState` with `List<SupplyItemOut> items`
- `shoppingListsControllerProvider` — `ShoppingListsState` with `List<ShoppingListOut> items`
- `recipeListControllerProvider` — `RecipeListState` with `List<RecipeOutSummary> recipes`

### Dashboard widget insertion point (dashboard_screen.dart:138-150)
```dart
RecentItemsSection(...),           // after this
const SizedBox(height: HoomiSpacing.lg),
// INSERT: Pantry Snapshot section here
MaintenanceAlertsSection(...),     // before this
```

### GlobalSearchOverlay._executeSearch (global_search_overlay.dart:103-127)
Currently calls `itemsRepositoryProvider.fetchItems()` only. Extend with parallel pantry searches.

### Route constants for taps
- `AppRoutes.pantryFood` → food list
- `AppRoutes.shoppingListDetail(id)` → shopping list detail
- `AppRoutes.recipeDetail(id)` → recipe detail
- `AppRoutes.pantryFoodDetail(id)` → food item detail

</code_context>

<specifics>
## Specific Ideas

- Food expiry threshold: 7 days (consistent with `FoodExpiryAlertRow` pattern in FoodDashboardScreen)
- Max preview rows in `PantryExpiryWidget`: 3 items, with "See all" tap to `/pantry/food`
- `ActiveShoppingListWidget`: show most-recently-updated list (first in `shoppingListsControllerProvider.state.items`); if none, show empty-state prompt
- Shopping list progress: `checkedCount / totalCount` as LinearProgressIndicator
- Pantry search deferred loading: show skeleton rows while loading, hide section entirely if 0 results
- Premium gate redirect: free tier sees `_UpgradePrompt` at route level (not inline widget overlay) — cleaner than inline for top-level module routes

</specifics>

<deferred>
## Deferred

- Supplies search in GlobalSearchOverlay — deferred (low priority, reduces API calls per search)
- Shopping list creation from dashboard widget — deferred (use existing FAB + `/shopping/new` route)
- Recipe readiness push notification when food stock changes — deferred
- Batches routes (`/pantry/food/:id/batches`, `/pantry/supplies/:id/batches`) still placeholder — not in Phase 61 scope

</deferred>
