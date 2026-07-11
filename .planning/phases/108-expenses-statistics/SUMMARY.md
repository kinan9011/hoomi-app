# Phase 108 — Statistics Dashboard (6 charts) — SUMMARY

**Status:** ✅ Complete 2026-07-12
**Goal:** Statistics dashboard: 6 chart types (categories pie, monthly bar, asset trends, sankey, heatmap, amounts) with backend-aligned models, repository methods, and UI.

## Delivered

### Models — `lib/features/expenses/models/expenses_models.dart`

- **MOD-11** — 7 freezed models + 2 enums + 6 display extensions mirroring backend OpenAPI exactly:
  - `StatsQuery` — `startTime`/`endTime` (Int64String epoch ms), `accountId`? (UUID), `categoryId`? (UUID), `tagIds` (UUID[]), `type`? (TransactionType), `granularity`? (StatsGranularity). Has `cacheKey` + `toQueryParameters()` for Dio.
  - `StatsGranularity` enum — `daily | weekly | monthly` (wireValue getter).
  - `CategoryStatRow` — `categoryId`/`categoryName`/`color`/`amount` (Int64String)/`currency`. `displayAmount` (double).
  - `MonthlyTrendRow` — `month` (YYYY-MM string) + Int64String `income`/`expense`. `displayIncome`/`displayExpense`.
  - `AssetTrendPoint` — `date` (YYYY-MM-DD string) + `accountId` + Int64String `balance`. `displayBalance`.
  - `SankeyFlowRow` — `source`/`target`/Int64String `value`. `displayValue`.
  - `HeatmapDayRow` — `date` (YYYY-MM-DD string) + `count` (int) + Int64String `amount`. `displayAmount`.
  - `AmountsQueryRow` — `dimensionId`/`dimensionName` + Int64String `totalIncome`/`totalExpense`/`net` + `transactionCount`. `displayIncome`/`displayExpense`/`displayNet`.
  - `AmountsGroupBy` enum — `account | category | tag` (wireValue getter).
  - Also added `TransactionType.wireValue` getter to avoid hardcoded strings inside `StatsQuery.toQueryParameters`.

### Repository — `lib/features/expenses/data/expenses_repository.dart`

- **API-11** — 6 new methods, all routed through `_guard()`:
  - `fetchStatsCategories(query, {CancelToken?})` — GET `/statistics/categories`
  - `fetchStatsMonthly(query, {CancelToken?})` — GET `/statistics/monthly`
  - `fetchStatsAssetTrends(query, {CancelToken?})` — GET `/statistics/asset-trends`
  - `fetchStatsSankey(query, {CancelToken?})` — GET `/statistics/sankey`
  - `fetchStatsHeatmap(query, {CancelToken?})` — GET `/statistics/heatmap`
  - `fetchStatsAmounts(query, {groupBy: AmountsGroupBy, CancelToken?})` — GET `/statistics/amounts?groupBy=…` (defaults to `category`).

### Controller — `lib/features/expenses/data/statistics_controller.dart`

- **`StatisticsController`** — single `StateNotifier<StatisticsState>` (one master, not family). `load(query)` fans out across all 6 endpoints with `Future.wait`; one failure rolls the whole dashboard to error. `setAmountsGroupBy(groupBy)` toggles `groupBy` and refetches only the amounts list (the other 5 are not re-fetched on groupBy change). Provider auto-loads on first access.

### UI — `lib/features/expenses/ui/expenses_statistics_*.dart`

- **UI-11** — `ExpensesStatisticsScreen`:
  - Top filter row: `FilterChip` showing date range (taps open `showDateRangePicker`, defaulting to "last 12 months") + `DropdownButton<TransactionType?>` (`All/Expense/Income/Transfer`).
  - 6 chart cards in a `ListView`, each with a loading/error/empty/loaded branch via `SectionCard`.
  - `RefreshIndicator` triggers `load()` on pull.
  - Amounts chart also has a `SegmentedButton<AmountsGroupBy>` (`By account / By category / By tag`) that calls `controller.setAmountsGroupBy`.
- **`ExpensesCategoriesPieChart`** — `PieChart` using backend `color`, slice size by `amount`, side legend with name + compact amount.
- **`ExpensesMonthlyBarChart`** — `BarChart` with income (primary) vs expense (error) rods per `MonthlyTrendRow`, MM labels, top legend.
- **`ExpensesAssetTrendsLineChart`** — `LineChart`, one line per account using an 8-color palette, MM/dd date labels.
- **`ExpensesSankeyChart`** — stacked-bar Sankey approximation (see notes).
- **`ExpensesHeatmapChart`** — 7×N grid (weekday rows × week columns), cell intensity scales `amount / maxAmount`. Inline weekday labels (`M W F S`).
- **`ExpensesAmountsChart`** — horizontal `BarChart`, income vs expense per dimension.

### Routing — `lib/core/routing/app_router.dart`

- New constant `AppRoutes.expensesStatistics = '/expenses/statistics'`.
- New `GoRoute('expenses/statistics', ...)` registered under the expenses shell, added to `_protectedPaths` whitelist.

### l10n — `lib/l10n/app_en.arb` + `lib/l10n/app_ar.arb`

- 25 new keys covering: screen title + load error, type filter labels (4), group-by segmented-button labels (3), six chart section titles + six empty states.

### Tests — 36 new tests added (171 → 207 total)

- **`expenses_models_test.dart`** — 12 tests in 1 new group `Statistics JSON (Phase 108 — MOD-11)`:
  - `StatsQuery` serialises start/end + filters, omits empty optional fields, cacheKey differs on filter changes.
  - `StatsGranularity` wireValue round-trips.
  - 6 `*Row` parse tests (category, monthly, asset-trend, sankey, heatmap, amounts) — verifies wire JSON mirrors OpenAPI field names + Int64String handling + display helpers.
  - `AmountsGroupBy` + `TransactionType` wireValue round-trips.
- **`expenses_repository_test.dart`** — 7 tests in 1 new group `Statistics (Phase 108 — API-11)`:
  - 6 GET-verifies (one per method, asserts path + query params).
  - `fetchStatsAmounts defaults groupBy to category` ensures the wire param is always emitted.
- **`statistics_controller_test.dart`** — 6 tests in 2 groups:
  - `StatisticsState`: initial / copyWith preserves-fields / clearError.
  - `StatisticsController.load`: populates all 6 sections, rolls to error on throw, `setAmountsGroupBy` only triggers an amounts refetch.
- **`expenses_statistics_screen_test.dart`** — 11 widget smoke tests:
  - 6 chart-widget tests covering render + empty state for each chart type (pie, bar, line, sankey, heatmap, amounts).
  - 2 dashboard tests: renders all 6 section titles from controller state + renders error state.

## Verification

```
flutter analyze --no-fatal-infos lib/features/expenses/ lib/core/api/    # No issues found! (ran in 3.1s)
flutter test test/features/expenses/                                     # 207/207 ✅ (171 → 207 tests; +36)
```

Full-app `flutter analyze` still shows the same 4 pre-existing infos/warnings in `lib/core/routing/` (`withOpacity` deprecation in `module_drawer.dart`, unused `_subscriptionsModuleLabel` in `navigation_destinations.dart`). **None in `lib/features/expenses/` or `lib/core/api/`.**

## Sankey implementation note

`fl_chart 0.70.2` (already in pubspec; pubspec.yaml:37) does **not** ship a Sankey widget. Verified by `ls .pub-cache/...fl_chart-0.70.2/lib/src/chart/` → only `bar_chart/line_chart/pie_chart/radar_chart/scatter_chart/base` exist. Adding a new chart dependency (`google_charts`, `syncfusion_flutter_charts`, etc.) was excluded by the constraint "no new chart deps". Phase 108 therefore implements the sankey as a **stacked-bar approximation** (see `ExpensesSankeyChart` in `expenses_statistics_sankey.dart`):

- One `BarChart` rod per unique `source`, positioned on the x-axis.
- Each `SankeyFlowRow` becomes a `BarChartRodStackItem` from `cursor` to `cursor + value`, colored by `target` from a fixed 8-color palette.
- Targets legend rendered below the chart.

This preserves the directional source→target semantics in a compatible chart library and stays within the Phase 108 dependency budget. A real Sankey (true curved ribbons, weighted-by-total flows) is deferred until a dedicated widget is added or `fl_chart` ships one.

## Deviations + why

- **`StatsController` (single, not family)** — the dashboard exposes one synchronous filter set (date range + type), and all 6 charts share it. A `.family<…, StatsQuery>` would create 6 independent state objects; a single controller with 6 child lists keeps the UI rendering in lockstep. Trade-off: `setAmountsGroupBy` calls a separate `_refetchAmounts` (state mutation; not a new `load()`) so the other 5 lists are preserved when the user toggles groupBy.
- **`Future.wait` over 6 repositories** — one HTTP failure (e.g. 4xx on `/sankey`) now rolls the whole dashboard into error. The alternative (partial state) would show 5 charts and an error card for the 6th — confusing when a single filter is being applied. Repository-level testing already verifies each endpoint is independent; the UI-level "all-or-nothing" policy is intentional.
- **`display*` extensions parse Int64String → `double`** — `int.tryParse` on values like `"123456789012"` can overflow `int` on the JS/web target; `double.tryParse` is the safe cross-platform escape hatch used by `RateHistoryOut.displayRate` (Phase 105). The wire shape is unchanged (string).
- **`TransactionType.wireValue` getter** — `StatsQuery.toQueryParameters()` previously needed a hardcoded string for each enum value; a single getter keeps all four enum-to-wire mappings in one place, mirroring `ExchangeRateHistoryRange.wireValue` (Phase 105).
- **`HeatmapDayRow.date` parsing uses locale-agnostic split** — the wire format `YYYY-MM-DD` doesn't depend on locale, so we avoid `DateFormat.parse` for portability in tests.
- **No `String get values` on `StatsGranularity` — explicit enum cases in `wireValue`** — Dart enums without explicit `@JsonValue` keys can be augmented by freezed; explicit getters lock the wire shape against future codegen changes (same pattern as `ExchangeRateHistoryRange.wireValue`).

## Out-of-scope / deferred

- Real Sankey (Phase 108 ships stacked-bar approximation; revisit when fl_chart or another lib adds Sankey).
- Tag picker in the top filter (the OpenAPI supports it via `tagIds[]`; Phase 108 only ships a single-tag manual override slot inside `StatsQuery`). Phase 109 (Explorers) will add full multi-tag filtering.
- Drill-down sheets per chart tap (e.g. tapping a category slice opens the filtered transaction list).
- Saving the dashboard filter as an "Explorer" preset (handled by Phase 109's `ExplorerCreate` + `getExplorerResults`).
- Auto-refresh on screen focus.
- Caching/memoization across rebuilds.

## Commits

- `6d2077d7` — `feat(108): statistics dashboard MOD-11/API-11/UI-11 (6 charts)`
- (followed by) `test(108): 36 new tests — stats models, 6 repo methods, controller, 6 chart widgets + dashboard`
- (followed by) `docs(108): CONTEXT + SUMMARY — statistics dashboard delivered`
