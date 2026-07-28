# Hoomi Flutter App MVP

## What This Is

Hoomi is a cross-platform Flutter home inventory app for Android, iOS, Linux, Windows, and macOS. It connects to the Hoomi Go backend REST API and supports both hosted cloud subscriptions and self-hosted purchases. It provides full web-frontend feature parity: item management with search/filter/sort/bulk-edit, location trees with floor plans, tag management, 5-tab item detail (details, maintenance, lending, activity, condition history), analytics with 7 chart types, reports (insurance/BOM/label sheets), calendar, templates, scanner with barcode lookup, 10-screen admin panel, real-time WebSocket updates, global search, notification system, collection switching, and permission-based UI gating. v7.0 adds Flutter frontends for the Utilities module (meter tracking, cost engine, HomeAssistant ingestion) and Expenses module (wallets, budgets, transactions, debts, recurring rules, CSV), plus printing v1.1 updates (manufacturers, multi-color system, extra fields, locations dashboard).

Source plan: `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`

## Core Value

Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.

## Current State

**Shipped:** v8.0 Offline Mode + Sync (2026-07-25) — 8 phases, 46/46 requirements verified
**Open debt (carried):** v7.7.1 Test Mocks Completion (60 pre-existing runtime failures, MockDio infrastructure + auth/platform-channel override)
**HUMAN-NEEDED:** Live backend round-trip (CI cannot exercise `hoomi-backend.kinan.me`), camera E2E (`mobile_scanner` needs device), deep-link device test (`web+hoomi` scheme needs platform build)

## Current Milestone: v8.1 Expenses v2.3 Alignment — IN PROGRESS 2026-07-28

**Goal:** Bring hoomi_app's Expenses module into full compliance with the Hoomi-Modules/expenses v2.3 backend contract — async file imports, merchant clustering, envelope budgeting, and breaking changes (parens, signed duplicate-check, soft archive, fiscalYearStart).

**Target features:**
- **Async file imports** — replace synchronous `/import/confirm` with poll-based `/import/jobs/{id}` (202 + job_id, exponential-backoff polling, retry, progress UI)
- **Merchant clustering** — accept/reject review UI for `MerchantCluster`; surface `NormalizationRule` list
- **Envelope budgeting** — full CRUD over `/envelopes` (goal/expense, cadence, funding schedule) plus forecast (`/forecast`) and funding-events timeline (`/funding-events`)
- **Bug fixes & behavior changes** — emit `parens` (not `parentheses`) for negative format; signed duplicate-check; idempotent soft-archive envelope delete; pass `fiscalYearStart` to `/statistics/monthly`
- **DTO additions** — `ImportJobStatus`, `MerchantCluster`, `NormalizationRule`, `Envelope`, `EnvelopeForecast`, `FundingEvent`

**Source contract:** `/home/kinan/Other/Develope/Hoomi-Modules/expenses/docs/FLUTTER_HANDOFF_v2.3.md` (Shipped: 2026-07-27, 4/4 phases verified).

**Architecture decisions:**
- Keep `/api/v1/expenses/...` basepath everywhere (existing gateway strips `/api/v1`); no edits to existing path strings.
- TDD RED baseline as Phase 0; 4 feature phases mirror the backend's 22/23/24 + 21.
- 15 new endpoints, ~28 new files (mostly tests + 4 new screens + 5 new controllers + DTOs), ~9 modified files.

## Previous Milestone: v8.0 Offline Mode + Sync — SHIPPED 2026-07-25

**Goal:** Make hoomi_app fully usable offline — browse, search, create, edit, delete across all 29 feature modules — and sync bidirectionally with the cloud backend on reconnect.

**Achieved:**
- Persistent local datastore (Drift) with `lib/core/offline/` namespace, group-scoped from first migration
- Cache-aware `Cached{Feature}Repository` decorator pattern across 8 modules (items, locations, tags, food, supplies, shopping, expenses, dashboard/reports) — Tier 1 rollout
- Tier 2 write+sync on maintenance, calendar, recipes, templates using the items-pilot pattern
- Client-generated namespaced IDs (uuid) for offline creates; durable outbox with idempotency keys, group/session snapshot at enqueue, FIFO replay
- Sync engine: push-before-pull, bounded exponential backoff (`computeBackoff`), single-flight `_flushLock`, auth-aware 401/403 swallow
- Conflict resolution: LWW + visible marker, distinct delete-vs-edit handling, additive-merge for physical counters
- Resumable attachment upload pipeline: separate Drift table, independent of JSON outbox, persisted file-level progress (chunk/range not supported by backend)
- App-wide 4-state NetworkBanner (offlineViewingCache / offlinePendingChanges / syncing / syncError) with single-flight retry; offline search/filter/sort parity in cached repos; SyncDiagnosticsScreen
- WorkManager sync-pull task extended with `runAttachmentResume` honoring force-offline override
- Developer-only force-offline toggle in non-release Settings
- Backend capability audit (idempotency, client IDs, delta cursors, tombstones, version fields) with documented fallbacks

**Verification:** All 8 phases have VERIFICATION.md reports; milestone audit at `.planning/v8.0-MILESTONE-AUDIT.md` (status: passed); see [v8.0-ROADMAP.md](milestones/v8.0-ROADMAP.md) for full phase goals and decisions.

## Next Milestone: TBD

**Recommended-but-unscheduled follow-ups:**
- **v7.7.1 Test Mocks Completion** — 60 pre-existing runtime failures; MockDio infrastructure + auth/platform-channel override
- **v8.x Polish** — backend chunk/range upload support (currently file-level retry); `profile`/`settings`/`preferences` offline edits; scanner barcode-lookup queuing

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
- [x] Offline mode + bidirectional sync across all 29 feature modules: local datastore, cache-aware repos, client IDs, outbox, sync engine, conflict resolution, offline UX, attachment pipeline, diagnostics — v8.0 ✅ SHIPPED (46/46 requirements SATISFIED per `.planning/v8.0-MILESTONE-AUDIT.md`)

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
| v8.0 closeout: 8/8 phases with VERIFICATION.md, 46/46 requirements, milestone audit passed, archive + tag produced | Verified before formal completion so no retro-closeout needed | ✓ Good — lifecycle honored |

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
*Last updated: 2026-07-25 — v8.0 Offline Mode + Sync milestone shipped*
