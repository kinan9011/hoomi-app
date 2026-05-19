# Hoomi Flutter App MVP

## What This Is

Hoomi is a cross-platform Flutter home inventory app for Android, iOS, Linux, Windows, and macOS. It connects to the Hoomi Go backend REST API and supports both hosted cloud subscriptions and self-hosted purchases. It provides full web-frontend feature parity: item management with search/filter/sort/bulk-edit, location trees with floor plans, tag management, 5-tab item detail (details, maintenance, lending, activity, condition history), analytics with 7 chart types, reports (insurance/BOM/label sheets), calendar, templates, scanner with barcode lookup, 10-screen admin panel, real-time WebSocket updates, global search, notification system, collection switching, and permission-based UI gating.

Source plan: `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`

## Core Value

Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.

## Current State

**Shipped:** v1.0 MVP (2026-05-17)
**Codebase:** 89,086 LOC Dart (312 files) + 16,364 LOC tests
**Tech stack:** Flutter 3.x, Riverpod (StateNotifier), GoRouter, Dio, Freezed + json_serializable, fl_chart, mobile_scanner, qr_flutter, in_app_purchase, file_picker, table_calendar
**Architecture:** Feature-first clean architecture with `core/` for shared infrastructure and `features/` for 14 product modules (auth, dashboard, items, locations, scanner, settings, profile, maintenance, calendar, analytics, reports, admin, notifications, search)

## Current Milestone: v3.0 Complete Web Frontend Parity

**Goal:** Systematically compare every web frontend page, component, behavior, and option against the Flutter app — then implement every gap found — achieving 100% functional parity with the Nuxt/Vue web frontend.

**Target features:**
- Auth & Public — verify all auth flows, field validations, error states, edge cases
- Item Detail — add missing Move History tab, verify all field sections (attachments grouping, purchase/warranty/insurance/sold, subitems, QR card) and header actions (duplicate-with-options, save-as-template, label maker)
- Items List — verify all filter/sort options (#assetId search, custom fields, negate tags, archived, only-with/without-photo, order-by), bulk actions, per-item actions (export CSV/JSON, save-as-template)
- Locations & Tags — verify location detail and tag detail completeness, floor plan feature
- Templates — verify list completeness + implement missing template detail screen (/template/:id)
- Reports & Tools — verify label generator, bill of materials, insurance report, all data-action tools
- Shared Links — implement missing shared item viewer (/shared/:token), verify shares management
- Settings — verify all settings screens, implement missing notification log screen
- Account & Profile — verify all options match web (profile, security, appearance, notifications, API keys)
- Admin — verify all admin screens, implement missing support-links screen
- Notifications, Calendar, Maintenance, Analytics — verify each feature's completeness vs web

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

- [ ] Complete Web Frontend Parity: systematically audit and implement all missing/incorrect features vs Nuxt web frontend — v3.0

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
*Last updated: 2026-05-20 after v3.0 milestone start*
