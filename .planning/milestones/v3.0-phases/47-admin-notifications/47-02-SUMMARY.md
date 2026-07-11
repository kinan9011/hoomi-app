---
phase: 47-admin-notifications
plan: 02
subsystem: api
tags: [flutter, dart, notifications, repository, dio]

# Dependency graph
requires:
  - phase: 47-01
    provides: "notification_models.dart with NotificationPreference + NotificationTrigger Freezed models"
provides:
  - "NotificationsRepository with correct POST /mark-all-read endpoint"
  - "4 new array-based prefs/triggers methods in NotificationsRepository"
  - "SettingsRepository cleaned of broken notification preference methods"
affects:
  - 47-03
  - 47-04

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "Array-decode pattern: (response.data as List).map((e) => Model.fromJson(e as Map)).toList()"
    - "Selective PUT body: only send backend-required fields (not full toJson with id/createdAt)"

key-files:
  created: []
  modified:
    - lib/features/notifications/data/notifications_repository.dart
    - lib/features/settings/data/settings_repository.dart

key-decisions:
  - "markAllRead changed from PUT /read-all to POST /mark-all-read (backend endpoint mismatch)"
  - "fetchPreferencesList / fetchTriggers decode response.data as List<dynamic>, not Map"
  - "updatePreferencesList body only includes 4 fields (eventTopic, enabled, externalEnabled, inAppEnabled) — not full toJson"
  - "updateTriggers body only includes 3 fields (eventTopic, notifierId, enabled) — not full toJson"
  - "SettingsRepository notification_models.dart import removed entirely; no other classes from that file were used"

patterns-established:
  - "Notification prefs/triggers live exclusively in NotificationsRepository (not SettingsRepository)"

requirements-completed:
  - NOTIF-01
  - NOTIF-02

# Metrics
duration: 15min
completed: 2026-05-20
---

# Phase 47 Plan 02: Repository Cleanup Summary

**Fixed markAllRead endpoint (PUT→POST, /read-all→/mark-all-read) and replaced broken 2-method notification prefs API with 4 correct array-based methods in NotificationsRepository; removed both broken methods from SettingsRepository**

## Performance

- **Duration:** ~15 min
- **Started:** 2026-05-20T00:00:00Z
- **Completed:** 2026-05-20T00:15:00Z
- **Tasks:** 2
- **Files modified:** 2

## Accomplishments
- Fixed critical `markAllRead` bug: was calling PUT /api/v1/notifications/read-all (wrong verb + wrong path); now calls POST /api/v1/notifications/mark-all-read
- Added 4 new repository methods with correct array decoding: `fetchPreferencesList`, `updatePreferencesList`, `fetchTriggers`, `updateTriggers`
- Removed 2 broken methods (`fetchNotificationPreferences`, `updateNotificationPreferences`) from both NotificationsRepository and SettingsRepository; removed unused import from SettingsRepository

## Task Commits

Each task was committed atomically:

1. **Task 1: Fix markAllRead + remove old pref methods + add 4 new methods** - `53d8f63` (feat)
2. **Task 2: Remove notification pref methods from SettingsRepository** - `e24336f` (feat)

**Plan metadata:** (docs commit — see final commit)

## Files Created/Modified
- `lib/features/notifications/data/notifications_repository.dart` - Fixed markAllRead; removed old 2-method prefs API; added fetchPreferencesList, updatePreferencesList, fetchTriggers, updateTriggers
- `lib/features/settings/data/settings_repository.dart` - Removed fetchNotificationPreferences, updateNotificationPreferences, and notification_models.dart import

## Decisions Made
- Selective PUT body fields: only send what backend expects in the In schema (not full Freezed toJson which includes id/createdAt that backend rejects or ignores)
- `_dio.get<dynamic>` used for array-returning endpoints (not `<Map<String, dynamic>>`) to avoid Dio type mismatch on JSON array root

## Deviations from Plan

None - plan executed exactly as written.

## Issues Encountered

Pre-existing compile errors in `notification_preferences_controller.dart` and `notification_preferences_screen.dart` referencing the removed `NotificationPreferences` class (removed by Plan 47-01). These are out-of-scope for this plan — they will be addressed in Plan 47-03 (notification preferences controller rebuild) and Plan 47-04 (notification preferences screen rebuild).

Flutter analyze on the two target repository files: 0 errors, 0 warnings (3 info-level style lints in unrelated SettingsRepository code that pre-existed).

## User Setup Required
None - no external service configuration required.

## Next Phase Readiness
- NotificationsRepository has all 4 methods Plans 47-03 and 47-04 need
- SettingsRepository no longer references old notification prefs
- Plans 47-03/47-04 must fix the controller and screen that still reference the deleted `NotificationPreferences` class

---
*Phase: 47-admin-notifications*
*Completed: 2026-05-20*
