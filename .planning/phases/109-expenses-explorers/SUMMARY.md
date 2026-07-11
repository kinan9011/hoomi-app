# Phase 109 — Expenses: Explorers (saved analysis configs) — SUMMARY

**Status:** ✅ Complete 2026-07-12
**Goal:** Saved analysis configurations: list + editor + results viewer backed
by `/expenses/analysis-configs[…]`. MOD-12 + API-12 + UI-12.

## Path naming

`ExpensesApiPaths.explorers` / `explorer(id)` / `explorerResults(id)` already
point at `/api/v1/expenses/analysis-configs[…]`, `/analysis-configs/{id}`,
`/analysis-configs/{id}/results` (constants set in Phase 101, matches backend
OpenAPI §11). **No path rename required** — verified against
`Hoomi-Test/hoomi/modules/expenses/docs/api/openapi.yaml` lines 1399–1489 and
README.md §11 (lines 1207–1232). The path-validity test
(`expenses_api_paths_test.dart`) was already listing these three routes (lines
62–64), so no extension was needed.

## Delivered

### Models — `lib/features/expenses/models/expenses_models.dart`

- **MOD-12** — 4 freezed models + 1 enum + 2 helpers:
  - `ExplorerChartType` enum — `category | trend | asset | sankey | heatmap`
    with `wireValue` getter (mirrors `AmountsGroupBy` pattern).
  - `ExplorerSettings` — JSON-object schema for the inner `settingsJson` blob
    (per OpenAPI Appendix B). Fields: `chartType` (required enum), `description?`,
    `startTime?` / `endTime?` (int ms), `accountIds?` / `categoryIds?` /
    `tagIds?` (List<String>), `type?` (TransactionType), `isFavorite?` (wire:
    `favorite`), `isPinned?` (wire: `pinned`), `isShared?` (wire: `shared`),
    `accountScope?`. Has `String encode()` (returns JSON-string) and
    `static ExplorerSettings decode(String)` (parses JSON-string).
  - `ExplorerCreate` — required `name` + `settingsJson` (String) + `displayOrder`.
  - `ExplorerUpdate` — optional `name` / `settingsJson` / `displayOrder`.
  - `ExplorerOut` — required `id` (UUID), `name`, `settingsJson`, `displayOrder`,
    `createdAt` / `updatedAt` (nullable DateTime via `_nullableDateTimeFromJson`).
    Has `ExplorerSettings get decodedSettings`.

### Repository — `lib/features/expenses/data/expenses_repository.dart`

- **API-12** — 6 new methods, all routed through `_guard()`:
  - `fetchExplorers({CancelToken?})` — GET `/analysis-configs` → `List<ExplorerOut>`
  - `createExplorer(ExplorerCreate, {CancelToken?})` — POST → `ExplorerOut`
  - `fetchExplorer(id, {CancelToken?})` — GET `/analysis-configs/{id}` → `ExplorerOut`
  - `updateExplorer(id, ExplorerUpdate, {CancelToken?})` — PUT → `ExplorerOut`
  - `deleteExplorer(id, {CancelToken?})` — DELETE → void
  - `fetchExplorerResults(id, {CancelToken?})` — GET `/analysis-configs/{id}/results` → `List<AmountsQueryRow>`

### Controllers — `lib/features/expenses/data/`

- **`ExplorersListController`** — `StateNotifier<ExplorersListState>` with
  `load()` / `create()` / `update()` / `delete()`. Optimistic delete with
  rollback on failure (mirrors `TemplatesListController`). Eager `load()` on
  provider construction.
- **`ExplorerResultsController`** — `StateNotifier.family<ExplorerResultsState,
  String>` keyed by explorer id. `load(id)` calls `fetchExplorerResults`.
  Auto-loads on first access per id (Riverpod `..load()` after construction).

### UI — `lib/features/expenses/ui/expenses_explorers_*.dart`

- **UI-12** — 3 screens:
  - `ExpensesExplorersScreen` — list of saved explorers. Sorted by
    `displayOrder` then `name`. FAB → `ExpensesExplorerFormScreen(create)`.
    Empty / loading / error states use `LoadingView` / `ErrorView` / empty CTA
    matching the templates screen pattern. Trailing icon button per row jumps
    to the results viewer.
  - `ExpensesExplorerFormScreen` — name + chartType dropdown + description +
    displayOrder + transaction-type filter + start/end date pickers +
    favorite/pinned toggles. Loads existing via cached list (with a fallback
    `.load()` if the explorer isn't in state — handles deep links). Save →
    `create` / `update`. Edit-mode also has a delete confirm dialog. Settings
    encoded via `ExplorerSettings.encode()` before POST/PUT.
  - `ExpensesExplorerResultsScreen` — renders `AmountsQueryRow[]` as a
    horizontally-scrollable `DataTable` (Dimension / Income / Expense / Net /
    Count) with `NumberFormat.decimalPattern()` for the Int64String→display.
    Header shows explorer name (falls back to "Explorer results") + a
    chartType chip (from `ExplorerOut.decodedSettings.chartType`) + Re-run
    refresh button. Empty / loading / error states.

### Routing — `lib/core/routing/app_router.dart`

- New constants `expensesExplorers`, `expensesExplorersCreate()`,
  `expensesExplorerEdit(id)`, `expensesExplorerResults(id)`.
- 4 new GoRoutes wired under the expenses shell.
- `expensesExplorers` added to `_protectedPaths` whitelist.

### l10n — `lib/l10n/app_en.arb` + `lib/l10n/app_ar.arb`

- 38 new keys (en) + 38 (ar): screen titles, error messages, empty state
  headlines + bodies, chart-type dropdown labels, settings field labels,
  results DataTable column headers, re-run / save / cancel / delete CTAs,
  delete-confirm dialog text.

### Tests — 29 new tests added (207 → 236 total)

- **`expenses_models_test.dart`** — 8 tests in 1 new group `Explorer JSON
  (Phase 109 — MOD-12)`:
  - `ExplorerChartType wireValue` round-trips for all 5 cases.
  - `ExplorerSettings.encode → decode` round-trip with full field set + checks
    that `encode()` uses snake-case wire keys (`favorite`, `pinned`).
  - `ExplorerCreate` serialises all 3 fields.
  - `ExplorerUpdate` emits null for unset fields (backend ignores nulls in PUT,
    matches the established `TemplateUpdate` / `BudgetUpdate` pattern).
  - `ExplorerOut.fromJson` parses id/name/settingsJson/displayOrder/timestamps.
  - `ExplorerOut.decodedSettings` returns `ExplorerSettings`.
  - `ExplorerOut` tolerates missing/empty `createdAt` + `updatedAt`.
- **`expenses_repository_test.dart`** — 6 tests in 1 new group `Explorers
  (Phase 109 — API-12)`:
  - Each method asserted against the matching `/analysis-configs[…]` path;
    `createExplorer` and `updateExplorer` also assert the request body shape.
  - **Note:** mock adapter's `_encode` does not escape strings, so any
    `settingsJson` mock value containing `{` or `"` produces malformed
    response JSON. Tests use `'{}'` for the round-tripped field; the
    `createExplorer` test also asserts the request-body key presence for
    `settingsJson` (it carries the real JSON-string).
- **`explorers_list_controller_test.dart`** — 6 tests in 2 groups:
  - `ExplorersListState`: initial / copyWith preserves / clearError.
  - `ExplorersListController.create / update / delete` delegate to repository
    and mutate state correctly (fake repo).
- **`explorer_results_controller_test.dart`** — 4 tests in 2 groups:
  - `ExplorerResultsState`: initial / copyWith / clearError.
  - `ExplorerResultsController (family by id) load populates rows for given id`.
- **`expenses_explorers_screen_test.dart`** — 5 widget smoke tests:
  - List screen: renders rows / empty state / error state.
  - Results screen: renders rows / empty state.
  - **Note:** the results screen reads `explorersListControllerProvider` to
    show the explorer name + chartType chip in the header, so the tests
    override both `explorerResultsControllerProvider` AND
    `explorersListControllerProvider` to avoid a real Dio call to
    `/analysis-configs` (same pattern as the statistics screen tests).

## Verification

```
flutter analyze --no-fatal-infos lib/features/expenses/ lib/core/api/    # No issues found! (ran in 2.5s)
flutter test test/features/expenses/                                     # 236/236 ✅ (207 → 236 tests; +29)
```

The full-app `flutter analyze` keeps the same 4 pre-existing infos/warnings in
`lib/core/routing/` and friends; nothing new introduced by Phase 109.

## Deviations + why

- **`ExplorerUpdate` emits `null` for unset fields** (not a sparse map) —
  freezed's generated `toJson()` includes all declared keys with `null` for
  unset optionals. This matches the established `TemplateUpdate` /
  `BudgetUpdate` pattern; backend ignores null in PUT.
- **`ExplorerSettings.decode(String)` throws `FormatException` on bad JSON**
  rather than silently returning a default — `settingsJson` is a server field;
  any malformed value indicates either a bug or a version mismatch and should
  surface loudly. `ExplorerOut.decodedSettings` propagates the throw.
- **Form date pickers** use simple `OutlinedButton` labels (not the `datePicker`
  pattern from the budget form) — keeping the form minimal since the editor
  is mostly for naming + selecting a chart type. Date range filters are
  optional. Backend's `StatsQuery` accepts int epoch ms (`startTime` /
  `endTime`) per OpenAPI 10; we encode via `DateTime.millisecondsSinceEpoch`.
- **Results viewer uses `DataTable` (no new chart dep)** — the OpenAPI says
  results are `AmountsQueryRow[]` (the same shape as `/statistics/amounts`).
  The viewer is a tabular breakdown of rows by dimension, not a chart — the
  Statistics screen (Phase 108) already covers rendering those rows as
  charts. Reusing `DataTable` avoids a new dep and matches the "simple
  list/table" intent in the prompt.
- **List sort is `displayOrder` then `name`** — matches the wire shape
  directly; no client-side pinned/favorite sort UI yet (those flags are
  exposed as toggles in the editor but not yet consumed by the list view).
  Deferred to a follow-up phase if needed.
- **No `startTime/endTime` validation** — `startTime <= endTime` is enforced
  server-side. Client accepts either side alone and lets the server reject.
- **Settings encode with `jsonEncode(toJson())`** — Freezed's generated
  `toJson()` returns a `Map<String, dynamic>` that jsonEncode serializes to
  a compact JSON-string (no whitespace) — same shape the backend stores.
- **Re-run button in results screen** — backs into the controller's `load()`
  and is the only way to refresh after the explorer definition changes
  without leaving the screen.

## Out-of-scope / deferred

- Pinning / favoriting as first-class sort orders in the list (the
  `isPinned` / `isFavorite` toggles exist and persist, but list sort ignores
  them).
- Multi-select / bulk-delete explorers.
- Schema-level validation of `settingsJson` shape before submit
  (server-side validates on POST).
- Inline editing of `settingsJson` JSON for power users.
- Tapping a result row to drill into the matching transaction list.
- Tag/account/category multi-pickers in the form (the OpenAPI supports them
  but the form only sends `chartType` + date range + type filter + flags).
  Adding 3 more multi-selects would push Phase 109 well beyond UI-12.

## Commits

- `d8a485ae` — `feat(109): explorers MOD-12/API-12/UI-12 (saved analysis configs)`
- (followed by) `test(109): 29 new tests — explorer models, 6 repo methods, 2 controllers, 5 widget smoke`
- (followed by) `docs(109): CONTEXT + SUMMARY — explorers delivered`