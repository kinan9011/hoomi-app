---
phase: 30-cross-cutting-notifications-collections-permissions
plan: "03"
subsystem: api, auth
tags: [dio, riverpod, dart-extension, notifications, permissions]

requires:
  - phase: 30-01
    provides: "Freezed models (AppNotification, NotificationPreferences, PaginatedNotifications)"
provides:
  - "NotificationsRepository with 6 Dio endpoint methods + _guard() + provider"
  - "AuthUserPermissions extension with can() and canAny() on AuthUser"
affects: [30-05, 30-06, 30-07]

tech-stack:
  added: []
  patterns: ["Repository _guard() pattern reused from SettingsRepository", "Pure Dart extension on freezed model"]

key-files:
  created: []
  modified:
    - lib/features/notifications/data/notifications_repository.dart
    - lib/core/permissions/auth_user_permissions.dart

key-decisions:
  - "Used PUT for mark-all-read endpoint per RESEARCH.md (not POST per CONTEXT.md)"
  - "PaginatedNotifications.fromJson for pagination (freezed class, not typedef)"

patterns-established:
  - "Permission gating via extension method: user.can('resource:action')"

requirements-completed: [NOT-01, NOT-02, NOT-03, NOT-04, NOT-05, PERM-01, PERM-02]

duration: 3min
completed: 2026-05-17
---

# Phase 30 Plan 03: Notifications Repository + Permission Extension Summary

**Full NotificationsRepository with 6 Dio endpoints and AuthUserPermissions extension with can/canAny for UI gating**

## Performance

- **Duration:** 3 min
- **Started:** 2026-05-17T11:42:38Z
- **Completed:** 2026-05-17T11:45:45Z
- **Tasks:** 2
- **Files modified:** 2

## Accomplishments
- NotificationsRepository fully implemented with fetchNotifications, fetchUnreadCount, deleteNotification, markAllRead, fetchNotificationPreferences, updateNotificationPreferences
- AuthUserPermissions extension provides can() and canAny() with real permissions.contains() logic
- PERM-01 and PERM-02 tests pass GREEN
- Zero flutter analyze errors, zero UnimplementedError references

## Task Commits

Each task was committed atomically:

1. **Task 1: Implement notifications_repository.dart** - `aff71ab` (feat)
2. **Task 2: Implement auth_user_permissions.dart + PERM tests GREEN** - `1f98a3a` (feat)

## Files Created/Modified
- `lib/features/notifications/data/notifications_repository.dart` - Full Dio-based repository with 6 API methods, _guard() error handling, provider declaration
- `lib/core/permissions/auth_user_permissions.dart` - Dart extension on AuthUser with can/canAny permission checks

## Decisions Made
- Used PUT `/api/v1/notifications/read-all` for mark-all-read (RESEARCH.md is more specific than CONTEXT.md's POST)
- Used `PaginatedNotifications.fromJson()` directly since it's a @freezed class (not a typedef)

## Deviations from Plan

None - plan executed exactly as written.

## Issues Encountered
None

## User Setup Required
None - no external service configuration required.

## Next Phase Readiness
- NotificationsRepository ready for Wave 3 NotificationsController (30-05)
- AuthUserPermissions extension ready for Wave 5 UI gating (30-07)
- Both files pass flutter analyze with 0 errors

---
*Phase: 30-cross-cutting-notifications-collections-permissions*
*Completed: 2026-05-17*
