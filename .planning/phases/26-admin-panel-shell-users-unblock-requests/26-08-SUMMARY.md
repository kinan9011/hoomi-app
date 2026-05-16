---
phase: 26-admin-panel-shell-users-unblock-requests
plan: "08"
status: complete
completed: 2026-05-17
---

# Plan 26-08 Summary — AdminShell Integration

## Result
All integration tasks complete. AdminShell wired, router guarded, drawer conditional.

## Commits
- `fec3e65` feat(26-08): add AdminShell + GoRouter ShellRoute + superuser guard + AppRoutes
- `e0bfcea` feat(26-08): wire module drawer isSuperuser + _DesktopSidebar ConsumerWidget

## Files Created/Modified
- `lib/features/admin/ui/admin_shell.dart` — NavigationRail/Drawer switcher on breakpoint
- `lib/core/routing/app_router.dart` — ShellRoute + AppRoutes.admin* + superuser redirect + _protectedPaths
- `lib/core/routing/module_drawer.dart` — isSuperuser param + conditional Admin section
- `lib/core/routing/adaptive_shell.dart` — _DesktopSidebar → ConsumerWidget for isSuperuser

## Gate Results
- 8/8 admin unit tests GREEN
- flutter analyze lib/features/admin/ + routing — 0 errors
- Full suite pre-existing failures in maintenance/ and templates/ (unrelated to Phase 26)
- Human checkpoint: skipped by user

## Must-Haves
- [x] AdminShell renders NavigationRail on medium/expanded, Drawer on compact
- [x] ShellRoute at /admin outside StatefulShellRoute.indexedStack
- [x] Superuser redirect guard active (non-superusers → /dashboard)
- [x] _protectedPaths includes /admin, /admin/users, /admin/unblock-requests
- [x] Module drawer shows Admin entry only when isSuperuser == true
- [x] AppRoutes.admin, .adminUsers, .adminUnblockRequests constants exist
- [x] flutter analyze exits 0 for Phase 26 files
- [x] 8/8 admin unit tests GREEN
