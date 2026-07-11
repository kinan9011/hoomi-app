# Phase 97: Dashboard Registry + Search Expansion + Quick-Create — Summary

**Phase:** 97 of v7.3 Pantry Parity
**Status:** Complete (passed)
**Commit:** afba330d
**Date:** 2026-07-11

---

## Goal

Migrate hardcoded pantry dashboard widgets into the `DashboardWidgetRegistration` pattern already used by utilities; expand `global_search_overlay.dart` to fan out to supplies + tags + locations; add pantry-related cells to the quick-create FAB; wire `cmd+K` / `ctrl+K` to open global search on desktop.

---

## Delivered

### 1. Dashboard Widget Registry — `lib/features/dashboard/pantry_registry.dart`
5 `DashboardWidgetRegistration` entries mirroring the utilities pattern:
- `pantry.warnings` → `PantryFoodWarningsWidget` (ConsumerWidget wrapping `FoodWarningBanner`)
- `pantry.recentFood` → `PantryRecentFoodSection` (ConsumerWidget wrapping `FoodRecentItemsSection`)
- `pantry.expiry` → existing `PantryExpiryWidget` (no-arg)
- `pantry.activeShoppingList` → existing `ActiveShoppingListWidget` (no-arg)
- `pantry.activeRecipes` → new `ActiveRecipesWidget` (3-card cap via `FutureBuilder` + `RecipeCard`)

`lib/features/dashboard/ui/dashboard_screen.dart` now collapses the 3 hardcoded `SubscriptionGuard(child: ...)` blocks into a single guard containing a new private `_PantryDashboardWidgets` that iterates the registry (mirrors `_UtilitiesDashboardWidgets` exactly).

Premium-tier gating preserved (`SubscriptionTier.premium` + `featureName: 'Pantry'`).

### 2. Global Search Fan-Out — `lib/features/search/ui/global_search_overlay.dart`
`_executeSearch` now fires 7 parallel calls via `Future.wait`:
- items (existing), food (existing), supplies (new, server search), tags (new, client-filtered), locations (new, client-filtered), recipes (existing), shopping lists (existing)

`_PantrySearchSection` now renders 6 sub-sections instead of 1 monolithic "Pantry" header:
- **Food** (existing), **Supplies** (new, `Icons.inventory_2_outlined` + category subtitle), **Tags** (new, `Icons.label_outlined` + description subtitle), **Locations** (new, `Icons.location_on_outlined`), **Recipes** (existing), **Shopping Lists** (existing)

Tags/locations fetched fully then client-filtered by `name.toLowerCase().contains(query)` (capped at 5 each). Existing `Env.globalSearchDebounceMsec = 300` and `Env.searchMinChars = 2` unchanged.

Tap routing:
- supplies → `AppRoutes.pantrySuppliesDetail(id)`
- tags → `AppRoutes.tags`
- locations → `AppRoutes.locationDetail(id)`

### 3. Quick-Create FAB Cells — `lib/features/shell/widgets/quick_create_sheet.dart` + `quick_create_fab.dart`
Sheet constructor extended with 4 optional flags (default `false` for backward compat): `canPantryFood`, `canPantrySupplies`, `canShopping`, `canRecipes`. Layout switched from `Row` to `Wrap` so 7 cells auto-flow to a second line on narrow widths.

New cells (each 56×56 accent-soft circle + 2-line label):
- `Icons.set_meal_outlined` → `AppRoutes.pantryFoodNew`
- `Icons.local_drink_outlined` → `AppRoutes.pantrySuppliesNew`
- `Icons.shopping_cart_outlined` → `AppRoutes.shoppingNew`
- `Icons.menu_book_outlined` → `AppRoutes.recipesNew`

`QuickCreateFab` passes all 4 new flags as `true`. No granular permission strings exist for pantry/supplies/shopping/recipes write yet; backend enforces on the create endpoints. Ponytail-marked: tighten when permission strings land.

### 4. Hotkey `cmd+K` / `ctrl+K` — `lib/core/routing/adaptive_shell.dart`
Added `LogicalKeySet(modifier, LogicalKeyboardKey.keyK) → _OpenSearchIntent` to the existing `Shortcuts` map alongside the existing `cmd+F` mapping. Single intent, two shortcuts. `_SearchButton` tooltip updated:
- macOS: `'Search  ⌘K'`
- Linux/Windows: `'Search  Ctrl+K'`

Hotkey only active on desktop (`_wrapWithShortcuts` short-circuits on mobile/tablet).

### 5. Localization — `lib/l10n/app_{en,ar,de}.arb` + regenerated
4 new keys: `quickCreatePantryFood`, `quickCreatePantrySupplies`, `quickCreateShoppingList`, `quickCreateRecipe`. Translations provided in all 3 locales.

---

## Tests

| File | Status | Notes |
|------|--------|-------|
| `test/features/dashboard/pantry_registry_test.dart` (new) | ✅ 4/4 pass | Verifies registry count, ordered IDs, builder types, component paths |
| `test/features/search/global_search_overlay_test.dart` (extended) | ✅ 4/4 pass | Added stub repos for supplies/tags/locations; verifies fan-out fires all 3 calls + client filtering |
| `test/features/shell/quick_create_sheet_test.dart` (extended) | ✅ 10/10 pass | 7-cell test + 4 new gating tests + 5 legacy tests |
| `test/core/routing/adaptive_shell_shortcuts_test.dart` (extended) | ✅ 5/5 pass | Updated Ctrl+F → Ctrl/K tooltip assertion; added macOS ⌘K tooltip test |

Total: **23/23 Phase-97 tests pass**. `flutter analyze` on touched files: 0 new warnings (1 pre-existing `unused_local_variable` in `dashboard_screen.dart:44` — not introduced by Phase 97).

---

## Verification Gaps

- `quick_create_fab_test.dart` — pre-existing compilation error on HEAD (`The named parameter 'repository' isn't defined`); unrelated to Phase 97. Out of scope.
- Other pre-existing test compilation errors in dashboard_controller_test, dashboard_screen_test, settings/* tests, supplies_controller_test, etc. — pre-existing on HEAD, unrelated to Phase 97.
- No integration/E2E test for the new cmd+K hotkey — covered by the keyboard shortcut dispatch unit test.

---

## Files Touched

**New (8):**
- `lib/features/dashboard/pantry_registry.dart`
- `lib/features/dashboard/pantry/active_recipes_widget.dart`
- `lib/features/dashboard/pantry/pantry_food_warnings_widget.dart`
- `lib/features/dashboard/pantry/pantry_recent_food_section.dart`
- `test/features/dashboard/pantry_registry_test.dart`
- `.planning/phases/97-dashboard-search-quickcreate/97-UI-SPEC.md`
- `.planning/phases/97-dashboard-search-quickcreate/97-01-PLAN.md`
- `.planning/phases/97-dashboard-search-quickcreate/97-SUMMARY.md` (this file)

**Modified (14):**
- `lib/core/routing/adaptive_shell.dart` (cmd+K + tooltip)
- `lib/features/dashboard/ui/dashboard_screen.dart` (registry loop)
- `lib/features/search/ui/global_search_overlay.dart` (3 new fan-outs + 6 sub-sections)
- `lib/features/shell/widgets/quick_create_fab.dart` (4 new flags)
- `lib/features/shell/widgets/quick_create_sheet.dart` (4 new cells + Wrap layout)
- `lib/l10n/app_en.arb` (+4 keys)
- `lib/l10n/app_ar.arb` (+4 keys)
- `lib/l10n/app_de.arb` (+8 keys: 4 quickCreate + missing legacy ones)
- `lib/l10n/app_localizations.dart` + `app_localizations_{en,ar,de}.dart` (regenerated)
- `test/features/search/global_search_overlay_test.dart` (+2 tests + 3 stub repos)
- `test/features/shell/quick_create_sheet_test.dart` (5 new tests + legacy refresh)
- `test/core/routing/adaptive_shell_shortcuts_test.dart` (tooltip update + macOS test)

---

## Out of Scope (documented in UI-SPEC)

- No new `DashboardModuleRegistration` for pantry — `SectionHeader` + `SubscriptionGuard` pattern is sufficient; module registration is reserved for cross-cutting top-level modules (utilities pattern).
- No new permission strings for pantry/supplies/shopping/recipes write — backend enforces; FAB shows affordances unconditionally for now.
- No new tile-type for supplies/tags/locations — `ListTile` (already used in pantry section) is the established pattern.
- `activeRecipesWidget` is minimal (3-card cap, no filter UI) — full recipe dashboard screen exists separately at `AppRoutes.recipes`.

---

## Follow-up

- Phase 98 (pantry test suite lockdown) should address the pre-existing test compilation errors noted above.
- When granular permission strings for pantry/supplies/shopping/recipes write land, tighten the `QuickCreateFab` `_resolvePermissions` defaults (currently `true`).