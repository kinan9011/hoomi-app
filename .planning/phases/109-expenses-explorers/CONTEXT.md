# Phase 109 — Expenses: Explorers (saved analysis configs)

**Status:** In progress
**Goal:** Saved analysis configurations: list, create/edit, view results. Backs the
"open a saved Explorer and see its current AmountsQuery rows" loop.

## Source-of-truth schemas

Backend OpenAPI (`Hoomi-Test/.../expenses/docs/api/openapi.yaml`) section 11:

- `ExplorerCreate` (2570–2578): required `name`, `settingsJson` (JSON-string blob
  per Appendix B), `displayOrder` (int).
- `ExplorerUpdate` (2579–2584): optional `name`, `settingsJson`, `displayOrder`.
- `ExplorerOut` (2585–2594): required `id` (UUID), `name`, `settingsJson`,
  `displayOrder`, `createdAt`, `updatedAt` (ISO-8601 date-time).

Endpoints (1399–1489):
- `GET /expenses/analysis-configs` → `ExplorerOut[]`
- `POST /expenses/analysis-configs` (body: ExplorerCreate) → 201 ExplorerOut
- `GET /expenses/analysis-configs/{id}` → ExplorerOut
- `PUT /expenses/analysis-configs/{id}` (body: ExplorerUpdate) → ExplorerOut
- `DELETE /expenses/analysis-configs/{id}` → 204
- `GET /expenses/analysis-configs/{id}/results` → `AmountsQueryRow[]`

`settingsJson` is a JSON-string blob whose inner schema (Appendix B):
`chartType` (category|trend|asset|sankey|heatmap), `description?`, `startTime?`,
`endTime?`, `accountIds?`, `categoryIds?`, `tagIds?`, `type?`
(income|expense|transfer), `favorite?`, `pinned?`, `shared?`, `accountScope?`.

## Path naming

`expenses_api_paths.dart` already declares `explorers`, `explorer`, `explorerResults`
pointing at `/api/v1/expenses/analysis-configs[…]`. **No rename needed** — the
constants already mirror the backend (Phase 101 set them up this way). Just add
the matching tests to `expenses_api_paths_test.dart` and the 6 repo methods.

## Approach

### MOD-12 — 4 models

Append to `lib/features/expenses/models/expenses_models.dart`:

- `ExplorerChartType` enum — `category | trend | asset | sankey | heatmap`
  (wireValue getter, mirrors `AmountsGroupBy` pattern).
- `ExplorerSettings` — `@JsonKey(name: 'chartType') String chartType`,
  `description?`, `startTime?`/`endTime?` (int ms), `accountIds?`/`categoryIds?`/
  `tagIds?` (List<String>), `type?` (TransactionType), `@JsonKey(name: 'favorite') bool? isFavorite`,
  `@JsonKey(name: 'pinned') bool? isPinned`, `@JsonKey(name: 'shared') bool? isShared`,
  `accountScope?`. JSON helpers: `encode()` (returns JSON-string for the
  `settingsJson` field) and `ExplorerSettings.decode(String s)`.
- `ExplorerCreate` — `required String name`, `required String settingsJson`,
  `required int displayOrder`.
- `ExplorerUpdate` — `String? name`, `String? settingsJson`, `int? displayOrder`.
- `ExplorerOut` — `required String id`, `required String name`,
  `required String settingsJson`, `required int displayOrder`,
  `@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? createdAt`,
  same for `updatedAt`. Helper `ExplorerSettings get decodedSettings` →
  `ExplorerSettings.decode(settingsJson)`.

### API-12 — 6 repository methods

All in `ExpensesRepository`, routed through `_guard()`:

| Method | Path |
|---|---|
| `fetchExplorers({CancelToken?})` | `GET /analysis-configs` |
| `createExplorer(ExplorerCreate, {CancelToken?})` | `POST /analysis-configs` |
| `fetchExplorer(id, {CancelToken?})` | `GET /analysis-configs/{id}` |
| `updateExplorer(id, ExplorerUpdate, {CancelToken?})` | `PUT /analysis-configs/{id}` |
| `deleteExplorer(id, {CancelToken?})` | `DELETE /analysis-configs/{id}` |
| `fetchExplorerResults(id, {CancelToken?})` | `GET /analysis-configs/{id}/results` |

### UI-12 — three screens

- `ExpensesExplorersScreen` — list of explorers. FAB → create.
  Empty/error/loading states like `ExpensesTemplatesScreen`.
- `ExpensesExplorerFormScreen` — name + chartType dropdown + description +
  displayOrder. Settings fields (date range, accounts, categories, tags,
  type filter, flags) get a simple checkbox group + start/end date pickers
  for "explorer settings lite". Loads existing via `fetchExplorer` when
  `explorerId` is set. Save → `createExplorer` / `updateExplorer`.
- `ExpensesExplorerResultsScreen` — runs `fetchExplorerResults(id)` and
  renders the resulting `AmountsQueryRow[]` as a `DataTable` (Dimension /
  Income / Expense / Net / Count). Empty/loading/error states via `SectionCard`
  pattern. Header shows explorer name + chartType + "Re-run" refresh button.

### Routing

- `AppRoutes.expensesExplorers = '/expenses/explorers'`,
  `expensesExplorersCreate() = '/expenses/explorers/create'`,
  `expensesExplorerEdit(id) = '/expenses/explorers/{id}/edit'`,
  `expensesExplorerResults(id) = '/expenses/explorers/{id}/results'`.
- 4 new GoRoutes wired under the expenses shell, all added to `_protectedPaths`.

### Controllers

- `ExplorersListController` — `StateNotifier<ExplorersListState>` with
  `load()`, `create()`, `update()`, `delete()` (mirrors `TemplatesListController`).
  Eager `load()` in provider.
- `ExplorerResultsController` — `StateNotifier.family<ExplorerResultsState,
  String>` keyed by explorer id. `load(id)` calls `fetchExplorerResults`.
  Provider auto-loads on first access per id.

### l10n

~25 keys for en + ar (titles, labels, empty/load errors, chart-type names,
settings field labels, results headers).

### Tests

- Models — 8 tests in `expenses_models_test.dart` (new group `Explorer JSON
  (Phase 109 — MOD-12)`): wire-name round-trips for all 4 models +
  `ExplorerSettings.encode/decode` round-trip + `ExplorerOut.decodedSettings`.
- Repository — 6 tests in `expenses_repository_test.dart` (new group
  `Explorers (Phase 109 — API-12)`): asserts each endpoint hits the correct
  `/analysis-configs[…]` path + body shape (POST body, PUT body).
- Controller — `explorers_list_controller_test.dart` (5 tests: initial state,
  copyWith, create appends, delete removes, update replaces).
- Widgets — `expenses_explorers_screen_test.dart` (3 tests: renders rows,
  empty state, error state). Plus a smaller results-screen smoke test using a
  fake controller.

### Constraints

- No new pub deps.
- All existing 207 expenses tests must continue passing.
- Analyzer clean on `lib/features/expenses/` + `lib/core/api/`.

## Verification

```
flutter analyze --no-fatal-infos lib/features/expenses/ lib/core/api/
flutter test test/features/expenses/
```