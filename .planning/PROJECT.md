# Hoomi Flutter App MVP

## What This Is

Hoomi is a cross-platform Flutter home inventory app for Android, iOS, Linux, Windows, and macOS. It connects to the Hoomi Go backend REST API and supports both hosted cloud subscriptions and self-hosted purchases. It provides full web-frontend feature parity: item management with search/filter/sort/bulk-edit, location trees with floor plans, tag management, 5-tab item detail (details, maintenance, lending, activity, condition history), analytics with 7 chart types, reports (insurance/BOM/label sheets), calendar, templates, scanner with barcode lookup, 10-screen admin panel, real-time WebSocket updates, global search, notification system, collection switching, and permission-based UI gating. v7.0 adds Flutter frontends for the Utilities module (meter tracking, cost engine, HomeAssistant ingestion) and Expenses module (wallets, budgets, transactions, debts, recurring rules, CSV), plus printing v1.1 updates (manufacturers, multi-color system, extra fields, locations dashboard).

Source plan: `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`

## Core Value

Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.

## Current State

**Shipped:** v7.5.1 Onboarding & Module Personalization (2026-07-13)  
**Codebase:** ~200,000+ LOC Dart (~500 files) + design system + l10n  
**Tech stack:** Flutter 3.x, Riverpod (StateNotifier), GoRouter, Dio, Freezed + json_serializable, fl_chart, mobile_scanner, qr_flutter, in_app_purchase, file_picker, table_calendar, sentry_flutter, firebase_analytics, firebase_messaging, flutter_local_notifications, workmanager, local_auth, connectivity_plus  
**Architecture:** Feature-first clean architecture with `core/` for shared infrastructure (including EventBus, AnalyticsService, BackgroundTaskService) and `features/` for 24+ product modules. All family providers use `.autoDispose`. Router uses RouterNotifier pattern. EventBus decouples WebSocket from feature controllers.  
**Production status:** Crash reporting (Sentry), analytics (Firebase), push notifications (FCM), CI/CD (GitHub Actions), build flavors (dev/staging/prod), accessibility (WCAG Semantics + text scaling), session security (inactivity timeout + biometric gate).

## Current State

**Shipped:** v7.8 Printing v1.3 Frontend (shipped-with-known-debt 2026-07-22)
**Open debt:** v7.7.1 Test Mocks Completion (60 pre-existing runtime failures, MockDio infrastructure + auth/platform-channel override)
**HUMAN-NEEDED:** Live backend round-trip (CI cannot exercise `hoomi-backend.kinan.me`), camera E2E (`mobile_scanner` needs device), deep-link device test (`web+hoomi` scheme needs platform build)

## Current Milestone: v7.8 Printing v1.3 Frontend (SHIPPED-WITH-KNOWN-DEBT)

**Goal:** Match the backend's v1.3 printing contract end-to-end on the Flutter side — metadata fields, atomic consumption primitive, auto-archive hook, external catalog browse+import, label preset CRUD, WS event refetching, QR deep-link scanner, and settings toggles.

**Source contracts:**
- `~/Other/Develope/Hoomi-Modules/printing/docs/flutter-handoff-v1.3.md` — endpoint catalog, Dart model deltas, QR scheme, WS events
- `~/Other/Develope/Hoomi-Modules/printing/docs/spoolman-printing-gap-report.md` — gap analysis that drove the backend v1.3 scope

**Target features (mapped to backend phases 19–24 + the phase-22 bulk-import amendment, executed as frontend Phases A–G):**
- **Phase A (← backend 19):** Filament + Manufacturer metadata fields (`multiColorDirection`, `finish`, `pattern`, `translucent?`, `glow?`, `externalId`). Embedded manufacturer on Filament responses. Cross-field 422 rule. PUT full-replacement semantics. `externalId` trim/blank/null/255-char/unique-in-group normalization. New enums: multiColorDirection (coaxial/longitudinal), finish (matte/glossy), pattern (marble/sparkle).
- **Phase B (← backend 20):** Atomic consumption primitive in repo + weight-adjust sheet. `useSpool({weight|length})` (mutually exclusive, 422 on both/neither), `measureSpool(grossGrams)` (tare + used subtraction, clamped delta). `firstUsedAt`/`lastUsedAt` semantic timestamps returned on every SpoolOut response. `adjustSpoolWeight` (PATCH) now routes through the same primitive (3-retry optimistic concurrency → 409 on exhaustion).
- **Phase C (← backend 21):** Auto-archive-on-empty + auto-unarchive hook (server-driven, atomic with weight write inside applyDeltaOnce). Settings toggle `autoArchiveEmpty: bool`. `autoArchived` flag distinguishes user-archive from auto. Empty-spool-weight cascade on `POST /spools` and `POST /spools/batch`: explicit caller → filament.spoolWeight → filament.manufacturer.emptySpoolWeight → 0. Spool-weight cascade on `POST /filaments`: manufacturer.emptySpoolWeight → spoolWeight. Update endpoints do not cascade.
- **Phase D (← backend 22):** External catalog browse + import. `GET /external/filaments?q&page&limit` (paginated, not tenant-scoped, includes cached `ExternalFilament` rows with manufacturerExternalId/Name, material, density, diameter, colorHex, fetchedAt). `GET /external/materials` alias. `POST /external/filaments/{externalId}/import` with optional overrides (name/material/density/diameter/colors) → returns new FilamentOut. Manufacturer match-or-create by `externalId`. Per-group externalId uniqueness enforces 422 on repeat imports. Setting `externalCatalogEnabled: bool` toggles the sync goroutine; browse endpoint reads cache regardless. QR scanner (frontend-only, no backend) decodes `WEB+HOOMI:S-{id}` and `{baseUrl}/printing/spools/{id}` URIs, navigates to spool detail.
- **Phase E (← backend 23):** Label preset CRUD (group-scoped). 15 fields including paperSize (A4/Letter/62mm/custom with widthMm/heightMm required for custom), columns/rows, per-side margins, perItemCopies, template (≤50 chars, free-form), qrDisplayMode (url/webscheme/both/none). New `LabelPreset`/`LabelPresetCreate`/`LabelPresetUpdate` model trios + 5 repo methods + path constants. Batch/PDF render remains deferred (depends on host labelmaker module's `POST /labelmaker/spool/batch`).
- **Phase F (← backend 24):** Wire 16 new durable WS events (`printing.filament.created/updated/deleted`, `printing.manufacturer.{created,updated,deleted}`, `printing.spool.{created,updated,deleted,batch}`, `printing.printer.{created,updated,deleted}`, `printing.settings.updated`, `printing.label_preset.{created,updated,deleted}`). Event handlers refetch by id (consumer invalidates affected Riverpod providers). QR rendering mode mapping `qrDisplayMode` → `WEB+HOOMI:S-{id}` only / `{baseUrl}/printing/spools/{id}` only / both (two QRs on label) / none. `Locations` — host-owned endpoint consumption, no printing-owned `Location` model (out of scope, deferred).
- **Phase G (← backend 22 amendment — "Approved Design: External Catalog JSON + Bulk Import"):** SpoolmanDB on-demand sync (`POST /external/sync`, gated by opt-in `externalCatalogEnabled` setting, default false), multi-select bulk import (`POST /external/filaments/bulk-import`, 1–100 items, partial success), and arbitrary-URL JSON preview (`POST /external/json/preview`, SSRF-guarded HTTPS-only, URL never persisted). Materials screen gains catalog checkboxes with cross-page-persistent selection, "Import selected" (capped at 100), an "Import JSON URL" form sharing the same preview table, and a post-import result dialog (imported/skipped/errors). Supersedes single-import-only assumptions from Phase D for the materials entry point.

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
- ✓ Stability + UX audit pass: manifest-driven nav, API repair, tests, perf, a11y, crash hardening — v7.5 (nav-chrome flags verified passing at ship time; a 2026-07-13 code audit found the shell's route-matching logic still resolves the wrong chrome for parameterized/child routes — re-fix scoped as v7.6 Phase 1)
- ✓ Onboarding wizard (5 steps) + per-user module gating (drawer/router/settings/dashboard), local-first draft persistence with post-login flush — v7.5.1
- ✓ Nav chrome flags (show_drawer/show_back_button/fullscreen) manifest-driven across 170 routes — v7.5 (re-fix scoped to v7.6 Phase 1)
- ✓ App correctness re-fix: most-specific route matching in `adaptive_shell.dart`, central date serialization `lib/core/api/api_date.dart`, OpenAPI-driven API endpoint sweep, real testing harness — v7.6 (shipped-with-known-debt: 81 pre-existing test failures rolled into v7.7)
- ✓ Test infrastructure modernization: controller stub migration, Flutter 3.41 widget/storage mocks, symbol + API renames across 70+ mock signatures — v7.7 (executed-with-known-debt: compilation 0 errors, 94.5% tests pass, **91 runtime failures** remain — see `v7.7-MILESTONE-AUDIT.md`)

### Active

- [ ] Utilities module Flutter frontend: meters, contracts, readings, cost engine, devices, stats, dashboard widget, CSV export — v7.0 ✅ v7.2 SHIPPED
- [ ] Printing v1.1 Flutter frontend: manufacturers CRUD, field enhancements, multi-color system, locations dashboard, extra fields — v7.0 ✅ v7.3 SHIPPED
- [ ] Expenses module Flutter frontend (compliance): accounts (rename from wallets), tags, templates, exchange rates, import, receipts, statistics, explorers, MCP, format preferences — v7.4 ✅ COMPLETE
- [ ] Expenses module Flutter frontend (initial): wallets, categories, transactions, budgets, recurring rules, debts, events, CSV, bills, dashboard widget — v7.0 ⚠️ partial; path + endpoint divergences + invented endpoints must be remediated in v7.4
- [ ] App correctness re-fix: nav chrome (back button + drawer resolution bugs), central date serialization, full API endpoint sweep, real testing harness (widget + unit + live integration) — v7.6 ACTIVE
- [ ] Printing v1.3 Flutter frontend: filament/manufacturer metadata (multiColorDirection, finish, pattern, translucent, glow, externalId), atomic /use + /measure primitive with firstUsedAt/lastUsedAt, auto-archive-on-empty + weight cascade, external catalog browse+import with QR scanner, LabelPreset CRUD with qrDisplayMode mapping, 16 new WS event handlers — v7.8 ✅ SHIPPED (84/84 requirements SATISFIED per `.planning/v7.8-MILESTONE-AUDIT.md`)
- [ ] SpoolmanDB catalog sync + JSON-URL preview + multi-select bulk import (externalCatalogEnabled opt-in, 100-item cap, partial success, result dialog) — v7.8 ✅ SHIPPED (Phase G, added 2026-07-21 from backend phase-22 amendment)
- [ ] v7.7.1 Test Mocks Completion — Recommended follow-up; MockDio infrastructure + auth/platform-channel override for 60 pre-existing runtime failures — OPEN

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
| Onboarding saves draft locally first, defers backend PATCH until post-login | Original design PATCHed pre-auth and 401'd, losing the user's picks on restart | ✓ Good — v7.5.1, zero data loss, flush verified retry-safe |
| Onboarding step composition driven by `env.dart` flags/order instead of hardcoded wizard | Lets ops toggle/reorder steps without a code change | ✓ Good — v7.5.1 |
| Run `/gsd-complete-milestone` retroactively for v7.5 and v7.5.1 together on 2026-07-13 | Both had shipped (ROADMAP.md marked `[x]`, ad-hoc VERIFICATION.md reports existed) but neither had gone through the formal audit/complete/cleanup lifecycle — MILESTONES.md had no entry for either | ✓ Good, but revealed the gap — going forward, run the closeout lifecycle before starting the next milestone, not after |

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
*Last updated: 2026-07-22 — v7.8 Printing v1.3 Frontend shipped-with-known-debt (84/84 requirements SATISFIED; v7.7.1 Test Mocks Completion is recommended follow-up)*
