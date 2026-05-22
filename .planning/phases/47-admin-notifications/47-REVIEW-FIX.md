---
phase: 47-admin-notifications
fixed_at: 2026-05-20T00:00:00Z
review_path: .planning/phases/47-admin-notifications/47-REVIEW.md
iteration: 1
findings_in_scope: 5
fixed: 5
skipped: 0
status: all_fixed
---

# Phase 47: Code Review Fix Report

**Fixed at:** 2026-05-20
**Source review:** .planning/phases/47-admin-notifications/47-REVIEW.md
**Iteration:** 1

**Summary:**
- Findings in scope: 5
- Fixed: 5
- Skipped: 0

## Fixed Issues

### CR-01: Admin routes missing from `_protectedPaths`

**Files modified:** `lib/core/routing/app_router.dart`
**Commit:** 4e8aef3
**Applied fix:** Added 7 missing admin sub-routes (`adminLandingPage`, `adminAuth`, `adminAi`, `adminBackup`, `adminModules`, `adminSupportLinks`, `adminInstanceSettings`) to the `_protectedPaths` constant set. These routes were already covered by the `startsWith('/admin/')` branch in `_isProtectedPath` but lacked explicit `Set` entries, creating a latent ordering dependency.

---

### CR-02: Unsafe cast in `fetchPreferencesList` / `fetchTriggers`

**Files modified:** `lib/features/notifications/data/notifications_repository.dart`
**Commit:** 4e8aef3
**Applied fix:** Replaced bare `response.data as List` casts in both `fetchPreferencesList` (line 60) and `fetchTriggers` (line 91) with a null-safe pattern: checks `data is List` first, then falls back to `data['items'] as List?`, then to `[]`. Prevents `TypeError` on null or wrapped-object API responses.

---

### CR-03: `markAllRead` does not refresh notification list

**Files modified:** `lib/features/notifications/controllers/notifications_controller.dart`
**Commit:** 4e8aef3
**Applied fix:** After the `markAllRead()` API call and `fetchUnreadCount()` succeed, the in-memory notification list is updated by mapping every `AppNotification` to `n.copyWith(isRead: true)`. Tiles now render the read state immediately without requiring pull-to-refresh. Also removed the redundant `try/catch` wrapper (was only rethrowing).

---

### CR-04: Save errors swallowed silently in `NotificationPreferencesScreen`

**Files modified:** `lib/features/notifications/controllers/notification_preferences_controller.dart`, `lib/features/notifications/ui/notification_preferences_screen.dart`
**Commit:** 4e8aef3
**Applied fix:**
- Added `saveError` field (`String?`) to `NotificationPreferencesState` with `clearSaveError` parameter in `copyWith`.
- Changed `save()` catch block to store the error in state (`saveError: e.toString()`) instead of rethrowing.
- Added `ref.listen` in `NotificationPreferencesScreen.build()` that shows a `ScaffoldMessenger` snackbar whenever `saveError` transitions to a non-null value.

---

### CR-05: Support link URLs sent without scheme validation

**Files modified:** `lib/features/admin/controllers/admin_support_links_controller.dart`
**Commit:** 4e8aef3
**Applied fix:** Added `_isValidSupportUrl(String url)` helper that uses `Uri.tryParse` and rejects any URL whose scheme is not `http` or `https` (blocks `javascript:`, `file://`, `data:`, bare paths, etc.). In `save()`, invalid URLs are detected before the API call; if any are found, `sectionError` is set with the rejected URLs and the save is aborted early. The `filteredLinks` filter also gates on `_isValidSupportUrl` as a defence-in-depth guard.

---

_Fixed: 2026-05-20_
_Fixer: Claude (gsd-code-fixer)_
_Iteration: 1_
