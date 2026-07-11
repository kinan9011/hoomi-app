# Hoomi Flutter App MVP

## What This Is

Hoomi is a cross-platform Flutter home inventory app for Android, iOS, Linux, Windows, and macOS. It connects to the Hoomi Go backend REST API and supports both hosted cloud subscriptions and self-hosted purchases. It provides full web-frontend feature parity: item management with search/filter/sort/bulk-edit, location trees with floor plans, tag management, 5-tab item detail (details, maintenance, lending, activity, condition history), analytics with 7 chart types, reports (insurance/BOM/label sheets), calendar, templates, scanner with barcode lookup, 10-screen admin panel, real-time WebSocket updates, global search, notification system, collection switching, and permission-based UI gating. v7.0 adds Flutter frontends for the Utilities module (meter tracking, cost engine, HomeAssistant ingestion) and Expenses module (wallets, budgets, transactions, debts, recurring rules, CSV), plus printing v1.1 updates (manufacturers, multi-color system, extra fields, locations dashboard).

Source plan: `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`

## Core Value

Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.

## Current State

**Shipped:** v6.0 Production Hardening (2026-06-14)  
**Codebase:** ~200,000+ LOC Dart (~500 files) + design system + l10n  
**Tech stack:** Flutter 3.x, Riverpod (StateNotifier), GoRouter, Dio, Freezed + json_serializable, fl_chart, mobile_scanner, qr_flutter, in_app_purchase, file_picker, table_calendar, sentry_flutter, firebase_analytics, firebase_messaging, flutter_local_notifications, workmanager, local_auth, connectivity_plus  
**Architecture:** Feature-first clean architecture with `core/` for shared infrastructure (including EventBus, AnalyticsService, BackgroundTaskService) and `features/` for 24+ product modules. All family providers use `.autoDispose`. Router uses RouterNotifier pattern. EventBus decouples WebSocket from feature controllers.  
**Production status:** Crash reporting (Sentry), analytics (Firebase), push notifications (FCM), CI/CD (GitHub Actions), build flavors (dev/staging/prod), accessibility (WCAG Semantics + text scaling), session security (inactivity timeout + biometric gate).

## Current Milestone: v7.4 Expenses Module Compliance

**Goal:** Bring `lib/features/expenses/` to 100% parity with the live Hoomi backend expenses API — fix wrong URL paths (`/wallets` → `/accounts`), delete invented endpoints (`recurring-rules`, `debts`, `events`, `archive`, `fx-transfer`), align Freezed models with backend DTOs (85 schemas → current ~15), add the 48 missing endpoints + UI surfaces, ship-quality test coverage.

**Target features:**
- Path + DTO fixes: rename Wallet → Account everywhere; delete `wallet_archive`/`wallet_unarchive` invented paths; replace `transactions/{id}/attachment` with `transactions/{id}/pictures`; rename `wallets`/`recurring-rules`/`debts`/`events` paths to actual backend; align models with `AccountOut`/`AccountCreate`/`AccountUpdate`/`TransactionCreate`/`TransactionOut`/`BudgetCreate`/`BudgetOut` shapes
- New endpoints (48): accounts balance + move-tx + reconciliation; categories reset-defaults + reorder; transactions batch + calendar + export + map + dup-check + tags + location + pictures CRUD; tag-groups + tags CRUD + reorder; templates CRUD + match + assign-tags; exchange-rates list/refresh/history/set-custom; import preview/confirm/batches/rollback/rules + template; receipts recognize; statistics × 6; analysis-configs CRUD + results; budget progress; settings/format get/set; MCP info; map tile proxy
- New UI surfaces: account balance widget, reconciliation sheet, calendar view, map view, duplicate-check inline indicator, tag/tag-group manager, templates editor + matcher, exchange-rates screen, import wizard (preview→commit), receipt scanner, 6 statistics charts, saved explorers, budget progress inline, format preferences sheet, MCP info, map tile layer
- Test coverage: repository unit (all 48 added methods), model serialization parity, controller state, widget smoke for each new screen, live-backend integration script, flutter analyze clean
- Localization: ~80 new keys across en/de/ar

**Target features:**
- Bug fixes: delete `fetchCostEngine`/`fetchHaIngestion` invented endpoints + `utilities_cost_engine_screen.dart` + `_HaIngestionCard`; fix `/contracts/{c}` and `/devices/{d}` path bugs
- Model alignment: full 20-field contract shape (`billingModel`, `provider`, `currency`, `periodKind`, `basePrice`, `includedUnits`, `unitRate`, `standingCharge*`, `prepayment*`, `autoRenew`, `allowanceWarnPercent`, …); new `PrepaymentAdjustment`/`MeterPayment`/stats sub-types
- API additions: prepayments CRUD (4), payments CRUD (4), PATCH reading, CSV export/import, X-API-Key ingest endpoint (11 new endpoints → 30/30)
- Detail screen: payments + prepayments sections, edit/delete readings, CSV import sheet, CSV export via share sheet
- List screen: debounced search, type filter chips, per-card stats, balance badge with status dot
- Contract editor: full backend billing-model selector + currency picker + period/cycle dropdowns + allowance warn slider
- Stats screen: custom date range + show-cost dual y-axis + peak tiles + device breakdown + prior-period comparison toggle
- Dashboard widgets: multi-meter summary + per-meter sparkline + cost doughnut + ingestion health badge
- Polish: onboarding deep links (`?openReading=1`, `?openContract=1`), meter-number field, auto-unit-per-type, create-and-add flow
- Localization: batch-add ~80 new keys to en/de/ar .arb files

## Requirements

### Validated

- ✓ Remediate all 60 audit findings to achieve production readiness — v6.0
- ✓ Security hardened: token security, encrypted storage, network config, R8 obfuscation, cert pinning, session timeout, biometric gate, login rate limiting — v6.0
- ✓ Production infrastructure: Sentry crash reporting, Firebase Analytics, push notifications (FCM), CI/CD (GitHub Actions), build flavors, force-update gate, offline detection — v6.0
- ✓ Accessibility: Semantics on all interactive widgets, theme-aware text scaling, chart semantic labels, scanner manual entry — v6.0
- ✓ Architecture: EventBus interface, .autoDispose on all family providers, RouterNotifier pattern, WebSocket race fixed — v6.0
- ✓ Design System v2: multi-accent palette switching, new token names, updated typography and spacing — v2.0
- ✓ New screens: Splash, Onboarding (3), NoCollections, LocationDetail, TagDetail, ConfirmDelete, AppearanceScreen — v2.0
- ✓ Shell redesign: More menu screen, Scan FAB variant, Dashboard→Home rename — v2.0
- ✓ Full screen restyling: all 24+ existing screens pixel-matched to design prototype — v2.0
- ✓ Rebuild the Flutter app around a feature-first clean architecture with shared `core/` infrastructure — v1.0
- ✓ Implement a design-system foundation that follows the provided Hoomi design references — v1.0
- ✓ Connect to the Hoomi Go backend through Dio with authentication, typed errors, and repository patterns — v1.0
- ✓ Provide full email/password authentication, registration, 2FA verification UI, session persistence, and logout — v1.0
- ✓ Provide adaptive navigation across phone, tablet, and desktop with five primary tabs and a module drawer — v1.0
- ✓ Implement dashboard statistics, recent items, and maintenance alerts — v1.0
- ✓ Implement inventory list/search/filter/sort/pagination and bulk-selection workflows — v1.0
- ✓ Implement locations and tags, including location tree CRUD and tag management — v1.0
- ✓ Implement item detail, create/edit forms, photos, attachments, and deletion — v1.0
- ✓ Implement profile and settings, including appearance, language, server URL, and about views — v1.0
- ✓ Implement subscription/payment flows for native mobile purchases, desktop Stripe checkout, self-host unlock, restore, and feature gating — v1.0
- ✓ Implement barcode/QR scanning, scan-to-find, scan-to-add, and QR label generation — v1.0
- ✓ Keep localization in English and Arabic and expand it as features are added — v1.0
- ✓ Verify each phase with code generation, `flutter analyze --no-fatal-infos`, and a Linux smoke run when feasible — v1.0

### Active

- [ ] Utilities module Flutter frontend: meters, contracts, readings, cost engine, devices, stats, dashboard widget, CSV export — v7.0 ✅ v7.2 SHIPPED
- [ ] Printing v1.1 Flutter frontend: manufacturers CRUD, field enhancements, multi-color system, locations dashboard, extra fields — v7.0 ✅ v7.3 SHIPPED
- [ ] Expenses module Flutter frontend (compliance): accounts (rename from wallets), tags, templates, exchange rates, import, receipts, statistics, explorers, MCP, format preferences — v7.4 ACTIVE
- [ ] Expenses module Flutter frontend (initial): wallets, categories, transactions, budgets, recurring rules, debts, events, CSV, bills, dashboard widget — v7.0 ⚠️ partial; path + endpoint divergences + invented endpoints must be remediated in v7.4

### Out of Scope

- Backend implementation changes — the MVP consumes the existing Go backend API.
- Generated OpenAPI/path package dependency — replaced with hand-crafted Dio repositories.
- Web-first product strategy — supported platforms are mobile and desktop; web is not part of the stated MVP target.

## Context

Shipped v1.0 with 89,086 LOC Dart across 312 files and 16,364 LOC of tests. 31 phases executed over 31 days with 728 commits. Full web-frontend feature parity achieved including admin panel, real-time updates, global search, and notification system.

Design references (v1.0): `/home/kinan/Other/Develope/Design/hoomi app/project/` — tokens.jsx, screens-auth.jsx, screens-modules.jsx, screens-more.jsx, ui.jsx.

Design references (v2.0): `docs/design/project/` — Hoomi Mobile App.html (37-screen prototype), tokens.jsx, ui.jsx, screens-auth.jsx, screens-modules.jsx, screens-more.jsx, icons.jsx, data.jsx. Phase 32 audit found 63% coverage (146 gaps: 34 critical, 54 major, 58 minor).

Backend references live at `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/`; routes are in `app/api/routes_*.go`, with v1 handlers under `app/api/handlers/v1/`.

## Constraints

- **Tech stack**: Flutter 3.x, Riverpod codegen, GoRouter, Dio, Drift, freezed/json_serializable, secure storage, in_app_purchase, mobile_scanner, fl_chart, qr_flutter, google_fonts — chosen by the MVP plan.
- **Architecture**: Feature-first clean architecture with `core/` for shared infrastructure and `features/` for product modules.
- **Backend dependency**: The app must match the existing Hoomi Go backend REST API.
- **Design dependency**: UI should be informed by the existing Hoomi design reference files.
- **Platforms**: Android, iOS, Linux, Windows, and macOS are in scope.
- **Payments**: Mobile uses native stores; desktop uses Stripe checkout through `url_launcher`.
- **Verification**: Each phase should run generation, analysis, and a smoke run where practical.

## Key Decisions

| Decision | Rationale | Outcome |
|----------|-----------|---------|
| Reinitialize GSD planning from the MVP implementation plan | The previous `.planning` state described a partially completed older roadmap and conflicted with the requested new MVP plan | ✓ Good — clean slate enabled 31-phase execution |
| Use feature-first clean architecture | Matches the source plan and gives each feature clear ownership | ✓ Good — 14 feature modules cleanly separated |
| Replace generated `hoomi_api` package with hand-crafted Dio repositories | Matches the source plan and reduces dependency on stale generated client code | ✓ Good — 15 repositories, each with typed error handling |
| Riverpod StateNotifier pattern for all controllers | Consistent state management across all features | ✓ Good — uniform pattern, easy to test |
| Adaptive navigation with 3 breakpoints | Phone (bottom nav), tablet (rail), desktop (sidebar) | ✓ Good — responsive across all target platforms |
| TDD-first workflow from Phase 20 onward | RED baseline → implementation → GREEN reduces regressions | ✓ Good — caught issues early in later phases |
| Wave-based parallel execution with worktrees | Multiple independent plans execute simultaneously | ✓ Good — reduced wall-clock time significantly |
| 6-wave structure (A-F) for phases 12-31 | Organized post-MVP work into coherent feature groups | ✓ Good — clear dependency management |

## Evolution

This document evolves at phase transitions and milestone boundaries.

**After each phase transition**:
1. Requirements invalidated? Move to Out of Scope with reason.
2. Requirements validated? Move to Validated with phase reference.
3. New requirements emerged? Add to Active.
4. Decisions to log? Add to Key Decisions.
5. "What This Is" still accurate? Update if drifted.

**After each milestone**:
1. Full review of all sections.
2. Core Value check — still the right priority?
3. Audit Out of Scope — reasons still valid?
4. Update Context with current state.

---
*Last updated: 2026-07-11 after v7.4 Expenses Module Compliance milestone started*
