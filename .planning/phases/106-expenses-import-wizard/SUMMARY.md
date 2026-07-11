# Phase 106 — Summary

**Status:** ✅ Complete 2026-07-12
**Goal:** CSV / OFX / QIF import: file picker → preview (≤100 rows) → confirm → batch list with rollback → import rules CRUD + CSV template download, with UI.

## Delivered

### Models (`lib/features/expenses/models/expenses_models.dart`)
- **MOD-09** — 8 models + 1 display extension mirroring backend OpenAPI exactly:
  - `ParsedRowOut` — required `date` (int epoch ms), `amount` (double), `currency`, `description`, `type`, `hash`, `comment`, `categoryName`.
  - `ImportPreviewResponse` — `total_rows` + `rows` (List<ParsedRowOut>, max 100).
  - `ImportResult` — `inserted` + `skipped` + `failed` (all int).
  - `ImportBatchOut` — **diverges from rest of API** with camelCase wire (`filename`, `format`, `rowCount`, `importedAtMs`, `notes`). All five annotated with `@JsonKey(name: ...)`. `importedAt` display extension (Int64String → DateTime).
  - `DeletedCount` — `deleted`.
  - `ImportRuleOut` — camelCase wire (`payeePattern`, `categoryId` nullable, `priority`).
  - `ImportRuleCreate` — camelCase wire; required `payeePattern` + `priority`, optional `categoryId`.
  - `ImportRuleCreated` — `id` only.

### Repository (`lib/features/expenses/data/expenses_repository.dart`)
- **API-09** — 9 new methods on `ExpensesRepository`, all routed through `_guard()`:
  - `importPreview(...)` — multipart POST `/import/preview` (file, format, account_id, optional column_mapping + delimiter) → `ImportPreviewResponse`.
  - `importConfirm(...)` — multipart POST `/import/confirm` → `({ImportResult result, String? batchId})` record. `batchId` is read from the `X-Batch-Id` response header.
  - `fetchImportBatches()` → `List<ImportBatchOut>` (GET).
  - `rollbackImportBatch(batchId)` → `DeletedCount` (DELETE).
  - `fetchImportRules()` → `List<ImportRuleOut>` (GET).
  - `createImportRule(req)` → `ImportRuleCreated` (POST).
  - `updateImportRule(id, req)` → `ImportRuleCreated` (PUT).
  - `deleteImportRule(id)` → `void` (DELETE 204).
  - `fetchImportTemplate()` → `String` raw CSV (GET with `ResponseType.plain`).
- Multipart pattern mirrors `uploadPicture` (Phase 102) — `MultipartFile.fromFile` + `FormData.fromMap`.

### Controllers (`lib/features/expenses/data/`)
- **`import_batches_list_controller.dart`** — `StateNotifier<ImportBatchesListState>` with `load()` (auto-fires on first access) + `rollback(batchId)` (DELETE → removes batch from local state). Provider registered with cancel-token disposal.
- **`import_rules_list_controller.dart`** — `StateNotifier<ImportRulesListState>` with `load()` + `create(req)` + `update(id, req)` + `delete(id)` (optimistic remove, restores on error). Provider registered with cancel-token disposal.

### UI (`lib/features/expenses/ui/expenses_import_screen.dart`)
- **UI-09** — single top-level `ExpensesImportScreen` with a 3-tab navigation row (Preview / Batches / Rules). Each tab is self-contained:
  - **Preview tab** — file picker (FilePicker) → format + account-id fields → Preview CTA → preview table (`DataTable` with Date, Amount, Cur, Description, Type, Category columns). Confirm CTA disabled until preview is loaded; on confirm shows snackbar with `inserted/skipped/failed` and auto-refreshes the batches list. Busy state via `LoadingView`. AppBar action downloads the CSV template.
  - **Batches tab** — list of `ImportBatchOut` (filename, format + rowCount + importedAt) with a `TextButton("Rollback")` that opens an `AlertDialog` confirming the destructive action before deleting. Empty state + error state use `HoomiColors.inkMuted` token. `RefreshIndicator` re-fetches.
  - **Rules tab** — list of `ImportRuleOut` (payeePattern, categoryId, priority) with per-row edit + delete icons. FAB opens the `_RuleDialog` (Payee pattern, Category id, Priority integer) for create + edit. `RefreshIndicator` re-fetches.

### Routing (`lib/core/routing/app_router.dart`)
- New constant `AppRoutes.expensesImport = '/expenses/import'`.
- New `GoRoute('expenses/import', ...)` registered under the existing expenses shell.
- Added to `_protectedPaths` whitelist (auth-gated).

### l10n (`lib/l10n/app_en.arb` + `lib/l10n/app_ar.arb`)
- 30 new keys (English + Arabic) covering: screen title, three tab labels, file-picker CTA + hint, format + account-id field labels, Preview + Confirm-import CTAs, snackbar summary formatter (`{inserted}/{skipped}/{failed}`), empty/error states (preview, batches, rules), rollback CTA + confirm body + done snackbar (`{count}` placeholder), rule CRUD (New / Edit / Pattern / Category / Priority / Save / Cancel / Saved / Save-error / Delete / Deleted), and the CSV-template toolbar download.

### Tests (31 new tests added — total expenses tests now 159/159 passing)
- **`import_models_test.dart`** — 8 tests in 1 group: `ParsedRowOut`, `ImportPreviewResponse` (snake_case), `ImportResult`, `ImportBatchOut` (camelCase + `importedAt` display), `DeletedCount`, `ImportRuleOut` (camelCase + nullable category), `ImportRuleCreate` (toJson), `ImportRuleCreated`.
- **`expenses_repository_test.dart`** — 9 new tests in 1 group `Import (Phase 106 — API-09)`:
  - `fetchImportTemplate GETs /import/template` (uses `responseHeadersOverride` to inject `content-type: text/csv`).
  - `fetchImportBatches GETs /import/batches` (camelCase response shape).
  - `rollbackImportBatch DELETEs /import/batches/{id}` (uses new `onDeleteJson` callback).
  - `fetchImportRules GETs /import/rules` (camelCase response shape).
  - `createImportRule POSTs /import/rules`.
  - `updateImportRule PUTs /import/rules/{id}`.
  - `deleteImportRule DELETEs /import/rules/{id}`.
  - `importPreview POSTs multipart /import/preview` (writes a real temp CSV file via `_writeTempCsv` so `MultipartFile.fromFile` can stat the length; verifies `lastPostWasMultipart`).
  - `importConfirm POSTs multipart /import/confirm and reads X-Batch-Id` (verifies the response header is captured into the returned record).
- **`MockAdapter`** — extended with `onDeleteJson` callback (DELETE returns JSON body), `responseHeadersOverride` (one-shot custom response headers), `onPostMultipartJson` (multipart POST returns JSON body), and `lastPostWasMultipart` flag. `fetch()` now detects `FormData` via `is FormData`.
- **`import_batches_list_controller_test.dart`** — 5 tests (3 state + 2 controller) covering `initial`, `copyWith` preserves-fields, `clearError`, `load()` populates from repo, `rollback()` removes from state.
- **`import_rules_list_controller_test.dart`** — 5 tests (2 state + 4 controller) covering `initial`, `copyWith`, `load()` populates from repo, `create()` appends, `update()` replaces in place, `delete()` removes.
- **`expenses_import_screen_test.dart`** — 3 widget smoke tests with `_FakeBatchesController` + `_FakeRulesController` overrides: renders wizard title + tabs, preview tab shows file picker icon, batches tab shows history empty-state icon.

## Verification

```
flutter analyze --no-fatal-infos lib/features/expenses/ lib/core/api/    # No issues found! (ran in 2.3s)
flutter test test/features/expenses/                                     # 159/159 ✅ (128 → 159 tests; +31)
```

Full-app `flutter analyze` shows the same 155 pre-existing infos/warnings across other modules (subscription_tracker, supplies, etc.). **None in `lib/features/expenses/` or `lib/core/api/`.**

## Deviations + why

- **`ImportBatchOut` uses explicit `@JsonKey(name: 'filename'|'format'|'rowCount'|'importedAtMs'|'notes')`** — the OpenAPI spec diverges for this model: while most models in the file are snake_case, `ImportBatchOut` is wire-camelCase. Annotations lock intent so a future freezed/json_serializable upgrade can't silently break parsing. Documented inline.
- **`ImportRuleOut` + `ImportRuleCreate` use explicit `@JsonKey(name: 'payeePattern'|'categoryId'|'priority')`** — same divergence story. The `ImportRuleCreate` `toJson()` test asserts the wire shape (`payeePattern`, `categoryId`, `priority`) so the explicit annotations are verified end-to-end.
- **`importConfirm` returns `({ImportResult result, String? batchId})`** — the OpenAPI documents the `X-Batch-Id` response header but doesn't include the batch id in the JSON body. A record lets the UI access both without needing to thread the raw response through. The repository test verifies the header is captured.
- **Preview tab uses `DataTable` instead of a card-list** — keeps the ≤100-row grid compact and lets the user see all six columns side by side without scrolling. Mirrors the Excel-like experience most import tools ship.
- **MockAdapter extended with `onDeleteJson`, `responseHeadersOverride`, `onPostMultipartJson`, `lastPostWasMultipart`** — needed because the import flow uses multipart uploads, DELETE-with-body responses, and custom headers. All four additions are zero-risk for the existing 43 repo tests (verified by running the full suite green).
- **CSV template download only shows a snackbar** — no file share intent wired up in this phase. The full template download UX (share sheet / save to disk) is straightforward plumbing for a follow-up if needed.
- **Column-mapping UI not exposed** — the OpenAPI `column_mapping` multipart field is optional and only matters when the CSV header row needs re-mapping. Defaults to backend auto-detect. Phase 112 (dashboard polish) or a follow-up can add the mapping UI if user feedback demands it.
- **No "save rule" override warning** — overwriting an existing rule doesn't prompt for confirmation. The edit dialog is its own confirmation (user explicitly tapped Save).
- **No batch-detail drill-down** — the openapi spec doesn't expose a batch-detail endpoint (`GET /import/batches/{id}` isn't defined). Phase 106 shows what the backend returns: filename + format + row count + timestamp + notes.

## Out-of-scope / deferred

- Wiring the import screen into the expenses module drawer / home dashboard → Phase 112 polish.
- Save-to-disk for the CSV template (share_plus hookup).
- Column-mapping UI (advanced CSV import flow).
- Custom delimiter picker (advanced CSV import flow).
- Batch detail view (backend doesn't expose it).
- Auto-refresh on screen focus.

## Commits

- `28b518c6` — `feat(106): import wizard MOD-09/API-09/UI-09`
- `f1fe0cc7` — `test(106): 31 new tests covering import wizard`