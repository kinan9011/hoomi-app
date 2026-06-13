# Hoomi Flutter App MVP

## What This Is

Hoomi is a cross-platform Flutter home inventory app for Android, iOS, Linux, Windows, and macOS. It connects to the Hoomi Go backend REST API and supports both hosted cloud subscriptions and self-hosted purchases. It provides full web-frontend feature parity: item management with search/filter/sort/bulk-edit, location trees with floor plans, tag management, 5-tab item detail (details, maintenance, lending, activity, condition history), analytics with 7 chart types, reports (insurance/BOM/label sheets), calendar, templates, scanner with barcode lookup, 10-screen admin panel, real-time WebSocket updates, global search, notification system, collection switching, and permission-based UI gating.

Source plan: `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`

## Core Value

Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.

## Current State

**Shipped:** v4.0 Pantry Module (2026-05-21)  
**Codebase:** ~200,000+ LOC Dart (estimated post-v4.0, ~500 files) + design system + l10n  
**Tech stack:** Flutter 3.x, Riverpod (StateNotifier), GoRouter, Dio, Freezed + json_serializable, fl_chart, mobile_scanner, qr_flutter, in_app_purchase, file_picker, table_calendar  
**Architecture:** Feature-first clean architecture with `core/` for shared infrastructure and `features/` for 24+ product modules (auth, dashboard, items, locations, scanner, settings, profile, maintenance, calendar, analytics, reports, admin, notifications, search, shared-links, templates, subscriptions, food, supplies, shopping, recipes, onboarding)

## Current Milestone: v6.0 Production Hardening

**Goal:** Remediate all 56 audit findings to bring the app from development-phase quality (4.5/10) to production-ready.

**Target features:**
- Critical release blockers: WebSocket token security, release signing, HTTPS enforcement, global error handling, crash reporting
- Security hardening: token refresh, encrypted storage, network security config, R8 obfuscation, Bearer header
- Architecture & memory: event bus interface, 18× autoDispose, Dio URL-watch, RouterNotifier
- Bug fixes: WebSocket race, static IAP subscription, global 401 interceptor, forced unwraps, retry backoff
- Performance: cached images, lazy dashboard, image resize, search debounce constant
- CI/CD: GitHub Actions, dev/staging/prod flavors, release pipeline
- Testing: 7 untested features, integration & E2E tests
- Input validation & medium security: cert pinning, backup disable, password/email validation, upload validation
- Code quality & L10n: 50+ strings to ARB, magic numbers to theme, unused deps removal, typed Env
- Production features: analytics, push notifications, force-update, offline detection, CancelToken
- Accessibility: Semantics pass, text scaling, chart labels, scanner fallback
- Long-term polish: session timeout, biometric lock, SQLite encryption, login rate limit, background tasks

**Phases:** 66–77 (12 phases)  
**Requirements:** 60 (SEC-01–20, ARCH-01–05, PERF-01–04, BUG-01–05, CQ-01–06, TEST-01–03, A11Y-01–04, PROD-01–09, OPS-01–04)

## Requirements

### Validated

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

- [ ] Remediate all 56 audit findings to achieve production readiness — v6.0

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
*Last updated: 2026-06-13 after v6.0 milestone start*
