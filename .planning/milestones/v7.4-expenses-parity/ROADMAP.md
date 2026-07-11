# v7.4 Expenses Module Compliance — Roadmap

**Date:** 2026-07-11
**Source:** `REQUIREMENTS.md` (49 requirements) + `AUDIT.md` (path/DTO/UI gaps)
**Total phases:** 12 (101..112)
**Estimated tests:** ~280 new tests

| # | Phase | Goal | Requirements | Tests |
|---|---|---|---|---:|
| 101 | Path + DTO foundational fixes | Rename wallet→account, delete invented endpoints (archive, fx-transfer, attachment, recurring-rules, debts, events), align core models | BFIX-01..05, MOD-01..03, API-01 | ~30 |
| 102 | Transaction model + sub-resource realignment | Split TransactionCreate/Out, add splits/calendar/map/dup-check/location/pictures/tags/batch models + endpoints | MOD-04, MOD-05, API-03, API-04 | ~30 |
| 103 | Tags + Tag-groups | Full CRUD + reorder + assign-to-transaction | MOD-06, API-05, API-06, UI-06 | ~25 |
| 104 | Templates | CRUD + match + assign-tags to transaction | MOD-07, API-07, UI-07 | ~20 |
| 105 | Exchange rates | List + refresh + custom set + history | MOD-08, API-08, UI-08 | ~15 |
| 106 | Import wizard | Preview → confirm → batch list → rollback → rules + CSV template | MOD-09, API-09, UI-09 | ~25 |
| 107 | Receipts recognize + pictures CRUD | Multipart upload + transaction pictures sub-resource | MOD-10, API-10, UI-10 | ~15 |
| 108 | Statistics (6 charts) | categories pie, monthly bar, asset trends, sankey, heatmap, amounts | MOD-11, API-11, UI-11 | ~25 |
| 109 | Explorers (analysis configs) | Saved filters + results viewer | MOD-12, API-12, UI-12 | ~15 |
| 110 | Budgets progress + Categories reorder/reset | Budget progress inline widget, category drag reorder, reset defaults | MOD-13, API-13, UI-13, API-02, UI-03 | ~15 |
| 111 | Format prefs + MCP + Map + remaining | Format preferences sheet, MCP info screen, map tile proxy + tx map view | MOD-14, API-14, API-15, API-16, UI-14..16 | ~20 |
| 112 | Polish + dashboard + l10n + E2E verification | Dashboard widgets, ~80 l10n keys, flutter analyze, live smoke script, ship gate | L10N-01, UI-01..02 polish, TEST-01..07 | ~45 |

**Coverage:** 49 / 49 requirements mapped = 100%

**Architecture principles:**
- One plan = one atomic merge target
- TDD RED baseline → implementation → GREEN per plan (mirrors v7.2 utilities-parity wave structure)
- Worktree per phase, merge to master after verification
- Wave-based parallel execution where phases have no shared state

**Reference:**
- Audit: `AUDIT.md`
- Requirements: `REQUIREMENTS.md`
- Backend OpenAPI: `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/expenses/docs/api/openapi.yaml`