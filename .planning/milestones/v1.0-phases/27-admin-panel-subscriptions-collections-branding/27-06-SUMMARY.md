---
phase: "27"
plan: "06"
subsystem: admin-subscriptions-ui
tags: [flutter, riverpod, admin, ui, tabs, dialog, bulk-assign]
dependency_graph:
  requires: ["27-04", "27-05"]
  provides: [AdminSubscriptionsScreen, TierListTile, UserTierListTile, _TierDialog]
  affects: []
tech_stack:
  added: []
  patterns:
    - ConsumerStatefulWidget + TickerProviderStateMixin for TabController
    - AnimatedContainer sliding bulk action bar
    - Private StatefulWidget _TierDialog with JSON validation (try/catch)
    - DropdownButton value guard for T-27-06-03 mitigation
key_files:
  created:
    - lib/features/admin/ui/admin_subscriptions_screen.dart
    - lib/features/admin/ui/widgets/tier_list_tile.dart
    - lib/features/admin/ui/widgets/user_tier_list_tile.dart
  modified: []
decisions:
  - "UserTierListTile uses DropdownButton with explicit null value when tierId not in tiers list (T-27-06-03 guard)"
  - "_TierDialog wraps jsonDecode in try/catch with field-level error message (T-27-06-01 mitigation)"
  - "Bulk bar Apply button disabled when no tierId selected (UX safety)"
metrics:
  duration: "~20 minutes"
  completed: "2026-05-17"
  tasks_completed: 2
  tasks_total: 2
  files_created: 3
  files_modified: 0
---

# Phase 27 Plan 06: AdminSubscriptionsScreen + TierListTile + UserTierListTile Summary

AdminSubscriptionsScreen (ConsumerStatefulWidget) with DefaultTabController (2 tabs: Tiers / Users), FAB visible only on Tiers tab, private _TierDialog with JSON limits validation, and AnimatedContainer bulk-assign action bar.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Build TierListTile + UserTierListTile widgets | fdfd3ee | tier_list_tile.dart, user_tier_list_tile.dart |
| 2 | Build AdminSubscriptionsScreen + _TierDialog + bulk action bar | 4f4cf25 | admin_subscriptions_screen.dart |

## Verification

- `flutter analyze lib/features/admin/ui/admin_subscriptions_screen.dart --no-fatal-infos` → No issues found
- `flutter analyze lib/features/admin/ui/widgets/ --no-fatal-infos` → No issues found
- `flutter test test/features/admin/ --no-pub` → 28 GREEN, 1 pre-existing failure (REPO27-01 mock type error, unrelated to this plan)

## Deviations from Plan

None — plan executed exactly as written.

## Known Stubs

None — all data flows are wired to existing controllers (subscriptionTiersControllerProvider, userSubscriptionsControllerProvider).

## Threat Flags

No new security surface beyond what was declared in the plan's threat model.

## Self-Check: PASSED

- [x] lib/features/admin/ui/widgets/tier_list_tile.dart exists
- [x] lib/features/admin/ui/widgets/user_tier_list_tile.dart exists
- [x] lib/features/admin/ui/admin_subscriptions_screen.dart exists
- [x] Commit fdfd3ee exists (Task 1)
- [x] Commit 4f4cf25 exists (Task 2)
