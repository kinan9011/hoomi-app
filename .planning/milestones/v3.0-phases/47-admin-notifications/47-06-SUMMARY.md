---
phase: 47-admin-notifications
plan: "06"
subsystem: admin
tags: [admin, instance-settings, navigation]
dependency_graph:
  requires: [47-04, 47-05]
  provides: [AdminInstanceSettingsScreen, AdminShell index 11]
  affects: [lib/features/admin/ui/admin_shell.dart, lib/core/routing/app_router.dart]
tech_stack:
  added: []
  patterns: [ConsumerStatefulWidget with local TextEditingControllers, direct adminRepositoryProvider.read()]
key_files:
  created:
    - lib/features/admin/ui/admin_instance_settings_screen.dart
  modified:
    - lib/features/admin/ui/admin_shell.dart
decisions:
  - "ConsumerStatefulWidget for AdminInstanceSettingsScreen — needs local TextEditingControllers for 7 text/int fields; no separate controller file per plan spec"
  - "Inline AdminRepository access via ref.read(adminRepositoryProvider) — avoids extra provider boilerplate for one-off screen"
  - "AdminShell selectedIndex chain: /admin/settings check placed before default :0 fallback; /admin/support-links already checked before /admin/settings so no prefix collision"
  - "All 10 D-09 screens verified — no critical functional gaps found; no fixes needed"
metrics:
  duration: ~20min
  completed: "2026-05-20T13:59:39Z"
  tasks_completed: 2
  files_modified: 2
  files_created: 1
---

# Phase 47 Plan 06: Admin Instance Settings Screen Summary

**One-liner:** AdminInstanceSettingsScreen added with all 12 InstanceSettings fields (bool + text/int groups) calling PUT /api/v1/admin/settings; AdminShell extended to index 11.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Create AdminInstanceSettingsScreen | bf67324 | lib/features/admin/ui/admin_instance_settings_screen.dart (created) |
| 2 | Update AdminShell index 11 + spot-check 10 screens | c592a6a | lib/features/admin/ui/admin_shell.dart (modified) |

## What Was Built

**AdminInstanceSettingsScreen** (`lib/features/admin/ui/admin_instance_settings_screen.dart`):
- ConsumerStatefulWidget with initState loading via `fetchInstanceSettings()`
- 5 UI groups: Registration (3 bools), Localization (2 text), Limits (3 numeric), Subscriptions (1 bool + 1 numeric), Features (3 bools)
- All 12 fields: registrationEnabled, inviteOnly, require2fa, defaultCurrency, defaultTimezone, maxCollectionsPerUser, maxMembersPerCollection, defaultStorageLimit, subscriptionsEnabled, subscriptionGracePeriodHours, ownerRoleManagementEnabled, selfSelectFreeTierEnabled, landingPageEnabled
- Save button calls `updateInstanceSettings()` — PUT /api/v1/admin/settings — with `int.tryParse ?? 0` for numeric fields (T-47-06-02 mitigation)
- Error banner, loading spinner, mounted guards

**AdminShell** (`lib/features/admin/ui/admin_shell.dart`):
- Index 11 added to selectedIndex ternary chain (startsWith adminInstanceSettings → 11)
- Case 11 in onDestinationSelected switch → AppRoutes.adminInstanceSettings
- NavigationRailDestination with Icons.settings_outlined / Icons.settings at index 11
- Drawer ListTile with settings_outlined icon added

## D-09 Screen Spot-Check Results

All 10 screens reviewed. No critical functional gaps found.

| Screen | Verdict | Actions Present |
|--------|---------|-----------------|
| admin_users_screen.dart | Verified | search, paginated list, block/delete/role via UserListTile |
| admin_unblock_screen.dart | Verified | approve/deny via UnblockRequestCard |
| admin_subscriptions_screen.dart | Verified | full tier CRUD + bulk user tier assign |
| admin_collections_screen.dart | Verified | list + delete via CollectionListTile |
| admin_branding_screen.dart | Verified | save branding, logo upload/delete |
| admin_landing_page_screen.dart | Verified | edit HTML, save, unsaved-changes guard |
| admin_auth_screen.dart | Verified | full CRUD auth providers via AuthProviderDialog |
| admin_ai_screen.dart | Verified | edit/save MCP config settings |
| admin_backup_screen.dart | Verified | export, import, delete backups; schedule CRUD |
| admin_modules_screen.dart | Verified | toggle modules with loading state per-row |

## Deviations from Plan

None — plan executed exactly as written.

## Known Stubs

None — AdminInstanceSettingsScreen fetches live data from backend API on mount.

## Threat Flags

None — no new network endpoints, auth paths, or schema changes beyond what the plan specified. PUT /api/v1/admin/settings was already in the threat model (T-47-06-01: backend validates superuser role via JWT).

## Self-Check: PASSED

- `lib/features/admin/ui/admin_instance_settings_screen.dart` — exists
- `lib/features/admin/ui/admin_shell.dart` — modified with index 11
- `git log` confirms commits bf67324 and c592a6a
- `flutter analyze lib/features/admin/ui/` — 0 errors
- `grep -c "adminInstanceSettings" admin_shell.dart` — 3 matches (selectedIndex + onDestinationSelected + drawer)
