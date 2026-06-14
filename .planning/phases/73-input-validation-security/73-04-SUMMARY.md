---
phase: 73-input-validation-security
plan: "04"
subsystem: routing / l10n
tags: [security, deep-link, uuid, routing, l10n, SEC-20]
dependency_graph:
  requires: []
  provides: [uuid-validated-subscription-route]
  affects: [lib/core/routing/app_router.dart, lib/l10n/app_en.arb, lib/l10n/app_ar.arb]
tech_stack:
  added: []
  patterns: [UUID-regex route guard, path-parameter sanitization]
key_files:
  created: []
  modified:
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/core/routing/app_router.dart
decisions:
  - "Invalid UUID id passes empty string to SubscriptionTrackerDetailScreen (existing not-found/error state handles it — no new widget needed)"
  - "Same guard applied to nested edit route: invalid id redirects to detail error state rather than edit screen"
metrics:
  duration: ~6 minutes
  completed: "2026-06-14"
---

# Phase 73 Plan 04: Deep-Link UUID Validation (SEC-20) Summary

Secured the subscription tracker GoRouter `:id` path parameter against deep-link injection and path-traversal attacks by adding a UUID regex guard in the route builder before the ID reaches `SubscriptionTrackerDetailScreen`.

## What Was Done

### Task 1 — invalidDeepLink l10n key

Added `invalidDeepLink` to both ARB files:

- `lib/l10n/app_en.arb`: `"Invalid link — subscription ID format not recognized"` + `@invalidDeepLink` annotation
- `lib/l10n/app_ar.arb`: `"رابط غير صالح — تنسيق معرف الاشتراك غير معروف"`

### Task 2 — UUID validation in GoRouter :id route builder

Added to `lib/core/routing/app_router.dart`:

1. Top-level constant `_uuidPattern` (UUID v4 regex, case-insensitive):
   ```dart
   const _uuidPattern =
       r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$';
   ```

2. GoRoute `path: ':id'` builder now extracts `rawId`, validates with `RegExp(_uuidPattern, caseSensitive: false).hasMatch(rawId)`:
   - Valid UUID → `SubscriptionTrackerDetailScreen(subscriptionId: rawId)`
   - Invalid/empty → `SubscriptionTrackerDetailScreen(subscriptionId: '')` (triggers existing error/not-found state)

3. Nested GoRoute `path: 'edit'` applies the same guard:
   - Invalid id → `SubscriptionTrackerDetailScreen(subscriptionId: '')` instead of edit screen

## Must-Have Verification

| Must-Have | Status |
|-----------|--------|
| UUID-validated route builder for :id route in app_router.dart | DONE — `_uuidPattern` guards both `:id` and `edit` builders |
| Non-UUID id renders SubscriptionTrackerDetailScreen in error state, not crash | DONE — empty string passed, existing error state handles it |
| Valid UUID passes through unchanged | DONE — isValid branch returns rawId |
| invalidDeepLink key in both ARB files | DONE — EN (key + annotation) + AR (key) |
| flutter analyze passes on app_router.dart | DONE — 0 errors; 2 pre-existing infos on unrelated admin lines |

## Commits

| Hash | Task | Description |
|------|------|-------------|
| 32de96c | Task 1 | feat(73-04): add invalidDeepLink l10n key for UUID deep link error (SEC-20) |
| 38f7ed8 | Task 2 | feat(73-04): validate subscription :id path param against UUID regex (SEC-20) |

## Deviations from Plan

None — plan executed exactly as written.

## Threat Surface Scan

No new network endpoints, auth paths, file access patterns, or schema changes introduced. The changes narrow the attack surface by rejecting non-UUID IDs before they reach the screen layer.

## Known Stubs

None.

## Self-Check: PASSED

- `lib/l10n/app_en.arb` contains `invalidDeepLink`: confirmed (2 occurrences — key + annotation)
- `lib/l10n/app_ar.arb` contains `invalidDeepLink`: confirmed (1 occurrence)
- `lib/core/routing/app_router.dart` contains `_uuidPattern`: confirmed (3 occurrences — definition + 2 uses)
- Commits 32de96c and 38f7ed8: present in git log
