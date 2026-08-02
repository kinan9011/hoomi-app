# Roadmap: v8.1 Expenses v2.3 Alignment

**Created:** 2026-07-28
**Granularity:** Fine
**Source contract:** `Hoomi-Modules/expenses/docs/FLUTTER_HANDOFF_v2.3.md`
**Total Requirements:** 26 (Active)
**Previous milestone:** v8.0 ended at phase 164 → v8.1 starts at phase 165.

## Milestones

- [x] **v8.0 Offline Mode + Sync** — phases 157–164 (shipped 2026-07-25)
- [ ] **v8.1 Expenses v2.3 Alignment** — phases 165–169 (initialized 2026-07-28)

## Phases

### Phase 165 (00) — TDD RED Baseline
**Goal:** Scaffolding for all v2.3 features is in place: DTOs compiled, repository stubs throw `UnimplementedError`, ApiPaths constants exist, failing tests demonstrate the wire shape.

**Depends on:** Nothing (first phase)
**Requirements:** CC-25-01, CC-25-04
**Files (planned):**
- `lib/features/expenses/models/expenses_v23_models.dart` (+ freezed + json_serializable)
- `lib/core/api/expenses_api_paths.dart` — append 15 new constants
- `lib/features/expenses/data/expenses_repository.dart` — append 15 stub methods
- `lib/features/expenses/data/cached_expenses_repository.dart` — match each 1:1
- `test/features/expenses/data/expenses_repository_v23_test.dart` — RED tests

**Success criteria:**
1. `dart analyze lib/features/expenses/models/expenses_v23_models.dart` returns 0 errors.
2. `flutter test test/features/expenses/data/expenses_repository_v23_test.dart` runs and fails with `UnimplementedError` on every test case.
3. All 15 new `ExpensesApiPaths` constants exist and match the v2.3 handoff route inventory (Section 8).

---

### Phase 166 (21) — Bug Fixes & Behavior Changes
**Goal:** All Section 1 breaking changes and behavior tweaks are wired in; existing call-sites honor the new contract.

**Depends on:** Phase 165
**Requirements:** PREF-21-01..03, TXN-21-01..02, STATS-21-01..02, ENVELOPE-21-01..02
**Files (planned):**
- `lib/features/expenses/data/format_preferences_controller.dart` — validate `parens`/`minus`/`""`; clamp `decimalPrecision` ∈ 0..3; clamp `fiscalYearStart` ∈ 0..12.
- `lib/features/expenses/data/transaction_form_controller.dart` — call `duplicateCheck` with `abs(amountCents)`; lint or test enforces no pre-strip.
- `lib/features/expenses/data/statistics_controller.dart` — pass `fiscalYearStart` to `/statistics/monthly`.
- `lib/features/expenses/ui/expenses_statistics_monthly_bar.dart` — axis label "Yearly (Fiscal)" when `fiscalYearStart != 1`.
- `lib/features/expenses/data/expenses_repository.dart` — `archiveEnvelope` (added in Phase 0) does not map a 200-on-archived-row to a 404 exception (idempotent soft-archive).

**Success criteria:**
1. Format preferences save action only allows `negativeFormat ∈ {minus, parens, ""}` — submitting `parentheses` returns an inline error and does not hit the network.
2. `decimalPrecision > 3` and `fiscalYearStart > 12` show inline errors; values are clamped client-side before PUT.
3. All `duplicateCheck` callers in the repository pass `abs(amount)`; grep `duplicateCheck(` finds zero callers passing raw signed input.
4. `/statistics/monthly` requests carry `fiscalYearStart=...` query param when the user has set a non-default fiscal year; the bar chart axis label reflects this.

---

### Phase 167 (22) — Async File Imports
**Goal:** Import wizard submits files to the queue, polls for status, surfaces progress, supports retry, and removes the synchronous `/import/confirm` path.

**Depends on:** Phase 166
**Requirements:** IMPORT-22-01..07
**Files (planned):**
- `lib/features/expenses/data/import_job_status_controller.dart` — `AsyncNotifier<ImportJobStatus>` with exponential backoff (1s → 2s → 4s, jittered, capped at 10s); auto-stops on terminal status; exposes `retry()` and `cancel()`.
- `lib/features/expenses/ui/widgets/import_progress_card.dart` — progress bar + counters + retry CTA.
- `lib/features/expenses/data/expenses_repository.dart` — implement `enqueueImport`, `fetchImportJob`, `retryImportJob`. Remove `importConfirm` after consumers migrate.
- `lib/features/expenses/data/cached_expenses_repository.dart` — drop `importConfirm`; mirror new methods.
- `lib/features/expenses/ui/expenses_import_screen.dart` — submit enqueue → mount `ImportJobStatusController` → show `ImportProgressCard` until terminal state.
- `lib/features/expenses/data/import_batches_list_controller.dart` — link retry buttons to `retryImportJob`.
- `lib/l10n/app_en.arb` + `app_ar.arb` — `expensesImportJobQueued`, `expensesImportJobProcessing`, `expensesImportJobCompleted`, `expensesImportJobFailed`, `expensesImportJobRetry`, `expensesImportJobProgress`.

**Success criteria:**
1. Submitting a file returns `202 Accepted` with `{job_id}`; UI does not block on synchronous parse.
2. Polling auto-stops on `status ∈ {completed, failed}`; UI shows `ImportProgressCard` with `rowsProcessed / totalRows` and `inserted/skipped/failed` counters.
3. 30 iterations with no status update surface an inline error (no infinite spinner).
4. Retry CTA on a failed job calls `POST /import/jobs/{id}/retry` and remounts the polling controller.
5. `ExpensesRepository.importConfirm` is no longer callable; callers migrated.
6. Format dropdown surfaces all 17 keys (ofx, qfx, qif, iif, beancount, gnucash, firefly, alipay-app, alipay-web, wechat, feidee, jdcom, camt, mt940, excel, csv-generic, csv-default).

---

### Phase 168 (23) — Merchant Clustering
**Goal:** Cluster review UI surfaces pending clusters; accept/reject actions promote clusters to normalization rules; rules list is browsable.

**Depends on:** Phase 167
**Requirements:** CLUST-23-01..06
**Files (planned):**
- `lib/features/expenses/data/clusters_list_controller.dart` — `AsyncNotifier<List<MerchantCluster>>` with status filter (default `pending`).
- `lib/features/expenses/data/normalization_rules_controller.dart` — `AsyncNotifier<List<NormalizationRule>>` with active filter.
- `lib/features/expenses/data/cluster_action_controller.dart` — accept/reject mutation notifier; refreshes list on success.
- `lib/features/expenses/ui/expenses_clusters_screen.dart` — list grouped by `canonical_name`; sample merchants (≤5), member/transaction counts, accept/reject actions + canonical-name editor + optional category picker (via `categoriesRepositoryProvider`).
- `lib/features/expenses/ui/expenses_normalization_rules_screen.dart` — read-only list, active filter toggle.
- `lib/features/expenses/data/expenses_repository.dart` — implement 4 cluster methods.
- `lib/features/expenses/data/cached_expenses_repository.dart` — decorator pass-through.
- `lib/features/expenses/route_generator.dart` — register `/expenses/clusters` and `/expenses/clusters/rules`.
- `lib/l10n/app_en.arb` + `app_ar.arb` — accept/reject labels, sample-merchants caption, category-optional label.

**Success criteria:**
1. Default load shows pending clusters; passing a status query string switches to accepted/rejected.
2. Accepting a cluster with empty `canonical_name` shows an inline form error and does not hit the network.
3. Accepting a cluster with a valid `canonical_name` and optional `category_id` returns `status: "accepted"`; the rule appears in `/clusters/rules?active=true`.
4. Rejecting a cluster flips status to `rejected`; second call returns 409 (UI surfaces as "Already processed").
5. Cross-group cluster id surfaces a 404 (UI surfaces as "Not found" — never as a generic crash).

---

### Phase 169 (24) — Envelope Budgeting
**Goal:** Full envelope CRUD + forecast + funding events timeline screens are wired to the v2.3 contract; soft-archive semantics and forecast status thresholds match the handoff.

**Depends on:** Phase 168
**Requirements:** ENV-24-01..08
**Files (planned):**
- `lib/features/expenses/data/envelopes_list_controller.dart` — `AsyncNotifier<List<Envelope>>`, status filter.
- `lib/features/expenses/data/envelope_form_controller.dart` — create/edit, validates `targetAmount > 0`, enums.
- `lib/features/expenses/data/envelope_detail_controller.dart` — combines envelope + forecast + funding events.
- `lib/features/expenses/data/funding_events_controller.dart` — `AsyncNotifier<List<FundingEvent>>`.
- `lib/features/expenses/ui/expenses_envelopes_screen.dart` — list, status filter chip, FAB → form.
- `lib/features/expenses/ui/expenses_envelope_form_screen.dart` — create/edit form.
- `lib/features/expenses/ui/expenses_envelope_detail_screen.dart` — balance card + forecast badge + funding events timeline.
- `lib/features/expenses/ui/widgets/projected_status_badge.dart` — resolves label string for accessibility (color-blind safe).
- `lib/features/expenses/data/expenses_repository.dart` — implement 7 envelope methods (mind route order: `/forecast` and `/funding-events` register before `/{id}`).
- `lib/features/expenses/data/cached_expenses_repository.dart` — decorator pass-through.
- `lib/features/expenses/route_generator.dart` — register `/expenses/envelopes`, `/expenses/envelopes/new`, `/expenses/envelopes/:id`, `/expenses/envelopes/:id/edit`.
- `lib/l10n/app_en.arb` + `app_ar.arb` — goal/expense labels, cadence labels, forecast status labels, funding-event status labels, archived messaging.

**Success criteria:**
1. List defaults hide archived; "View archived" toggle shows `status=archived` envelopes.
2. Create flow atomically produces an envelope + linked funding schedule (single 201 response).
3. Patching cadence/amountPerOccurrence updates the linked funding schedule server-side.
4. `DELETE /envelopes/{id}` returns the archived row; second call returns the same payload without error.
5. Forecast badge resolves `behind`/`on_track`/`ahead` from documented thresholds (0.8× / 1.2×); uses text label + icon, never colour alone.
6. Funding events timeline is sorted desc by `occurredAt`; `allocationTxId` is rendered as `null` (no affordance for an "open transaction" that the backend never writes).

---

## Cross-phase gate

Phases 165–169 must each produce a `VERIFICATION.md` and meet their `dart analyze` + `flutter test` baselines before the next phase begins. A pre-flight check in `gsd-config` will enforce `flutter analyze lib/features/expenses/` returns 0 errors before phase transitions.

## Performance expectations

| Phase | Plans | Est. tasks | Files |
|-------|-------|------------|-------|
| 165 | 1 | 3 | 5 |
| 166 | 1 | 4 | 5 |
| 167 | 2 | 6 | 7 |
| 168 | 2 | 6 | 7 |
| 169 | 2 | 8 | 11 |

*Total: ~5 plans, ~27 tasks, ~35 files. Net add: ~2500 LOC Dart including tests.*

### Phase 1: 170 --description Audit P0 fixes

**Goal:** [To be planned]
**Requirements**: TBD
**Depends on:** Phase 0
**Plans:** 0 plans

Plans:
- [ ] TBD (run /gsd-plan-phase 1 to break down)

### Phase 170: Audit P0 fixes (F-002, F-003, F-004, F-022, S-001)

**Goal:** [To be planned]
**Requirements**: TBD
**Depends on:** Phase TBD
**Plans:** 4/4 plans complete

Plans:
- [x] TBD (run /gsd-plan-phase 170 to break down) (completed 2026-08-02)

---
*v8.1 roadmap authored 2026-07-28 against the v2.3 backend contract shipped 2026-07-27.*
