# Phase 97: Dashboard Registry + Search Expansion + Quick-Create — UI Design Contract

**Phase:** 97 of v7.3 Pantry Parity
**Status:** Approved (autonomous — no UI-researcher subagent available; defaults applied from CONTEXT.md, existing utilities-registry pattern from Phases 80-85, and existing quick-create / search overlay widgets)
**Date:** 2026-07-11

---

## Purpose

Lock the visual + interaction contracts for four cross-cutting UX surfaces introduced in Phase 97:
1. Dashboard widget registry migration — the two hardcoded pantry widgets (expiry + active shopping list) plus three pantry widgets reused from food/recipes modules (warnings banner, recent items, active recipes) become `DashboardWidgetRegistration` entries.
2. Global search fan-out to supplies, tags, and locations.
3. Quick-create FAB cells for pantry food, pantry supplies, shopping list, recipe.
4. Desktop hotkey `cmd+K` / `ctrl+K` opening the global search overlay.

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
- `SectionHeader`
- `SubscriptionGuard` (premium-tier gate)
- `SearchResultTile` (items results)
- `FoodWarningBanner`, `FoodRecentItemsSection` (reuse from food module)
- `PantryExpiryWidget`, `ActiveShoppingListWidget` (already in dashboard)

---

## 2. Dashboard Widget Registry

### Location
`lib/features/dashboard/pantry_registry.dart` — colocated with the dashboard feature (matches `lib/features/dashboard/utilities/widget_*.dart` pattern).

### Layout
Registry list of `DashboardWidgetRegistration` (existing model — see `lib/features/dashboard/registry.dart`):

```dart
final pantryDashboardWidgets = <DashboardWidgetRegistration>[
  DashboardWidgetRegistration(
    id: 'pantry.warnings',
    component: 'Dashboard/Pantry/FoodWarningsWidget.vue',
    order: 0,
    builder: () => const PantryFoodWarningsWidget(),
  ),
  DashboardWidgetRegistration(
    id: 'pantry.recentFood',
    component: 'Dashboard/Pantry/RecentFoodItemsSection.vue',
    order: 1,
    builder: () => const PantryRecentFoodSection(),
  ),
  DashboardWidgetRegistration(
    id: 'pantry.expiry',
    component: 'Dashboard/Pantry/PantryExpiryWidget.vue',
    order: 2,
    builder: () => const PantryExpiryWidget(),
  ),
  DashboardWidgetRegistration(
    id: 'pantry.activeShoppingList',
    component: 'Dashboard/Pantry/ActiveShoppingListWidget.vue',
    order: 3,
    builder: () => const ActiveShoppingListWidget(),
  ),
  DashboardWidgetRegistration(
    id: 'pantry.activeRecipes',
    component: 'Dashboard/Pantry/ActiveRecipesWidget.vue',
    order: 4,
    builder: () => const ActiveRecipesWidget(),
  ),
];
```

### Section header remains visible
The hardcoded `SectionHeader(label: 'Pantry Snapshot')` in `dashboard_screen.dart` is preserved. Only the widgets below it move to the registry.

### Wiring
- `dashboard_screen.dart` replaces the three hardcoded `SubscriptionGuard(child: ...)` blocks for pantry widgets with a single `SubscriptionGuard(child: _PantryDashboardWidgets())` that iterates `pantryDashboardWidgets` (same pattern as `_UtilitiesDashboardWidgets`).
- All pantry widgets stay inside the existing `SubscriptionGuard(requiredTier: premium, featureName: 'Pantry')`.
- `PrintingSpoolsWidget`, `SubscriptionTrackerWidget`, `_UtilitiesDashboardWidgets` continue to use their own guards — unchanged.

---

## 3. New Thin Widget Wrappers

### `PantryFoodWarningsWidget`
- `ConsumerWidget`, no constructor args.
- Watches `foodControllerProvider` (existing), filters items whose `safetyWarning != null`, passes list to `FoodWarningBanner`.
- Empty list → `SizedBox.shrink()` (matches `FoodWarningBanner`'s built-in empty handling).

### `PantryRecentFoodSection`
- `ConsumerWidget`, no constructor args.
- Watches `foodControllerProvider`, takes first 5 items, passes to `FoodRecentItemsSection` with `onSeeAll` / `onOpenItem` routed to `AppRoutes.pantryFood`.

### `ActiveRecipesWidget`
- `ConsumerWidget`, no constructor args.
- Calls `ref.read(recipesRepositoryProvider).fetchRecipes(RecipeQuery(limit: 3))` inside a `FutureBuilder`.
- Renders a vertical `ListView` of `RecipeCard` (existing) capped at 3 entries.
- Empty list → `EmptyStateView(icon: Icons.menu_book_outlined, title: l10n.recipesEmpty)`.

---

## 4. Global Search Expansion

### Location
`lib/features/search/ui/global_search_overlay.dart` — same file, add to existing `_executeSearch` fan-out.

### Layout
Existing `_PantrySearchSection` (food / recipes / shopping) becomes 3 sub-sections:
1. **Pantry → Food** (existing food list tiles) — `Icons.set_meal_outlined`
2. **Pantry → Supplies** (new) — server query `suppliesRepositoryProvider.fetchSupplyItems(SupplyItemQuery(search: q, pageSize: 5))`, `Icons.inventory_2_outlined` (already used in registry; reuse), tile shows `supply.name` + `category.name` subtitle.
3. **Pantry → Tags** (new) — client-filtered `tagsRepositoryProvider.fetchTags()`, matched by `name.toLowerCase().contains(q)`, capped at 5, `Icons.label_outlined`, tile shows `tag.name` + `tag.description` (if present) subtitle.
4. **Pantry → Locations** (new) — client-filtered `locationsRepositoryProvider.fetchLocations()`, matched by `name.toLowerCase().contains(q)`, capped at 5, `Icons.location_on_outlined`, tile shows `location.name`.
5. **Recipes** (existing) — unchanged.
6. **Shopping Lists** (existing) — unchanged.

Section header changes from `'Pantry'` to `'Pantry → Food'` for the food-only subsection; new subsections get their own headers (`'Pantry → Supplies'`, `'Pantry → Tags'`, `'Pantry → Locations'`) — preserving the existing label style.

### Tile
Reuse `ListTile` with `leading: Icon`, `title: Text(name)`. No new tile subtype needed — `SearchResultTile` is `ItemSummary`-shaped; pantry results have heterogeneous shapes, so direct `ListTile` (already used in `_PantrySearchSection`) is the established pattern.

### Routing on tap
- supplies → `AppRoutes.pantrySuppliesDetail(supply.id)` (existing route; verify name in `app_router.dart`)
- tags → `AppRoutes.tags` (existing; tag detail screen may not exist — route to list with deep-link to `tag.id` if route exists, else `AppRoutes.tags`)
- locations → `AppRoutes.locationDetail(location.id)` (existing)

### Debounce + min-length
Unchanged: `Env.globalSearchDebounceMsec = 300`, `Env.searchMinChars = 2`. Already enforced in `_onSearchChanged`.

### Error handling
One failed fan-out branch sets its sublist empty; the other branches continue. Catch is shared (existing try/catch covers all `Future.wait` items).

---

## 5. Quick-Create FAB Cells

### Location
`lib/features/shell/widgets/quick_create_sheet.dart` — extend the existing `_QuickCell` Row with up to 7 cells.

### Layout
Row becomes a 2-row grid (or single row with horizontal scroll on compact). Width = `(cellWidth × nCells) + (spacing × (nCells-1))`. Each cell 56×56 circle + 2-line label max.

Cells (new, in order after existing 3):
- `Icons.set_meal_outlined` → "Pantry food" → `AppRoutes.pantryFoodNew`
- `Icons.local_drink_outlined` (or `Icons.inventory_2_outlined`) → "Pantry supplies" → `AppRoutes.pantrySuppliesNew`
- `Icons.shopping_cart_outlined` → "Shopping list" → `AppRoutes.shoppingNew`
- `Icons.menu_book_outlined` → "Recipe" → `AppRoutes.recipesNew`

### Gating
- Add optional constructor flags `canPantryFood`, `canPantrySupplies`, `canShopping`, `canRecipes` to `QuickCreateSheet`.
- Default to `false` if not provided (preserves backward compat).
- `QuickCreateFab` passes these as `true` (no granular permission strings exist yet for pantry/supplies/shopping/recipes write; backend enforces on the create endpoints themselves — UX shows affordances unconditionally for now). Hidden only if all flags are `false`.

### Cell style
Identical to existing `_QuickCell` (56×56 circle, accent-soft background, accent icon, 13/w700 label below). No new component.

---

## 6. Hotkey: `cmd+K` / `ctrl+K`

### Location
`lib/core/routing/adaptive_shell.dart` — extend `_wrapWithShortcuts` shortcut map.

### Mapping
```dart
LogicalKeySet(modifier, LogicalKeyboardKey.keyK): const _OpenSearchIntent(),
```
Added alongside the existing `cmd+F` → `_OpenSearchIntent` mapping. Single intent, two shortcuts.

### Tooltip
Update `_SearchButton` tooltip on desktop from `'Search (Ctrl+F)'` / `'Search (⌘F)'` to include the K variant: `'Search (Ctrl+F / Ctrl+K)'` / `'Search (⌘F / ⌘K)'`. (Or keep it short — see Tooltip section below.)

### Tooltip (decisive default — single string)
Replace existing tooltip with platform-appropriate single label:
- macOS: `'Search  ⌘K'`
- Linux/Windows: `'Search  Ctrl+K'`

(Both cmd+F and cmd+K remain bound; tooltip shows the K variant because it's the more discoverable modern shortcut. Update existing tooltip test in `adaptive_shell_shortcuts_test.dart` accordingly.)

### Visibility
Hotkey only active when `_wrapWithShortcuts` returns the wrapped widget (i.e., `isDesktop` is true). No change to mobile/tablet behavior.

---

## 7. Test Surface

- `test/features/dashboard/pantry_registry_test.dart` — registry contains 5 widgets in expected order with stable IDs.
- `test/features/search/global_search_overlay_test.dart` — extend with stub repositories for supplies/tags/locations; verify fan-out fires all 6 calls after debounce.
- `test/features/shell/quick_create_sheet_test.dart` — extend with `canPantryFood/canPantrySupplies/canShopping/canRecipes` flags → verify 7-cell grid renders when all true; verify gating hides cells when flags false.
- `test/core/routing/adaptive_shell_shortcuts_test.dart` — extend with `Ctrl+K` keyboard event; verify `_OpenSearchIntent` fires. Update tooltip assertion.

---

## 8. Out of Scope

- No new permissions API surface (no `pantryFood:write` etc.) — backend already enforces.
- No tile-type variants for supplies/tags/locations (ListTile is sufficient; mirrors existing pantry section).
- No new `DashboardModuleRegistration` for pantry — pantry stays as a `SectionHeader` + `SubscriptionGuard` block in `dashboard_screen.dart`. Module registration is reserved for cross-cutting top-level modules (utilities pattern).