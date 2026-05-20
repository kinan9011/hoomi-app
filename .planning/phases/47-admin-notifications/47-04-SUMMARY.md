---
phase: 47-admin-notifications
plan: 04
subsystem: controllers
tags: [flutter, dart, riverpod, state-management, admin, notifications]

# Dependency graph
requires:
  - phase: 47-01
    provides: SupportLink, HelpLinks, NotificationPreference, NotificationTrigger Freezed models
  - phase: 47-02
    provides: fetchPreferencesList, updatePreferencesList, fetchTriggers, updateTriggers in NotificationsRepository
  - phase: 47-03
    provides: updateSupportLinks + updateHelpLinks in AdminRepository

provides:
  - AdminSupportLinksController + AdminSupportLinksState in admin_support_links_controller.dart
  - typeFilter state field + setTypeFilter method in NotificationsController
  - Rebuilt NotificationPreferencesController with parallel load and per-topic model

affects:
  - 47-05: UI plans reference these controllers via their providers

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "StateNotifier<State> plain Dart class pattern (not Freezed state) for admin controllers"
    - "Future.wait parallel API calls for independent save operations"
    - "AsyncValue<List<T>> for async-loaded lists with loading/error/data states"
    - "Map<String, Map<String, bool>> trigger matrix: eventTopic → notifierId → enabled"
    - "clearTypeFilter bool flag in copyWith to support nullable reset without ambiguity"

key-files:
  created:
    - lib/features/admin/controllers/admin_support_links_controller.dart
  modified:
    - lib/features/notifications/controllers/notifications_controller.dart
    - lib/features/notifications/controllers/notification_preferences_controller.dart

key-decisions:
  - "AdminSupportLinksState uses plain Dart class (not Freezed) — matches branding_controller.dart pattern"
  - "save() filters supportLinks with empty label or url before PUT (T-47-04-01 threat mitigation)"
  - "setTypeFilter uses clearTypeFilter bool flag in copyWith to handle null reset correctly"
  - "NotificationPreferencesController takes both NotificationsRepository and SettingsRepository — groupNotifiers live in settings domain"
  - "save() on error preserves existing AsyncData(prefs) state — does not overwrite with AsyncError"
  - "Trigger matrix built from List<NotificationTrigger> during load(); serialized back to list during save()"

# Metrics
duration: 8min
completed: 2026-05-20
---

# Phase 47 Plan 04: Controllers Summary

**AdminSupportLinksController (new) + typeFilter added to NotificationsController + NotificationPreferencesController rebuilt for per-topic model with parallel 3-source load**

## Performance

- **Duration:** ~8 min
- **Started:** 2026-05-20
- **Completed:** 2026-05-20
- **Tasks:** 2
- **Files modified:** 3 (1 created, 2 modified)

## Accomplishments

- Created AdminSupportLinksController: loads from fetchBranding(), seeds docsUrl/bugUrl/featureUrl from helpLinks and supportLinks; save() calls updateHelpLinks + updateSupportLinks in parallel; 5 mutation methods (setDocsUrl, setBugUrl, setFeatureUrl, addSupportLink, removeSupportLink, updateSupportLink)
- Added typeFilter String? field to NotificationsState and setTypeFilter(String?) method to NotificationsController — UI will filter the loaded list client-side
- Rebuilt NotificationPreferencesController: 3-source parallel load (fetchPreferencesList + fetchNotifiers + fetchTriggers); setPreference/setTrigger mutation methods; save() calls updatePreferencesList + updateTriggers in parallel; trigger matrix stored as Map<String, Map<String, bool>>

## Task Commits

1. **Task 1: Create AdminSupportLinksController** - `313332a` (feat)
2. **Task 2: Add typeFilter to NotificationsController + rebuild NotificationPreferencesController** - `b468a2f` (feat)

## Files Created/Modified

- `lib/features/admin/controllers/admin_support_links_controller.dart` - New file: AdminSupportLinksState + AdminSupportLinksController with load/save/5 mutation methods
- `lib/features/notifications/controllers/notifications_controller.dart` - Added typeFilter field to NotificationsState; added setTypeFilter method to controller
- `lib/features/notifications/controllers/notification_preferences_controller.dart` - Complete rebuild: new state class with AsyncValue prefs + GroupNotifier list + trigger map; parallel load(); setPreference(); setTrigger(); save()

## Decisions Made

- AdminSupportLinksState is a plain Dart class (not Freezed) — matches the existing BrandingState pattern in branding_controller.dart; avoids build_runner dependency for state classes
- save() in AdminSupportLinksController filters supportLinks to only entries with non-empty label AND url before sending to backend — implements T-47-04-01 tampering mitigation
- setTypeFilter uses a `clearTypeFilter` boolean flag in copyWith to handle setting the filter to null (clearing it) cleanly, since passing `typeFilter: null` in a nullable copyWith would be ambiguous
- NotificationPreferencesController constructor takes named params `notifRepo` + `settingsRepo` — GroupNotifiers are fetched from SettingsRepository.fetchNotifiers() since they live in the settings domain
- On save() error, the preferences AsyncValue is left as AsyncData (not overwritten with AsyncError) to preserve user-visible data; only isSubmitting is reset

## Deviations from Plan

None — plan executed exactly as written. All methods, patterns, and parallel load structure match the specification in D-05, D-12, D-18.

## Known Stubs

None — all controller methods are wired to real repository calls.

## Threat Flags

None — no new network endpoints introduced. Controllers call through existing repository methods which attach JWT via Dio interceptor.

## Self-Check

- `lib/features/admin/controllers/admin_support_links_controller.dart` — exists
- `lib/features/notifications/controllers/notifications_controller.dart` — typeFilter field + setTypeFilter method present (7 matches)
- `lib/features/notifications/controllers/notification_preferences_controller.dart` — fetchPreferencesList + Future.wait + setPreference + setTrigger present (5 matches)
- Commits 313332a and b468a2f exist in git log
- flutter analyze: No issues found on all 3 files

## Self-Check: PASSED

---
*Phase: 47-admin-notifications*
*Completed: 2026-05-20*
