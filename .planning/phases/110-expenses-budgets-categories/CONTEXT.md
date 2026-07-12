# Phase 110 — Context

**Source of truth:** `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/expenses/docs/api/openapi.yaml`
**Audit:** `/home/kinan/Other/Develope/hoomi_app/.planning/milestones/v7.4-expenses-parity/AUDIT.md`

**Backend DTOs (ground truth):**
- `RepeatCycle` enum: `none | weekly | monthly | quarterly | yearly`
- `BudgetCreate` / `BudgetUpdate` / `BudgetOut` — full backend shape with `name`, `amount`, `currency`, `periodStart`/`periodEnd` (date strings), `repeatCycle`, `rollover`, `categoryId`, `walletId`, `groupId`, `createdAt`, `updatedAt`. Money is `float64` dollars (NOT cents, NOT Int64String).
- `BudgetProgressOut` — `spent | limit | remaining` as Int64String (cents), `percent` as float64 (0..100), `currency`, `periodStart`/`periodEnd` as Int64String (ms).
- `ReorderRequest` / `ReorderItem` (already from Phase 103).

**Backend routes (mounted in `routes_expenses.go`):**
- `GET /budgets/{id}/progress`
- `POST /categories/reset-defaults`
- `PUT /categories/reorder`

**Constraints:**
- The existing `BudgetCreate` / `BudgetUpdate` / `BudgetOut` shape (`category_id`, `period`, `limit`, `alert_threshold`, `current_amount`) was an old shape that does not match backend OpenAPI v7.4. Realigned fully to backend.
- `BudgetPeriod` enum is kept as a transitional helper for legacy UI code paths and is mapped to `RepeatCycle` via `BudgetPeriodToRepeatCycle`.
- All existing expenses tests (Phases 102–109) must remain green.

**Lock decisions:**
1. New `BudgetCreate` / `BudgetUpdate` / `BudgetOut` mirror backend field-for-field; Int64 currency not used here (backend uses `float64` dollars).
2. `BudgetOut.createdAt` / `updatedAt` are `DateTime?` (test compatibility with `null`).
3. `BudgetProgressOut` adds `displaySpent` / `displayLimit` / `displayRemaining` extension getters to convert Int64String to double for UI.
4. `BudgetProgressController` + `BudgetProgressState` (loading/loaded/error) for per-budget family.
5. `CategoryReorderController` + `CategoryReorderState` (loading/loaded/error/saving); supports `seedFrom()`, `reorder()`, `save()`, `resetDefaults()`.
6. UI: budget detail screen renders name + amount row + `LinearProgressIndicator` driven by `BudgetProgressOut.percent` (0..100 → 0..1); category reorder screen uses `ReorderableListView` with drag handles and reset-to-defaults confirmation dialog.
