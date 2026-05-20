---
phase: 47-admin-notifications
plan: 01
subsystem: api
tags: [freezed, json_serializable, dart, models, notifications, admin]

# Dependency graph
requires:
  - phase: 46-settings-account
    provides: existing admin_models.dart and notification_models.dart patterns
provides:
  - SupportLink and HelpLinks Freezed models in admin_models.dart
  - BrandingSettings updated with supportLinks and helpLinks fields
  - NotificationPreference and NotificationTrigger Freezed models in notification_models.dart
  - AppNotification.type fixed to deserialize from eventTopic JSON key
  - Old NotificationPreferences (3-bool global model) removed
  - Regenerated .freezed.dart and .g.dart for both model files
affects:
  - 47-02: repositories use new notification models
  - 47-03: admin support links controller uses SupportLink/HelpLinks
  - 47-04: notification preferences controller uses NotificationPreference/NotificationTrigger
  - 47-05: notification list UI uses AppNotification.type for filtering

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "@JsonKey(name: ...) to remap backend snake_case/camelCase differences"
    - "@Default([]) List<T> for omitempty JSON arrays (absent key = empty list)"
    - "HelpLinks? nullable — zero-value object treated as not configured"

key-files:
  created: []
  modified:
    - lib/features/admin/models/admin_models.dart
    - lib/features/admin/models/admin_models.freezed.dart
    - lib/features/admin/models/admin_models.g.dart
    - lib/features/notifications/models/notification_models.dart
    - lib/features/notifications/models/notification_models.freezed.dart
    - lib/features/notifications/models/notification_models.g.dart

key-decisions:
  - "supportLinks uses @Default([]) not nullable — backend uses omitempty so absent key must default to empty list"
  - "helpLinks is HelpLinks? nullable — a zero-value HelpLinks (all empty strings) signals not configured"
  - "AppNotification.type maps to eventTopic JSON key via @JsonKey — critical fix for NOTIF-01 type filter"
  - "NotificationPreferences (3-bool global model) removed entirely; replaced by per-topic NotificationPreference array"
  - "NotificationTrigger.notifierId is String (UUID serializes as string from backend)"

patterns-established:
  - "Per-topic notification preferences: List<NotificationPreference> instead of flat bool fields"
  - "Per-notifier trigger matrix: List<NotificationTrigger> with eventTopic + notifierId + enabled"

requirements-completed: [ADMIN-01, NOTIF-01, NOTIF-02]

# Metrics
duration: 12min
completed: 2026-05-20
---

# Phase 47 Plan 01: Models Foundation Summary

**Freezed models for SupportLink/HelpLinks (admin branding) and NotificationPreference/NotificationTrigger (per-topic prefs), with AppNotification.type deserialization bug fixed via @JsonKey(name: 'eventTopic')**

## Performance

- **Duration:** 12 min
- **Started:** 2026-05-20T00:00:00Z
- **Completed:** 2026-05-20T00:12:00Z
- **Tasks:** 3
- **Files modified:** 6

## Accomplishments

- Added SupportLink and HelpLinks Freezed models to admin_models.dart; updated BrandingSettings with supportLinks (@Default([])) and helpLinks (nullable) fields
- Fixed critical AppNotification.type deserialization bug (JSON key "eventTopic" was not mapped, making all type values null and breaking the notification filter)
- Removed the wrong NotificationPreferences class (3 global bools); added correct per-topic NotificationPreference and NotificationTrigger Freezed models
- Ran build_runner successfully (exits 0, 899 outputs); flutter analyze on model directories returns no issues

## Task Commits

1. **Task 1: Add SupportLink + HelpLinks models and update BrandingSettings** - `bd6c51c` (feat)
2. **Task 2: Rebuild notification_models.dart** - `84b4555` (feat)
3. **Task 3: Run build_runner to regenerate generated files** - `e9e1e73` (chore)

## Files Created/Modified

- `lib/features/admin/models/admin_models.dart` - Added SupportLink, HelpLinks classes; added supportLinks and helpLinks to BrandingSettings
- `lib/features/admin/models/admin_models.freezed.dart` - Regenerated (SupportLink + HelpLinks support)
- `lib/features/admin/models/admin_models.g.dart` - Regenerated (fromJson/toJson for new classes)
- `lib/features/notifications/models/notification_models.dart` - Fixed AppNotification.type @JsonKey; removed NotificationPreferences; added NotificationPreference + NotificationTrigger
- `lib/features/notifications/models/notification_models.freezed.dart` - Regenerated
- `lib/features/notifications/models/notification_models.g.dart` - Regenerated

## Decisions Made

- supportLinks uses @Default([]) (not nullable) because backend uses omitempty — absent key must deserialize to empty list, not null
- helpLinks is HelpLinks? nullable — all-empty HelpLinks means "not configured", nullable models that distinction cleanly
- AppNotification.type JSON key fix is critical for NOTIF-01 (type filter was silently broken — all values were null before this fix)
- Old NotificationPreferences removed without replacement stub — Plan 47-02 will update consuming files (settings_repository, notifications_repository)

## Deviations from Plan

None - plan executed exactly as written. build_runner succeeded on first attempt; no blocking import errors encountered.

## Issues Encountered

Several files reference the removed NotificationPreferences class (settings_repository.dart, notifications_repository.dart, notification_preferences_controller.dart, notification_preferences_screen.dart). These are consuming files that Plan 47-02 owns — they do not block build_runner code generation. No temporary comments were needed.

## Known Stubs

None — this plan adds model definitions only. No UI stubs or placeholder data.

## Threat Flags

None — no new network endpoints or auth paths introduced. Models are pure Dart data structures deserializing backend responses via the existing Freezed/json_serializable pipeline.

## Next Phase Readiness

- All model definitions ready for Plan 47-02 (repository layer)
- BrandingSettings.fromJson correctly handles absent supportLinks key (omitempty safe)
- AppNotification.type will now correctly populate from eventTopic key — Plan 47-05 UI filter will work
- NotificationPreference/NotificationTrigger ready for 47-02 repository methods and 47-04 controller

---
*Phase: 47-admin-notifications*
*Completed: 2026-05-20*
