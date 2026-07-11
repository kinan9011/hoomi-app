---
phase: 49-shared-pantry-infrastructure
plan: "02"
subsystem: core-infrastructure
tags: [websocket, routing, l10n, freezed, go_router]
dependency_graph:
  requires: []
  provides: [WsEvent pantry variants, pantry GoRoute stubs, pantry l10n keys]
  affects: [lib/core/websocket, lib/core/routing, lib/l10n]
tech_stack:
  added: []
  patterns: [Freezed union extension, GoRoute sub-route nesting, ARB l10n]
key_files:
  created: []
  modified:
    - lib/core/websocket/websocket_event.dart
    - lib/core/websocket/websocket_event.freezed.dart
    - lib/core/websocket/websocket_event.g.dart
    - lib/core/routing/app_router.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
decisions:
  - "Sub-route :id conflicts avoided by ordering 'new', 'categories', 'meal-plan', 'tags' before :id catchall in GoRoute.routes lists"
  - "No-payload factory constructors chosen for all 4 pantry variants (consistent with locationMutated / tagMutated pattern)"
  - "mealPlan route placed under /recipes/meal-plan per plan spec"
metrics:
  duration: "~10 minutes"
  completed: "2026-05-20T22:37:14Z"
  tasks_completed: 3
  tasks_total: 3
  files_modified: 9
---

# Phase 49 Plan 02: WsEvent extensions + GoRouter routes + l10n keys Summary

Extended WsEvent Freezed union with 4 no-payload pantry mutation variants, registered nested GoRoute
stubs for /pantry, /shopping, /recipes sub-paths with AppRoutes constants, and added 48 l10n keys
for food/supplies/shopping/recipes+mealplan domains to both English and Arabic ARB files.

## Tasks Completed

| Task | Name | Commit | Key Files |
|------|------|--------|-----------|
| 1 | Add 4 pantry WsEvent variants and regenerate Freezed code | b9660c9 | websocket_event.dart, .freezed.dart, .g.dart |
| 2 | Register pantry sub-routes in GoRouter and add AppRoutes constants | 3d3197c | app_router.dart |
| 3 | Add base l10n keys for all 4 pantry domains | f2866f1 | app_en.arb, app_ar.arb, app_localizations*.dart |

## Verification

- `dart analyze lib/core/websocket/websocket_event.dart lib/core/routing/app_router.dart`: 0 errors (2 pre-existing info warnings on admin route builders)
- WsEvent has exactly 11 factory constructors (7 existing + 4 new pantry variants)
- AppRoutes has 15 new constants + 8 helper methods for pantry domains
- pantry/shopping/recipes GoRoute blocks have nested sub-routes with placeholder builders
- `_isProtectedPath` covers `/pantry/*`, `/shopping/*`, `/recipes/*` via startsWith checks
- Both ARB files have all 4 pantry domain key groups (48 keys each)
- `flutter gen-l10n` completed — app_localizations.dart regenerated with new keys

## Deviations from Plan

None — plan executed exactly as written.

## Known Stubs

The GoRoute builders for all pantry sub-routes return `FeaturePlaceholderView` via `_buildPlaceholderScreen`. This is intentional — Phase 50–61 will replace stubs with real screens.

## Threat Flags

None found. New GoRoute stubs expose no data (FeaturePlaceholderView only). Auth redirect guard covers all new paths via updated `_protectedPaths` set and `_isProtectedPath` startsWith checks.

## Self-Check: PASSED

- lib/core/websocket/websocket_event.dart: FOUND
- lib/core/routing/app_router.dart: FOUND
- lib/l10n/app_en.arb: FOUND
- lib/l10n/app_ar.arb: FOUND
- Commit b9660c9: FOUND
- Commit 3d3197c: FOUND
- Commit f2866f1: FOUND
