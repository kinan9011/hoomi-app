# Hoomi Flutter App MVP

## What This Is

Hoomi is a cross-platform Flutter home inventory app for Android, iOS, Linux, Windows, and macOS. The MVP connects to the Hoomi Go backend REST API and supports both hosted cloud subscriptions and self-hosted purchases. It gives households a practical way to catalog items, locations, tags, photos, values, maintenance signals, and barcode/QR lookup flows from one app.

Source plan: `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`

## Core Value

Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.

## Requirements

### Validated

(None yet - ship to validate)

### Active

- [ ] Rebuild the Flutter app around a feature-first clean architecture with shared `core/` infrastructure.
- [ ] Implement a design-system foundation that follows the provided Hoomi design references.
- [ ] Connect to the Hoomi Go backend through Dio with authentication, typed errors, and repository patterns.
- [ ] Provide full email/password authentication, registration, 2FA verification UI, session persistence, and logout.
- [ ] Provide adaptive navigation across phone, tablet, and desktop with five primary tabs and a module drawer.
- [ ] Implement dashboard statistics, recent items, and maintenance alerts.
- [ ] Implement inventory list/search/filter/sort/pagination and bulk-selection workflows.
- [ ] Implement locations and tags, including location tree CRUD and tag management.
- [ ] Implement item detail, create/edit forms, photos, attachments, and deletion.
- [ ] Implement profile and settings, including appearance, language, server URL, and about views.
- [ ] Implement subscription/payment flows for native mobile purchases, desktop Stripe checkout, self-host unlock, restore, and feature gating.
- [ ] Implement barcode/QR scanning, scan-to-find, scan-to-add, and QR label generation.
- [ ] Keep localization in English and Arabic and expand it as features are added.
- [ ] Verify each phase with code generation, `flutter analyze --no-fatal-infos`, and a Linux smoke run when feasible.

### Out of Scope

- Backend implementation changes - the MVP consumes the existing Go backend API.
- Generated OpenAPI/path package dependency - the plan explicitly removes `packages/hoomi_api/` in favor of hand-crafted repositories.
- Real-time collaboration or live sync - not included in the source MVP plan.
- Web-first product strategy - supported platforms are mobile and desktop; web is not part of the stated MVP target.
- Advanced analytics beyond the initial dashboard/charts - defer until core inventory workflows are reliable.

## Context

The source plan is an implementation plan, not a vague product brief. It defines a Flutter 3.x app using Riverpod code generation, GoRouter, Dio, Drift, freezed/json_serializable, secure storage, in_app_purchase, mobile_scanner, fl_chart, qr_flutter, google_fonts, and supporting UI utilities.

Design references live at `/home/kinan/Other/Develope/Design/hoomi app/project/` and include `tokens.jsx`, `screens-auth.jsx`, `screens-modules.jsx`, `screens-more.jsx`, and `ui.jsx`.

Backend references live at `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/`; routes are in `app/api/routes_*.go`, with v1 handlers under `app/api/handlers/v1/`.

The plan says to keep `pubspec.yaml`, `analysis_options.yaml`, platform directories, existing theme pieces, `lib/src/env.dart`, `lib/src/services/secure_storage_provider.dart`, `l10n.yaml`, ARB files, and assets. It says to remove old generated API/features/routing/services/planning/conductor/tools/configs during Phase 1 execution.

## Constraints

- **Tech stack**: Flutter 3.x, Riverpod codegen, GoRouter, Dio, Drift, freezed/json_serializable, secure storage, in_app_purchase, mobile_scanner, fl_chart, qr_flutter, google_fonts - chosen by the MVP plan.
- **Architecture**: Feature-first clean architecture with `core/` for shared infrastructure and `features/` for product modules.
- **Backend dependency**: The app must match the existing Hoomi Go backend REST API.
- **Design dependency**: UI should be informed by the existing Hoomi design reference files.
- **Platforms**: Android, iOS, Linux, Windows, and macOS are in scope.
- **Payments**: Mobile uses native stores; desktop uses Stripe checkout through `url_launcher`.
- **Verification**: Each phase should run generation, analysis, and a smoke run where practical.

## Key Decisions

| Decision | Rationale | Outcome |
|----------|-----------|---------|
| Reinitialize GSD planning from the MVP implementation plan | The previous `.planning` state described a partially completed older roadmap and conflicted with the requested new MVP plan | Pending |
| Preserve old `.planning` state as `.planning.backup-20260508-224335` | The previous planning tree had uncommitted edits and should remain recoverable | Pending |
| Use feature-first clean architecture | Matches the source plan and gives each feature clear ownership | Pending |
| Replace generated `hoomi_api` package with hand-crafted Dio repositories | Matches the source plan and reduces dependency on stale generated client code | Pending |
| Carry forward fine-grained, quality-focused GSD config | The existing config already preferred detailed phases, research, plan checks, verification, UI review, and code review | Pending |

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
2. Core Value check - still the right priority?
3. Audit Out of Scope - reasons still valid?
4. Update Context with current state.

---
*Last updated: 2026-05-08 after reinitialization from MVP implementation plan*
