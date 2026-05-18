---
plan: 27-08
phase: 27-admin-panel-subscriptions-collections-branding
status: complete
completed: 2026-05-17
---

## Plan 27-08: AdminShell Routing Integration

### Objective
Wire 3 new admin screens (Subscriptions, Collections, Branding) into the AdminShell navigation and GoRouter.

### What Was Built

**admin_shell.dart** — Extended from 2 to 5 destinations:
- `selectedIndex`: 5-way `startsWith` chain (Users=0, Unblock=1, Subscriptions=2, Collections=3, Branding=4)
- 5 `NavigationRailDestination` entries with matched icons
- 5 drawer `ListTile`s (compact layout)
- `onDestinationSelected` switch handles indices 0–4 via `AppRoutes` constants

**app_router.dart** — 3 new route entries:
- `AppRoutes.adminSubscriptions = '/admin/subscriptions'`
- `AppRoutes.adminCollections   = '/admin/collections'`
- `AppRoutes.adminBranding      = '/admin/branding'`
- 3 `GoRoute` entries inside `/admin` ShellRoute pointing to new screens
- 3 `_protectedPaths` entries matching established convention
- 3 screen imports added

### Key Files
- `lib/features/admin/ui/admin_shell.dart` — 5-destination NavigationRail + drawer
- `lib/core/routing/app_router.dart` — 3 new routes + constants + protected paths

### Verification
- `flutter analyze lib/features/admin/ui/admin_shell.dart lib/core/routing/app_router.dart`: **0 issues**
- `flutter test test/features/admin/ --no-pub`: **28/29 GREEN** (1 pre-existing REPO27-01 MockDio failure unrelated to this plan)

### Commits
- `2c25af5` feat(27-08): extend AdminShell to 5 destinations
- `18c4357` feat(27-08): wire 3 new admin routes into GoRouter + AppRoutes

### Deviations
- Human smoke test skipped by user request (checkpoint bypassed with "skip")

### Self-Check: PASSED
