# Phase 108 — Expenses: Statistics Dashboard (6 charts)

**Status:** In progress
**Goal:** 6 chart widgets (categories pie, monthly bar, asset-trends line, sankey, heatmap, amounts) over a shared date-range / category / type filter, backed by 6 backend endpoints.

## Source-of-truth schemas

Backend OpenAPI (`Hoomi-Test/hoomi/modules/expenses/docs/api/openapi.yaml`) section 10:

- `StatsQuery` (2505–2518): query param shape with `startTime`/`endTime` (int64), `accountId` (UUID), `categoryId` (UUID), `tagIds` (UUID[]), `type` (TransactionType), `granularity` (`daily|weekly|monthly`).
- `CategoryStatRow` (2519–2527): `categoryId`, `categoryName`, `color`, `amount` (Int64String), `currency`.
- `MonthlyTrendRow` (2528–2534): `month` (YYYY-MM), `income` (Int64String), `expense` (Int64String).
- `AssetTrendPoint` (2535–2541): `date` (YYYY-MM-DD), `accountId` (UUID), `balance` (Int64String).
- `SankeyFlowRow` (2542–2548): `source`, `target`, `value` (Int64String).
- `HeatmapDayRow` (2549–2555): `date` (YYYY-MM-DD), `count` (int), `amount` (Int64String).
- `AmountsQueryRow` (2556–2565): `dimensionId` (UUID), `dimensionName`, `totalIncome`/`totalExpense`/`net` (Int64String), `transactionCount` (int).

Endpoints (1287–1394):
- `GET /statistics/categories?StatsQuery` → `CategoryStatRow[]`
- `GET /statistics/monthly?StatsQuery` → `MonthlyTrendRow[]`
- `GET /statistics/asset-trends?StatsQuery` → `AssetTrendPoint[]`
- `GET /statistics/sankey?StatsQuery` → `SankeyFlowRow[]`
- `GET /statistics/heatmap?StatsQuery` → `HeatmapDayRow[]`
- `GET /statistics/amounts?StatsQuery&groupBy={account|category|tag}` → `AmountsQueryRow[]`

## Reused

- Path constants already in `lib/core/api/expenses_api_paths.dart`.
- `fl_chart: ^0.70.2` (already in pubspec). No Sankey widget in 0.70.2 → use **stacked-bar approximation** (`BarChart` with each `SankeyFlowRow` as a stacked rod segment per source).
- `HoomiColors`, `HoomiSpacing`, `LoadingView`, `ErrorView` shared widgets.
- `_guard()` + `ApiErrorMapper.map` error pipeline in `expenses_repository.dart`.
- `mocktail`-style `MockAdapter` pattern in `expenses_repository_test.dart:1007`.

## Approach

### MOD-11 — 7 models

Append to `lib/features/expenses/models/expenses_models.dart`:

- `StatsQuery` — frozen class with `startTime` (String), `endTime` (String), `accountId`? (String), `categoryId`? (String), `tagIds` (List<String> = empty), `type`? (TransactionType), `granularity`? (StatsGranularity enum). `cacheKey` for family-keyed provider + `toQueryParameters()` for Dio. All `Int64` values → `String` (start/end times are epoch ms strings).
- `StatsGranularity` enum — `daily | weekly | monthly` (`@JsonValue`).
- `CategoryStatRow` — required backend fields; `amount` Int64String, `currency` for display.
- `MonthlyTrendRow` — month string + Int64String income/expense.
- `AssetTrendPoint` — date string + accountId + balance Int64String.
- `SankeyFlowRow` — source/target/value.
- `HeatmapDayRow` — date + count + amount.
- `AmountsQueryRow` — dimensionId + dimensionName + totalIncome/Expense/net Int64String + transactionCount int.
- `AmountsGroupBy` enum — `account | category | tag`.

### API-11 — 6 repository methods

All routed through `_guard()`. All take `StatsQuery` and serialise via `toQueryParameters()`. `fetchStatsAmounts` additionally appends `groupBy` (default `category`):

| Method | Path |
|---|---|
| `fetchStatsCategories(query, {CancelToken?})` | `/statistics/categories` |
| `fetchStatsMonthly(query, {CancelToken?})` | `/statistics/monthly` |
| `fetchStatsAssetTrends(query, {CancelToken?})` | `/statistics/asset-trends` |
| `fetchStatsSankey(query, {CancelToken?})` | `/statistics/sankey` |
| `fetchStatsHeatmap(query, {CancelToken?})` | `/statistics/heatmap` |
| `fetchStatsAmounts(query, {AmountsGroupBy, CancelToken?})` | `/statistics/amounts` |

### UI-11 — one screen + 6 chart widgets

- `ExpensesStatisticsScreen`:
  - `AppBar(title: 'Statistics')`.
  - Top filter card: date-range (`firstDate`/`lastDate`), transaction type (`all|expense|income|transfer`), amount groupBy (for amounts chart).
  - 6 chart cards in a vertical ListView. Each card has its own `LoadingView` / empty / error / data state via the controller.
  - `RefreshIndicator` triggers `reload()`.
- `ExpensesCategoriesPieChart` — `PieChart` from `CategoryStatRow[]`, slices colored by `color` field, legend on the side.
- `ExpensesMonthlyBarChart` — `BarChart` grouping income/expense rods per `MonthlyTrendRow`.
- `ExpensesAssetTrendsLineChart` — `LineChart` with one line per distinct `accountId` (palette fallback when many accounts).
- `ExpensesSankeyChart` — **stacked-bar approximation** since `fl_chart 0.70.2` lacks Sankey: one horizontal `BarChart` rod per unique `source`, with stacked rod-segments sized by `value` per `target`.
- `ExpensesHeatmapChart` — 7×N grid (weekday × week) of colored cells (intensity by `amount`).
- `ExpensesAmountsChart` — horizontal `BarChart` of income vs expense bars per `AmountsQueryRow`.

### Routing

- New constant `expensesStatistics = '/expenses/statistics'` under the shell, added to `_protectedPaths`.

### Controllers

- Single `StatisticsController` (`StateNotifier<StatisticsState>`) NOT a `.family` because the screen drives one query and exposes 6 child lists. `load(query)` delegates to all 6 repo methods in parallel (`Future.wait`) and writes each list back into the matching state field. Same pattern as `tagsListControllerProvider`. Cancel-token via `ref.onDispose`.

### l10n

~30 keys for both ARB files (screen title, filter labels: from/to/type/groupBy/all-granularity chips, six chart titles + empty/error messages).

### Tests

- Models — 8 tests in `expenses_models_test.dart` new group `StatsQuery + Statistics JSON (Phase 108, MOD-11)`.
- Repository — 6 tests in `expenses_repository_test.dart` new group `Statistics (Phase 108 — API-11)`.
- Controller — `statistics_controller_test.dart` (5 tests: initial state, copyWith, load delegates to all 6 endpoints, error mapping).
- Widgets — 6 chart widget tests (one per widget) + 1 dashboard test using `_FakeStatisticsController` override.

## Constraints

- No new pub deps — `fl_chart` already present; Sankey rendered as stacked-bar.
- All existing 171 expenses tests must continue passing.
- Analyzer clean on `lib/features/expenses/` + `lib/core/api/`.

## Verification

```
flutter analyze --no-fatal-infos lib/features/expenses/ lib/core/api/
flutter test test/features/expenses/
```
