---
phase: 47-admin-notifications
plan: 05
subsystem: ui
tags: [flutter, dart, riverpod, admin, notifications, ui]

# Dependency graph
requires:
  - phase: 47-04
    provides: AdminSupportLinksController, typeFilter/setTypeFilter on NotificationsController, rebuilt NotificationPreferencesController

provides:
  - AdminSupportLinksScreen widget (lib/features/admin/ui/admin_support_links_screen.dart)
  - AdminShell index 10 for Support Links (link_outlined icon)
  - Type filter DropdownButton in NotificationsScreen AppBar
  - Rebuilt NotificationPreferencesScreen with per-topic SwitchListTiles + notifier trigger matrix

affects: []

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "ConsumerStatefulWidget with TextEditingController list growing/shrinking to match state list"
    - "ref.listen() to populate text fields once data arrives (empty-guard pattern)"
    - "DropdownButton<String?> with null as 'All' sentinel in AppBar actions"
    - "Client-side filtering via .where() on loaded list before ListView.builder"
    - "Card + SwitchListTile.adaptive for per-topic toggle matrix"
    - "CheckboxListTile per notifier×topic combination for trigger matrix"

key-files:
  created:
    - lib/features/admin/ui/admin_support_links_screen.dart
  modified:
    - lib/features/admin/ui/admin_shell.dart
    - lib/features/notifications/ui/notifications_screen.dart
    - lib/features/notifications/ui/notification_preferences_screen.dart

key-decisions:
  - "AdminSupportLinksScreen uses ConsumerStatefulWidget to manage TextEditingController list that grows/shrinks with supportLinks list"
  - "Support link row controllers initialized lazily in _syncSupportLinkControllers — avoids over-disposing or leaking"
  - "AdminShell uses const NavigationRailDestination for Support Links; drawer ListTile also added"
  - "NotificationsScreen filters loaded notifications client-side — no new API call needed (D-11)"
  - "Null typeFilter = 'All'; filter applied only when non-null before itemCount computation"
  - "NotificationPreferencesScreen is now a ConsumerWidget (no local state needed); all state in controller"
  - "NotificationPreference orElse default uses factory constructor to guarantee non-null preference for any topic"

# Metrics
duration: 15min
completed: 2026-05-20
---

# Phase 47 Plan 05: UI Screens Summary

**AdminSupportLinksScreen (new two-section form) + AdminShell index 10 + NotificationsScreen type filter dropdown + NotificationPreferencesScreen per-topic rebuild with notifier trigger matrix**

## Performance

- **Duration:** ~15 min
- **Started:** 2026-05-20
- **Completed:** 2026-05-20
- **Tasks:** 2
- **Files modified:** 4 (1 created, 3 modified)

## Accomplishments

### Task 1: AdminSupportLinksScreen + AdminShell index 10
- Created AdminSupportLinksScreen as ConsumerStatefulWidget with two-section form:
  - Section 1 "Help Links": 3 TextFormField rows (Documentation URL, Report Bug URL, Request Feature URL) wired to setDocsUrl/setBugUrl/setFeatureUrl
  - Section 2 "Support Links": dynamic list rows each with label TextFormField + url TextFormField + icon DropdownButton (6 options: coffee/heart/star/github/paypal/link) + remove IconButton; "+ Add Link" TextButton at bottom
  - Save Changes ElevatedButton at bottom; shows spinner when isSaving; disabled when isLoading or isSaving
  - AuthErrorBanner shown when sectionError != null; LoadingView shown when isLoading
- TextEditingController list grows/shrinks in _syncSupportLinkControllers to match state.supportLinks.length
- Updated AdminShell: selectedIndex chain extended with `? 10 : 0` for adminSupportLinks; case 10 added to onDestinationSelected; NavigationRailDestination (link_outlined icon, 'Support Links') added at index 10; drawer ListTile also added

### Task 2: NotificationsScreen type filter + NotificationPreferencesScreen rebuild
- Added DropdownButton<String?> to NotificationsScreen AppBar before done_all icon (D-13); options: null→All, maintenance, warranty, lending, label
- Client-side filter applied in data callback: `filtered = typeFilter == null ? notifications : notifications.where((n) => n.type == typeFilter).toList()`; filtered list used for itemCount and itemBuilder
- Rebuilt NotificationPreferencesScreen as ConsumerWidget; body driven by state.preferences.when(loading/error/data)
- Three Card widgets (low_stock, warranty_expiration, maintenance_due) each with ListTile header + 3 SwitchListTile.adaptive rows (Enabled, External Notifications, In-App Notifications) wired to controller.setPreference
- Notifier Triggers section below topics when state.notifiers.isNotEmpty — CheckboxListTile per notifier×topic combination
- Save ElevatedButton calls controller.save(); spinner shown when isSubmitting

## Task Commits

1. **Task 1: Create AdminSupportLinksScreen + extend AdminShell to index 10** - `623ab78` (feat)
2. **Task 2: Add type filter to NotificationsScreen + rebuild NotificationPreferencesScreen** - `cde211f` (feat)

## Files Created/Modified

- `lib/features/admin/ui/admin_support_links_screen.dart` — New file: two-section admin form for Help Links + Support Links
- `lib/features/admin/ui/admin_shell.dart` — Added index 10 to selectedIndex chain, onDestinationSelected switch, railDestinations, and drawerItems
- `lib/features/notifications/ui/notifications_screen.dart` — Added DropdownButton type filter to AppBar; client-side filtering in ListView.builder
- `lib/features/notifications/ui/notification_preferences_screen.dart` — Complete rebuild: per-topic Card SwitchListTile matrix + notifier trigger CheckboxListTiles + Save button

## Decisions Made

- Used ConsumerStatefulWidget for AdminSupportLinksScreen because managing a dynamic list of TextEditingControllers requires lifecycle (initState/dispose) that ConsumerWidget doesn't support
- AdminShell Support Links destination uses hardcoded string 'Support Links' with TODO comment to add l10n key (no l10n key exists yet)
- Client-side filtering in NotificationsScreen operates on the already-loaded list without resetting pagination — matches D-11 intent
- NotificationPreferencesScreen uses `orElse: () => NotificationPreference(eventTopic: topic)` to guarantee a default preference object for any topic not yet returned from API
- Notifier trigger iteration: outer loop is notifiers, inner loop is topics — renders all topics for each notifier grouped together

## Deviations from Plan

None — plan executed exactly as written. All interfaces, icon options, topic labels, and DropdownButton items match the specification in the plan.

## Known Stubs

None — all widgets are wired to real controllers and providers.

## Threat Surface Scan

No new network endpoints introduced. All form inputs flow through controller methods (setDocsUrl, setBugUrl, setFeatureUrl, updateSupportLink) before reaching the repository. Controller's save() filters empty supportLinks entries before PUT (T-47-05-01 mitigation already in controller from plan 47-04). Admin screens are only accessible inside AdminShell which requires authenticated admin user session.

## Self-Check

- `lib/features/admin/ui/admin_support_links_screen.dart` — exists ✓
- `lib/features/admin/ui/admin_shell.dart` — adminSupportLinks 5 matches (selectedIndex + onDestinationSelected + railDestinations + drawer) ✓
- `lib/features/notifications/ui/notifications_screen.dart` — setTypeFilter 1 match ✓
- `lib/features/notifications/ui/notification_preferences_screen.dart` — NotificationPreference/setPreference/SwitchListTile 13 matches ✓
- Commits 623ab78 and cde211f present in git log ✓
- flutter analyze: No errors on all 4 files ✓

## Self-Check: PASSED

---
*Phase: 47-admin-notifications*
*Completed: 2026-05-20*
