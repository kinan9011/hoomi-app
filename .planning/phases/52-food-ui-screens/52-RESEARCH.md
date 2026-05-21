# Phase 52: Food UI Screens — Research

**Researched:** 2026-05-21
**Domain:** Flutter / Riverpod / GoRouter — pantry food feature UI
**Confidence:** HIGH (all findings from direct codebase inspection)

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- Stats grid: 2×2 card grid — mirrors `DashboardStatsGrid` pattern
- Expiry alerts: max 5 items
- Recent items: `FoodItemCard` widget (name, category badge, quantity, expiry date)
- Safety warnings: inline section, always visible
- Filters: bottom sheet approach mirroring `ItemsFilterSheet`
- Item card fields: name, category badge, quantity, expiry date, status chip
- Search: inline search bar, same pattern as `ItemsSearchField`
- Empty state action: "Add first food item" button → `/pantry/food/new`
- Barcode scanner: push existing `ScannerScreen` route, return result to form
- First batch: optional on create form
- Category picker: bottom sheet with inline "Add new" option
- Form structure: single scroll form
- Detail layout: single vertical scroll (no tabs)
- Batch list: inline in detail scroll as expandable `FoodBatchRow`
- Consume action: via `FoodDetailController.consumeItem()` (D-01)
- After consume: no optimistic update, wait for re-fetch (D-02)
- Price history: inline, last 5 entries

### Claude's Discretion
- Categories screen: inline CRUD (add/edit/delete) within list — no separate route
- File structure: `lib/features/food/ui/` with `widgets/` subdirectory
- Widget decomposition: ~12 widgets as enumerated in CONTEXT.md
- ConsumerWidget types: see screen-by-screen decisions in CONTEXT.md
- Error/loading: reuse `LoadingView`, `ErrorView`, `EmptyStateView`

### Deferred Ideas (OUT OF SCOPE)
None — discussion stayed within phase scope.
</user_constraints>

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| FOOD-01 | Food dashboard: stats, quick filters, recent items | FoodStats model + foodRepository.fetchStats() exists; foodControllerProvider provides items list |
| FOOD-02 | Browse food items: pagination, filters, pull-to-refresh | foodControllerProvider has loadMore/refresh/applyFilters; FoodState.hasMore drives pagination footer |
| FOOD-03 | Create food item: all fields + optional first batch | FoodItemCreate model confirmed; firstBatch is non-optional in model — form must always construct it (even with defaults) |
| FOOD-04 | View food item detail: aggregated quantity/expiry/price, warnings, price history | foodDetailControllerProvider(id) family; FoodItemOut has batches, warnings, price embedded |
| FOOD-05 | Consume food (FEFO) | FoodDetailController.consumeItem(ConsumeRequest) confirmed — takes quantity only, backend handles FEFO |
| FOOD-06 | CRUD food batches | FoodDetailController.addBatch/updateBatch/deleteBatch confirmed |
| FOOD-07 | CRUD food categories | FoodCategoriesController CRUD confirmed |
| FOOD-08 | Barcode scan → OpenFoodFacts lookup | foodRepository.lookupBarcode(String) exists; returns FoodBarcodeResult |
| FOOD-09 | Safety warnings | FoodItemOut.warnings: List<FoodWarningOut> embedded in item detail |
| FOOD-10 | Audit log | Not in Phase 52 scope — FOOD-10 deferred (no audit UI in screen inventory) |
</phase_requirements>

---

## Summary

Phase 52 builds all 5 Food UI screens plus ~12 widgets that consume the controllers and models delivered in Phase 51. The backend layer (repository, controllers, models) is complete and fully verified. This phase is pure UI implementation — no new data layer work.

The central planning challenge is that `FoodItemCreate` requires `firstBatch` as non-nullable in the model, but the UX treats it as optional. The executor must construct a default-valued `FoodItemBatchCreate` when the user skips the batch section (all empty fields map to safe defaults). This is the only data-contract mismatch between the UI spec and the model.

A secondary finding: the UI-SPEC states `FoodDashboardScreen` uses `ref.watch(dashboardControllerProvider)` for stats, but `dashboardControllerProvider` is the home/items dashboard — it has no food stats. The food dashboard must either use a new `FutureProvider<FoodStats>` that calls `foodRepository.fetchStats()`, or the `FoodController` must grow a `loadStats()` method. This is a gap the planner must address.

**Primary recommendation:** Follow the itemsListScreen pattern (ConsumerStatefulWidget + pagination footer + inline search) for `FoodItemsListScreen`; follow the DashboardScreen pattern (ConsumerWidget + multiple section providers) for `FoodDashboardScreen`. All five routes are pre-registered in app_router.dart as `_buildPlaceholderScreen` — only the builder lambdas need replacement.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Food stats fetch | Controller/Provider | Repository | `foodRepository.fetchStats()` exists; needs a FutureProvider wrapper |
| Items list + pagination | Controller (FoodController) | UI (FoodItemsListScreen) | loadMore/hasMore/applyFilters in controller; UI drives triggers |
| Item detail + batch CRUD | Controller (FoodDetailController) | UI (FoodItemDetailScreen) | All mutations via controller, UI watches state and reacts |
| Category CRUD | Controller (FoodCategoriesController) | UI (FoodCategoriesScreen) | create/update/delete already in controller |
| Barcode lookup | Repository direct | UI (FoodBarcodeField + FoodItemCreateScreen) | No controller method; screen calls repo via ref.read |
| Route wiring | Router (app_router.dart) | — | All 5 routes pre-registered as placeholders |
| Theme tokens | Theme extensions | — | HoomiColors, HoomiTypography, HoomiSpacing via ThemeExtension |

---

## Standard Stack

### Core (all [VERIFIED: codebase direct inspection])

| Library | Source | Purpose |
|---------|--------|---------|
| `flutter_riverpod` | pubspec + controllers | State management — StateNotifier + ConsumerWidget/ConsumerStatefulWidget |
| `go_router` | app_router.dart | Navigation — `context.push`, `context.pop`, `AppRoutes.*` constants |
| `freezed` + `json_serializable` | food_models.dart | Model generation — all food models use `@freezed` |
| `mobile_scanner` | scanner_screen.dart | Barcode scanning — existing ScannerScreen uses MobileScannerController |
| Material 3 + HoomiColors | core/theme/ | Design system — ThemeExtension pattern throughout |

### Supporting

| Library | Source | Purpose |
|---------|--------|---------|
| `intl` | dashboard_stats_grid.dart | Number/date formatting — `NumberFormat.decimalPattern`, `DateFormat` |
| `cached_network_image` | item_card.dart | Network images with auth headers |

### No New Packages Required
All capabilities needed for Phase 52 are available via existing dependencies. No new pubspec additions.

---

## Package Legitimacy Audit

No new packages are installed in this phase. All dependencies exist in the project.

**Packages removed due to slopcheck:** none
**Packages flagged:** none

---

## Architecture Patterns

### Recommended Project Structure

```
lib/features/food/ui/
├── food_dashboard_screen.dart      # ConsumerWidget
├── food_items_list_screen.dart     # ConsumerStatefulWidget
├── food_item_create_screen.dart    # ConsumerStatefulWidget
├── food_item_detail_screen.dart    # ConsumerWidget
├── food_categories_screen.dart     # ConsumerWidget
└── widgets/
    ├── food_stats_grid.dart        # ConsumerWidget — FoodStats input
    ├── food_item_card.dart         # ConsumerWidget — FoodItemOut input
    ├── food_expiry_alert_row.dart  # StatelessWidget — FoodItemOut input
    ├── food_recent_items_section.dart  # ConsumerWidget — List<FoodItemOut>
    ├── food_warning_banner.dart    # StatelessWidget — List<FoodWarningOut>
    ├── food_filter_sheet.dart      # ConsumerStatefulWidget — FoodItemQuery
    ├── food_batch_row.dart         # StatelessWidget — FoodItemBatchOut + callback
    ├── food_consume_sheet.dart     # ConsumerStatefulWidget — itemId, batchId
    ├── food_category_picker_sheet.dart  # ConsumerWidget — selected categoryId
    ├── food_price_history_section.dart  # StatelessWidget — List<FoodItemBatchOut>
    ├── food_category_row.dart      # StatelessWidget — FoodCategoryOut + callbacks
    └── food_barcode_field.dart     # StatefulWidget — value + onScanned callback
```

### Pattern 1: ConsumerStatefulWidget for Mutable Screen State

Used by `FoodItemsListScreen` and `FoodItemCreateScreen`.

```dart
// Source: lib/features/items/ui/items_list_screen.dart [VERIFIED: codebase]
class FoodItemsListScreen extends ConsumerStatefulWidget {
  const FoodItemsListScreen({super.key});
  @override
  ConsumerState<FoodItemsListScreen> createState() => _FoodItemsListScreenState();
}

class _FoodItemsListScreenState extends ConsumerState<FoodItemsListScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(foodControllerProvider);
    final controller = ref.read(foodControllerProvider.notifier);
    // ...
  }
}
```

### Pattern 2: ConsumerWidget for Read-Only Screens

Used by `FoodDashboardScreen`, `FoodItemDetailScreen`, `FoodCategoriesScreen`.

```dart
// Source: lib/features/dashboard/ui/dashboard_screen.dart [VERIFIED: codebase]
class FoodItemDetailScreen extends ConsumerWidget {
  const FoodItemDetailScreen({super.key, required this.itemId});
  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(foodDetailControllerProvider(itemId));
    final colors = Theme.of(context).extension<HoomiColors>()!;
    // ...
  }
}
```

### Pattern 3: Route Replacement (GoRouter)

All 5 food routes are pre-registered as `_buildPlaceholderScreen` in `app_router.dart`. Replacement is builder-swap only — no structural router changes.

```dart
// BEFORE (current) [VERIFIED: app_router.dart line 266-281]
GoRoute(
  path: AppRoutes.pantry,
  builder: (context, state) =>
      _buildPlaceholderScreen(context, AppRoutes.pantry),
  routes: [
    GoRoute(
      path: 'food',
      builder: (c, s) => _buildPlaceholderScreen(c, AppRoutes.pantryFood),
      routes: [
        GoRoute(path: 'new', builder: (c, s) => _buildPlaceholderScreen(c, AppRoutes.pantryFoodNew)),
        GoRoute(path: 'categories', builder: (c, s) => _buildPlaceholderScreen(c, AppRoutes.pantryFoodCategories)),
        GoRoute(
          path: ':id',
          builder: (c, s) => _buildPlaceholderScreen(c, '/pantry/food/:id'),
          // ...
        ),
      ],
    ),
  ],
),

// AFTER (Phase 52)
GoRoute(
  path: AppRoutes.pantry,
  builder: (context, state) => const FoodDashboardScreen(),
  routes: [
    GoRoute(
      path: 'food',
      builder: (c, s) => const FoodItemsListScreen(),
      routes: [
        GoRoute(path: 'new', builder: (c, s) => const FoodItemCreateScreen()),
        GoRoute(path: 'categories', builder: (c, s) => const FoodCategoriesScreen()),
        GoRoute(
          path: ':id',
          builder: (c, s) => FoodItemDetailScreen(id: s.pathParameters['id']!),
        ),
      ],
    ),
  ],
),
```

### Pattern 4: Pagination Footer

Mirror `ItemsPaginationFooter` exactly. The `FoodController` already exposes `hasMore`, `isLoadingMore`, `appendError` on `FoodState`.

```dart
// Source: lib/features/items/ui/widgets/items_pagination_footer.dart [VERIFIED: codebase]
// FoodPaginationFooter uses same structure:
// - appendError != null → inline error + retry
// - isLoadingMore → centered spinner text
// - hasMore → FilledButton("Load more", onPressed: controller.loadMore)
// - else → "All items shown" muted text
```

### Pattern 5: HoomiCard Usage

```dart
// Source: lib/core/widgets/hoomi_card.dart [VERIFIED: codebase]
HoomiCard(
  // style defaults to HoomiCardStyle.elevated (surface bg, hairlineSoft border, md shadow)
  // style: HoomiCardStyle.outlined — for category items
  // style: HoomiCardStyle.flat — for surfaceAlt fill
  onTap: () => context.push(AppRoutes.pantryFoodDetail(item.id)),
  child: Row(/* ... */),
)
```

### Pattern 6: SectionHeader Widget

```dart
// Source: lib/core/widgets/section_header.dart [VERIFIED: codebase]
SectionHeader(
  label: 'Expiring Soon',        // auto-uppercased internally
  actionLabel: 'See all',         // optional
  onAction: () => context.push(AppRoutes.pantryFood),
)
```

### Pattern 7: ConfirmDeleteSheet Usage

```dart
// Source: lib/core/widgets/confirm_delete_sheet.dart [VERIFIED: codebase]
showModalBottomSheet<void>(
  context: context,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusXl)),
  ),
  builder: (_) => ConfirmDeleteSheet(
    icon: Icons.delete_outline,
    title: l10n.foodDeleteItemTitle,
    description: l10n.foodDeleteItemDescription,
    destructiveLabel: l10n.delete,
    keepLabel: l10n.keep,
    onConfirm: () => ref.read(foodDetailControllerProvider(itemId).notifier).deleteItem(),
  ),
);
```

### Anti-Patterns to Avoid

- **Raw hex colors:** Always use `Theme.of(context).extension<HoomiColors>()!` — never `Color(0xFF...)`.
- **Literal spacing values:** Always use `HoomiSpacing.*` or `density.cardPad/rowPad/gap` — never `EdgeInsets.all(16)`.
- **Direct repository calls from widgets:** UI calls controllers only; controllers call repository.
- **Optimistic updates:** All mutations wait for re-fetch (`FoodDetailController._loadDetail(refreshing: true)` runs after each mutation).
- **Calling `ref.read` in `build`:** Only `ref.watch` in build; `ref.read` only in callbacks.
- **Creating TextEditingController inside build:** Always in `initState`, dispose in `dispose`.

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Loading states | Custom spinner widget | `LoadingView(message: ...)` | Consistent semantics, existing pattern |
| Error states | Custom error display | `ErrorView(message: ..., onRetry: ...)` | Consistent retry UX |
| Empty states | Custom empty widget | `EmptyStateView(icon:, title:, subtitle:, action:)` | Consistent across all screens |
| Destructive confirmation | Custom dialog | `ConfirmDeleteSheet(...)` via `showModalBottomSheet` | Already implemented, covers danger colors |
| Section headers | Custom row widget | `SectionHeader(label:, actionLabel:, onAction:)` | Available in core/widgets |
| Cards | Custom Container | `HoomiCard(style:, onTap:, child:)` | Handles density, shadows, borders, ink |
| Barcode scanning | Custom camera UI | Push to `AppRoutes.scan` (`/scan`) | Full `ScannerScreen` with lifecycle, permissions, desktop fallback |
| Pagination footer | Custom load-more UI | `ItemsPaginationFooter` (or food clone) | Handles error/loading/hasMore states |

---

## Critical Gaps Found During Research

### GAP-01: FoodController Has No `createItem()` Method
**Finding:** `FoodController` (food_controller.dart) has only: `load`, `refresh`, `retry`, `loadMore`, `applyFilters`, `clearFilters`. No `createItem`.
**Impact:** The CONTEXT.md create form description `ref.read(foodControllerProvider.notifier).createItem()` is incorrect.
**Resolution:** `FoodItemCreateScreen` must call `foodRepository.createFoodItem(request)` directly via `ref.read(foodRepositoryProvider)`, then `ref.read(foodControllerProvider.notifier).refresh()` after success. Alternatively, add `createItem()` to `FoodController` as a mutation method with its own status fields. **Planner must choose and make explicit.**

### GAP-02: No FoodStats Provider Exists
**Finding:** `foodRepository.fetchStats()` exists and returns `FoodStats`, but no Riverpod provider wraps it. `dashboardControllerProvider` is for the home/items dashboard — it has no food stats.
**Impact:** `FoodDashboardScreen` cannot watch food stats without a new provider.
**Resolution:** Create `foodStatsProvider = FutureProvider<FoodStats>((ref) => ref.read(foodRepositoryProvider).fetchStats())` in Phase 52. This is straightforward and consistent with Riverpod patterns in the codebase. Planner should schedule this as an explicit Wave 0 task.

### GAP-03: FoodItemCreate.firstBatch Is Non-Optional
**Finding:** `FoodItemCreate` model (food_models.dart line 175) declares `required FoodItemBatchCreate firstBatch`. The create screen treats the batch section as "optional."
**Impact:** The form must always construct a `FoodItemBatchCreate`. When the user skips the batch section, the screen must pass a default `FoodItemBatchCreate(quantity: 0, batchNumber: '', lotNumber: '', manufacturer: '', notes: '')`.
**Resolution:** The create screen always constructs the batch object; defaults handle the "skip" case. Document this in the create screen task so executors don't leave `firstBatch` null and break at compile time.

### GAP-04: Barcode Scan — Scanner Returns to Item Detail, Not Form
**Finding:** `ScannerScreen._processValue` navigates via `context.push(AppRoutes.itemDetail(...))` for matches, or shows `ScanNotFoundSheet`. It does NOT return a barcode string to the calling screen.
**Impact:** The "push ScannerScreen and return result" flow described in CONTEXT.md cannot use the current `ScannerScreen` as-is for the food barcode field. The existing scanner handles home-items lookup, not open-ended barcode capture.
**Resolution options:**
  a. Create a lightweight `FoodBarcodeScanScreen` that wraps `MobileScannerController` and pops with the raw barcode string — simpler, no surgery on existing scanner.
  b. Add a `returnBarcode: bool` parameter to `ScannerScreen` that changes its behavior — requires modifying shared code.
  **Recommendation:** Option (a) is safer. The `FoodBarcodeField` widget pushes `FoodBarcodeScanScreen` via `context.push<String>(route)` and awaits the result. Planner must schedule creation of this lightweight screen.

### GAP-05: L10n Keys Not Yet Defined
**Finding:** All copywriting strings from the UI-SPEC are new — they don't exist in `AppLocalizations` yet. The `app_en.arb` file needs all new keys added.
**Impact:** Every `l10n.foodXxx` reference is a compile error until keys are defined.
**Resolution:** Wave 0 task must add all l10n keys from the copywriting contract to `app_en.arb` and regenerate. This unblocks all subsequent screen tasks.

---

## Common Pitfalls

### Pitfall 1: FoodDetailController Family Provider Key
**What goes wrong:** Watching `foodDetailControllerProvider(itemId)` where `itemId` comes from `state.pathParameters['id']` — if the param is missing, throws.
**Prevention:** Always `final id = state.pathParameters['id']!` in the route builder before passing to screen. The `!` is safe because the route only matches when `:id` is present.

### Pitfall 2: Mutation Status Leak Between Navigations
**What goes wrong:** `FoodDetailState.consumeStatus` remains `FoodMutationStatus.success` when user navigates back and returns. Next consume shows stale success state.
**Prevention:** Call `controller.clearConsumeFeedback()` in `FoodConsumeSheet` after sheet closes (on success) or in the screen's `ref.listen` reaction. Mirror the `clearDeleteFeedback()` pattern in the controller.

### Pitfall 3: `showModalBottomSheet` context vs. `ref`
**What goes wrong:** Accessing `ref` inside the builder passed to `showModalBottomSheet` — `ref` is captured from the outer `build`, but the sheet outlives the widget rebuild cycle.
**Prevention:** Pass callbacks and data as constructor params to sheet widgets (e.g., `FoodConsumeSheet(itemId: id, batchId: batch.id)`). Don't capture `ref` directly in the sheet builder lambda.

### Pitfall 4: `FoodController` Not Refreshed After Create
**What goes wrong:** User creates a food item, pops back to list, but the new item doesn't appear because `foodControllerProvider` was not invalidated.
**Prevention:** After successful create, call `ref.read(foodControllerProvider.notifier).refresh()` before popping. Or `ref.invalidate(foodControllerProvider)` from the create screen.

### Pitfall 5: Density Tokens vs. Raw Spacing
**What goes wrong:** Using `HoomiSpacing.md` (16dp) where `density.gap` is required — breaks compact/cozy mode.
**Prevention:** Use `density.gap` between sections and cards; use `HoomiSpacing.sm/md/lg` for fixed structural padding (screen horizontal padding, within a single card). Check the UI-SPEC density exceptions table.

### Pitfall 6: `FoodItemCreate.firstBatch` Must Never Be Null
**What goes wrong:** Executor checks `if (batchEnabled)` and tries to pass `firstBatch: null` — compile error since field is `required`.
**Prevention:** Always construct `FoodItemBatchCreate` with safe defaults even when batch section is empty.

---

## Code Examples

### FoodController State Checks

```dart
// Source: food_controller.dart [VERIFIED: codebase]

// Loading (first load, no items yet):
state.status == FoodStatus.loading && state.items.isEmpty

// Error (no items, nothing to show):
state.status == FoodStatus.failure && state.items.isEmpty

// Empty (loaded, genuinely zero items):
state.status == FoodStatus.empty

// Pagination:
state.hasMore         // items.length < total
state.isLoadingMore
state.appendError     // non-null when loadMore fails
```

### FoodDetailController State Checks

```dart
// Source: food_detail_controller.dart [VERIFIED: codebase]

// Loading spinner:
state.status == FoodDetailStatus.loading

// Not found:
state.status == FoodDetailStatus.notFound

// Mutation in progress:
state.consumeStatus == FoodMutationStatus.submitting
state.deleteStatus == FoodMutationStatus.submitting
state.batchStatus == FoodMutationStatus.submitting

// Mutation succeeded:
state.consumeStatus == FoodMutationStatus.success
```

### FoodCategoriesController Usage

```dart
// Source: food_categories_controller.dart [VERIFIED: codebase]

// In FoodCategoriesScreen:
final state = ref.watch(foodCategoriesControllerProvider);
final controller = ref.read(foodCategoriesControllerProvider.notifier);

// Create:
await controller.createCategory(FoodCategoryCreate(name: name, description: desc));

// Update:
await controller.updateCategory(id, FoodCategoryUpdate(name: name, description: desc));

// Delete:
await controller.deleteCategory(id);

// After mutation — check:
state.mutationStatus == FoodCategoryMutationStatus.success
state.mutationStatus == FoodCategoryMutationStatus.failure
// then: controller.clearMutationFeedback()
```

### Recommended FoodStats Provider (New — Wave 0)

```dart
// New file: lib/features/food/data/food_stats_provider.dart
// [ASSUMED — pattern inferred from codebase FutureProvider conventions]

final foodStatsProvider = FutureProvider.autoDispose<FoodStats>((ref) {
  return ref.read(foodRepositoryProvider).fetchStats();
});
```

### FoodItemCard Expiry Chip Logic

```dart
// Source: 52-UI-SPEC.md + FoodItemOut.expiryDate field [VERIFIED: food_models.dart]
// expiryDate: DateTime? — null means no expiry set

Widget _buildExpiryChip(DateTime? expiryDate, HoomiColors colors) {
  if (expiryDate == null) return const SizedBox.shrink();
  final now = DateTime.now();
  final daysUntilExpiry = expiryDate.difference(now).inDays;
  if (daysUntilExpiry < 0) {
    return _StatusChip('Expired', colors.danger);
  } else if (daysUntilExpiry <= 7) {
    return _StatusChip('Expires in $daysUntilExpiry days', colors.warning);
  } else {
    return _StatusChip('Expires ${DateFormat('MMM d').format(expiryDate)}', colors.success);
  }
}
```

### FoodFilterSheet Bottom Sheet Invocation

```dart
// Source: items_list_screen.dart pattern [VERIFIED: codebase]
await showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  backgroundColor: Theme.of(context).extension<HoomiColors>()!.surface,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(
      top: Radius.circular(HoomiSpacing.radiusLg),
    ),
  ),
  builder: (_) => FoodFilterSheet(
    initialQuery: state.query,
    onApply: ({required String? categoryId, bool? expired, bool? expiringSoon, bool? lowStock}) {
      return controller.applyFilters(
        categoryId: categoryId,
        expired: expired,
        expiringSoon: expiringSoon,
        lowStock: lowStock,
      );
    },
  ),
);
```

---

## Environment Availability

Step 2.6: SKIPPED — Phase 52 is pure UI code. No new external tools, services, or runtimes required beyond what Phase 51 established. `mobile_scanner` is already in pubspec.

---

## Validation Architecture

> `workflow.nyquist_validation` key status in config.json: absent — treated as enabled.

### Test Framework

| Property | Value |
|----------|-------|
| Framework | Flutter test (built-in) |
| Config file | none (flutter test standard) |
| Quick run command | `flutter test test/features/food/` |
| Full suite command | `flutter test` |

### Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| FOOD-01 | FoodDashboardScreen renders stats, expiry alerts, recent items | widget | `flutter test test/features/food/food_dashboard_screen_test.dart` | ❌ Wave 0 |
| FOOD-02 | FoodItemsListScreen loads, paginates, filters | widget | `flutter test test/features/food/food_items_list_screen_test.dart` | ❌ Wave 0 |
| FOOD-03 | FoodItemCreateScreen form validates + submits | widget | `flutter test test/features/food/food_item_create_screen_test.dart` | ❌ Wave 0 |
| FOOD-04 | FoodItemDetailScreen renders item detail, batches, price history | widget | `flutter test test/features/food/food_item_detail_screen_test.dart` | ❌ Wave 0 |
| FOOD-05 | FoodConsumeSheet validates quantity, calls consumeItem | widget | `flutter test test/features/food/widgets/food_consume_sheet_test.dart` | ❌ Wave 0 |
| FOOD-06 | FoodBatchRow render + add/delete batch flow | widget | `flutter test test/features/food/widgets/food_batch_row_test.dart` | ❌ Wave 0 |
| FOOD-07 | FoodCategoriesScreen CRUD actions | widget | `flutter test test/features/food/food_categories_screen_test.dart` | ❌ Wave 0 |
| FOOD-08 | FoodBarcodeField scan button invokes scan + populates fields | widget | `flutter test test/features/food/widgets/food_barcode_field_test.dart` | ❌ Wave 0 |
| FOOD-09 | FoodWarningBanner renders warnings, hides when empty | widget | `flutter test test/features/food/widgets/food_warning_banner_test.dart` | ❌ Wave 0 |

### Wave 0 Gaps

- [ ] `test/features/food/` directory — does not exist, must be created
- [ ] All 9 test files listed above — ❌ none exist
- [ ] `test/features/food/helpers/food_test_helpers.dart` — shared mock providers/factories

---

## Security Domain

> `security_enforcement` key: absent — treated as enabled.

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | no | Auth handled by existing auth layer |
| V3 Session Management | no | Managed by existing auth layer |
| V4 Access Control | no | API enforces; UI is post-auth only |
| V5 Input Validation | yes | Form fields: required/type validation in-widget; Dio sends to already-validated backend |
| V6 Cryptography | no | No crypto in UI layer |

### Known Threat Patterns for Flutter UI

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Quantity field accepts negative values | Tampering | Validate: quantity > 0 && quantity <= available in FoodConsumeSheet |
| Form submitted while already submitting | Tampering | Disable submit button when `batchStatus == submitting` |
| Category picker shows categories from another collection | Spoofing | `FoodCategoriesController` scopes to current collection via API auth token |

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | FoodBarcodeField should push a new lightweight scan screen rather than the existing ScannerScreen | GAP-04 | Wrong: if another approach is preferred (e.g., extra param on ScannerScreen), extra work to undo |
| A2 | `foodStatsProvider` should be a `FutureProvider.autoDispose` | GAP-02 | Low — standard Riverpod pattern; `autoDispose` prevents stale data on re-entry |
| A3 | FoodItemCreate with empty batch uses quantity: 0 as the default "skip" signal | GAP-03 | Medium — backend may reject quantity: 0; check API behavior before coding |
| A4 | L10n keys follow existing `food*` naming convention (e.g., `foodDashboardTitle`) | GAP-05 | Low — naming is internal; wrong names just require a find-replace |

---

## Open Questions

1. **FoodItemCreate: does the backend accept quantity: 0 in firstBatch?**
   - What we know: model requires `firstBatch` non-nullable; UI treats batch as optional
   - What's unclear: backend validation on `quantity: 0`
   - Recommendation: Executor should test with a real API call before finalizing create form

2. **Should FoodController.createItem() be added, or call repository directly from the screen?**
   - What we know: No createItem in FoodController; FOOD-02 refresh needed after create
   - What's unclear: Project convention preference
   - Recommendation: Add `createItem(FoodItemCreate)` to FoodController with `createStatus`/`createError` fields — consistent with how FoodDetailController handles mutations; avoids screens talking to repositories directly

3. **Edit food item — is there an edit screen in Phase 52?**
   - What we know: FoodItemDetailScreen has an edit icon in actions; CONTEXT.md says "inline form push or bottom sheet (executor decides)"
   - What's unclear: Whether edit form is in Phase 52 scope or deferred
   - Recommendation: Defer edit to Phase 53 (supplies phase) unless REQUIREMENTS explicitly call it — FOOD requirements don't separately mention edit UI

---

## Sources

### Primary (HIGH — direct codebase inspection)

- `lib/features/food/data/food_controller.dart` — FoodState, FoodStatus, FoodController methods
- `lib/features/food/data/food_detail_controller.dart` — FoodDetailState, FoodMutationStatus, all mutation methods
- `lib/features/food/data/food_categories_controller.dart` — FoodCategoriesController CRUD
- `lib/features/food/data/food_repository.dart` — all repository methods incl. fetchStats, lookupBarcode
- `lib/features/food/models/food_models.dart` — FoodItemCreate (firstBatch required), FoodItemOut fields, ConsumeRequest
- `lib/core/routing/app_router.dart` — 5 food routes as _buildPlaceholderScreen, AppRoutes constants
- `lib/features/dashboard/ui/widgets/dashboard_stats_grid.dart` — 2×2 grid pattern with density.gap
- `lib/features/items/ui/items_list_screen.dart` — ConsumerStatefulWidget pattern, search controller
- `lib/features/items/ui/widgets/items_pagination_footer.dart` — pagination footer pattern
- `lib/features/items/ui/widgets/items_filter_sheet.dart` — bottom sheet filter pattern
- `lib/core/widgets/hoomi_card.dart` — HoomiCard styles, density.cardPad
- `lib/core/widgets/section_header.dart` — SectionHeader widget API
- `lib/core/widgets/confirm_delete_sheet.dart` — ConfirmDeleteSheet API
- `lib/core/widgets/loading_view.dart`, `error_view.dart`, `empty_state_view.dart` — core state widgets
- `lib/features/scanner/ui/scanner_screen.dart` — scanner does NOT return barcode to caller (GAP-04)
- `.planning/phases/52-food-ui-screens/52-CONTEXT.md` — locked decisions
- `.planning/phases/52-food-ui-screens/52-UI-SPEC.md` — design contract, widget inventory, copywriting

### Secondary

- `.planning/REQUIREMENTS.md` — FOOD-01 through FOOD-10 requirements
- `lib/core/routing/app_router.dart` — AppRoutes.pantryFoodDetail(id) helper confirmed

---

## Metadata

**Confidence breakdown:**
- Controller API surface: HIGH — read directly from source files
- Model fields: HIGH — read directly from food_models.dart
- Router structure: HIGH — read directly from app_router.dart
- UI patterns (DashboardStatsGrid, ItemsPaginationFooter): HIGH — read directly
- GAP-01/02/03/04/05: HIGH — confirmed by absence in source files
- FoodStatsProvider recommendation: ASSUMED — inferred from Riverpod patterns

**Research date:** 2026-05-21
**Valid until:** 2026-06-21 (stable codebase — all Phase 51 code is merged)
