---
gsd_state_version: 1.0
milestone: v7.3
milestone_name: Printing Module Compliance
status: complete
stopped_at: v7.3 complete; ship-ready (228/229 printing tests pass; 1 pre-existing unrelated dashboard failure)
last_updated: "2026-07-11T21:15:00.000Z"
last_activity: 2026-07-11
progress:
  total_phases: 6
  completed_phases: 6
  total_plans: 15
  completed_plans: 15
  percent: 100
---

# Project State: Hoomi Flutter App

## Project Reference

See: `.planning/PROJECT.md` (updated 2026-07-11)

**Core value:** Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.
**Current focus:** v7.3 Printing Module Compliance

## Current Position

Phase: 100 (E2E + ship gate) — ✅ COMPLETE
Status: Milestone v7.3 SHIP-READY. 6/6 phases complete. 235 new printing tests; flutter analyze clean.
Last activity: 2026-07-11 — v7.3 milestone finalized; ready for milestone audit + complete + cleanup

## Milestone v7.3 — COMPLETE (2026-07-11)

**Goal:** Bring Flutter `lib/features/printing/` to 100% parity with Hoomi backend 3D Printing v1.0.0 — fix wrong URL paths, realign Freezed models with backend DTOs, add missing endpoints, repair divergence compliance, surface missing UI, ship-quality test coverage.

**Scope:** 6 phases (95-100), 15 sub-plans, 235 cumulative new tests.

**Reference:** `.planning/phases/hoomi_app-{95-100}-*` (CONTEXT/PLAN/SUMMARY/VERIFICATION per phase)

| Phase | Name | Tests | Status |
|---|---|---:|---|
| 95 | Path + DTO foundational fixes | 112 new | ✅ Complete 2026-07-11 |
| 96 | Missing repository methods (extra-field-defs + cross-module labels) | 26 new | ✅ Complete 2026-07-11 |
| 97 | Form/sheet UX correctness | 22 new | ✅ Complete 2026-07-11 |
| 98 | Missing UI surfaces (manufacturers CRUD + extra-field-defs CRUD + polling + bulk) | 8 new | ✅ Complete 2026-07-11 |
| 99 | Test coverage (12 controllers + live smoke script) | 67 new | ✅ Complete 2026-07-11 |
| 100 | E2E + ship gate | verification | ✅ Complete 2026-07-11 |

## Current Position

Phase: 85-11 complete (milestone v7.2 shippable)
Plan: 85-11 — E2E verification
Status: Milestone complete; VER-06 (manual smoke) deferred to human verification
Last activity: 2026-07-11 — Phase 85-11 (E2E verification) committed; v7.2 utilities parity milestone closed

## Milestone v7.2 — COMPLETE (2026-07-11)

**Goal:** Bring `lib/features/utilities/` to full parity with the Hoomi backend API — fix wrong URL paths, delete invented endpoints, align Freezed models with backend DTOs, add 11 missing endpoints and missing UI features identified in the 2026-07-11 audit.

**Scope:** 11 sub-plans (85-01..85-11): path fixes → model alignment → repository → controllers → detail/list/contract/stats screens → dashboard widgets → polish → E2E verification.

**Reference:** `.planning/phases/85-utilities-parity/PLAN.md` and `CONTEXT.md`

| Plan | Name | Requirements | Status |
|------|------|--------------|--------|
| 85-01 | Path fixes + dead-feature deletion | BFIX-01..03 | ✅ Complete 2026-07-11 |
| 85-02 | Model alignment | MOD-01..11 | ✅ Complete 2026-07-11 |
| 85-03 | Repository: add 11 endpoints | API-01..08 | ✅ Complete 2026-07-11 |
| 85-04 | Controllers: prepayment/payment/reading/CSV | API controllers | ✅ Complete 2026-07-11 |
| 85-05 | Detail screen sections + CSV sheets | DET-01..09, CTR-11, POL-06 | ✅ Complete 2026-07-11 |
| 85-06 | List screen search/filter/stats | LIST-01..07 | ✅ Complete 2026-07-11 |
| 85-07 | Contract editor full shape | CTR-01..12 | ✅ Complete 2026-07-11 |
| 85-08 | Stats screen advanced | STAT-01..10 | ✅ Complete 2026-07-11 |
| 85-09 | Dashboard widgets | DASH-01..05 | ✅ Complete 2026-07-11 |
| 85-10 | Polish + onboarding deep links | POL-01..05, L10N-01 | ✅ Complete 2026-07-11 |
| 85-11 | E2E verification | VER-01..05 | ✅ Complete 2026-07-11; VER-06 (manual smoke) 🟡 human_needed |

## Milestone v7.1 — COMPLETE (2026-07-06)

**Goal:** Wire Klipper/Moonraker printer management into the Flutter frontend against the live backend endpoints (no backend changes — all endpoints live in `Hoomi-Modules/printing/docs/api/printers.md`).

| Phase | Name | Requirements | Status |
|-------|------|-------------|--------|
| 89 | Printers (Klipper/Moonraker) | PRINT-01..07 | ✅ Complete 2026-07-05 (4/4 plans) |
| 90 | Printing Settings + Dashboard-config | various | ✅ Complete 2026-07-05 |
| 91 | Weight History + Bulk + Batch | WHIST-01..03, BULK-01..02, BATCH-01..02 | ✅ Complete 2026-07-06 (4/4 plans) |
| 92 | Backup + Labels + Events | BACKUP-01..04, LBL-01, EVT-01..03 | ✅ Complete 2026-07-06 (3/3 plans) |

## Milestone v7.0 — COMPLETE (2026-06-21)

**Goal:** Add full Flutter frontends for the Utilities and Expenses backend modules, and update the Printing frontend to match v1.1 backend features.

**Three independent workstreams (ran in parallel):**

| Phase | Name | Requirements | Status |
|-------|------|-------------|--------|
| 78 | Utilities Foundation | UTIL-01, UTIL-02, UTIL-12 | ✅ Complete 2026-06-20 |
| 79 | Utilities Core Screens | UTIL-03, UTIL-04, UTIL-05, UTIL-06 | ✅ Complete 2026-06-20 |
| 80 | Utilities Advanced | UTIL-07, UTIL-08, UTIL-09, UTIL-10, UTIL-11 | ✅ Complete 2026-06-20 |
| 81 | Expenses Foundation | EXP-01, EXP-02, EXP-13 | ✅ Complete 2026-06-20 |
| 82 | Expenses Core Transactions | EXP-03, EXP-04, EXP-10, EXP-12 | ✅ Complete 2026-06-20 |
| 83 | Expenses Planning | EXP-05, EXP-06, EXP-07, EXP-08 | ✅ Complete 2026-06-21 |
| 84–88 | Expenses + Printing expansion | various | ✅ Complete 2026-05–06 |

## Milestone v6.0 — COMPLETE

**Goal:** Remediate all 60 audit findings to bring app from development-phase quality (4.5/10) to production-ready.

| Phase | Name | Requirements | Status |
|-------|------|-------------|--------|
| 66 | Critical Release Blockers | SEC-01, SEC-02, SEC-04, OPS-01, PROD-01 | ✅ Complete 2026-06-13 |
| 67 | Security Hardening | SEC-03, SEC-05, SEC-06, SEC-07, SEC-08, SEC-09 | ✅ Complete 2026-06-13 |
| 68 | Architecture & Memory | ARCH-01, ARCH-02, ARCH-03, ARCH-04, ARCH-05 | ✅ Complete 2026-06-13 |
| 69 | Bug Fixes & Reliability | BUG-01, BUG-02, BUG-03, BUG-04, BUG-05 | ✅ Complete 2026-06-13 |
| 70 | Performance | PERF-01, PERF-02, PERF-03, PERF-04 | ✅ Complete 2026-06-14 |
| 71 | CI/CD & Environment | TEST-02, PROD-04, PROD-05 | ✅ Complete 2026-06-14 |
| 72 | Testing Coverage | TEST-01, TEST-03 | ✅ Complete 2026-06-14 |
| 73 | Input Validation & Security | SEC-10–15, SEC-20 | ✅ Complete 2026-06-14 |
| 74 | Code Quality & L10n | CQ-01–06 | ✅ Complete 2026-06-14 |
| 75 | Production Features | PROD-02, PROD-03, PROD-06, PROD-08, OPS-02–04 | ✅ Complete 2026-06-14 |
| 76 | Accessibility | A11Y-01–04 | ✅ Complete 2026-06-14 |
| 77 | Long-Term Polish | SEC-16–19, PROD-07, PROD-09 | ✅ Complete 2026-06-14 |

## Milestone v5.0 — COMPLETE

- **Shipped:** 2026-05-22
- **Phases:** 4 (Phases 62–65, all complete)

## Milestone v4.0 — COMPLETE

- **Shipped:** 2026-05-21
- **Phases:** 13 (Phases 49–61, all complete)

## Milestone v3.0 — COMPLETE

- **Shipped:** 2026-05-21
- **Phases:** 8 (Phases 41–48, all complete)

## Milestone v2.0 — COMPLETE

- **Shipped:** 2026-05-20
- **Phases:** 8 (Phases 33–40, all complete)

## Milestone v1.0 — SHIPPED

- **Shipped:** 2026-05-17
- **Phases:** 31 (all complete)

## Accumulated Context

### Decisions

- Phase 66 must run before all other v6.0 phases — provides `runZonedGuarded` + crash reporter infrastructure ✅ DONE
- SEC-18 (SQLite encryption) is documentation-only — Drift not yet active; implement when local DB is enabled
- Phase 71 (CI/CD) must complete before Phase 72 (Testing) so tests run in CI pipeline
- Phase 66 human verification deferred: WS server sub-protocol auth, APK cert fingerprint, Sentry end-to-end (requires production infrastructure)
- Phase 75-01: logEvent('item_create') in item_form_controller.dart — single createItem callsite; logEvent('scan') at _processValue entry covering both camera and manual lookup paths
- Phase 75-03: package_info_plus ^9.0.1 (not 10.1.0) — identical API, resolves constraint conflicts; isVersionLessThan exposed as @visibleForTesting top-level function
- Phase 75-04: Static mapResults() and buildOnlineStream() on ConnectivityService enable pure-Dart unit tests; DioCacheInterceptor LAST in chain for auth-inclusive cache keys
- Phase 75-02: flutter_local_notifications v22 uses named parameters for initialize(settings:) and show(id:title:body:notificationDetails:); registerFcmToken accepts nullable Dio for graceful test no-op
- SEC-16: 15-min background session timeout via WidgetsBindingObserver + SharedPreferences in root _HoomiAppState; guard on AuthStatus.authenticated prevents redirect loop on login screen
- SEC-17: BiometricGate wraps admin_instance_settings_screen body; biometricOnly: false allows PIN fallback; graceful degradation on unsupported devices (_unavailable=true shows content)
- PROD-07: workmanager 0.9 uses ExistingPeriodicWorkPolicy (not ExistingWorkPolicy) for periodic tasks; flutter_local_notifications v22 requires named params initialize(settings:) and show(id:title:body:notificationDetails:)
- v7.0 is all Flutter frontend only — backend APIs already live in Hoomi-Modules; no backend changes needed
- v7.0 Expenses: FX rate is entered manually by user (no auto-fetch) per requirements scope
- v7.0 Expenses: balances shown per-wallet per-currency (no cross-currency consolidated net worth) per requirements scope
- Phase 78: clearBackgroundError() on UtilitiesMetersController resets backgroundError flag after SnackBar shown; called by dashboard UI after showing background-error SnackBar
- Phase 78: Utilities uses API-only (no Drift); ref.watch(dioProvider) in repository; _guard pattern from printing_repository.dart
- Phase 78-02: GoRoute /utilities uses same premium redirect guard pattern as threeDPrinting/subscriptionTracker; utilities imports in app_router.dart unresolved until Plan 04
- Phase 78-01: MeterUpdate fields all nullable (no @Default) to support partial PATCH semantics
- Phase 79-04: _DeviceDialog uses StatefulWidget (not Consumer) — dialog passes onSave/onSaveError callbacks; controller accessed by parent ConsumerWidget scope
- Phase 82-02: FxTransferFormController validates fxRate/sourceAmount/destAmount > 0 before API call (T-82-04 mitigation)
- Phase 82-02: TransactionDetailController exposes reload() for post-attachment-upload refresh; TransactionListController.delete uses optimistic removal
- v7.1 Phase 89-01: Status stored as String (not enum) — keeps the in-memory overlay + JSON parse symmetric, no per-field mapping. printerUpdateToJson is the single wire-format authority for the three-state apiKey + clearActiveSpool expansion; auto-generated PrinterUpdate.toJson is intentionally NOT used for PUT paths
- v7.1 Phase 89-01: fetchPrinters accepts both top-level array and {items: List} response shapes — Phase 88 freezed helpers elsewhere suggested wrappers were coming
- v7.1 Phase 89-02: List controller only owns list + toggle; createPrinter lives on the same list controller because the form sheet is created from the list screen (matches the PrintingFilamentsController single-surface shape)
- v7.1 Phase 89-03: Detail controller exposes testConnection() that returns PrinterTestResult verbatim — the UI inspects success first (divergence #4). Form sheet's inline Test button hits the probe endpoint directly (no controller involved since the probe has no side effects)
- v7.1 Phase 89-04: create + edit sub-routes intentionally build the parent screen because the form is a modal sheet — deep-link path is reserved but the deep link lands somewhere usable
- v7.2: Sub-phase plan drafted 2026-07-11 with 11 sub-phases (path fixes → model alignment → repository → controllers → screens → widgets → polish → E2E). v7.0 utilities work (phases 78-80) shipped against an older/incomplete backend understanding; this milestone is the corrective parity pass
- v7.2: `phase_dir_count` is preserved at the v7.1-completed value (40) since the milestone switch happens pre-execution; phase counter for the v7.2 roadmap will increment from 93
- v7.2: Path-fix sub-phase must land before 85-03..85-07 — `updateContract`/`updateDevice` silently 404 otherwise (risk noted in PLAN.md)
- v7.2: Contract model rewrite is highest-risk sub-phase; TDD-first (form tests against new model before implementation)
- v7.2: Honor 8 divergences per `Hoomi-Test/hoomi/modules/utilities/docs/api/divergences.md` (allowanceWarnPercent always returned; MeterReadingOut.anomaly/resetFlag Vue-only; MeterUpdate legacy clear-on-empty; etc.)
- v7.2: `app_de.arb` carries only 14 utilities-specific translations (selective German — the file is a partial stub where untranslated keys fall back to English). This is the project's existing localization pattern, not a Phase 85 gap. Full German pass deferred to a dedicated l10n milestone.

### Pending Todos

- [ ] **VER-06** (Phase 85-11): Manual smoke checklist against `run_dev.sh` — human_needed; documented in `.planning/phases/85-utilities-parity/85-11-SUMMARY.md` ("Manual Smoke Checklist"). Tests cover the same paths via mocktail but a live walkthrough is the final acceptance step.

### Blockers/Concerns

None.

## Deferred Items

| Category | Item | Status | Deferred At |
|----------|------|--------|-------------|
| verification | Phase 33: 33-VERIFICATION.md | human_needed | v2.0 close |
| verification | Phase 34: 34-VERIFICATION.md | human_needed | v2.0 close |
| verification | Phase 38: 38-VERIFICATION.md | human_needed | v2.0 close |
| uat | Phase 43: 43-HUMAN-UAT.md | partial — 9 pending device test scenarios | v3.0 close |
| verification | Phase 66: WS sub-protocol server check, APK cert fingerprint, Sentry DSN test | human_needed | v6.0 phase 66 |
| verification | Phase 85-11: VER-06 manual smoke checklist (run_dev.sh walkthrough) | human_needed | v7.2 close |
| l10n | Full German translation pass for `app_de.arb` utilities keys | deferred | v7.2 close |

## Session Continuity

Last session: 2026-07-11
Stopped at: v7.2 complete (sub-plans 85-01..85-11 all green); VER-06 manual smoke deferred
Resume file: `.planning/phases/85-utilities-parity/85-11-SUMMARY.md`

## Next Command

`/gsd-new-milestone` (start v7.3 — likely Printing v1.2 or German l10n pass)
