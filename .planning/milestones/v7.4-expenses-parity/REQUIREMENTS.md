# v7.4 Expenses Module Compliance — Requirements

**Date:** 2026-07-11
**Source:** `Hoomi-Test/hoomi/modules/expenses/docs/api/openapi.yaml` (83 ops, 85 schemas)
**Flutter target:** `lib/features/expenses/` (current 35 methods, 20 screens, ~15 models)

REQ-IDs follow `[CAT]-[NN]` per GSD convention. Categories: BFIX (bugfix), MOD (model), API (repository), UI (screen), TAGS, TMPL, FX, IMP, RCP, STAT, EXP, BGT, FMT, MCP, MAP, L10N, TEST.

## Bug Fixes (path + endpoint corrections)

- [ ] **BFIX-01**: Rename all `/wallets/*` paths to `/accounts/*` in `ExpensesApiPaths` and remove `walletArchive`/`walletUnarchive` invented endpoints (backend uses `archived` flag in PATCH body).
- [ ] **BFIX-02**: Replace `transactions/{id}/attachment` with `transactions/{id}/pictures` (list/upload/delete).
- [ ] **BFIX-03**: Remove invented `/recurring-rules/*`, `/debts/*`, `/events/*` paths and their repository methods, controllers, screens, models (no backend support).
- [ ] **BFIX-04**: Remove `transactions/fx-transfer` invented path — fold FX into regular POST `/transactions` body.
- [ ] **BFIX-05**: Rename Flutter model classes `Wallet*` → `Account*` (and all imports/references).

## Model Alignment

- [ ] **MOD-01**: Align `AccountOut` with backend: `currencyCode`, `bankName`, `accountRef`, `archived`, `includeInTotals`, `creditLimit`, `statementDay`, `notes`, `icon`, `color`, `type` enum.
- [ ] **MOD-02**: Add `AccountCreate`/`AccountUpdate` with all backend fields.
- [ ] **MOD-03**: Add `AccountBalanceOut`, `MoveTransactionsRequest`, `ReconciliationStatement`, `ReconciliationRow` models.
- [ ] **MOD-04**: Split `TransactionOut` from `TransactionCreate` (different shapes); align `TransactionType` enum (`income`/`expense`/`transfer`) and `TransactionStatus` enum (`pending`/`cleared`/`reconciled`) replacing loose `cleared: bool`.
- [ ] **MOD-05**: Add `TransactionSplitLine`, `TransactionCreateWithSplits`, `CalendarOut`, `TransactionMapPoint`, `DuplicateCheckOut`, `SetLocationRequest`, `BatchDeleteRequest`, `PictureOut` models.
- [ ] **MOD-06**: Add full Tag/TagGroup model family (`TagGroupCreate`/`TagGroupUpdate`/`TagGroupOut`, `TagCreate`/`TagUpdate`/`TagOut`, `AssignTagsRequest`, `ReorderRequest`, `ReorderItem`, `ScheduleType`).
- [ ] **MOD-07**: Add Template model family (`TemplateCreate`, `TemplateUpdate`, `TemplateOut`).
- [ ] **MOD-08**: Add ExchangeRate model family (`ExchangeRateOut`, `RateFetchResult`, `SetExchangeRateRequest`, `RateHistoryOut`).
- [ ] **MOD-09**: Add Import model family (`ParsedRowOut`, `ImportPreviewResponse`, `ImportResult`, `ImportBatchOut`, `DeletedCount`, `ImportRuleOut`, `ImportRuleCreate`, `ImportRuleCreated`).
- [ ] **MOD-10**: Add `ReceiptResult` model (multipart upload response).
- [ ] **MOD-11**: Add statistics models (`StatsQuery`, `CategoryStatRow`, `MonthlyTrendRow`, `AssetTrendPoint`, `SankeyFlowRow`, `HeatmapDayRow`, `AmountsQueryRow`).
- [ ] **MOD-12**: Add Explorer models (`ExplorerCreate`, `ExplorerUpdate`, `ExplorerOut`).
- [ ] **MOD-13**: Add `BudgetProgressOut`, `RepeatCycle` enum, expand `BudgetCreate`/`BudgetUpdate`/`BudgetOut`.
- [ ] **MOD-14**: Add `FormatPreferences`, `JsonRpcRequest`, `JsonRpcResponse` models.

## API (Repository methods)

- [ ] **API-01**: Add `fetchAccountBalance(id)`, `moveAccountTransactions(id, request)`, `fetchAccountReconciliation(id)`.
- [ ] **API-02**: Add `resetCategoryDefaults()`, `reorderCategories(request)`.
- [ ] **API-03**: Add `batchDeleteTransactions(request)`, `fetchTransactionCalendar(query)`, `exportTransactionsCsv(query)`, `fetchTransactionsMap(query)`, `checkTransactionDuplicate(query)`, `setTransactionLocation(id, request)`, `assignTransactionTags(id, request)`, `getTransactionTags(id)`.
- [ ] **API-04**: Add picture methods: `fetchPictures(txId)`, `uploadPicture(txId, file)`, `deletePicture(txId, pictureId)`.
- [ ] **API-05**: Add tag-group methods: `fetchTagGroups`, `createTagGroup`, `updateTagGroup`, `deleteTagGroup`, `reorderTagGroups`.
- [ ] **API-06**: Add tag methods: `fetchTags`, `createTag`, `updateTag`, `deleteTag`, `reorderTags`.
- [ ] **API-07**: Add template methods: `fetchTemplates`, `createTemplate`, `matchTemplates(query)`, `fetchTemplate`, `updateTemplate`, `deleteTemplate`, `assignTemplateTags(id, request)`.
- [ ] **API-08**: Add exchange-rate methods: `fetchExchangeRates`, `refreshExchangeRates`, `fetchExchangeRateHistory(query)`, `setCustomExchangeRate(from, to, request)`.
- [ ] **API-09**: Add import methods: `importPreview(file)`, `importConfirm(request)`, `fetchImportBatches`, `rollbackImportBatch(batchId)`, `fetchImportRules`, `createImportRule`, `updateImportRule`, `deleteImportRule`, `fetchImportTemplate`.
- [ ] **API-10**: Add `recognizeReceipt(file)` (multipart).
- [ ] **API-11**: Add 6 statistics methods (`fetchStatsCategories`, `fetchStatsMonthly`, `fetchStatsAssetTrends`, `fetchStatsSankey`, `fetchStatsHeatmap`, `fetchStatsAmounts`).
- [ ] **API-12**: Add 6 explorer methods (`fetchExplorers`, `createExplorer`, `fetchExplorer`, `updateExplorer`, `deleteExplorer`, `fetchExplorerResults`).
- [ ] **API-13**: Add `fetchBudgetProgress(id)`.
- [ ] **API-14**: Add `fetchFormatPreferences`, `setFormatPreferences(request)`.
- [ ] **API-15**: Add `callMcp(request)` (JSON-RPC 2.0).
- [ ] **API-16**: Add `fetchMapTile(provider, z, x, y)` (binary PNG/JPEG return).

## UI Screens

- [ ] **UI-01**: Account detail with balance widget + move-transactions action + reconciliation tab.
- [ ] **UI-02**: Account create/edit form with all new fields.
- [ ] **UI-03**: Category reorder (drag list) + reset defaults confirmation.
- [ ] **UI-04**: Transaction list with calendar view toggle + map view toggle + duplicate-check inline indicator.
- [ ] **UI-05**: Transaction detail with location editor + tags assignment + pictures gallery + splits editor.
- [ ] **UI-06**: Tag groups manager + Tags manager with reorder.
- [ ] **UI-07**: Templates list + template editor + template match dialog (paste payee → matched template).
- [ ] **UI-08**: Exchange rates list + custom-rate set dialog + history chart.
- [ ] **UI-09**: Import wizard (file picker → preview → confirm → batch list + rollback).
- [ ] **UI-10**: Receipt scanner (camera/gallery → recognize → prefill transaction form).
- [ ] **UI-11**: Statistics dashboard with 6 chart widgets (categories pie, monthly bar, asset trends line, sankey, heatmap, amounts query).
- [ ] **UI-12**: Explorers (saved analysis configs) list + editor + results viewer.
- [ ] **UI-13**: Budget detail with progress bar/sparkline + edit form.
- [ ] **UI-14**: Format preferences sheet (date format, currency display, decimal places).
- [ ] **UI-15**: MCP info screen (endpoint, capabilities, how to connect).
- [ ] **UI-16**: Map view widget (transactions/{id} → lat/lng → tile layer).

## Localization

- [ ] **L10N-01**: Add ~80 new l10n keys across en/de/ar for: tag, tagGroup, template, exchangeRate, import, receipt, statistics, explorer, reconciliation, format, MCP, map (titles, labels, errors, empty states).

## Testing

- [ ] **TEST-01**: Repository unit tests for all 48 added methods (happy path + 4xx/5xx error mapping).
- [ ] **TEST-02**: Model serialization parity tests (Freezed ↔ JSON ↔ backend DTO shapes).
- [ ] **TEST-03**: Controller state-notifier tests for new screens (loading/success/error).
- [ ] **TEST-04**: Widget smoke tests for new screens (renders, navigates, shows loading + empty + error).
- [ ] **TEST-05**: Path-validity test — assert every `ExpensesApiPaths` constant resolves to a mounted backend route.
- [ ] **TEST-06**: Live backend integration smoke script (curl-based, hits `/expenses/accounts`, `/expenses/categories`, `/expenses/tags`, `/expenses/templates`, `/expenses/exchange-rates`, `/expenses/budgets`, `/expenses/statistics/categories`, `/expenses/analysis-configs`).
- [ ] **TEST-07**: `flutter analyze --no-fatal-infos` passes after each plan.

## Out of Scope (v7.4)

- Backend implementation changes — consume live API only.
- Web platform support for new map tiles (mobile + desktop only).
- MCP server-side implementation (Flutter only consumes; backend already exposes JSON-RPC endpoint).
- Offline-first caching for new entities (defer to v7.5; v7.0 expenses already lacks offline).
- Receipt OCR local fallback (always calls backend).
- New currencies / exchange-rate providers (use existing 14 fetchers from `modules/expenses/exchangerates/`).

## Traceability

| Requirement | Phase |
|---|---|
| BFIX-01..05, MOD-01..03, API-01 | 101 — Path + DTO foundational fixes |
| MOD-04, MOD-05, API-03, API-04 | 102 — Transaction model + sub-resource realignment |
| MOD-06, API-05, API-06, UI-06 | 103 — Tags + Tag-groups |
| MOD-07, API-07, UI-07 | 104 — Templates |
| MOD-08, API-08, UI-08 | 105 — Exchange rates |
| MOD-09, API-09, UI-09 | 106 — Import wizard |
| MOD-10, API-10, UI-10 | 107 — Receipts recognize |
| MOD-11, API-11, UI-11 | 108 — Statistics (6 charts) |
| MOD-12, API-12, UI-12 | 109 — Explorers (analysis configs) |
| MOD-13, API-13, UI-13 + UI-03 | 110 — Budgets progress + Categories reorder/reset |
| MOD-14, API-14, UI-14 + API-15, UI-15 + API-16, UI-16 + API-02, UI-03 | 111 — Format prefs + MCP + Map + Categories |
| L10N-01, UI-01..16 polish, dashboard widgets, TEST-01..07 | 112 — Polish + dashboard + l10n + E2E verification + ship gate |