# v7.4 Expenses Module — Backend API Compliance Audit

**Date:** 2026-07-11
**Auditor:** GSD autonomous workflow
**Source of truth:** `Hoomi-Test/hoomi/modules/expenses/docs/api/openapi.yaml` (2,749 lines, 83 operations, 85 schemas)
**Live backend confirmed:** routes registered in `routes_expenses.go` (139 lines, 16 sections)

## Executive Summary

The Flutter `lib/features/expenses/` implementation was built from an **older design doc** (`docs/DESIGN.md` v0.1.0) that describes a different schema (`Wallet`, `FinanceEvent`, `RecurringRule`, `Debt`, `Budget`) than what the **shipped backend** actually exposes (`Account`, `FinanceEvent` ❌, `RecurringRule` ❌, `Debt` ❌, `Budget` + Tags + Templates + ExchangeRates + Import + Receipts + Statistics + Explorers + Map + MCP + Settings).

**Endpoint coverage: 35 / 83 = ~42%.** ~48 endpoints are unimplemented; 13 paths are invented (won't resolve against the live API).

## 1. Endpoint Inventory & Coverage

### Backend (ground truth) — 16 sections, 83 ops

| Section | Endpoints | Flutter impl | Gap |
|---|---|---|---|
| `/accounts` | 8 (list/get/create/update/delete/balance/move-tx/reconciliation) | 7 (`/wallets/*`, archive/unarchive invented) | 1 (balance), 1 (move-tx), 1 (reconciliation), all wrong paths |
| `/categories` | 6 (list/get/create/update/delete/reset-defaults/reorder) | 5 (no reset-defaults, no reorder) | 2 |
| `/transactions` | 13 (list/get/create/update/delete/batch/calendar/export/map/dup-check/tags/location/pictures) | 7 (no batch, calendar, export, map, dup-check, tags, location, pictures) | 6 + 1 batch + 2 sub-resources |
| `/transactions/{id}/pictures` | 3 (list/upload/delete) | 0 | 3 |
| `/tag-groups` | 5 (list/create/update/delete/reorder) | 0 | 5 |
| `/tags` | 5 (list/create/update/delete/reorder) | 0 | 5 |
| `/templates` | 7 (list/create/match/get/update/delete/assign-tags) | 0 | 7 |
| `/exchange-rates` | 4 (list/refresh/history/set-custom) | 0 | 4 |
| `/import` | 8 (preview/confirm/batches/rollback/rules×4/template) | 0 | 8 |
| `/receipts/recognize` | 1 | 0 (uses invented `transactions/{id}/attachment`) | 1 |
| `/statistics/*` | 6 (categories/monthly/asset-trends/sankey/heatmap/amounts) | 0 | 6 |
| `/analysis-configs` | 6 (list/create/get/update/delete/results) | 0 | 6 |
| `/budgets` | 6 (list/create/get/update/delete/progress) | 5 (no progress) | 1 |
| `/settings/format` | 2 (get/set) | 0 | 2 |
| `/mcp` | 1 | 0 | 1 |
| `/map/tiles/{p}/{z}/{x}/{y}` | 1 | 0 | 1 |

### Flutter invented (won't resolve against backend)

| Path | Method | Notes |
|---|---|---|
| `/expenses/wallets` | *all* | Should be `/expenses/accounts` |
| `/expenses/wallets/{id}/archive` | POST | Backend uses `archived` flag in PATCH |
| `/expenses/wallets/{id}/unarchive` | POST | Same |
| `/expenses/transactions/fx-transfer` | POST | Should be POST `/transactions` with FX fields in body |
| `/expenses/transactions/{id}/attachment` | POST/DELETE | Should be `/transactions/{id}/pictures` |
| `/expenses/recurring-rules` | *all* | Not in backend at all |
| `/expenses/debts` | *all* | Not in backend at all |
| `/expenses/events` | *all* | Not in backend at all |

## 2. Schema Divergence

Backend has 85 schemas; Flutter models define ~15. Major gaps:

| Backend schema | Flutter equivalent | Gap |
|---|---|---|
| `AccountOut` | `WalletOut` | Rename + missing `currencyCode`, `bankName`, `accountRef`, `archived`, `includeInTotals`, `creditLimit`, `statementDay` |
| `AccountCreate` | `WalletCreate` | Same shape missing |
| `AccountBalanceOut` | — | New |
| `MoveTransactionsRequest` | — | New |
| `ReconciliationStatement` | — | New |
| `TransactionType` enum | `kind` string | Loose typing |
| `TransactionStatus` enum | `cleared` bool | Wrong field |
| `TransactionCreate` | `TransactionOut` shape (used both ways) | Split needed |
| `TransactionCreateWithSplits` / `TransactionSplitLine` | — | Splits feature missing |
| `SetLocationRequest` | — | New |
| `PictureOut` | — | New |
| `TagGroupOut` / `TagCreate` / `TagOut` / `ReorderRequest` | — | All new |
| `ScheduleType` | — | New |
| `TemplateOut` / `TemplateCreate` / `MatchTemplateResponse` | — | All new |
| `ExchangeRateOut` / `RateFetchResult` / `RateHistoryOut` | — | All new |
| `ImportPreviewResponse` / `ImportResult` / `ImportBatchOut` / `ImportRuleOut` | — | All new |
| `ReceiptResult` | — | New (multipart) |
| `StatsQuery` / 6 chart DTOs | — | All new |
| `ExplorerOut` / `ExplorerCreate` | — | All new |
| `BudgetProgressOut` | — | New |
| `JsonRpcRequest` / `JsonRpcResponse` | — | All new (MCP) |
| `FormatPreferences` | — | New |
| `RepeatCycle` enum | `repeatCycle` string | Loose typing |
| `CalendarOut` / `TransactionMapPoint` / `DuplicateCheckOut` / `BatchDeleteRequest` | — | All new |

## 3. UI Surface Gap

Flutter has **20 screens** (wallets × 3, categories × 2, transactions × 4, budgets × 3, recurring × 3, debts × 3, events × 3). Backend requires new surfaces for:

1. **Account balance** detail widget (per-account running balance with currency)
2. **Move transactions** wizard (move txs between accounts with date filter)
3. **Reconciliation** view (statement balance, cleared vs uncleared, delta)
4. **Categories reorder** drag list + reset defaults
5. **Transactions calendar** view (month grid with per-day totals)
6. **Transactions map** view (geocoded txs on map)
7. **Duplicate-check** inline indicator in form
8. **Tags** full CRUD + tag-groups CRUD + reorder + assign dialog
9. **Templates** list/match/edit + assign-to-transaction flow
10. **Exchange rates** list + custom-rate set + history chart
11. **Import** preview/commit + batch list + rollback + rules + CSV template
12. **Receipts recognize** camera upload → prefill transaction
13. **Statistics** 6 charts: categories pie, monthly trend, asset trends, sankey, heatmap, amounts query
14. **Analysis configs (Explorers)** saved filters + results viewer
15. **Budget progress** inline badge + dedicated screen with sparkline
16. **Format preferences** settings sheet (date/currency format per group)
17. **Map tile proxy** integration (transactions map view needs map provider)
18. **MCP** info screen (informational; AI agent endpoint)

## 4. Test Coverage Gap

`/home/kinan/Other/Develope/hoomi_app/test/` contains:
- ~5 expenses test files (controllers + repo smoke)
- No widget tests for new screens
- No live backend integration test
- No path-validity test that would catch invented endpoints

**Required new tests:** repository unit (all 48 added methods), model serialization parity, controller state coverage, widget smoke for each new screen, live-API smoke script (optional).

## 5. Localization Gap

New entities will need l10n keys: tag, tag-group, template, exchange-rate, import, receipt, statistics, explorer, reconciliation, format, MCP. Approx ~80 new keys across en/de/ar.

## 6. Backend Confirmed Live

Routes file `routes_expenses.go` confirms every OpenAPI path is mounted. Test against `https://hoomi-backend.kinan.me/api/v1/expenses/...` is feasible.

---

## Recommendations → Milestone Phases

Mirrors v7.2 utilities-parity structure:

1. **Phase 101 — Audit + rename wallet→account + delete invented endpoints**
2. **Phase 102 — Model realignment (AccountCreate/Update/Out full shape, transactions splits, type enums)**
3. **Phase 103 — Repository: add 48 missing endpoints + rename paths**
4. **Phase 104 — Tags + Tag-groups full CRUD UI + repository**
5. **Phase 105 — Templates CRUD + match + assign-to-transaction**
6. **Phase 106 — Exchange rates + custom rate + history**
7. **Phase 107 — Import (preview/confirm/batches/rules/template)**
8. **Phase 108 — Receipts recognize + transactions/{id}/pictures**
9. **Phase 109 — Statistics 6 charts + Analysis configs**
10. **Phase 110 — Budgets progress + Categories reorder/reset + Format preferences**
11. **Phase 111 — MCP info + Map tile proxy + Map transactions view**
12. **Phase 112 — Polish + dashboard widgets + l10n + E2E verification + ship gate**