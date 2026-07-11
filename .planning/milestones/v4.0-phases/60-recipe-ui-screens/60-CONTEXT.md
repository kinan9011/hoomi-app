# Phase 60: Recipe UI Screens - Context

**Gathered:** 2026-05-21
**Status:** Ready for planning

<domain>
## Phase Boundary

Build all 5 Recipe UI screens (RecipesScreen, RecipeDetailScreen, RecipeCreateScreen, RecipeTagsScreen, MealPlanCalendarScreen) and ~12 supporting widgets. Replace `/recipes` placeholder route with real RecipesScreen. Wire all recipe routes in app_router.dart.

Feature directory: `lib/features/recipes/` (all 4 controllers + 2 repositories + models already complete from Phase 59).

</domain>

<decisions>
## Implementation Decisions

### Recipe List UX
- Default display: grid (photo-forward, consistent with food/supply card pattern)
- Readiness badge: colored chip overlay on card (top-right corner) for quick visual scan
- Filters: bottom sheet + search in AppBar (matches `items_filter_sheet` pattern from Phase 52)
- Grid/list toggle: yes, persistent toggle in AppBar — user can switch views

### Recipe Detail Layout
- Section order: Header (cover photo + metadata) → Ingredients → Steps → Gallery → Tags
- Ingredient availability: color-coded rows — green=available, orange=partial, red=missing
- Add-to-shopping-list: prominent action button in header area (primary CTA)
- Editing: navigate to edit screen for mutations (ingredients, steps, photos); not inline

### Create / Import Flow
- URL import entry: tab toggle in create screen — "Manual" tab / "Import URL" tab
- Scrape preview: inline preview card below URL field (title, description, image) before confirm
- Manual form: single scrollable form (matches FoodItemCreateScreen pattern)
- After create/import: navigate to detail screen of newly created recipe

### Meal Plan Calendar
- Calendar format: month view (matches `CalendarFormat.month` in existing `calendar_screen.dart`)
- Slot assignment: tap day → bottom sheet to pick recipe + meal type
- Date range init: current month (first to last day)
- Entry display: meal type chips inside day cells (e.g., breakfast/lunch/dinner indicators)

### Claude's Discretion
- File structure: `lib/features/recipes/ui/` with `widgets/` subdirectory
- Widget decomposition: ~12 widgets — `RecipeCard`, `RecipeReadinessBadge`, `RecipeFilterSheet`, `RecipeIngredientRow`, `RecipeStepRow`, `RecipeGalleryStrip`, `RecipeTagChip`, `RecipeAddToListSheet`, `RecipeCreateForm`, `RecipeScrapePreview`, `RecipeTagRow`, `MealPlanDaySheet`
- All screens use `ConsumerStatefulWidget` (list, create) or `ConsumerWidget` (detail, tags, meal plan)
- Error/loading: reuse `LoadingView`, `ErrorView`, `EmptyStateView` from core/widgets
- Design tokens: `HoomiColors`, `HoomiSpacing`, `HoomiTypography` — same pattern as food/supply screens
- `flutter analyze` must pass with zero issues before phase is complete

</decisions>

<code_context>
## Existing Code Insights

### Controllers Available (Phase 59, all verified)
- `recipeListControllerProvider` — `RecipeListState` with `RecipeQuery`, `List<RecipeOutSummary>`, `RecipeListStatus`
- `recipeDetailControllerProvider(recipeId)` — family provider, full CRUD for ingredients/steps/photos/tags
- `recipeTagsControllerProvider` — `RecipeTagsState` with `List<TagOut>`, CRUD mutations
- `mealPlanCalendarControllerProvider(rangeKey)` — family provider taking `"from,to"` string key, `byDate` map

### Models (Phase 58, complete)
- `RecipeOutSummary` — list card data including `readiness: RecipeReadiness` (availableCount, totalCount)
- `RecipeOut` — full detail with ingredients, steps, photos, tags
- `RecipeIngredientOut` — has `availabilityStatus` (string) and `availableQuantity`
- `RecipeScrapeResponse` — scrape result for URL import preview
- `RecipeImportRequest` — wraps scrape response for actual import

### Repository Methods
- `scrapeRecipe(url)` → `RecipeScrapeResponse` (preview before import)
- `importRecipe(RecipeImportRequest)` → `RecipeOut` (actual import)
- `createRecipe(RecipeCreate)` → `RecipeOut`

### Established Patterns (mirror exactly)
- Colors: `Theme.of(context).extension<HoomiColors>()!`
- Spacing: `HoomiSpacing.sm/md/lg/xl`
- Typography: `Theme.of(context).extension<HoomiTypography>()!`
- Provider access: `ref.watch(recipeListControllerProvider)` + `ref.read(...notifier)`
- Detail controller: `ref.watch(recipeDetailControllerProvider(recipeId))`

### Integration Points
- Router: `/recipes` route exists as placeholder — replace with `RecipesScreen()`
- `/recipes/new` → `RecipeCreateScreen()`
- `/recipes/tags` → `RecipeTagsScreen()`
- `/recipes/meal-plan` → `MealPlanCalendarScreen()`
- `/recipes/:id` → `RecipeDetailScreen(recipeId: state.pathParameters['id']!)`
- TableCalendar import: `package:table_calendar/table_calendar.dart` (already used in calendar_screen.dart)

</code_context>

<specifics>
## Specific Ideas

- Readiness badge uses `RecipeReadiness.availableCount / totalCount` ratio: ≥80% = green, 40-79% = orange, <40% = red
- MealPlanCalendarController rangeKey format: `"2026-05-01,2026-05-31"` for current month
- Scrape flow: URL field → tap "Preview" → inline `RecipeScrapePreview` card appears → "Import" button triggers `importRecipe()` → navigate to detail
- RecipeCard widget shows: cover image, title, readiness badge, prep time, servings count

</specifics>

<deferred>
## Deferred Ideas

- Recipe ratings/reviews — not in RECP requirements
- Nutritional info display — backend may not provide, defer to future phase
- Recipe sharing via shared links — defer to Phase 61 or later

</deferred>
