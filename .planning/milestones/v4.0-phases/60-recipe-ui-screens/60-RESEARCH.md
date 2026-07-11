# Phase 60: Recipe UI Screens — Research

**Researched:** 2026-05-21
**Domain:** Flutter UI / Riverpod / go_router / table_calendar
**Confidence:** HIGH — all findings verified from actual codebase files

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

**Recipe List UX**
- Default display: grid (photo-forward, consistent with food/supply card pattern)
- Readiness badge: colored chip overlay on card (top-right corner) for quick visual scan
- Filters: bottom sheet + search in AppBar (matches `items_filter_sheet` pattern from Phase 52)
- Grid/list toggle: yes, persistent toggle in AppBar — user can switch views

**Recipe Detail Layout**
- Section order: Header (cover photo + metadata) → Ingredients → Steps → Gallery → Tags
- Ingredient availability: color-coded rows — green=available, orange=partial, red=missing
- Add-to-shopping-list: prominent action button in header area (primary CTA)
- Editing: navigate to edit screen for mutations (ingredients, steps, photos); not inline

**Create / Import Flow**
- URL import entry: tab toggle in create screen — "Manual" tab / "Import URL" tab
- Scrape preview: inline preview card below URL field (title, description, image) before confirm
- Manual form: single scrollable form (matches FoodItemCreateScreen pattern)
- After create/import: navigate to detail screen of newly created recipe

**Meal Plan Calendar**
- Calendar format: month view (matches `CalendarFormat.month` in existing `calendar_screen.dart`)
- Slot assignment: tap day → bottom sheet to pick recipe + meal type
- Date range init: current month (first to last day)
- Entry display: meal type chips inside day cells (breakfast/lunch/dinner indicators)

### Claude's Discretion
- File structure: `lib/features/recipes/ui/` with `widgets/` subdirectory
- Widget decomposition: ~12 widgets — RecipeCard, RecipeReadinessBadge, RecipeFilterSheet, RecipeIngredientRow, RecipeStepRow, RecipeGalleryStrip, RecipeTagChip, RecipeAddToListSheet, RecipeCreateForm, RecipeScrapePreview, RecipeTagRow, MealPlanDaySheet
- All screens use `ConsumerStatefulWidget` (list, create) or `ConsumerWidget` (detail, tags, meal plan)
- Error/loading: reuse `LoadingView`, `ErrorView`, `EmptyStateView` from core/widgets
- Design tokens: `HoomiColors`, `HoomiSpacing`, `HoomiTypography` — same pattern as food/supply screens
- `flutter analyze` must pass with zero issues before phase is complete

### Deferred Ideas (OUT OF SCOPE)
- Recipe ratings/reviews — not in RECP requirements
- Nutritional info display — backend may not provide, defer to future phase
- Recipe sharing via shared links — defer to Phase 61 or later
</user_constraints>

---

## Summary

Phase 60 builds 5 Recipe UI screens and ~12 widgets. All data layer work is complete from Phase 59 — 4 controllers + 2 repositories + all models exist and are verified working. This phase is purely Flutter UI construction following established patterns already in the codebase.

The closest reference patterns are: `FoodItemsListScreen` (list screen with search+filter+FAB), `FoodItemDetailScreen` (detail with sections+delete via ref.listen), `FoodItemCreateScreen` (single scrollable form with bottomNavigationBar CTA), `food_filter_sheet.dart` (filter bottom sheet), and `calendar_screen.dart` (TableCalendar with month format locked). The grid variant pattern comes from `templates_screen.dart` which uses `SliverGrid` with `SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2)`.

The router already has all recipe routes registered as placeholder screens (`_buildPlaceholderScreen`). The implementation task is to replace each placeholder with the real screen widget. All `AppRoutes.*` constants are already defined — `AppRoutes.recipes`, `AppRoutes.recipesNew`, `AppRoutes.recipesTags`, `AppRoutes.mealPlan`, `AppRoutes.recipeDetail(id)`.

**Primary recommendation:** Mirror `FoodItemsListScreen` for RecipesScreen (adding grid/list toggle), mirror `FoodItemDetailScreen` for RecipeDetailScreen (adding cover image section), mirror `FoodItemCreateScreen` for RecipeCreateScreen (adding tab toggle), mirror food category screens for RecipeTagsScreen, mirror `CalendarScreen` exactly for MealPlanCalendarScreen.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Recipe list display (grid/list) | Flutter Client | — | Local toggle state, renders from recipeListControllerProvider cache |
| Search filtering | Flutter Client | — | Local text filter applied to cached list (same pattern as food/supplies) |
| Tag/readiness filtering | Flutter Client → API | — | RecipeQuery sent to recipeListControllerProvider.applyQuery() |
| Recipe detail display | Flutter Client | — | Renders RecipeDetailState.detail (RecipeOut) from recipeDetailControllerProvider |
| Add-to-shopping-list | Flutter Client → API | — | RecipeAddToListSheet calls recipeDetailControllerProvider.addToShoppingList() |
| URL scrape preview | Flutter Client → API | — | RecipeScrapePreview calls recipesRepositoryProvider.scrapeRecipe() directly |
| URL import | Flutter Client → API | — | Calls recipesRepositoryProvider.importRecipe() |
| Manual create | Flutter Client → API | — | RecipeCreateForm calls recipesRepositoryProvider.createRecipe() |
| Recipe edit | Flutter Client → API | — | RecipeCreateScreen(recipeId: id) calls recipeDetailControllerProvider.updateRecipe() |
| Ingredient availability display | Flutter Client | — | Color logic on RecipeIngredientOut.availabilityStatus string |
| Readiness badge (list + detail) | Flutter Client | — | RecipeOutSummary.readiness? (Plan 60-01 adds field); RecipeOut.readiness (detail) |
| Meal plan calendar | Flutter Client → API | — | TableCalendar renders byDate map from mealPlanCalendarControllerProvider |
| Meal plan assignment | Flutter Client → API | — | MealPlanDaySheet calls mealPlanCalendarControllerProvider.createEntry() |
| Tags CRUD | Flutter Client → API | — | RecipeTagsScreen via recipeTagsControllerProvider |
| Router wiring | Flutter Client | — | Replace placeholder builders in app_router.dart |

---

## Standard Stack

No new packages required. All dependencies already in the project.

### Core (already installed)
| Library | Purpose | Reference File |
|---------|---------|----------------|
| `flutter_riverpod` | State management — all providers/consumers | All existing screens |
| `go_router` | Navigation — `context.push/pop/go`, `AppRoutes.*` | `app_router.dart` |
| `table_calendar` | MealPlanCalendarScreen — `CalendarFormat.month` | `calendar_screen.dart` |
| Material 3 widgets | FilledButton, FilterChip, DropdownButtonFormField, TabBar | All existing screens |

### Project Design System (already installed)
| Token | Import | Usage |
|-------|--------|-------|
| `HoomiColors` | `core/theme/hoomi_colors.dart` | `Theme.of(context).extension<HoomiColors>()!` |
| `HoomiSpacing` | `core/theme/hoomi_spacing.dart` | Static const doubles + radius constants |
| `HoomiCard` | `core/widgets/hoomi_card.dart` | `HoomiCard(onTap: ..., child: ...)` |
| `LoadingView` | `core/widgets/loading_view.dart` | `LoadingView(message: '...', semanticsLabel: '...')` |
| `ErrorView` | `core/widgets/error_view.dart` | `ErrorView(message: ..., retryLabel: ..., onRetry: ...)` |
| `EmptyStateView` | `core/widgets/empty_state_view.dart` | `EmptyStateView(icon: ..., title: ..., subtitle: ..., action: ...)` |
| `ConfirmDeleteSheet` | `core/widgets/confirm_delete_sheet.dart` | `ConfirmDeleteSheet(icon:, title:, description:, onConfirm:, destructiveLabel:, keepLabel:)` |
| `SectionHeader` | `core/widgets/section_header.dart` | `SectionHeader(label: ..., actionLabel: ..., onAction: ...)` |
| `ItemsPaginationFooter` | `features/items/ui/widgets/items_pagination_footer.dart` | Pagination footer for list/grid |

**Package Legitimacy Audit:** Not applicable — no new packages installed in this phase.

---

## Architecture Patterns

### System Architecture Diagram

```
User Tap (RecipesScreen)
         │
         ▼
  ref.watch(recipeListControllerProvider)  ←──── RecipeListController
         │                                            │
         │  RecipeListState                    RecipesRepository
         │  .recipes: List<RecipeOutSummary>         │
         │  .status: RecipeListStatus          Hoomi Backend API
         │  .query: RecipeQuery                      │
         ▼                                           │
  SliverGrid (grid) / SliverList (list)              │
  └── RecipeCard(recipe)                             │
       └── if recipe.readiness != null:              │
           RecipeReadinessBadge(readiness)           │
                                                     │
User Tap Card → context.push('/recipes/:id')         │
         │                                           │
         ▼                                           │
  ref.watch(recipeDetailControllerProvider(id))  ←──┘
         │
         │  RecipeDetailState.detail: RecipeOut
         ▼
  RecipeDetailScreen
  ├── Cover image + metadata header
  ├── RecipeIngredientRow(ingredient) ×N
  ├── RecipeStepRow(step) ×N
  ├── RecipeGalleryStrip(photos)
  └── RecipeTagRow(tags)
         │
  "Add to Shopping List" → RecipeAddToListSheet
  └── controller.addToShoppingList(AddToListRequest)

  Edit button → context.push('/recipes/:id/edit')
  └── RecipeCreateScreen(recipeId: id)
      └── recipeDetailControllerProvider(id).updateRecipe(RecipeUpdate)

User Tap "Meal Plan" → MealPlanCalendarScreen
         │
         ▼
  rangeKey = "2026-05-01,2026-05-31"
  ref.watch(mealPlanCalendarControllerProvider(rangeKey))
         │
         │  MealPlanCalendarState.byDate: Map<String, List<MealPlanOut>>
         ▼
  TableCalendar(CalendarFormat.month)
  └── calendarBuilders.markerBuilder → 8dp colored dots
         │
  Tap day → showModalBottomSheet → MealPlanDaySheet(date)
  └── controller.createEntry(MealPlanCreate) / controller.deleteEntry(id)
```

### Recommended Project Structure

```
lib/features/recipes/
├── data/                          # EXISTING — do not modify
│   ├── recipe_list_controller.dart
│   ├── recipe_detail_controller.dart
│   ├── recipe_tags_controller.dart
│   ├── meal_plan_calendar_controller.dart
│   ├── recipes_repository.dart
│   └── meal_plan_repository.dart
├── models/                        # MODIFIED in Plan 60-01 (add readiness to RecipeOutSummary)
│   └── recipe_models.dart
└── ui/                            # NEW — entire directory
    ├── recipes_screen.dart
    ├── recipe_detail_screen.dart
    ├── recipe_create_screen.dart   # also handles edit mode via recipeId param
    ├── recipe_tags_screen.dart
    ├── meal_plan_calendar_screen.dart
    └── widgets/
        ├── recipe_card.dart
        ├── recipe_readiness_badge.dart
        ├── recipe_filter_sheet.dart
        ├── recipe_ingredient_row.dart
        ├── recipe_step_row.dart
        ├── recipe_gallery_strip.dart
        ├── recipe_tag_chip.dart
        ├── recipe_add_to_list_sheet.dart
        ├── recipe_create_form.dart
        ├── recipe_scrape_preview.dart
        ├── recipe_tag_row.dart
        └── meal_plan_day_sheet.dart
```

### Pattern 1: List Screen with Grid/List Toggle

**What:** `ConsumerStatefulWidget` with `bool _isGridView = true` local state. State guard at top (loading/failure with no cache). Search field + filter badge in AppBar. Body switches between `SliverGrid` and `SliverList`.

**Reference files:**
- `lib/features/food/ui/food_items_list_screen.dart` — search, filter badge, FAB pattern
- `lib/features/templates/ui/templates_screen.dart` — SliverGrid with crossAxisCount:2

```dart
// Source: food_items_list_screen.dart + templates_screen.dart
// Grid toggle in AppBar
IconButton(
  icon: Icon(_isGridView ? Icons.view_list_outlined : Icons.grid_view_outlined),
  onPressed: () => setState(() => _isGridView = !_isGridView),
),

// Filter badge (active count)
Stack(
  alignment: Alignment.center,
  children: [
    IconButton(icon: const Icon(Icons.tune_outlined), onPressed: _showFilterSheet),
    if (activeFilterCount > 0)
      Positioned(
        top: 8, right: 8,
        child: Container(
          width: 16, height: 16,
          decoration: BoxDecoration(color: colors.accent, shape: BoxShape.circle),
          child: Center(child: Text('$activeFilterCount', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: colors.accentInk))),
        ),
      ),
  ],
),

// Grid body
SliverGrid(
  delegate: SliverChildBuilderDelegate(
    (context, index) => RecipeCard(recipe: state.recipes[index], onTap: () => context.push(AppRoutes.recipeDetail(state.recipes[index].id))),
    childCount: state.recipes.length,
  ),
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    crossAxisSpacing: HoomiSpacing.sm,
    mainAxisSpacing: HoomiSpacing.sm,
    childAspectRatio: 0.72,  // per UI-SPEC
  ),
),
```

### Pattern 2: Filter Bottom Sheet (ConsumerStatefulWidget)

**What:** Bottom sheet with drag handle, local state copies, FilterChip Wraps, Reset + Apply row.

**Reference file:** `lib/features/food/ui/widgets/food_filter_sheet.dart`

```dart
// Source: food_filter_sheet.dart
return Padding(
  padding: EdgeInsets.fromLTRB(
    HoomiSpacing.md, HoomiSpacing.lg, HoomiSpacing.md,
    MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
  ),
  child: SingleChildScrollView(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(child: Container(width: 32, height: 4, decoration: BoxDecoration(color: colors.surfaceAlt, borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull)))),
        // tag FilterChips, readiness FilterChips...
        Row(children: [
          Expanded(child: OutlinedButton(onPressed: _reset, child: const Text('Reset'))),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(child: FilledButton(onPressed: _apply, child: const Text('Apply'))),
        ]),
      ],
    ),
  ),
);
```

### Pattern 3: Detail Screen with ref.listen Delete Navigation

**What:** `ConsumerWidget` with `ref.listen` watching `deleteStatus`. `ConfirmDeleteSheet` pops itself before calling `onConfirm`, so `onConfirm` only calls `deleteRecipe()`. Navigation to previous screen handled by the listener.

**Reference file:** `lib/features/food/ui/food_item_detail_screen.dart`

```dart
// Source: food_item_detail_screen.dart (adapted for recipe)
ref.listen(
  recipeDetailControllerProvider(recipeId).select((s) => s.deleteStatus),
  (prev, next) {
    if (next == RecipeMutationStatus.success) {
      controller.clearDeleteFeedback();
      if (context.mounted) {
        context.pop();
        ScaffoldMessenger.of(context)..clearSnackBars()..showSnackBar(SnackBar(content: Text('Recipe deleted')));
      }
    }
  },
);

// In AppBar actions:
IconButton(
  icon: Icon(Icons.delete_outlined, color: colors.danger),
  onPressed: () => showModalBottomSheet<void>(
    context: context,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusXl))),
    builder: (_) => ConfirmDeleteSheet(
      icon: Icons.delete_outline,
      title: 'Delete Recipe',
      description: 'This will permanently delete the recipe and all its data. This cannot be undone.',
      destructiveLabel: 'Delete Recipe',
      keepLabel: 'Keep',
      onConfirm: () => ref.read(recipeDetailControllerProvider(recipeId).notifier).deleteRecipe(),
    ),
  ),
),
```

### Pattern 4: Create Screen with Tab Toggle (also handles Edit mode)

**What:** `ConsumerStatefulWidget` with `DefaultTabController(length: 2)` in create mode, `length: 1` in edit mode. Two tabs: manual form + URL import. FilledButton CTA at bottom of each tab. Edit mode: `RecipeCreateScreen(recipeId: id)` — prefills from `recipeDetailControllerProvider(id).detail`, calls `updateRecipe()`.

**Reference files:**
- `lib/features/food/ui/food_item_create_screen.dart` — single form pattern with bottomNavigationBar
- `lib/features/shopping/ui/shopping_lists_screen.dart` — TabController pattern

```dart
// Edit vs create mode:
final isEditMode = widget.recipeId != null;

return DefaultTabController(
  length: isEditMode ? 1 : 2,
  child: Scaffold(
    appBar: AppBar(
      title: Text(isEditMode ? 'Edit Recipe' : 'New Recipe'),
      leading: IconButton(icon: const Icon(Icons.close), onPressed: () => context.pop()),
      bottom: isEditMode ? null : const TabBar(tabs: [Tab(text: 'Manual'), Tab(text: 'Import URL')]),
    ),
    body: isEditMode ? _manualTab() : TabBarView(children: [_manualTab(), _importTab()]),
  ),
);
```

### Pattern 5: MealPlanCalendarScreen (TableCalendar)

**What:** `ConsumerStatefulWidget` managing `_focusedDay`, `_rangeKey`, month navigation. On page change: update rangeKey → new provider instance. Day tap → `MealPlanDaySheet`.

**Reference file:** `lib/features/calendar/ui/calendar_screen.dart`

```dart
// Source: calendar_screen.dart
TableCalendar<MealPlanOut>(
  firstDay: DateTime.utc(2020, 1, 1),
  lastDay: DateTime.utc(2030, 12, 31),
  focusedDay: _focusedDay,
  calendarFormat: CalendarFormat.month,
  onFormatChanged: null,  // locked to month
  selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
  onDaySelected: (selected, focused) => setState(() { _selectedDay = selected; _focusedDay = focused; }),
  onPageChanged: (focusedDay) {
    setState(() => _focusedDay = focusedDay);
    _updateRangeKey(focusedDay);  // rebuilds provider with new rangeKey
  },
  eventLoader: (day) {
    final key = '${day.year}-${day.month.toString().padLeft(2,'0')}-${day.day.toString().padLeft(2,'0')}';
    return ref.read(mealPlanCalendarControllerProvider(_rangeKey)).byDate[key] ?? const [];
  },
  calendarBuilders: CalendarBuilders<MealPlanOut>(
    markerBuilder: _markerBuilder,  // returns Row of 8dp colored dots per MealSlot
  ),
  headerStyle: HeaderStyle(
    formatButtonVisible: false,
    titleCentered: true,
    titleTextStyle: textTheme.titleMedium!,
    leftChevronIcon: Icon(Icons.chevron_left, color: colors.onSurface),
    rightChevronIcon: Icon(Icons.chevron_right, color: colors.onSurface),
    decoration: BoxDecoration(color: colors.surfaceVariant),
  ),
  calendarStyle: CalendarStyle(
    outsideDaysVisible: false,
    todayDecoration: BoxDecoration(color: colors.primary, shape: BoxShape.circle),
    selectedDecoration: BoxDecoration(color: colors.primary.withValues(alpha: 0.85), shape: BoxShape.circle),
  ),
),
```

### Pattern 6: Readiness Badge — Color Logic

```dart
// Source: 60-CONTEXT.md specifics + food_item_card.dart _expiryChip pattern
Widget _readinessBadge(RecipeReadiness readiness, HoomiColors colors) {
  final ratio = readiness.requiredCount == 0
      ? 1.0
      : readiness.availableCount / readiness.requiredCount;
  final Color bg;
  if (ratio >= 0.80) {
    bg = colors.success;
  } else if (ratio >= 0.40) {
    bg = colors.warning;
  } else {
    bg = colors.danger;
  }
  return Semantics(
    label: 'Readiness: ${readiness.availableCount} of ${readiness.requiredCount} ingredients available',
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm, vertical: HoomiSpacing.xs),
      decoration: BoxDecoration(
        color: bg.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Text(
        '${readiness.availableCount}/${readiness.requiredCount}',
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: bg),
      ),
    ),
  );
}
```

### Pattern 7: Ingredient Row with Left Border

```dart
// Source: 60-UI-SPEC.md RecipeIngredientRow spec
Widget build(BuildContext context) {
  final colors = Theme.of(context).extension<HoomiColors>()!;
  final borderColor = switch (ingredient.availabilityStatus) {
    'available' => colors.success,
    'partial' => colors.warning,
    _ => colors.danger,
  };
  return Container(
    decoration: BoxDecoration(
      border: Border(left: BorderSide(color: borderColor, width: 4)),
    ),
    padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md, vertical: HoomiSpacing.sm),
    child: Row(children: [
      Expanded(child: Text(ingredient.name, style: textTheme.bodyLarge)),
      Text('${ingredient.quantity} ${ingredient.unit}', style: textTheme.bodyMedium?.copyWith(color: colors.inkSoft)),
    ]),
  );
}
```

### Pattern 8: Router Replacement

**What:** In `app_router.dart`, replace `_buildPlaceholderScreen(context, AppRoutes.recipes)` with `RecipesScreen()`, etc. Add nested edit subroute under `:id`.

**Critical:** `recipeDetail(id)` helper already exists as `AppRoutes.recipeDetail(String id) => '/recipes/$id'` [VERIFIED: codebase read].

```dart
// In app_router.dart, replace:
GoRoute(
  path: AppRoutes.recipes,
  builder: (context, state) => _buildPlaceholderScreen(context, AppRoutes.recipes),
  routes: [
    GoRoute(path: 'new', builder: (c, s) => _buildPlaceholderScreen(c, AppRoutes.recipesNew)),
    GoRoute(path: 'tags', builder: (c, s) => _buildPlaceholderScreen(c, AppRoutes.recipesTags)),
    GoRoute(path: 'meal-plan', builder: (c, s) => _buildPlaceholderScreen(c, AppRoutes.mealPlan)),
    GoRoute(path: ':id', builder: (c, s) => _buildPlaceholderScreen(c, '/recipes/:id')),
    // 'categories' route still placeholder — no RecipeCategoriesScreen in this phase
  ],
),

// With:
GoRoute(
  path: AppRoutes.recipes,
  builder: (context, state) => const RecipesScreen(),
  routes: [
    GoRoute(path: 'new', builder: (c, s) => const RecipeCreateScreen()),
    GoRoute(path: 'tags', builder: (c, s) => const RecipeTagsScreen()),
    GoRoute(path: 'meal-plan', builder: (c, s) => const MealPlanCalendarScreen()),
    GoRoute(
      path: ':id',
      builder: (c, s) => RecipeDetailScreen(recipeId: s.pathParameters['id']!),
      routes: [
        GoRoute(
          path: 'edit',
          builder: (c, s) => RecipeCreateScreen(recipeId: s.pathParameters['id']!),
        ),
      ],
    ),
    GoRoute(path: 'categories', builder: (c, s) => _buildPlaceholderScreen(c, AppRoutes.recipesCategories)),
  ],
),
```

**Import to add:** Add imports for all 5 screen files at the top of `app_router.dart`.

### Anti-Patterns to Avoid

- **`context.mounted` in ConsumerState:** Use `mounted` (not `context.mounted`) after async gaps in `ConsumerState` — matches STATE.md decision from Phase 52-03. [VERIFIED: STATE.md]
- **Calling deleteRecipe() inside onConfirm after double pop:** `ConfirmDeleteSheet` calls `Navigator.of(context).pop()` before `onConfirm()` is called. Only call the mutation in `onConfirm`; handle post-delete navigation in `ref.listen`. [VERIFIED: food_item_detail_screen.dart]
- **HoomiColors deprecated aliases:** Do not use `colors.primary`, `colors.onPrimary`, `colors.error` — use v2 tokens only (accent, ink, danger, etc.). [VERIFIED: STATE.md]
- **Literal doubles in layout code:** All spacing via `HoomiSpacing.*` constants. Zero literal doubles allowed. [VERIFIED: 60-UI-SPEC.md]
- **Clearing stale mutation state on re-open:** Call `clearMutationFeedback()` before `Navigator.pop()` in success branches to prevent stale success state on re-open. [VERIFIED: STATE.md PITFALL reference]
- **rangeKey for mealPlanCalendarControllerProvider:** Must be `"2026-05-01,2026-05-31"` format. Recompute on `_onPageChanged`. [VERIFIED: controller reads `rangeKey.split(',')` in provider factory]
- **MealPlanCalendarState.byDate key format:** The controller stores `byDate` keyed by `MealPlanOut.plannedDate` string (from backend). Verify key format matches what `eventLoader` queries. [VERIFIED: meal_plan_calendar_controller.dart `_groupByDate`]
- **RecipeStepOut field names:** `RecipeStepOut` uses `body` (not `description`) and `imagePath` (not `photos` list). Use `step.body` and `step.imagePath` in RecipeStepRow.
- **RecipePhotoOut field name:** `RecipePhotoOut` uses `fileUrl` (not `url`). Use `photo.fileUrl` in RecipeGalleryStrip.
- **RecipeCreate field names:** `RecipeCreate` uses `prepTime`/`cookTime` (not `prepTimeMinutes`/`cookTimeMinutes`) and has no `coverUrl` field.
- **Private widget helpers naming:** Use lowerCamelCase for private widget helper functions (`_readinessBadge`, `_coverImage`, `_metadataRow`) to satisfy `non_constant_identifier_names` lint. [VERIFIED: STATE.md Phase 52-02 decision]

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Delete confirmation | Custom AlertDialog | `ConfirmDeleteSheet` | Already in `core/widgets/`, consistent UX |
| Loading state | Custom spinner widget | `LoadingView` | Already in `core/widgets/`, has Semantics |
| Error state | Custom error UI | `ErrorView` | Already in `core/widgets/`, has retry |
| Empty state | Custom empty UI | `EmptyStateView` | Already in `core/widgets/`, has optional action |
| Calendar rendering | Custom grid | `TableCalendar` | Already in pubspec, used in calendar_screen.dart |
| Card with tap | Material Card + InkWell | `HoomiCard` | Already in `core/widgets/`, handles elevation/density |
| Pagination footer | Custom "load more" | `ItemsPaginationFooter` | Already in items/ui/widgets/ |
| Modal bottom sheet shape | Repeated shape: | `showModalBottomSheet` with `shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusXl)))` | Established pattern across all feature screens |

**Key insight:** All shared UI infrastructure already exists in `core/widgets/`. Building custom alternatives creates inconsistency and breaks design system compliance.

---

## Runtime State Inventory

Not applicable — this is a greenfield UI phase with no data migration.

---

## Common Pitfalls

### Pitfall 1: RecipeOutSummary Readiness Field (RESOLVED)
**Resolution (2026-05-21):** User decided to extend `RecipeOutSummary` with `RecipeReadiness? readiness` (nullable) in Plan 60-01 Task 0. The field is added to `recipe_models.dart` and regenerated. `RecipeCard` shows the badge overlay when `recipe.readiness != null`. The nullable field means existing JSON without readiness still deserializes correctly.

### Pitfall 2: MealPlanCalendarController rangeKey Stale on Month Navigation
**What goes wrong:** `mealPlanCalendarControllerProvider(rangeKey)` is a family provider — changing the rangeKey creates a NEW provider instance, but `ref.watch` inside the screen must update to watch the new instance.
**Why it happens:** Family providers create unique instances per key. If `_rangeKey` string is stored in local state and updated on page change, `ref.watch(mealPlanCalendarControllerProvider(_rangeKey))` will automatically track the new instance.
**How to avoid:** Store `_rangeKey` as `late String _rangeKey` in ConsumerState. Update it in `_onPageChanged` via `setState`. The `ref.watch` in `build` picks up the new provider instance naturally.
**Warning signs:** Calendar shows stale month data after navigation.

### Pitfall 3: ConfirmDeleteSheet Double-Pop
**What goes wrong:** Calling `context.pop()` inside `onConfirm` causes double-pop (ConfirmDeleteSheet already calls `Navigator.of(context).pop()` internally).
**Why it happens:** `ConfirmDeleteSheet.onPressed` calls `Navigator.of(context).pop(); onConfirm();` — sheet closes before `onConfirm` runs.
**How to avoid:** `onConfirm` must ONLY call the mutation. Post-delete navigation lives in `ref.listen`.
**Warning signs:** Navigator pops twice, crashes or goes two screens back.

### Pitfall 4: `context.mounted` vs `mounted` in ConsumerState
**What goes wrong:** `use_build_context_synchronously` lint fires on `context.mounted` inside ConsumerState after async gap.
**Why it happens:** `ConsumerState` has its own `mounted` property — use that, not `context.mounted`.
**How to avoid:** Always write `if (!mounted) return;` (not `if (!context.mounted) return;`) inside ConsumerState async methods.
**Warning signs:** flutter analyze error on `use_build_context_synchronously`.

### Pitfall 5: Tab + Form Scrolling Conflict
**What goes wrong:** `RecipeCreateScreen` uses `TabBarView` + `SingleChildScrollView` inside each tab. If the screen is also in a `Scaffold` with keyboard insets, keyboard may not push content correctly.
**Why it happens:** Nested scroll areas fight over scroll physics.
**How to avoid:** Use `isScrollControlled: false` is N/A here (not a sheet). Wrap each tab body in `Padding(padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom))`. Or use `resizeToAvoidBottomInset: true` on Scaffold (default).
**Warning signs:** Text fields hidden behind keyboard.

### Pitfall 6: RecipeCard Stack Positioning for Badge
**What goes wrong:** `RecipeReadinessBadge` positioned in top-right corner of card cover image using `Stack` + `Positioned`. If card has horizontal padding, `Positioned(right: HoomiSpacing.sm)` may be outside the image bounds.
**Why it happens:** Stack positions relative to its constraints, not the image bounds.
**How to avoid:** Wrap cover image + badge together in a `Stack` with `ClipRRect`. The badge `Positioned` is relative to the Stack which is constrained to the image area.
**Warning signs:** Badge clips outside card border.

---

## Code Examples

### RecipesScreen State Guard Pattern

```dart
// Source: food_items_list_screen.dart
final state = ref.watch(recipeListControllerProvider);
final controller = ref.read(recipeListControllerProvider.notifier);

if (state.status == RecipeListStatus.loading && state.recipes.isEmpty) {
  return Scaffold(
    body: LoadingView(message: 'Loading recipes…', semanticsLabel: 'Loading recipes…'),
    floatingActionButton: FloatingActionButton(tooltip: 'Add Recipe', onPressed: () => context.push(AppRoutes.recipesNew), child: const Icon(Icons.add)),
  );
}
if (state.status == RecipeListStatus.failure && state.recipes.isEmpty) {
  return Scaffold(
    body: ErrorView(message: 'Could not load recipes. Check your connection and try again.', retryLabel: 'Retry', onRetry: controller.retry),
    floatingActionButton: FloatingActionButton(tooltip: 'Add Recipe', onPressed: () => context.push(AppRoutes.recipesNew), child: const Icon(Icons.add)),
  );
}
// Then build main scaffold with search + grid/list
```

### RecipeFilterSheet — Calling applyQuery

```dart
// Source: food_filter_sheet.dart adapted for RecipeQuery
Future<void> _apply() async {
  final query = RecipeQuery(tag: _selectedTagIds.isEmpty ? null : _selectedTagIds, favorites: _favoritesOnly ? true : null);
  await widget.onApply(query);
  if (!mounted) return;
  Navigator.of(context).pop();
}
```

### MealPlanDaySheet — createEntry

```dart
// Source: meal_plan_calendar_controller.dart MealPlanCreate
final request = MealPlanCreate(
  recipeId: _selectedRecipeId!,
  plannedDate: DateFormat('yyyy-MM-dd').format(_selectedDate),
  mealSlot: _selectedMealSlot,
);
await ref.read(mealPlanCalendarControllerProvider(_rangeKey).notifier).createEntry(request);
if (!mounted) return;
Navigator.of(context).pop();
```

### RecipeScrapePreview — Scrape Flow + RecipeImportRequest exact fields

```dart
// Source: recipe_models.dart RecipeScrapeResponse + recipes_repository.dart
Future<void> _onPreview() async {
  setState(() { _isLoading = true; _scrapeResult = null; _scrapeError = null; });
  try {
    final result = await ref.read(recipesRepositoryProvider).scrapeRecipe(_urlCtrl.text.trim());
    if (!mounted) return;
    setState(() { _scrapeResult = result; _isLoading = false; });
  } catch (e) {
    if (!mounted) return;
    setState(() { _scrapeError = 'Could not fetch recipe from that URL. Check the URL and try again.'; _isLoading = false; });
  }
}

// Import uses RecipeImportRequest with exact model field names
// RecipeImportRequest: { required sourceType, sourceName?, sourceUrl?, imageUrl?, required recipe, ingredients?, steps?, tags? }
// RecipeCreate: { required name, description?, servings?, prepTime?, cookTime?, instructions?, categoryId?, notes?, cuisine?, calories?, nutrition? }
//   NOTE: NO coverUrl field in RecipeCreate. NO prepTimeMinutes/cookTimeMinutes — use prepTime/cookTime.
Future<void> _onImport() async {
  final scrape = _scrapeResult!;
  final request = RecipeImportRequest(
    sourceType: 'url',
    sourceUrl: _urlCtrl.text.trim(),
    imageUrl: scrape.imageUrl,  // required String in RecipeScrapeResponse
    recipe: RecipeCreate(
      name: scrape.recipe.name,
      description: scrape.recipe.description,
      servings: scrape.recipe.servings,
      prepTime: scrape.recipe.prepTime,   // NOT prepTimeMinutes
      cookTime: scrape.recipe.cookTime,   // NOT cookTimeMinutes
      instructions: scrape.recipe.instructions,
      notes: scrape.recipe.notes,
      cuisine: scrape.recipe.cuisine,
      calories: scrape.recipe.calories,
    ),
    ingredients: scrape.recipe.ingredients?.map((i) => RecipeIngredientCreate(
      name: i.name, quantity: i.quantity, unit: i.unit, optional: false,
    )).toList(),
    steps: scrape.recipe.steps,
    tags: scrape.tags,
  );
  final created = await ref.read(recipesRepositoryProvider).importRecipe(request);
  if (!mounted) return;
  context.pop();
  context.push(AppRoutes.recipeDetail(created.id));
}
```

---

## State of the Art

| Old Approach | Current Approach | Source |
|--------------|------------------|--------|
| AlertDialog for delete | `ConfirmDeleteSheet` bottom sheet | Phase 52+ — verified in food_item_detail_screen.dart |
| StatelessWidget for forms | `ConsumerStatefulWidget` with local TextEditingControllers | FoodItemCreateScreen pattern |
| Manual grid layout | `SliverGrid` with `SliverGridDelegateWithFixedCrossAxisCount` | templates_screen.dart |
| `CalendarFormat.week` toggle | `CalendarFormat.month` locked, `onFormatChanged: null` | calendar_screen.dart STATE.md decision |
| `context.mounted` in ConsumerState | `mounted` (State.mounted) | STATE.md Phase 52-03 decision |
| Separate edit screen | `RecipeCreateScreen(recipeId: id)` — same screen, edit mode | Phase 60 user decision |

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `RecipeOutSummary.readiness` nullable field added in Plan 60-01 satisfies list API and UI badge requirement | Open Questions #1 (RESOLVED) | If backend never returns readiness in list response, badge never shows — acceptable UX fallback |
| A2 | `MealPlanOut.plannedDate` is an ISO date string (`"2026-05-21"`) matching the rangeKey date format | Pattern 5 / Code Examples | Wrong key format in `byDate` lookup → no markers shown |
| A3 | `recipesRepositoryProvider` exposes `scrapeRecipe(String url)` and `importRecipe(RecipeImportRequest)` as public methods | Code Examples | Compile error if method names differ — low risk, verify before using |

---

## Open Questions

1. **RecipeCard readiness badge data source (RESOLVED)**
   - Resolution: User decided to extend `RecipeOutSummary` with `RecipeReadiness? readiness` (nullable). Plan 60-01 Task 0 modifies `recipe_models.dart` and runs build_runner. `RecipeCard` shows badge when `recipe.readiness != null`. Backend may or may not populate this field — if null, badge simply does not appear on list cards.

2. **RecipeCreateScreen: navigate to detail after create (RESOLVED)**
   - Resolution: `recipesRepositoryProvider.createRecipe(request)` returns `RecipeOut` directly. Use `created.id` — no state read needed. Pattern confirmed: `context.pop(); context.push(AppRoutes.recipeDetail(created.id))`.

---

## Environment Availability

Phase 2.6: SKIPPED — no external dependencies. All packages already in pubspec.yaml, no new installs required.

---

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | Flutter test (built-in) |
| Config file | none (no dedicated test config file detected) |
| Quick run command | `flutter test --no-pub` |
| Full suite command | `flutter test --no-pub && flutter analyze` |

### Phase Requirements → Test Map

This phase is UI-only in Flutter. Widget tests are the appropriate test type. No test files currently exist for the recipe UI feature (directory does not exist). Per project pattern (Phase 52 and others had no widget tests written), the primary verification gate is `flutter analyze` with zero issues.

| Behavior | Test Type | Notes |
|----------|-----------|-------|
| RecipesScreen renders loading/error/empty/populated states | Widget test (manual) | Run on device/emulator |
| RecipeDetailScreen sections render | Widget test (manual) | Run on device/emulator |
| RecipeCreateScreen form validation | Widget test | Could be automated |
| router replacement compiles with zero analyze errors | Static analysis | `flutter analyze` |
| All 12 widgets render without overflow | Widget test (manual) | Check on device |

### Sampling Rate
- **Per task commit:** `flutter analyze` — must pass with zero issues
- **Per wave merge:** `flutter analyze && flutter test --no-pub`
- **Phase gate:** `flutter analyze` zero issues required before `/gsd:verify-work`

### Wave 0 Gaps
- [ ] `lib/features/recipes/ui/` — entire directory (does not exist yet — Wave 0 creates it)
- [ ] Widget test files: not required per project pattern, but `flutter analyze` is the hard gate

*(No existing test infrastructure for recipes UI to leverage — entire feature directory is new)*

---

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Notes |
|---------------|---------|-------|
| V2 Authentication | No | Auth handled by router redirect — no auth code in UI screens |
| V3 Session Management | No | Session managed by authControllerProvider — no session code in UI |
| V4 Access Control | No | No role-based UI gating in this phase |
| V5 Input Validation | Minimal | RecipeCreateForm validates required fields client-side; backend validates on submit |
| V6 Cryptography | No | No cryptographic operations in UI layer |

### Known Threat Patterns

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| URL import field with arbitrary user input | Tampering | Input is passed to backend scrape endpoint — backend validates/sanitizes; client-side: trim whitespace before sending |
| Recipe ID path parameter injection | Tampering | go_router extracts `pathParameters['id']` — passed directly to provider; backend validates existence |

---

## Sources

### Primary (HIGH confidence)
All findings are from direct codebase file reads in this session.

- `lib/features/food/ui/food_items_list_screen.dart` — list screen pattern, search, filter badge, FAB, state guards
- `lib/features/food/ui/food_item_detail_screen.dart` — detail screen, ref.listen delete pattern, ConfirmDeleteSheet usage
- `lib/features/food/ui/food_item_create_screen.dart` — create screen form, bottomNavigationBar CTA, mounted checks
- `lib/features/food/ui/widgets/food_item_card.dart` — card pattern with HoomiCard, expiry chip color logic
- `lib/features/food/ui/widgets/food_filter_sheet.dart` — filter sheet pattern, FilterChip Wrap, Reset/Apply row
- `lib/features/calendar/ui/calendar_screen.dart` — TableCalendar usage, CalendarFormat.month, markerBuilder
- `lib/features/templates/ui/templates_screen.dart` — SliverGrid 2-column pattern
- `lib/features/shopping/ui/shopping_list_detail_screen.dart` — complex detail screen reference
- `lib/features/shopping/data/shopping_lists_controller.dart` — shoppingListsControllerProvider confirmed present; ShoppingListsState.items: List<ShoppingListOut>
- `lib/features/recipes/data/recipe_list_controller.dart` — RecipeListState shape, RecipeListStatus enum
- `lib/features/recipes/data/recipe_detail_controller.dart` — RecipeDetailState, all mutation status fields
- `lib/features/recipes/data/recipe_tags_controller.dart` — RecipeTagsState, RecipeTagMutationStatus
- `lib/features/recipes/data/meal_plan_calendar_controller.dart` — MealPlanCalendarState.byDate, rangeKey parsing
- `lib/features/recipes/models/recipe_models.dart` — all model types, exact field names: RecipeStepOut.body/imagePath, RecipePhotoOut.fileUrl, RecipeCreate.prepTime/cookTime, RecipeImportRequest fields, RecipeOutSummary fields, MealPlanOut.plannedDate, RecipeScrapeResponse.imageUrl (required)
- `lib/core/routing/app_router.dart` — existing route registration, all AppRoutes constants, placeholder pattern
- `lib/core/widgets/confirm_delete_sheet.dart` — ConfirmDeleteSheet signature and pop-before-onConfirm behavior
- `lib/core/widgets/hoomi_card.dart` — HoomiCard constructor
- `lib/core/widgets/loading_view.dart` — LoadingView constructor
- `lib/core/pantry/pantry_enums.dart` — MealSlot enum (breakfast/lunch/dinner/snack), RecipeReadinessStatus enum
- `.planning/phases/60-recipe-ui-screens/60-CONTEXT.md` — locked decisions, controller names, model names
- `.planning/phases/60-recipe-ui-screens/60-UI-SPEC.md` — full interaction contracts, copywriting, spacing
- `.planning/STATE.md` — project decisions, lint rules, pitfalls

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all packages confirmed in codebase
- Architecture: HIGH — all patterns verified from actual source files
- Controller/model shapes: HIGH — all 4 controllers and models read directly
- Pitfalls: HIGH — confirmed from existing code + STATE.md decisions

**Research date:** 2026-05-21
**Valid until:** 2026-06-20 (stable codebase — no external dependencies)
