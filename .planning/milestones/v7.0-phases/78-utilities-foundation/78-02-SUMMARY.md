---
phase: 78-utilities-foundation
plan: "02"
subsystem: localization, routing, navigation
tags: [l10n, routing, navigation, utilities, gorouter]
dependency_graph:
  requires: []
  provides:
    - lib/l10n/app_en.arb (utilities keys)
    - lib/l10n/app_ar.arb (utilities keys)
    - lib/core/routing/navigation_destinations.dart (utilities destination)
    - lib/core/routing/app_router.dart (AppRoutes.utilities + GoRoute tree)
  affects:
    - lib/features/utilities/ui/ (screens resolved in Plan 04)
tech_stack:
  added: []
  patterns:
    - ARB localization with placeholder annotations
    - GoRouter nested routes with subscription redirect guard
    - HoomiNavigationDestination registration pattern
key_files:
  created: []
  modified:
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/core/routing/navigation_destinations.dart
    - lib/core/routing/app_router.dart
decisions:
  - Used Icons.electrical_services_outlined for utilities nav icon (matches plan spec)
  - Inserted utilities after subscriptionTracker in allModuleDestinations (plan order)
  - GoRoute inserted between threeDPrinting and subscriptionTracker blocks
metrics:
  duration: "~5 minutes"
  completed: "2026-06-20"
  tasks_completed: 2
  tasks_total: 2
  files_modified: 4
---

# Phase 78 Plan 02: Utilities Foundation — L10n + Navigation + Routes Summary

44 ARB localization keys added for the Utilities module (EN + AR) with GoRouter tree and navigation destination fully wired.

## Tasks Completed

| # | Task | Commit | Files |
|---|------|--------|-------|
| 1 | Add 44 utilities keys to app_en.arb + app_ar.arb | d5b41f2 | lib/l10n/app_en.arb, lib/l10n/app_ar.arb |
| 2 | Register Utilities in navigation_destinations.dart + app_router.dart | 5a73b1b | lib/core/routing/navigation_destinations.dart, lib/core/routing/app_router.dart |

## What Was Built

**Task 1 — Localization:**
- 44 utilities value keys + 3 @-annotated placeholder keys in both ARB files
- Covers: navigation titles, dashboard states (loading/error/empty), form fields, type labels, delete confirmation, detail labels, accessibility semantics
- Both files remain valid JSON; no trailing comma on last entry

**Task 2 — Routing and Navigation:**
- `HoomiNavigationDestination(id: 'utilities', ...)` added to `allModuleDestinations` with `requiresPremium: true`
- `_utilitiesModuleLabel` label builder function added
- `AppRoutes.utilities`, `utilitiesMeterCreate`, `utilitiesMeterDetail`, `utilitiesMeterEdit` constants added
- GoRoute tree at `/utilities` with premium redirect guard (same pattern as threeDPrinting/subscriptionTracker)
- 3 nested routes: `meters/create`, `meters/:id`, `meters/:id/edit`
- `/utilities` and `utilitiesMeterCreate` added to `_protectedPaths`
- 3 import statements for utilities screen files (will cause analysis errors until Plan 04 creates them — expected)

## Deviations from Plan

None — plan executed exactly as written.

## Known Stubs

None. This plan adds l10n keys and routing infrastructure only; no UI screens created.

## Threat Surface Scan

T-78-02-01 mitigated: `/utilities` GoRoute has the same `SubscriptionTier.premium` redirect guard as threeDPrinting and subscriptionTracker routes.

No new unplanned threat surface introduced.

## Self-Check: PASSED

- lib/l10n/app_en.arb — valid JSON, 51 utilities-prefixed matches (44 value + 7 @-annotation)
- lib/l10n/app_ar.arb — valid JSON, 51 utilities-prefixed matches
- lib/core/routing/navigation_destinations.dart — utilities entry present, _utilitiesModuleLabel present
- lib/core/routing/app_router.dart — AppRoutes.utilities at line 901, GoRoute at line 482, _protectedPaths entries at lines 1002-1003
- Commits d5b41f2 and 5a73b1b verified in git log
