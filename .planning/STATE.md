---
gsd_state_version: 1.0
milestone: v7.4
milestone_name: Expenses Module Compliance
status: planning
stopped_at: Milestone v7.4 initialized; requirements + roadmap ready; 12 phases planned (101-112)
last_updated: "2026-07-11T22:30:00.000Z"
last_activity: 2026-07-11
progress:
  total_phases: 12
  completed_phases: 0
  total_plans: 0
  completed_plans: 0
  percent: 0
---

# Project State: Hoomi Flutter App

## Project Reference

See: `.planning/PROJECT.md` (updated 2026-07-11)

**Core value:** Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.
**Current focus:** v7.4 Expenses Module Compliance

## Current Position

Phase: 101 (planned; ready for /gsd-plan-phase)
Status: Milestone v7.4 PLANNING. 12 phases planned, 49 requirements mapped, 100% coverage. Audit complete (35/83 endpoints currently implemented).
Last activity: 2026-07-11 — v7.4 milestone initialized; audit + requirements + roadmap written; ready to plan Phase 101

## Milestone v7.4 — PLANNED (2026-07-11)

**Goal:** Bring `lib/features/expenses/` to 100% parity with the live Hoomi backend expenses API — fix wrong URL paths (`/wallets` → `/accounts`), delete invented endpoints (recurring-rules, debts, events, archive, fx-transfer, attachment), align Freezed models with backend DTOs (85 schemas → current ~15), add 48 missing endpoints + UI surfaces, ship-quality test coverage.

**Scope:** 12 phases (101..112), ~280 cumulative new tests.

**Reference:** `.planning/milestones/v7.4-expenses-parity/{AUDIT,REQUIREMENTS,ROADMAP}.md`

| Phase | Name | Requirements | Status |
|---|---|---|---|
| 101 | Path + DTO foundational fixes | BFIX-01..05, MOD-01..03, API-01 | 🔵 Planned |
| 102 | Transaction model + sub-resource realignment | MOD-04, MOD-05, API-03, API-04 | 🔵 Planned |
| 103 | Tags + Tag-groups | MOD-06, API-05/06, UI-06 | 🔵 Planned |
| 104 | Templates | MOD-07, API-07, UI-07 | 🔵 Planned |
| 105 | Exchange rates | MOD-08, API-08, UI-08 | 🔵 Planned |
| 106 | Import wizard | MOD-09, API-09, UI-09 | 🔵 Planned |
| 107 | Receipts + pictures | MOD-10, API-10, UI-10 | 🔵 Planned |
| 108 | Statistics (6 charts) | MOD-11, API-11, UI-11 | 🔵 Planned |
| 109 | Explorers | MOD-12, API-12, UI-12 | 🔵 Planned |
| 110 | Budgets progress + Categories reorder | MOD-13, API-13, API-02, UI-03/13 | 🔵 Planned |
| 111 | Format + MCP + Map | MOD-14, API-14/15/16, UI-14..16 | 🔵 Planned |
| 112 | Polish + dashboard + l10n + E2E | L10N-01, TEST-01..07 | 🔵 Planned |

## Milestone v7.3 — COMPLETE (2026-07-11)

**Goal:** Bring Flutter `lib/features/printing/` to 100% parity with Hoomi backend 3D Printing v1.0.0.

| Phase | Name | Tests | Status |
|---|---|---:|---|
| 95 | Path + DTO foundational fixes | 112 new | ✅ Complete |
| 96 | Missing repository methods | 26 new | ✅ Complete |
| 97 | Form/sheet UX correctness | 22 new | ✅ Complete |
| 98 | Missing UI surfaces | 8 new | ✅ Complete |
| 99 | Test coverage | 67 new | ✅ Complete |
| 100 | E2E + ship gate | verification | ✅ Complete |

## Milestone v7.2 — COMPLETE (2026-07-11)

**Goal:** Bring `lib/features/utilities/` to full parity with Hoomi backend.

| Plan | Name | Status |
|---|---|---|
| 85-01..85-11 | 11 sub-plans (path fixes → polish → E2E) | ✅ All complete |

## Context

v7.4 Expenses audit (2026-07-11) found:
- **35/83 endpoints implemented** (~42% coverage)
- **13 invented endpoints** that won't resolve (wallets→accounts, recurring-rules, debts, events, archive, fx-transfer, attachment)
- **~70 schemas missing** (only ~15 of 85 backend DTOs are mirrored)
- **48 endpoints to add**, **20 new UI surfaces** to build, **~80 l10n keys** to add
- Backend OpenAPI confirmed live at `https://hoomi-backend.kinan.me/api/v1/expenses/...`

Working dir: `/home/kinan/Other/Develope/hoomi_app/`
Backend reference: `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/expenses/`

## Next Action

Run `/gsd-plan-phase 101` to break down Phase 101 (Path + DTO foundational fixes) into executable plans with TDD RED baseline.

---
*Last updated: 2026-07-11T22:30:00.000Z — v7.4 milestone initialized*