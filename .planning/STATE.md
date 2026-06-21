---
gsd_state_version: 1.0
milestone: v7.0
milestone_name: Module Expansion
status: completed
last_verified: 2026-06-20
last_updated: "2026-06-20T21:50:00Z"
last_activity: 2026-06-20 — Phase 82 complete (expenses core transactions: list/detail/form/FX screens)
progress:
  total_phases: 55
  completed_phases: 42
  total_plans: 202
  completed_plans: 198
  percent: 76
---

# Project State: Hoomi Flutter App

## Project Reference

See: .planning/PROJECT.md (updated 2026-06-20)

**Core value:** Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.
**Current focus:** v7.0 Module Expansion — Utilities + Expenses (new), Printing v1.1 (update)

## Current Position

Phase: 84 (Expenses Advanced) — Not started
Status: Ready — Phase 83 complete, Phase 84 plans needed
Last activity: 2026-06-21 — Phase 83 complete (5/5 plans, all EXP-05/06/07/08 verified)

```
v7.0 Progress: [██████░░░░] 60% (6/10 phases)
```

## Milestone v7.0 — IN PROGRESS

**Goal:** Add full Flutter frontends for the Utilities and Expenses backend modules, and update the Printing frontend to match v1.1 backend features.

**Three independent workstreams (can run in parallel):**

| Phase | Name | Requirements | Status |
|-------|------|-------------|--------|
| 78 | Utilities Foundation | UTIL-01, UTIL-02, UTIL-12 | ✅ Complete 2026-06-20 |
| 79 | Utilities Core Screens | UTIL-03, UTIL-04, UTIL-05, UTIL-06 | ✅ Complete 2026-06-20 |
| 80 | Utilities Advanced | UTIL-07, UTIL-08, UTIL-09, UTIL-10, UTIL-11 | ✅ Complete 2026-06-20 |
| 81 | Expenses Foundation | EXP-01, EXP-02, EXP-13 | ✅ Complete 2026-06-20 |
| 82 | Expenses Core Transactions | EXP-03, EXP-04, EXP-10, EXP-12 | ✅ Complete 2026-06-20 |
| 83 | Expenses Planning | EXP-05, EXP-06, EXP-07, EXP-08 | ✅ Complete 2026-06-21 |
| 84 | Expenses Advanced | EXP-09, EXP-11 | Not started |
| 85 | Printing v1.1 Foundation | PRINT-01, PRINT-02, PRINT-03, PRINT-04 | Not started |
| 86 | Printing v1.1 Color System | PRINT-05, PRINT-06 | Not started |
| 87 | Printing v1.1 Advanced | PRINT-07, PRINT-08, PRINT-09 | Not started |

**Dependency order:**

- Phases 78-80 are sequential (Utilities workstream)
- Phases 81-84 are sequential (Expenses workstream)
- Phases 85-87 are sequential (Printing workstream)
- All three workstreams are independent and can run in parallel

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

### Pending Todos

None.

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

## Session Continuity

Last session: 2026-06-21
Stopped at: Phase 83 complete — autonomous mode continuing to Phase 84
Resume file: None

## Next Command

`/gsd:autonomous --from 83 --auto`
