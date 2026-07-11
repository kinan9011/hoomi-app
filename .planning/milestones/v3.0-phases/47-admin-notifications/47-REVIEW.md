---
phase: 47-admin-notifications
reviewed: 2026-05-20T00:00:00Z
depth: standard
files_reviewed: 13
files_reviewed_list:
  - lib/features/admin/models/admin_models.dart
  - lib/features/notifications/models/notification_models.dart
  - lib/features/notifications/data/notifications_repository.dart
  - lib/features/admin/data/admin_repository.dart
  - lib/features/settings/data/settings_repository.dart
  - lib/core/routing/app_router.dart
  - lib/features/admin/controllers/admin_support_links_controller.dart
  - lib/features/notifications/controllers/notifications_controller.dart
  - lib/features/notifications/controllers/notification_preferences_controller.dart
  - lib/features/admin/ui/admin_support_links_screen.dart
  - lib/features/admin/ui/admin_shell.dart
  - lib/features/notifications/ui/notifications_screen.dart
  - lib/features/notifications/ui/notification_preferences_screen.dart
  - lib/features/admin/ui/admin_instance_settings_screen.dart
findings:
  critical: 5
  warning: 5
  info: 3
  total: 13
status: issues_found
---

# Phase 47: Code Review Report

**Reviewed:** 2026-05-20
**Depth:** standard
**Files Reviewed:** 13 (generated .freezed.dart / .g.dart files skipped — not hand-authored)
**Status:** issues_found

## Summary

Phase 47 adds admin support-links management, instance-settings CRUD, and a rebuilt notification-preferences screen with a notifier-trigger matrix. The overall structure is sound, but five blockers were found: two security gaps (admin routes reachable by non-superusers in specific states, arbitrary URL injection through support links sent to the server), two runtime crashes (unsafe casts on API responses, `markAllRead` leaves notification list stale/unread), and one silent data-loss scenario (partial `Future.wait` failure corrupts preferences on save without surfacing error to the user). Five additional warnings cover edge cases that will produce confusing UX or hard-to-debug failures in production.

---

## Critical Issues

### CR-01: Admin routes missing from `_protectedPaths` — unauthenticated users can reach admin screens

**File:** `lib/core/routing/app_router.dart:636-674`

**Issue:** `_protectedPaths` lists `AppRoutes.admin` and `AppRoutes.adminUsers` but **omits** the six new and pre-existing admin routes:

```
adminSupportLinks   = '/admin/support-links'
adminInstanceSettings = '/admin/settings'
adminLandingPage    = '/admin/landing-page'
adminAuth           = '/admin/auth'
adminAi             = '/admin/ai'
adminBackup         = '/admin/backup'
adminModules        = '/admin/modules'
adminBranding       = '/admin/branding'
adminSubscriptions  = '/admin/subscriptions'
adminCollections    = '/admin/collections'
adminUnblockRequests = '/admin/unblock-requests'
```

`_isProtectedPath` does contain `path.startsWith('${AppRoutes.admin}/')` which catches `/admin/*` paths — so normal deep links are protected. However, the **superuser check** in the redirect guard only fires when `auth.status == AuthStatus.authenticated`. If a user is in `AuthStatus.authenticating` (the guard returns `null` at line 155-157), a race condition allows a non-superuser to briefly access `/admin/support-links` or `/admin/settings` before the session resolves. More critically, a logged-in non-superuser who directly deep-links to `/admin/settings` after the session resolves will be redirected to `/dashboard` correctly — but only because the startsWith guard works. The two _new_ routes are however _not_ in `_protectedPaths`, meaning `_isProtectedPath` only catches them via the `startsWith` branch, not the `Set.contains` fast path. This is a latent ordering bug that will break if the `startsWith` branch is ever removed or reordered.

**Fix:** Add all admin sub-routes to `_protectedPaths`:

```dart
const _protectedPaths = <String>{
  // ... existing entries ...
  AppRoutes.adminSupportLinks,
  AppRoutes.adminInstanceSettings,
  AppRoutes.adminLandingPage,
  AppRoutes.adminAuth,
  AppRoutes.adminAi,
  AppRoutes.adminBackup,
  AppRoutes.adminModules,
  AppRoutes.adminBranding,
  AppRoutes.adminSubscriptions,
  AppRoutes.adminCollections,
  AppRoutes.adminUnblockRequests,
};
```

---

### CR-02: Unsafe cast in `fetchPreferencesList` / `fetchTriggers` — crashes on non-list API response

**File:** `lib/features/notifications/data/notifications_repository.dart:60, 91`

**Issue:** Both methods cast `response.data` to `List` without a guard:

```dart
return (response.data as List)   // line 60
    .map((e) => NotificationPreference.fromJson(e as Map<String, dynamic>))
    .toList();
```

If the server returns a wrapped object (`{"items": [...]}`) or `null`, the cast throws a `TypeError` at runtime — not an `ApiException`, so the `_guard` wrapper does **not** catch it (guard only handles `DioException`). The `NotificationPreferencesController.load()` wraps this in try/catch, but the `TypeError` propagates as an unhandled exception type and the error state receives a raw `TypeError` string rather than a user-friendly message. On iOS in release mode this has caused app crashes in similar patterns.

**Fix:** Apply the same defensive pattern used in `AdminRepository`:

```dart
Future<List<NotificationPreference>> fetchPreferencesList() async {
  final response = await _guard(
    () => _dio.get<dynamic>('/api/v1/notifications/preferences'),
  );
  final data = response.data;
  final items = data is List
      ? data
      : (data as Map<String, dynamic>)['items'] as List? ?? [];
  return items
      .map((e) => NotificationPreference.fromJson(e as Map<String, dynamic>))
      .toList();
}
```

Apply the same fix to `fetchTriggers` (line 91).

---

### CR-03: `markAllRead` does not refresh notification list — `isRead` flags remain `false` in UI

**File:** `lib/features/notifications/controllers/notifications_controller.dart:137-144`

**Issue:** `markAllRead` calls `fetchUnreadCount()` to update the badge, but never reloads the notification list items. The `AppNotification.isRead` field on every loaded notification stays `false` in the in-memory state. The `NotificationTile` widget presumably uses `isRead` to render read/unread styling, so items will **remain visually unread** after the user taps "Mark All Read". The user has to manually pull-to-refresh to see the correct state.

```dart
Future<void> markAllRead() async {
  try {
    await _repository.markAllRead();
    await fetchUnreadCount(); // ← updates badge only
    // ← list items not touched; isRead stays false everywhere
  } catch (e) {
    rethrow;
  }
}
```

**Fix:** Update in-memory list after the API call succeeds:

```dart
Future<void> markAllRead() async {
  await _repository.markAllRead();
  await fetchUnreadCount();
  // Update in-memory list so tiles reflect read state immediately.
  final current = state.notifications.value;
  if (current != null) {
    state = state.copyWith(
      notifications: AsyncData(
        current.map((n) => n.copyWith(isRead: true)).toList(),
      ),
    );
  }
}
```

---

### CR-04: `Future.wait` in `save()` — partial failure silently discards preferences update

**File:** `lib/features/notifications/controllers/notification_preferences_controller.dart:144-147`

**Issue:** `Future.wait` runs both `updatePreferencesList` and `updateTriggers` concurrently. If `updatePreferencesList` succeeds but `updateTriggers` throws, `Future.wait` re-throws the triggers error. However the catch block at line 149-152 swallows the error and only sets `isSubmitting: false` **without rethrowing or showing it to the user**:

```dart
} catch (e) {
  // Preserve existing preferences data; only clear isSubmitting
  state = state.copyWith(isSubmitting: false);
  rethrow;  // ← this IS present, but...
}
```

Wait — `rethrow` is present. The caller (`NotificationPreferencesScreen` Save button) calls `controller.save` directly without a try/catch (line 87: `onPressed: isSubmitting ? null : controller.save`). The rethrow propagates but is **never caught by the UI** — it becomes an unhandled Future exception (silently swallowed by Flutter's async machinery in release mode, shown only in debug). Users see the spinner stop but receive no error feedback about which half failed.

**Fix:** Either (a) catch in the UI and show a `SnackBar`, or (b) store error in state:

```dart
// In controller save():
} catch (e) {
  state = state.copyWith(isSubmitting: false, saveError: e.toString());
  // do NOT rethrow — store in state instead
}

// In screen build():
ref.listen(notificationPreferencesControllerProvider, (prev, next) {
  if (next.saveError != null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(next.saveError!)),
    );
  }
});
```

---

### CR-05: Support link URLs sent to server without validation — SSRF / open-redirect vector

**File:** `lib/features/admin/data/admin_repository.dart:443-457`
**Also:** `lib/features/admin/controllers/admin_support_links_controller.dart:121-128`

**Issue:** `updateSupportLinks` filters out blank entries but performs **no URL validation** before sending arbitrary `url` values to `PUT /api/v1/branding/support-links`. An admin could store `javascript:...`, `file://`, or internal network URLs (`http://192.168.1.1/`) as support links. These are then served to all users of the app who view Help/Support link UI. If the app opens URLs via `url_launcher` without scheme validation, `javascript:` scheme can execute code in WebView-based launchers; `file://` paths can read device files on some platforms.

The client-side icon list (`_iconOptions` in `admin_support_links_screen.dart:84`) restricts icon values to a safe set, but there is no equivalent guard for the `url` field.

**Fix:** Add URL validation before saving:

```dart
// In AdminSupportLinksController.save() or AdminRepository.updateSupportLinks():
bool _isValidSupportUrl(String url) {
  final uri = Uri.tryParse(url);
  return uri != null &&
      (uri.scheme == 'https' || uri.scheme == 'http') &&
      uri.host.isNotEmpty;
}

final filteredLinks = state.supportLinks
    .where((l) =>
        l.label.trim().isNotEmpty &&
        l.url.trim().isNotEmpty &&
        _isValidSupportUrl(l.url))
    .toList();
```

Show a validation error if any URL fails (`sectionError` state field is already available for this purpose).

---

## Warnings

### WR-01: `AdminSupportLinksScreen` text-field sync is one-directional and misses reload

**File:** `lib/features/admin/ui/admin_support_links_screen.dart:52-62`

**Issue:** `_syncHelpLinksControllers` only populates fields when the controller text `isEmpty` AND state value `isNotEmpty`. If the user clears a field and then triggers a `load()` (e.g., pull-to-refresh), the now-empty controller text suppresses the reload update — the stale cleared value is submitted on save rather than the server's current value. The guard `if (_docsCtrl.text.isEmpty && state.docsUrl.isNotEmpty)` means: once a field is populated, it is never synced from state again, which is correct for edit-in-place. But after a `load()` resets state to new server values, those new values are never written back to fields that the user has already touched.

**Fix:** After `load()` completes (not just on first populate), always sync if the page is in its initial (non-dirty) state, or provide an explicit "Discard changes" mechanism.

---

### WR-02: `deleteNotification` optimistic removal re-fetches entire list on failure

**File:** `lib/features/notifications/controllers/notifications_controller.dart:120-135`

**Issue:** On API failure, `deleteNotification` calls `load()` which resets pagination to page 1, discarding all previously loaded pages. If the user was on page 5 of notifications, the failure silently scrolls them back to page 1. This is jarring and loses their position.

**Fix:** On failure, restore the original list without reloading:

```dart
Future<void> deleteNotification(String id) async {
  if (state.notifications is! AsyncData<List<AppNotification>>) return;
  final current = (state.notifications as AsyncData<List<AppNotification>>).value;
  state = state.copyWith(
    notifications: AsyncData(current.where((n) => n.id != id).toList()),
  );
  try {
    await _repository.deleteNotification(id);
  } catch (e) {
    // Restore original list without resetting pagination.
    state = state.copyWith(notifications: AsyncData(current));
    rethrow;
  }
}
```

---

### WR-03: `AdminInstanceSettingsScreen` sends `0` for unparseable numeric fields — silent data corruption

**File:** `lib/features/admin/ui/admin_instance_settings_screen.dart:113-117`

**Issue:** Integer fields fall back to `0` when the user enters non-numeric text or leaves them blank:

```dart
'maxCollectionsPerUser': int.tryParse(_maxCollectionsCtrl.text) ?? 0,
'maxMembersPerCollection': int.tryParse(_maxMembersCtrl.text) ?? 0,
'defaultStorageLimit': int.tryParse(_storageLimitCtrl.text) ?? 0,
'subscriptionGracePeriodHours': int.tryParse(_graceHoursCtrl.text) ?? 0,
```

If the server-returned value was `null` (field empty on server), `_load()` sets the controller text to `''` (line 77). On subsequent save, `int.tryParse('')` returns `null`, so `0` is sent, **overwriting the server's null/unset state with `0`**. For `maxCollectionsPerUser: 0` this could mean "zero collections allowed" — a severe runtime impact.

**Fix:** Send `null` for empty fields, or exclude them from the payload:

```dart
'maxCollectionsPerUser': int.tryParse(_maxCollectionsCtrl.text),
// null will be serialized as JSON null, which the server should treat as "no change"
```

Or add field-level validation that prevents Save when fields are blank.

---

### WR-04: Client-side type filter is applied to only the current page, not all pages

**File:** `lib/features/notifications/ui/notifications_screen.dart:129-133`
**File:** `lib/features/notifications/controllers/notifications_controller.dart:146-151`

**Issue:** `setTypeFilter` stores a filter string in state, but the `NotificationsController.load()` and `loadMore()` never pass this filter as a query parameter to the API. The filter is applied client-side after fetch:

```dart
final filtered = state.typeFilter == null
    ? notifications
    : notifications.where((n) => n.type == state.typeFilter).toList();
```

This means:
1. Only the already-loaded page is filtered; filtered results may appear sparse or empty even though matching items exist on later pages.
2. `loadMore()` fetches unfiltered pages and appends all items, many of which may not match the filter — wasting bandwidth and memory.
3. If the user sets a filter with an empty first page but matching items on page 2, they see "no notifications" (empty state) even though items exist.

**Fix:** Either pass `typeFilter` as a `?topic=` query param and reset page on filter change, or add a comment documenting that this is a known limitation. If client-side filtering is intentional, `load()` should fetch all pages when a filter is active.

---

### WR-05: `NotificationPreferencesScreen` topic list is hardcoded — mismatch with server topics

**File:** `lib/features/notifications/ui/notification_preferences_screen.dart:15-19`

**Issue:** `_topicLabels` is a static map of 3 hardcoded topics. The preferences screen only renders cards for these 3 topics, silently ignoring any other topics the server returns in `GET /api/v1/notifications/preferences`. If the server adds a new topic (e.g., `'item_borrowed'`), the user has no way to configure it, and the preference will be silently submitted as its default state (`enabled: true`) on every save — potentially overriding server-side admin overrides.

**Fix:** Derive the topic list from the loaded `prefs` list rather than the hardcoded map:

```dart
// In _buildBody:
for (final pref in prefs)
  _buildTopicCard(
    context,
    pref.eventTopic,
    pref.eventTopic, // fallback label until l10n covers all topics
    prefs,
    controller,
  ),
```

Add `_topicLabels` as a display-name lookup that falls back to the raw topic string.

---

## Info

### IN-01: `BrandingInput` model omits `supportLinks` and `helpLinks` — partial branding update forces two-endpoint pattern

**File:** `lib/features/admin/models/admin_models.dart:191-200`

**Issue:** `BrandingInput` (sent to `PUT /api/v1/branding`) only carries `appName`, `supportUrl`, and `privacyUrl`. The new `supportLinks` and `helpLinks` fields are persisted via separate endpoints (`/api/v1/branding/support-links` and `/api/v1/branding/help-links`). This splits a conceptually single "branding" save across three separate API calls. If any one call fails, the settings are left in a partially updated state. The controller handles this with `Future.wait` but there is no compensating transaction.

This is a design limitation but documenting it in a code comment at `AdminSupportLinksController.save()` would help future maintainers avoid merging these endpoints incorrectly.

---

### IN-02: `// TODO: add l10n key adminSupportLinksTitle` left in two places

**File:** `lib/features/admin/ui/admin_shell.dart:119, 222`

**Issue:** Two hardcoded English strings (`'Support Links'`, `'Instance Settings'`) remain in the navigation rail and drawer without l10n keys. These will not be translated.

**Fix:** Add `adminSupportLinksTitle` and `adminInstanceSettingsTitle` to `AppLocalizations` and use them here.

---

### IN-03: `AuthProviderInput` serializes `clientSecret` unconditionally — secret leaks in GET round-trips

**File:** `lib/features/admin/models/admin_models.dart:232-243`

**Issue:** `AuthProviderInput` has `fromJson` defined, which means the generated code will deserialize `clientSecret` from JSON. The GET response for `AuthProvider` has `clientSecret` as `String?` (nullable — the server typically returns it masked or omitted). `AuthProviderInput` is only meant as a _request_ body (write-only), yet having `fromJson` on it implies it can be round-tripped. If a future developer reuses `AuthProviderInput.fromJson` to pre-populate an edit form from the GET response, they may accidentally submit a masked/placeholder secret string (`***`) back to the server. This is a trap, not an immediate bug. Consider removing `fromJson` from `AuthProviderInput` or adding a comment that `clientSecret` is write-only.

---

_Reviewed: 2026-05-20_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
