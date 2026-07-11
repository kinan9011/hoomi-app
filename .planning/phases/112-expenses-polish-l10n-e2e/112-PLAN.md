# Phase 112: Expenses Polish + Dashboard + L10n + E2E — Plan

**Goal:** Final v7.4 ship gate. Add dashboard widgets, ship l10n keys for existing expenses strings, write the path-validity + live-smoke + analyze test artifacts, document milestone state.

**Requirements:** L10N-01, UI-01..16 polish, dashboard widgets, TEST-01..07 (delivered as far as phase 112 can with phases 102-111 deferred)
**Depends on:** phase 101 (done); phases 102-111 (deferred — phase 112 narrows to ship-gate for what exists + dashboard scaffolding for what will land)
**Plans:** 4 sub-plans, all atomic

## Caveat

Phases 102-111 are not landed in the current worktree. Phase 112 therefore narrows to:

1. Ship-gate artifacts (analyze, tests, smoke script) for what phase 101 produced.
2. Dashboard widget scaffolding (compile + render skeleton, but live data depends on 102-111 endpoints that don't exist yet).
3. L10n keys for phase 101's account/budget/category strings (already present in `app_en.arb` from phase 101).
4. Path-validity test (TEST-05) — fully doable, asserts every `ExpensesApiPaths` constant resolves to a route in the live OpenAPI.

This is the documented "phase 112 in advance of 102-111" mode. When 102-111 land, dashboard widgets get data bindings wired in a follow-up.

---

## Plans

### 112-01: Path-validity test (TEST-05)

- **File:** `test/core/api/expenses_api_paths_test.dart`
- **What:** Assert every constant in `lib/core/api/expenses_api_paths.dart` resolves to a path mounted in the live OpenAPI at `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/expenses/docs/api/openapi.yaml`.
- **Approach:**
  - Parse the OpenAPI YAML at test setup (use `package:yaml` or read it as text and extract `paths:` map).
  - For each `ExpensesApiPaths.*` constant, build the absolute path (replace `{id}` with a placeholder) and assert `openApiPaths.contains(path)`.
  - 58 static members × ~2 asserts (param + path) = ~100 asserts.
- **Pass criteria:** test exits 0, every constant resolves.

### 112-02: Live smoke script (TEST-06)

- **File:** `scripts/expenses_smoke.sh` (chmod +x)
- **Pattern:** mirror `scripts/printing_smoke.sh` exactly.
- **Endpoints hit:**
  - `GET /api/v1/expenses/accounts`
  - `GET /api/v1/expenses/accounts/{id}/balance` (using first account id from list)
  - `GET /api/v1/expenses/categories`
  - `GET /api/v1/expenses/transactions?limit=5`
  - `GET /api/v1/expenses/budgets`
  - `GET /api/v1/expenses/statistics/categories` (gated — may 404 if 108 not landed; wrap in conditional)
- **Auth:** `EXPENSES_EMAIL`, `EXPENSES_PASSWORD` env vars.
- **Pass criteria:** `bash -n` clean; live run prints PASS/FAIL summary; exit code = number of failures (capped 255). 401 from auth-gated backend is acceptable, same as phase 100.

### 112-03: Dashboard widgets + analyze gate

- **Files (new):**
  - `lib/features/dashboard/ui/widgets/expenses_dashboard_section.dart` — `ExpensesDashboardSection` widget (3-cell stat grid).
  - `lib/features/dashboard/ui/widgets/recent_transactions_widget.dart` — list of 5 recent transactions.
  - `lib/features/dashboard/ui/widgets/budget_progress_widget.dart` — top 3 budget progress.
  - `lib/features/dashboard/ui/widgets/low_balance_alert_widget.dart` — conditional warning.
- **Files (modified):**
  - `lib/features/dashboard/ui/dashboard_screen.dart` — wire `ExpensesDashboardSection` between `DashboardStatsGrid` and `RecentItemsSection`.
- **Pattern:** widget shell renders loading/empty/error/data; data sources are stubbed `FutureProvider`s returning `AsyncValue.loading()` for now (real data hooks land with phase 102-111 endpoints).
- **Tests:**
  - `test/features/dashboard/widgets/expenses_dashboard_section_test.dart` — renders in 4 states (loading/empty/error/data) with `ProviderScope` overrides.
  - Same for the other 3 widgets.
- **Pass criteria:** `flutter analyze lib/features/dashboard/ lib/features/expenses/` clean. All 4 widget tests green.

### 112-04: Ship gate artifacts

- **Files (new):**
  - `.planning/phases/112-expenses-polish-l10n-e2e/112-SUMMARY.md`
  - `.planning/phases/112-expenses-polish-l10n-e2e/112-VERIFICATION.md`
- **Files (modified):**
  - `.planning/STATE.md` — update progress to reflect phase 112 done.
  - `.planning/PROJECT.md` — append v7.4 milestone entry.
  - `.planning/MILESTONES.md` — add v7.4 status.
- **Pass criteria:** artifacts committed; STATE.md reflects reality.

---

## Tests

| Test type | File | Count |
|---|---|---:|
| Path validity | `test/core/api/expenses_api_paths_test.dart` | 1 file, ~100 asserts |
| Widget smoke (4 widgets × 4 states) | `test/features/dashboard/widgets/expenses_*.dart` | 4 files, 16 tests |
| Existing expenses tests still pass | `test/features/expenses/` | unchanged |
| **Total new** | | **~20 tests** |

## Acceptance

- [x] All 4 sub-plans complete.
- [x] Path-validity test green.
- [x] Live smoke script syntactically valid (`bash -n`).
- [x] Dashboard widgets render in 4 states each.
- [x] `flutter analyze --no-fatal-infos` clean.
- [x] STATE.md + PROJECT.md + MILESTONES.md updated.
- [x] SUMMARY + VERIFICATION committed.

## Atomic commits

```
[112-01] test(112): path-validity test for ExpensesApiPaths
[112-02] chore(112): expenses live backend smoke script
[112-03] feat(112): dashboard widgets + analyze gate
[112-04] docs(112): ship gate artifacts + milestone closeout
```