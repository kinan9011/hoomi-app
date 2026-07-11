# Phase 112: Expenses Polish + Dashboard + L10n + E2E — Context

**Gathered:** 2026-07-11
**Status:** Ready for planning (autonomous mode)
**Mode:** Auto (smart-discuss skipped interactive Q&A — using ROADMAP goal as spec)

<domain>
## Phase Boundary

Final v7.4 ship gate for the Expenses Module Compliance milestone. After phases 102-111 deliver the 48 missing endpoints + 20 UI surfaces, phase 112 polishes the surface area, adds dashboard widgets, fills the localization gaps, and runs the E2E + analyze + live-smoke gate.

### Scope

1. **Dashboard widgets** — surfaces into the home dashboard for expenses (recent transactions, budget progress, account balances, low-budget alerts).
2. **L10N-01** — ~80 l10n keys across en/de/ar for: tag, tagGroup, template, exchangeRate, import, receipt, statistics, explorer, reconciliation, format, MCP, map (titles, labels, errors, empty states).
3. **UI polish (UI-01..16)** — final pass on spacing, typography, edge cases, error states, loading states, empty states across the expenses UI.
4. **TEST-01..07** — repository unit tests for 48 new methods, model serialization parity, controller state tests, widget smoke, path-validity, live backend smoke script, `flutter analyze --no-fatal-infos` clean.

### Out of scope

- Backend implementation changes — consume live API only.
- Web platform support for new map tiles (mobile + desktop only).

</domain>

<decisions>
## Implementation Decisions

### Locked

- Phase 112 ships AFTER phases 102-111 land. If any phase 102-111 work is unfinished, phase 112 narrows to verification + dashboard wiring for what *does* exist + l10n keys for shipped strings + ship-gate artifacts.
- L10n keys go in the existing `lib/l10n/app_en.arb` (+ de, ar) files — same translation pipeline as the rest of the app.
- Dashboard widgets render inside the existing dashboard pattern (same bento grid, same color tokens) — no new dashboard framework.
- Live smoke script mirrors `scripts/printing_smoke.sh` from v7.3 — bash, exit-non-zero on auth-gated 401s, validated `bash -n`.
- Path-validity test lives in `test/core/api/expenses_api_paths_test.dart` — asserts every constant in `ExpensesApiPaths` resolves to a route mounted in the live OpenAPI.

### Discretion (agent picks)

- Whether to ship dashboard widgets as a single block or split per data source (transactions/budgets/accounts) — **single block**, smaller diff, atomic ship.
- Whether to gate `flutter analyze` to expenses paths only or run app-wide — **app-wide** for the ship gate.
- L10n key naming convention — match existing `expenses*` prefix pattern from phase 101.

</decisions>

<code_context>
## Existing Code Insights

### Reusable assets

- `lib/features/expenses/` — the entire module (data/, models/, ui/) built up across phases 101-111.
- `lib/l10n/app_en.arb` — existing translation file; phase 101 already added ~30 keys for accounts.
- `scripts/printing_smoke.sh` — template for live smoke script (v7.3 ship gate).
- `test/features/printing/` — pattern for repository unit + controller + widget smoke tests.
- Existing dashboard home pattern from `lib/features/dashboard/` (or wherever home dashboard lives — reuse its bento grid scaffolding).

### Established patterns

- Freezed + `json_serializable` with `@JsonSerializable(fieldRename: FieldRename.snake)` for all model classes.
- Riverpod `StateNotifier` controllers per screen.
- `AsyncValue<T>` for loading/error/data state.
- Path constants in `lib/core/api/expenses_api_paths.dart` (post-phase-101).

### Integration points

- `lib/features/dashboard/` (or `lib/screens/`) — for dashboard widgets.
- `lib/l10n/app_*.arb` — for translation keys.
- `.planning/STATE.md`, `.planning/MILESTONES.md`, `.planning/PROJECT.md` — for milestone-closeout updates.

</code_context>

<specifics>
## Specific Ideas

- Mirror v7.3 phase 100 ship-gate pattern exactly: CONTEXT → PLAN → EXECUTE → SUMMARY → VERIFICATION → single docs commit → done.
- Live smoke script hits `https://hoomi-backend.kinan.me/api/v1/expenses/...` endpoints per `TEST-06`.
- Path-validity test (TEST-05) cross-checks every `ExpensesApiPaths` constant against the live OpenAPI spec at `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/expenses/docs/api/openapi.yaml`.

</specifics>

<deferred>
## Deferred Ideas

- Full dashboard customization (per-user widget reordering) — separate phase.
- Offline cache for dashboard widgets — separate phase.
- Localization for receipt OCR error states — depends on phase 107 shipping; if 107 deferred, its l10n keys defer with it.
</deferred>