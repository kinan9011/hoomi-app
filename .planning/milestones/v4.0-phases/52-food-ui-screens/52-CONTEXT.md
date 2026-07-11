# Phase 52: Food UI Screens - Context

**Gathered:** 2026-05-21
**Status:** Ready for planning

<domain>
## Phase Boundary

Build all 5 Food UI screens (FoodDashboardScreen, FoodItemsListScreen, FoodItemCreateScreen, FoodItemDetailScreen, FoodCategoriesScreen) and ~12 supporting widgets. Replace `/pantry` placeholder with real FoodDashboardScreen. Wire all food routes in app_router.dart.

</domain>

<decisions>
## Implementation Decisions

### Food Dashboard Layout
- Stats grid: 2×2 card grid — mirrors existing `DashboardStatsGrid` pattern (total items, expiring soon, total value, health score)
- Expiry alerts: show 5 items max — enough context without overwhelming
- Recent items: food-specific `FoodItemCard` widget — shows name, category badge, quantity, expiry date
- Safety warnings: inline section below expiry alerts — always visible, no nav required

### Food Items List UX
- Filters: bottom sheet approach — mirrors `ItemsFilterSheet` pattern (category, location, status, expiry range)
- Item card fields: name, category badge, quantity, expiry date, status chip (expired/expiring/ok)
- Search: inline search bar — same pattern as `ItemsSearchField`
- Empty state action: "Add first food item" button → `/pantry/food/new`

### Create Form & Barcode
- Barcode scanner: push to existing `ScannerScreen` route, return scanned result to form — no new scanner UI
- First batch: optional — user can add batches after creation on detail screen
- Category picker: bottom sheet with `FoodCategoriesController` list + inline "Add new" option
- Form structure: single scroll form (name, category, barcode, notes, optional batch section)

### Detail Screen Structure
- Layout: single vertical scroll with sections — simpler than tabs (food has fewer sections than home items)
- Batch list: inline in detail scroll as expandable `FoodBatchRow` widget list
- Consume action: prominent FAB or action button in batch row — consume is primary action (D-01: via FoodDetailController)
- Price history: inline section showing last 5 price entries as simple list

### Claude's Discretion
- Categories screen: inline CRUD (add/edit/delete) within a list — no separate route needed
- File structure: `lib/features/food/ui/` with `widgets/` subdirectory
- Widget decomposition: ~12 widgets — `FoodItemCard`, `FoodStatsGrid`, `FoodExpiryAlertRow`, `FoodRecentItemsSection`, `FoodWarningBanner`, `FoodFilterSheet`, `FoodBatchRow`, `FoodConsumeSheet`, `FoodCategoryPickerSheet`, `FoodPriceHistorySection`, `FoodCategoryRow`, `FoodBarcodeField`
- All screens use `ConsumerStatefulWidget` (list, create) or `ConsumerWidget` (dashboard, detail, categories)
- Error/loading: reuse `LoadingView`, `ErrorView`, `EmptyStateView` from core/widgets

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `core/widgets/loading_view.dart`, `error_view.dart`, `empty_state_view.dart` — standard loading/error/empty states
- `core/widgets/section_header.dart` — section headers with optional action button
- `shell/widgets/quick_create_fab.dart` — FAB pattern
- `features/scanner/ui/scanner_screen.dart` — existing barcode scanner, push via GoRouter and return result
- `dashboard/ui/widgets/dashboard_stats_grid.dart` — 2×2 stats grid reference pattern
- `items/ui/widgets/items_filter_sheet.dart` — bottom sheet filter reference pattern

### Established Patterns
- Colors: `Theme.of(context).extension<HoomiColors>()!`
- Spacing: `HoomiSpacing.sm/md/lg/xl`
- Typography: `Theme.of(context).extension<HoomiTypography>()!`
- Provider access: `ref.watch(foodControllerProvider)` + `ref.read(foodControllerProvider.notifier)`
- Detail controller: `ref.watch(foodDetailControllerProvider(itemId))`
- Categories controller: `ref.watch(foodCategoriesControllerProvider)`
- Status checks: `state.status == FoodStatus.loading && state.items.isEmpty`

### Integration Points
- Router: all 5 food routes already exist as `_buildPlaceholderScreen` in `app_router.dart` — replace builders
- `/pantry` → `FoodDashboardScreen()` (currently shows placeholder)
- `/pantry/food` → `FoodItemsListScreen()`
- `/pantry/food/new` → `FoodItemCreateScreen()`
- `/pantry/food/categories` → `FoodCategoriesScreen()`
- `/pantry/food/:id` → `FoodItemDetailScreen(id: state.pathParameters['id']!)`
- Consume action goes through `FoodDetailController.consumeItem()` — not directly via repository (D-01)
- After consume: no optimistic update, wait for re-fetch (D-02)

</code_context>

<specifics>
## Specific Ideas

No specific requirements — open to standard approaches following existing codebase patterns.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>
