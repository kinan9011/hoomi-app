# Phase 106 — Expenses: Import Wizard

**Status:** In progress
**Goal:** CSV / OFX / QIF import: file picker → preview (≤100 rows) → confirm → batch list with rollback → import rules + CSV template download, with UI.

## Source-of-truth schemas

Backend OpenAPI (`Hoomi-Test/hoomi/modules/expenses/docs/api/openapi.yaml`) section 9:

- `ParsedRowOut` (2432–2443): required `date` (int64 epoch ms), `amount` (double), `currency`, `description`, `type`, `hash`, `comment`, `categoryName`.
- `ImportPreviewResponse` (2444–2452): required `total_rows` (int), `rows` (List<ParsedRowOut>, max 100).
- `ImportResult` (2453–2459): required `inserted`, `skipped`, `failed` (all int).
- `ImportBatchOut` (2460–2469): required `id` (UUID), `filename`, `format`, `rowCount` (int), `importedAtMs` (Int64String), `notes`. **Note the divergent wire format** — uses camelCase (`filename`, `format`, `rowCount`, `importedAtMs`, `notes`) while most other OpenAPI models in this file are snake_case.
- `DeletedCount` (2470–2474): required `deleted` (int).
- `ImportRuleOut` (2475–2485): required `id`, `payeePattern`, `categoryId` (UUID|null), `priority` (int). camelCase wire format.
- `ImportRuleCreate` (2486–2495): required `payeePattern`, `priority`; optional `categoryId`. camelCase.
- `ImportRuleCreated` (2496–2500): required `id` (UUID). Wire is a single-field object.

Endpoints (1108–1282):
- `POST /import/preview` → multipart: `format` (str), `file` (binary), `account_id` (UUID, required); optional `column_mapping` (JSON-string), `delimiter` (single rune). → `ImportPreviewResponse`
- `POST /import/confirm` → multipart: same fields + optional `notes`. Returns `ImportResult` body + `X-Batch-Id` header (UUID).
- `GET /import/batches` → `ImportBatchOut[]`
- `DELETE /import/batches/{batchId}` → `DeletedCount`
- `GET /import/rules` → `ImportRuleOut[]`
- `POST /import/rules` (body `ImportRuleCreate`) → `ImportRuleCreated` (201)
- `PUT /import/rules/{id}` (body `ImportRuleCreate`) → `ImportRuleCreated` (200)
- `DELETE /import/rules/{id}` → 204 No Content
- `GET /import/template` → text/csv (CSV starter with header + 1 example row)

## Reused

- Path constants already in `lib/core/api/expenses_api_paths.dart`: `importPreview`, `importConfirm`, `importBatches`, `importBatch(id)`, `importRules`, `importRule(id)`, `importTemplate`.
- Multipart upload pattern: `ExpensesRepository.uploadPicture` (`lib/features/expenses/data/expenses_repository.dart:407`) — uses `MultipartFile.fromFile(...)` + `FormData.fromMap({...})`.
- `_guard()` + `ApiErrorMapper.map` error pipeline.
- `file_picker: ^8.0.3` already in `pubspec.yaml`; established usage in `lib/features/expenses/ui/expenses_transaction_form_screen.dart:139`.
- `HoomiColors`, `HoomiSpacing`, `LoadingView`, `ErrorView` shared widgets.
- `mocktail`-style mock adapter pattern (`MockAdapter` in `expenses_repository_test.dart:834`) — augmented with `lastPostRaw` for multipart tests (since `FormData` isn't a `Map<String, dynamic>`).

## Approach

### MOD-09 — 8 models + 1 display helper

Append to `lib/features/expenses/models/expenses_models.dart`:
- `ParsedRowOut` — snake_case (date, amount, currency, description, type, hash, comment, categoryName). `date` is `int` (epoch ms).
- `ImportPreviewResponse` — snake_case (`total_rows`, `rows`).
- `ImportResult` — snake_case (inserted, skipped, failed).
- `ImportBatchOut` — **camelCase wire** (`filename`, `format`, `rowCount`, `importedAtMs`, `notes`). Explicit `@JsonKey(name: ...)` for every camelCase field.
- `DeletedCount` — snake_case (deleted).
- `ImportRuleOut` — **camelCase wire** (`payeePattern`, `categoryId`, `priority`). Explicit `@JsonKey(name: ...)` for each.
- `ImportRuleCreate` — same camelCase treatment; nullable `categoryId`.
- `ImportRuleCreated` — `id` only.
- Display extension on `ImportBatchOut` for `importedAt` (DateTime.fromMillisecondsSinceEpoch) — `importedAtMs` is Int64String.

### API-09 — 9 repository methods on `ExpensesRepository`

All routed through `_guard()`. Multipart helpers (`importPreview`, `importConfirm`) build `FormData` and extract `X-Batch-Id` from the response headers on confirm. Template fetch returns raw `String` (text/csv body).

| Method | HTTP | Path | Returns |
|---|---|---|---|
| `importPreview(...)` | POST multipart | `/import/preview` | `ImportPreviewResponse` |
| `importConfirm(...)` | POST multipart | `/import/confirm` | `ImportResult` + captured batchId |
| `fetchImportBatches()` | GET | `/import/batches` | `List<ImportBatchOut>` |
| `rollbackImportBatch(batchId)` | DELETE | `/import/batches/{id}` | `DeletedCount` |
| `fetchImportRules()` | GET | `/import/rules` | `List<ImportRuleOut>` |
| `createImportRule(req)` | POST | `/import/rules` | `ImportRuleCreated` (201) |
| `updateImportRule(id, req)` | PUT | `/import/rules/{id}` | `ImportRuleCreated` |
| `deleteImportRule(id)` | DELETE | `/import/rules/{id}` | `void` (204) |
| `fetchImportTemplate()` | GET | `/import/template` | `String` (CSV) |

`importConfirm` returns a small record `(ImportResult, String? batchId)` so the UI can show "imported N rows (batch `xxx`)" and the batch list auto-loads.

### UI-09 — wizard + tabs

`ExpensesImportScreen` (3-tab `BottomNavigationBar` inside the Scaffold, NOT a wizard-only screen — both list views are equally first-class):
1. **Preview tab** — file picker (`FilePicker.platform.pickFiles(type: FileType.any)`), then a "Format" text field + "Account id" text field + "Preview" button → `importPreview`. Shows the first ≤100 rows in a `DataTable`. "Confirm import" button below the table → `importConfirm`, snackbar with `inserted/skipped/failed`.
2. **Batches tab** — list of `ImportBatchOut` with filename/format/row count/importedAt + trailing "Rollback" action that opens a confirm dialog and calls `rollbackImportBatch`. Refresh via `IconButton`.
3. **Rules tab** — list of `ImportRuleOut` with `payeePattern` + priority; FAB opens a `RuleEditDialog` to create / edit; long-press or trailing icon deletes.

### Routing

- `/expenses/import` registered under the existing expenses shell, added to `_protectedPaths`.

### l10n

~25 keys for both ARB files (titles, actions, snackbars, empty states, dialog labels).

### Tests

- Models — 6 tests (1 per model covering the divergent camelCase shapes).
- Repository — 9 tests (1 per method).
- Controllers — `import_batches_list_controller_test.dart` (5 tests), `import_rules_list_controller_test.dart` (5 tests).
- Widgets — `expenses_import_screen_test.dart` (3 smoke tests: preview empty, batches empty, rules empty).

## Constraints

- No new pub deps — `file_picker` already present, `dio` already handles multipart + `X-Batch-Id` headers.
- All existing 128 tests must still pass.
- Analyzer must remain clean on `lib/features/expenses/` + `lib/core/api/`.

## Verification

```
flutter analyze --no-fatal-infos lib/features/expenses/ lib/core/api/
flutter test test/features/expenses/
```