---
phase: 30
plan: "09"
subsystem: shell-routing-permissions
tags: [integration, routing, shell, permissions, notifications, api-keys]
dependency_graph:
  requires: ["30-07", "30-08", "30-04", "30-03"]
  provides: ["shell-bell", "collection-switcher", "api-keys-route", "permission-gating"]
  affects: ["adaptive_shell", "app_router", "settings_screen", "item_detail", "members", "invites", "roles"]
tech_stack:
  added: []
  patterns: ["WidgetsBindingObserver app-resume polling", "nullable callbacks for permission gating", "canManage prop drilling"]
key_files:
  created:
    - lib/features/shell/widgets/notification_bell.dart
    - lib/features/shell/widgets/collection_switcher.dart
    - lib/features/shell/widgets/group_switcher_sheet.dart
  modified:
    - lib/core/routing/adaptive_shell.dart
    - lib/core/routing/app_router.dart
    - lib/features/settings/ui/settings_screen.dart
    - lib/features/items/ui/item_detail_screen.dart
    - lib/features/items/ui/widgets/item_detail_header.dart
    - lib/features/items/ui/widgets/tabs/details_tab_view.dart
    - lib/features/settings/ui/members_screen.dart
    - lib/features/settings/ui/invites_screen.dart
    - lib/features/settings/ui/roles_screen.dart
    - lib/features/settings/ui/widgets/member_list_tile.dart
    - lib/features/settings/ui/widgets/role_list_tile.dart
    - test/core/routing/notifications_route_test.dart
    - test/core/routing/api_keys_route_test.dart
decisions:
  - "Converted AdaptiveShell from ConsumerWidget to ConsumerStatefulWidget to support WidgetsBindingObserver mixin"
  - "Made ItemDetailHeader onEdit/onDelete nullable to enable permission-based hiding"
  - "Added canManage/canWrite prop drilling to child tiles for permission gating"
  - "Route test stubs updated from RED to GREEN with correct /api-keys path (not /settings/api-keys)"
metrics:
  duration: "10m"
  completed: "2026-05-17T12:15:00Z"
  tasks_completed: 3
  tasks_total: 3
  files_created: 3
  files_modified: 13
  tests_passed: 17
  tests_failed: 0
---

# Phase 30 Plan 09: Shell Wiring, Router, Permission Gating Summary

Notification bell with unread badge + collection switcher in AdaptiveShell, real routes replacing placeholders, app-resume unread count polling, API Keys settings tile, and permission-based UI gating on four CRUD screens.

## Task Results

| Task | Name | Commit | Status |
|------|------|--------|--------|
| 1 | Notification bell + collection switcher + app-resume observer | bd1af08 | Done |
| 2 | Wire router + settings tile + tests GREEN | 4fd6aa9 | Done |
| 3 | Permission gating on CRUD screens | 9fc2724 | Done |

## Verification Results

- 17/17 Phase 30 tests pass GREEN
- `flutter analyze --no-fatal-infos` 0 errors on all plan files
- NotificationBell appears in all 3 AdaptiveShell layout arms (compact/medium/expanded)
- WidgetsBindingObserver calls fetchUnreadCount() on app resume
- /notifications renders real NotificationsScreen (placeholder replaced)
- /notifications/preferences sub-route wired
- /api-keys is top-level protected GoRoute (AppRoutes.apiKeys = '/api-keys' in _protectedPaths)
- API Keys tile in SettingsScreen navigates to /api-keys
- item_detail_screen hides edit/delete/popup-menu when user lacks items:write
- members_screen hides remove/role-change when user lacks members:manage
- invites_screen hides create-invite FAB when user lacks members:manage
- roles_screen hides create/edit/delete when user lacks roles:manage

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Route test stubs assumed wrong path**
- **Found during:** Task 2
- **Issue:** api_keys_route_test.dart and notifications_route_test.dart were RED stubs expecting `/settings/api-keys` and had intentional `expect(false, isTrue)` assertions
- **Fix:** Updated to GREEN tests verifying correct `/api-keys` top-level path per CONTEXT.md locked decision
- **Files modified:** test/core/routing/api_keys_route_test.dart, test/core/routing/notifications_route_test.dart
- **Commit:** 4fd6aa9

**2. [Rule 2 - Missing critical functionality] ItemDetailHeader edit/delete not gatable**
- **Found during:** Task 3
- **Issue:** ItemDetailHeader required non-null onEdit/onDelete callbacks; edit/delete buttons in DetailsTabView couldn't be hidden via permission check
- **Fix:** Made onEdit/onDelete nullable in ItemDetailHeader, added canWrite parameter to DetailsTabView, conditionally pass null when user lacks items:write
- **Files modified:** lib/features/items/ui/widgets/item_detail_header.dart, lib/features/items/ui/widgets/tabs/details_tab_view.dart
- **Commit:** 9fc2724

## Known Stubs

None. All features are fully wired with live data sources.
