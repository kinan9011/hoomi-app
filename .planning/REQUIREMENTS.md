---
milestone: v8.1
milestone_name: Expenses v2.3 Alignment
status: planning
total_requirements: 26
categories: 4
source_contract: /home/kinan/Other/Develope/Hoomi-Modules/expenses/docs/FLUTTER_HANDOFF_v2.3.md
---

# Requirements: v8.1 Expenses v2.3 Alignment

Bring the Flutter Expenses module into compliance with the Hoomi-Modules/expenses v2.3 backend contract (Phases 21–24). All endpoints are mounted by the existing `/api/v1` gateway prefix; keep the prefix everywhere.

## Phase 21 — Bug fixes & behavior changes (PREF / TXN / ENVELOPE / STATS)

### PREF-21 (FormatPreferences contract)
- [ ] **PREF-21-01**: User can save format preferences with `negativeFormat: "parens"`; emitting `"parentheses"` is rejected client-side before PUT.
- [ ] **PREF-21-02**: `FormatPreferences.decimalPrecision` is constrained to `0..3` in the picker (reject out-of-range values; show inline error).
- [ ] **PREF-21-03**: `FormatPreferences.fiscalYearStart` is constrained to `0..12` in the picker (0 = calendar January).

### TXN-21 (Transaction duplicate-check)
- [ ] **TXN-21-01**: Transaction form's duplicate-check call always passes the user's positive input amount (`abs(amountCents)`); never pre-strips the sign on expense rows.
- [ ] **TXN-21-02**: Duplicate-check handles `isDuplicate: true` matches against either stored `+amount` or `-amount` (server-side behavior; client treats response shape identically).

### STATS-21 (Monthly statistics)
- [ ] **STATS-21-01**: `/statistics/monthly` requests forward the user's `fiscalYearStart` as a query param (default 1).
- [ ] **STATS-21-02**: Statistics screen yearly axis renders buckets starting on the configured `fiscalYearStart` month with a "Yearly (Fiscal)" axis label when `fiscalYearStart != 1`.

### ENVELOPE-21 (Soft archive — declared in v2.3, surfaces in Phase 24)
- [ ] **ENVELOPE-21-01**: Envelope delete is treated as soft archive — the row's `status` flips to `archived`, and a second call returns the same payload without error.
- [ ] **ENVELOPE-21-02**: Default `GET /envelopes` hides archived envelopes; passing `status=archived` lists them; the UI surfaces a "View archived" toggle.

## Phase 22 — Async file imports (IMPORT)

- [ ] **IMPORT-22-01**: Import wizard POSTs the file via multipart to `/import` and receives `202 Accepted` with `{job_id}`; the wizard does not block on a synchronous parse.
- [ ] **IMPORT-22-02**: Wizard polls `GET /import/jobs/{id}` with exponential backoff (1s → 2s → 4s …, capped at ~10s, jittered); stops on `status ∈ {completed, failed}`.
- [ ] **IMPORT-22-03**: Polling surfaces a 30-iteration-with-no-update detection as an error to the user (no infinite spinner).
- [ ] **IMPORT-22-04**: Progress UI shows `rowsProcessed / totalRows`, `inserted`, `skipped`, `failed`, and `errorMessage` when terminal.
- [ ] **IMPORT-22-05**: User can retry a `failed` job via `POST /import/jobs/{id}/retry`; the wizard remounts the polling controller on the existing `job_id`.
- [ ] **IMPORT-22-06**: Synchronous `POST /import/confirm` is removed from the repository surface; consumers migrated to the async flow.
- [ ] **IMPORT-22-07**: 17 format keys are surfaced in the format dropdown (ofx, qfx, qif, iif, beancount, gnucash, firefly, alipay-app, alipay-web, wechat, feidee, jdcom, camt, mt940, excel, csv-generic, csv-default).

## Phase 23 — Merchant clustering (CLUST)

- [ ] **CLUST-23-01**: User can list pending clusters via `GET /clusters?status=pending` (default filter).
- [ ] **CLUST-23-02**: User can list accepted/rejected clusters by passing `status=accepted|rejected` query param.
- [ ] **CLUST-23-03**: User can accept a pending cluster via `POST /clusters/{id}/accept`, supplying `canonical_name` (required, non-empty) and optional `category_id`.
- [ ] **CLUST-23-04**: User can reject a pending cluster via `POST /clusters/{id}/reject` (no body); result is `status: "rejected"`.
- [ ] **CLUST-23-05**: User can list normalization rules via `GET /clusters/rules?active=true|false` (default `active=true`).
- [ ] **CLUST-23-06**: Accept/reject UI surfaces `sample_merchants` (≤5), `member_count`, `transaction_count`, and surfaces validation errors (empty `canonical_name` → form error; non-pending → snackbar with status code).

## Phase 24 — Envelope budgeting (ENV)

- [ ] **ENV-24-01**: User can list envelopes with optional `status` filter (`active` | `completed` | `archived`; default hides archived).
- [ ] **ENV-24-02**: User can create an envelope with required fields (name, kind, targetAmount, currency, fundingAccountId, dueDate, cadence, amountPerOccurrence) plus optional startDate, rolloverSurplus, notes — first funding schedule is created atomically by the server.
- [ ] **ENV-24-03**: User can fetch a single envelope by id (`404` on archived envelopes).
- [ ] **ENV-24-04**: User can patch an envelope; `null`/missing fields mean "do not touch"; cadence/amountPerOccurrence updates the linked funding schedule server-side.
- [ ] **ENV-24-05**: User can archive an envelope (`DELETE /envelopes/{id}`); response is the archived row with `status: "archived"`; calling again returns the same payload (idempotent).
- [ ] **ENV-24-06**: User can fetch the forecast (`GET /envelopes/{id}/forecast`) which returns `projectedBalance`, `projectionDate`, `projectedStatus` (`behind` | `on_track` | `ahead`), `computedAt`.
- [ ] **ENV-24-07**: User can fetch the funding-events timeline (`GET /envelopes/{id}/funding-events`), sorted desc by `occurredAt`, with `status` ∈ `{pending, applied, skipped}`.

### ENV-UI thresholds (deterministic, color-blind safe)
- [ ] **ENV-24-08**: Forecast badge resolves `behind`/`on_track`/`ahead` from the documented thresholds (0.8×, 1.2×); uses text label + icon, not colour alone.

## Cross-cutting (all phases)

- [ ] **CC-25-01**: All new repository methods have a matching decorator pass-through in `CachedExpensesRepository`.
- [ ] **CC-25-02**: All new controllers expose typed `AsyncNotifier` state with one unit test each.
- [ ] **CC-25-03**: All user-visible strings use `AppLocalizations` ARB keys (EN + AR).
- [ ] **CC-25-04**: All new endpoints have path constants in `ExpensesApiPaths` with the `/api/v1` prefix preserved.
- [ ] **CC-25-05**: No new offline cache tables are added (v2.3 docs explicitly defer this); the v8.0 `CachedEntities` decorator continues to scope as-is.

## Out of Scope

- Offline mirror of v2.3 tables (`v2_expenses_envelopes`, `v2_expenses_funding_schedules`, etc.) — explicitly deferred by the v2.3 handoff §7.
- Real allocation transactions on funding events (`allocationTxId` is always `null` in v1) — no UI affordance promised.
- Un-archive endpoint — soft-archive is one-way per v2.3 §9 caveat.
- Backend chunk/range upload support (file-level retry only).

## Traceability

| Phase | Requirements |
|-------|--------------|
| hoomi_app-165-00 (TDD RED baseline) | CC-25-01, CC-25-04 |
| hoomi_app-166 (Phase 21 bug fixes) | PREF-21-01..03, TXN-21-01..02, STATS-21-01..02, ENVELOPE-21-01..02 |
| hoomi_app-167 (Phase 22 async imports) | IMPORT-22-01..07, CC-25-02..03 |
| hoomi_app-168 (Phase 23 merchant clustering) | CLUST-23-01..06, CC-25-02..03 |
| hoomi_app-169 (Phase 24 envelopes) | ENV-24-01..08, CC-25-02..03 |

---
*Source contract: `Hoomi-Modules/expenses/docs/FLUTTER_HANDOFF_v2.3.md` (Shipped 2026-07-27, 4/4 phases verified).*
*Requirements authored 2026-07-28.*
