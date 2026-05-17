# Phase 30 — Validation Map

Requirement ID → test file → test method → automated command.

| Req ID | Behavior | Test File | Test Method | Command |
|--------|----------|-----------|-------------|---------|
| NOT-01 | NotificationsController.load() populates notifications list as AsyncData | `test/features/notifications/notifications_controller_test.dart` | `load() populates notifications list` | `flutter test test/features/notifications/notifications_controller_test.dart -x` |
| NOT-02 | NotificationsController.loadMore() appends next page items | `test/features/notifications/notifications_controller_test.dart` | `loadMore() appends next page` | `flutter test test/features/notifications/notifications_controller_test.dart -x` |
| NOT-03 | NotificationsController.deleteNotification() removes item from in-memory list | `test/features/notifications/notifications_controller_test.dart` | `deleteNotification() removes item from list` | `flutter test test/features/notifications/notifications_controller_test.dart -x` |
| NOT-04 | NotificationsController.markAllRead() calls repo.markAllRead() then repo.fetchUnreadCount() | `test/features/notifications/notifications_controller_test.dart` | `markAllRead() calls repo.markAllRead then fetchUnreadCount` | `flutter test test/features/notifications/notifications_controller_test.dart -x` |
| NOT-05 | NotificationsController.fetchUnreadCount() updates state.unreadCount | `test/features/notifications/notifications_controller_test.dart` | `fetchUnreadCount() updates unreadCount in state` | `flutter test test/features/notifications/notifications_controller_test.dart -x` |
| COL-SW-01 | ActiveGroupNotifier.setGroup() persists groupId to SharedPreferences and updates state | `test/features/settings/active_group_notifier_test.dart` | `setGroup() persists groupId to SharedPreferences` | `flutter test test/features/settings/active_group_notifier_test.dart -x` |
| COL-SW-02 | GroupHeaderInterceptor.onRequest() injects X-Group-Id header when groupId is set; skips when null | `test/core/api/group_header_interceptor_test.dart` | `onRequest injects X-Group-Id header when groupId is set` / `onRequest skips header when groupId is null` | `flutter test test/core/api/group_header_interceptor_test.dart -x` |
| PERM-01 | AuthUser.can('x') returns true when permission is present in user's permissions list | `test/core/permissions/auth_user_permissions_test.dart` | `can() returns true when permission present in list` | `flutter test test/core/permissions/auth_user_permissions_test.dart -x` |
| PERM-02 | AuthUser.canAny([...]) returns true when any permission in the list matches | `test/core/permissions/auth_user_permissions_test.dart` | `canAny() returns true when any permission matches` | `flutter test test/core/permissions/auth_user_permissions_test.dart -x` |
| KEY-01 | ApiKeysController.load() populates apiKeys list as AsyncData | `test/features/settings/api_keys_controller_test.dart` | `load() populates apiKeys list` | `flutter test test/features/settings/api_keys_controller_test.dart -x` |
| KEY-02 | ApiKeysController.createKey() returns ApiKey with non-null value field | `test/features/settings/api_keys_controller_test.dart` | `createKey() returns ApiKey with value field` | `flutter test test/features/settings/api_keys_controller_test.dart -x` |
| KEY-03 | ApiKeysController.deleteKey() removes key from list | `test/features/settings/api_keys_controller_test.dart` | `deleteKey() removes key from list` | `flutter test test/features/settings/api_keys_controller_test.dart -x` |
| RTE-30 | /notifications route exists (AppRoutes.notifications = '/notifications') and requires auth | `test/core/routing/notifications_route_test.dart` | `/notifications route constant exists` / `/notifications is in protected paths` | `flutter test test/core/routing/notifications_route_test.dart -x` |
| RTE-31 | /api-keys route exists (AppRoutes.apiKeys = '/api-keys') and requires auth | `test/core/routing/api_keys_route_test.dart` | `/api-keys route constant exists` / `/api-keys is in protected paths` | `flutter test test/core/routing/api_keys_route_test.dart -x` |

## Full Phase Gate Command

```bash
flutter test \
  test/features/notifications/notifications_controller_test.dart \
  test/features/settings/active_group_notifier_test.dart \
  test/core/api/group_header_interceptor_test.dart \
  test/core/permissions/auth_user_permissions_test.dart \
  test/features/settings/api_keys_controller_test.dart \
  test/core/routing/notifications_route_test.dart \
  test/core/routing/api_keys_route_test.dart \
  -x 2>&1 | tail -5
```

Expected output: `All tests passed!` (16 tests total across 7 files).

## Notes

- RTE-30 and RTE-31 are smoke tests verifying route constants and protection rules. They are created in Wave 0 (30-00) and turned GREEN in Wave 5 (30-09) when the real routes and `AppRoutes.apiKeys` constant are wired.
- `/api-keys` is a top-level route — it does NOT start with `/settings/` and must appear explicitly in `_protectedPaths`.
- Permission gating (PERM-01, PERM-02) has unit tests verifying the extension logic. The UI-level gating on item_detail_screen, members_screen, invites_screen, and roles_screen is covered by the human verify checkpoint in 30-09 Task 3.
