# Phase 97: Dashboard Registry + Search Expansion + Quick-Create - Context

**Gathered:** 2026-07-11
**Status:** Ready for planning
**Depends on:** Phase 96

<domain>
## Phase Boundary

Migrate hardcoded pantry dashboard widgets into the `DashboardWidgetRegistration` pattern already used by utilities; expand `global_search_overlay.dart` to fan out to supplies + tags + locations; add pantry-related cells to the shell's quick-create FAB; wire `cmd+K` / `ctrl+K` to open global search on desktop.

</domain>

<decisions>
## Implementation Decisions

### Dashboard registry migration
- Define `DashboardWidgetRegistration` entries for: `pantryExpiryWidget`, `activeShoppingListWidget`, `foodWarningsWidget`, `recentFoodItemsSection`, `activeRecipesWidget`
- Create `lib/features/dashboard/pantry_registry.dart` colocated with the dashboard feature (matches utilities pattern)
- Remove hardcoded widgets from `lib/features/dashboard/ui/dashboard_screen.dart`; reference via registry
- Preserve premium-gating from `SubscriptionTier` (pantry/recipes/shopping require `tier.premium`)

### Search expansion
- `global_search_overlay.dart`: add fan-out to `suppliesRepositoryProvider`, `tagsRepositoryProvider`, `locationsRepositoryProvider` (alongside existing food/items/recipes/shopping)
- Result tile types: supplies item, tag, location — reuse `SearchResultTile` if shape allows, else add new tile subtypes
- Maintain existing debounce (`Env.globalSearchDebounceMsec = 300`) and min-length (`Env.searchMinChars = 2`)

### Quick-create FAB cells
- `quick_create_sheet.dart`: add cells for "Pantry food", "Pantry supplies", "Shopping list", "Recipe"
- Each cell routes to the corresponding create screen (already wired)
- Match the icon-grid style of existing item/location/tag cells

### Hotkey
- `cmd+K` (mac) / `ctrl+K` (others) on desktop opens `GlobalSearchOverlay.show()`
- Use `Shortcuts` + `Actions` widget at app root; only active when on desktop (desktop breakpoint from adaptive shell)

### Test additions
- `test/features/dashboard/pantry_registry_test.dart` (new): widgets present in registry
- `test/features/search/global_search_overlay_test.dart` (extend): supplies/tags/locations fan-out
- `test/features/shell/quick_create_sheet_test.dart` (extend): food/supplies/shopping/recipe cells
- `test/core/routing/adaptive_shell_shortcuts_test.dart` (extend): cmd+K / ctrl+K wiring

### Claude's Discretion
- Registry entry sort order (default: insertion order)
- Search result tile layout for supplies vs tags (default: title + subtitle, matches existing tile style)

</decisions>

