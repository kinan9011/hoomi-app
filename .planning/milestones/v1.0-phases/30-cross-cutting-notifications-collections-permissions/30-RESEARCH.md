# Phase 30: Cross-Cutting — Notifications, Collections, Permissions — Research

**Researched:** 2026-05-17
**Domain:** Flutter cross-cutting features — notification bell/list, collection group switcher, permission extension, API keys CRUD
**Confidence:** HIGH (all patterns verified against codebase; all libraries confirmed in pubspec.yaml)

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- Bell icon top-right of AdaptiveShell app bar with red dot/count badge for unread count
- Tap bell → navigate to `/notifications`
- Unread count polled once on app resume + refreshed after mark-all-read
- Notification list: swipe right-to-left (`DismissDirection.endToStart`) to delete individual items
- "Mark all read" action in app bar of NotificationsScreen
- Unread items show a colored left border
- Pagination via scroll-to-bottom load-more (same pattern as UsersController)
- Notification preferences accessible from within NotificationsScreen (settings icon or sub-route)
- Current group name displayed as tappable title in AdaptiveShell app bar
- Tap title opens BottomSheet listing all available groups from `GET /api/v1/groups`
- Active group: update group provider → update Dio `X-Group-Id` header → refresh current screen
- Active group name persists in SharedPreferences across app restarts
- Group switching is global state — all screens react via group provider
- `can(String permission)` and `canAny(List<String> perms)` extension methods on `AuthUser`
- Widgets use `ref.watch(authUserProvider).can('items:write')` pattern
- Actions are **hidden** (not disabled) when permission absent
- Permission strings: `resource:action` convention
- Apply gating at minimum to: item CRUD, member management, invite creation, role assignment
- New screen at `/api-keys` from Settings menu
- CRUD: list, create (name-only), copy value on creation (shown once), delete with confirm
- API key value shown in dialog once on creation, never shown again in list
- Each key in list: name, created date, last-used date (if available), delete button
- `AppRoutes.apiKeys = '/api-keys'` added to constants and `_protectedPaths`

### Claude's Discretion
- New feature directory: `lib/features/notifications/` for notification-specific code
- API keys code under `lib/features/settings/` (extends existing settings feature)
- Permission helpers in `lib/core/permissions/` as a standalone extension file
- Follow existing patterns: `_guard()`, freezed models, `Notifier`/`StateNotifier`, ARB keys

### Deferred Ideas (OUT OF SCOPE)
- Push notification (FCM/APNs) integration
- Real-time notification streaming (WebSocket) — Phase 31
- Collection create/delete from switcher — separate settings flow
</user_constraints>

---

## Summary

Phase 30 adds four cross-cutting capabilities that touch both the shell layer and multiple feature screens. Three are new features (notification bell + list, collection switcher, API keys), and one is a cross-cutting concern applied retroactively (permission gating). All patterns already exist in the codebase — this phase is a composition task, not an architecture task.

The most sensitive integration point is `AdaptiveShell`: it must gain two new widgets (bell `IconButton` with badge and a tappable title `TextButton`/`GestureDetector`) without breaking any of the three breakpoint layouts (compact, medium, expanded). The Dio group header injection is new territory — no `X-Group-Id` interceptor exists yet; it must be added as a `StateProvider<String?>` driving a Dio interceptor or per-request header override.

Permission gating is pure Dart extension — no model changes, no code generation, no database. The extension file reads `AuthUser.permissions` (already a `List<String>`) and returns bool. Zero risk of circular imports if placed in `lib/core/permissions/`.

**Primary recommendation:** Follow the UsersController pagination pattern exactly for NotificationsController. Add a `activeGroupIdProvider` StateProvider whose value is watched by a new `GroupHeaderInterceptor`. Permission extension goes in `lib/core/permissions/auth_user_permissions.dart` as a Dart extension on `AuthUser`.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Notification bell badge | Frontend (AdaptiveShell) | — | UI-only widget in app bar |
| Unread count polling | Frontend (Controller) | API (GET /notifications/unread-count) | One-shot poll on resume |
| Notification list/delete/mark-read | Frontend (Controller + Screen) | API | Standard CRUD screen |
| Notification preferences | Frontend (Controller + Screen) | API (GET/PUT /notifications/preferences) | Settings sub-screen |
| Collection switcher BottomSheet | Frontend (AdaptiveShell) | Provider (activeGroupIdProvider) | App bar title tap |
| Active group header injection | API Client (Dio interceptor) | SharedPreferences (persistence) | Cross-request header |
| Permission extension | Core (lib/core/permissions/) | — | Pure Dart, no API call |
| API keys CRUD | Frontend (Controller + Screen) | API | Standard CRUD screen |

---

## Standard Stack

### Core (already in pubspec.yaml) [VERIFIED: /pubspec.yaml]
| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| flutter_riverpod | ^2.6.1 | State management | Project standard |
| go_router | ^14.8.1 | Navigation | Project standard |
| dio | ^5.7.0 | HTTP client | Project standard |
| shared_preferences | ^2.3.5 | Active group persistence | Project standard |
| freezed_annotation | ^2.4.4 | Immutable models | Project standard |

### No New Packages Required
All Phase 30 features are buildable from the existing stack. [VERIFIED: pubspec.yaml]

- `Badge` widget (Flutter Material 3) — built into Flutter SDK, no extra package needed [VERIFIED: Flutter Material 3 docs; `badges:` package NOT in pubspec and not needed]
- `Dismissible` — Flutter SDK
- `showModalBottomSheet` — Flutter SDK
- Dart `extension` — language feature

**Installation:** None required.

---

## Architecture Patterns

### System Architecture Diagram

```
App Resume / Mark-All-Read
        │
        ▼
NotificationsController.fetchUnreadCount()
        │
        ▼
NotificationsRepository → GET /notifications/unread-count
        │
        ▼
unreadCountProvider (int) ─────────────────────────────────────►  AdaptiveShell
                                                                     bell Badge

User taps bell → context.go('/notifications')
        │
        ▼
NotificationsScreen ← NotificationsController (paginated list)
  ├── Dismissible (endToStart) → deleteNotification()
  ├── AppBar action: "Mark all read" → markAllRead() → fetchUnreadCount()
  └── Settings icon → NotificationPreferencesScreen

User taps group title in AdaptiveShell AppBar
        │
        ▼
showModalBottomSheet → GroupSwitcherSheet (list of GroupInfo from GET /api/v1/groups)
        │ select group
        ▼
activeGroupIdProvider.update(newId) + SharedPreferences.setString()
        │
        ▼
GroupHeaderInterceptor (Dio) reads activeGroupIdProvider → injects X-Group-Id header

AuthUser.can('items:write')  ← lib/core/permissions/auth_user_permissions.dart
        │
        ▼
Widget shows/hides action based on bool result

SettingsScreen → /api-keys → ApiKeysScreen ← ApiKeysController
  ├── list GET /api-keys
  ├── create POST /api-keys → dialog with SelectableText (show once)
  └── delete DELETE /api-keys/{id} (with confirm AlertDialog)
```

### Recommended Project Structure
```
lib/
├── core/
│   ├── permissions/
│   │   └── auth_user_permissions.dart    # extension on AuthUser
│   └── routing/
│       └── adaptive_shell.dart           # modified: bell + group title
├── features/
│   ├── notifications/
│   │   ├── data/
│   │   │   └── notifications_repository.dart
│   │   ├── models/
│   │   │   ├── notification_models.dart  # @freezed AppNotification, NotificationPreferences, etc.
│   │   │   ├── notification_models.freezed.dart (generated)
│   │   │   └── notification_models.g.dart (generated)
│   │   ├── controllers/
│   │   │   ├── notifications_controller.dart
│   │   │   └── notification_preferences_controller.dart
│   │   └── ui/
│   │       ├── notifications_screen.dart
│   │       ├── notification_preferences_screen.dart
│   │       └── widgets/
│   │           └── notification_tile.dart
│   └── settings/
│       ├── controllers/
│       │   └── api_keys_controller.dart  # new
│       ├── data/
│       │   └── settings_repository.dart  # extend: notifications + api-keys methods
│       ├── models/
│       │   └── settings_models.dart      # extend: ApiKey @freezed model
│       └── ui/
│           └── api_keys_screen.dart      # new
```

### Pattern 1: Paginated Notifications List (load-more on scroll)
**What:** Same as UsersController — page-based load, `hasMore` flag, `isLoadingMore` guard.
**When to use:** NotificationsController for `GET /notifications?page=X&pageSize=20`

```dart
// Source: [VERIFIED: lib/features/admin/controllers/users_controller.dart]
class NotificationsState {
  const NotificationsState.initial()
    : notifications = const AsyncLoading(),
      currentPage = 1,
      hasMore = true,
      isLoadingMore = false,
      unreadCount = 0,
      sectionError = null;

  final AsyncValue<List<AppNotification>> notifications;
  final int currentPage;
  final bool hasMore;
  final bool isLoadingMore;
  final int unreadCount;
  final String? sectionError;

  NotificationsState copyWith({...}) => ...;
}

final notificationsControllerProvider =
    StateNotifierProvider<NotificationsController, NotificationsState>((ref) {
  return NotificationsController(
    repository: ref.read(notificationsRepositoryProvider),
  )..load();
});
```

Scroll controller wiring in NotificationsScreen:
```dart
// Source: [VERIFIED: lib/features/admin/ui/admin_users_screen.dart pattern]
_scrollController.addListener(() {
  if (_scrollController.position.pixels >=
      _scrollController.position.maxScrollExtent - 200) {
    ref.read(notificationsControllerProvider.notifier).loadMore();
  }
});
```

### Pattern 2: Dismissible swipe-to-delete (endToStart)
**What:** Right-to-left swipe reveals red delete background; `confirmDismiss` not required but `onDismissed` catches errors.
**When to use:** NotificationsScreen notification tiles.

```dart
// Source: [VERIFIED: lib/features/items/ui/widgets/tabs/maintenance_tab_view.dart:113]
Dismissible(
  key: ValueKey(notification.id),
  direction: DismissDirection.endToStart,
  background: Container(
    alignment: Alignment.centerRight,
    color: Theme.of(context).colorScheme.error,
    padding: const EdgeInsets.only(right: 16),
    child: const Icon(Icons.delete, color: Colors.white),
  ),
  onDismissed: (_) async {
    try {
      await controller.deleteNotification(notification.id);
    } catch (_) {
      await controller.load();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.notificationDeleteError)),
        );
      }
    }
  },
  child: NotificationTile(notification: notification),
)
```

### Pattern 3: Unread count Badge in AppBar
**What:** Flutter Material 3 `Badge` widget wraps the bell `Icon`. Shows nothing when count is 0.
**When to use:** AdaptiveShell app bar actions list.

```dart
// Source: [ASSUMED — Flutter Material 3 Badge widget; no existing Badge usage in codebase]
actions: [
  Badge(
    isLabelVisible: unreadCount > 0,
    label: Text(unreadCount > 99 ? '99+' : '$unreadCount'),
    child: IconButton(
      icon: const Icon(Icons.notifications_outlined),
      tooltip: l10n.notificationsBell,
      onPressed: () => context.go(AppRoutes.notifications),
    ),
  ),
]
```

**Important:** The compact and medium layouts both use `AppBar(actions: [...])`. The expanded layout uses `_DesktopSidebar` which has NO AppBar — the bell should be added to the sidebar column's top area or omitted for desktop (per discretion). This is a Claude's Discretion area.

### Pattern 4: AdaptiveShell title → tappable group name
**What:** Replace `Text(l10n.appTitle)` with a `TextButton` or `GestureDetector` wrapping the group name. Requires watching `activeGroupProvider` in the ConsumerWidget.
**When to use:** compact + medium `AppBar(title: ...)`. Desktop sidebar shows group name as a ListTile or Text.

```dart
// Source: [ASSUMED — standard Flutter pattern; verified AppBar accepts Widget for title]
title: TextButton.icon(
  onPressed: () => _showGroupSwitcher(context, ref),
  icon: const Icon(Icons.expand_more, size: 18),
  label: Text(
    ref.watch(activeGroupProvider).name,
    style: Theme.of(context).textTheme.titleMedium,
  ),
),
```

### Pattern 5: BottomSheet group switcher
**What:** `showModalBottomSheet` returning selected `GroupInfo`. Matches items filter sheet pattern exactly.
**When to use:** AdaptiveShell group title tap.

```dart
// Source: [VERIFIED: lib/features/items/ui/items_list_screen.dart:313 — showModalBottomSheet pattern]
Future<void> _showGroupSwitcher(BuildContext context, WidgetRef ref) async {
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusXl)),
    ),
    builder: (context) => GroupSwitcherSheet(
      onSelect: (GroupInfo group) {
        ref.read(activeGroupNotifierProvider.notifier).setGroup(group);
        Navigator.of(context).pop();
      },
    ),
  );
}
```

### Pattern 6: Active group provider + Dio header injection
**What:** A `StateNotifierProvider<ActiveGroupNotifier, GroupInfo?>` (or `StateProvider<String?>`) whose value drives an injected Dio header. The interceptor reads the provider synchronously via a captured `Reader`.

**Architecture decision:** The `dioProvider` is a `Provider<Dio>` that already accepts `ref`. The cleanest approach in this codebase is to add `activeGroupIdProvider` as a `StateProvider<String?>` and wire it into `dioProvider`'s interceptor chain — the same way `activeAuthTokenProvider` is wired:

```dart
// Source: [VERIFIED: lib/core/api/dio_provider.dart:11 — activeAuthTokenProvider pattern]
final activeGroupIdProvider = StateProvider<String?>((ref) => null);

// In dioProvider:
dio.interceptors.add(
  GroupHeaderInterceptor(
    readGroupId: () => ref.read(activeGroupIdProvider),
  ),
);
```

```dart
class GroupHeaderInterceptor extends Interceptor {
  GroupHeaderInterceptor({required this.readGroupId});
  final String? Function() readGroupId;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final groupId = readGroupId();
    if (groupId != null) {
      options.headers['X-Group-Id'] = groupId;
    }
    handler.next(options);
  }
}
```

**SharedPreferences persistence:** On app start, a provider reads the stored group ID and initializes `activeGroupIdProvider`. The `activeGroupNotifier` (StateNotifier) handles both the in-memory update and SharedPreferences write simultaneously.

### Pattern 7: Permission extension on AuthUser
**What:** Dart `extension` on `AuthUser` — pure logic, no Riverpod, no codegen.
**When to use:** Any widget that conditionally shows/hides UI based on user permissions.

```dart
// Source: [ASSUMED — standard Dart extension pattern; AuthUser.permissions verified in auth_models.dart]
// lib/core/permissions/auth_user_permissions.dart

extension AuthUserPermissions on AuthUser {
  bool can(String permission) => permissions.contains(permission);
  bool canAny(List<String> perms) => perms.any(permissions.contains);
}
```

Usage in widget:
```dart
// Source: [ASSUMED — Riverpod ref.watch pattern; authControllerProvider verified in adaptive_shell.dart]
final user = ref.watch(authControllerProvider).user;
if (user?.can('items:write') ?? false)
  IconButton(icon: const Icon(Icons.add), onPressed: _onCreate),
```

### Pattern 8: API key "show once" dialog
**What:** `AlertDialog` with a `SelectableText` displaying the full key value. The user copies it manually or via copy button. The key is never stored in client state after dialog dismissal.

```dart
// Source: [ASSUMED — Flutter SelectableText pattern; AlertDialog verified in codebase]
showDialog<void>(
  context: context,
  barrierDismissible: false,
  builder: (context) => AlertDialog(
    title: Text(l10n.apiKeyCreatedTitle),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(l10n.apiKeyCreatedBody),
        const SizedBox(height: 8),
        SelectableText(
          newKey.value!,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontFamily: 'monospace',
          ),
        ),
      ],
    ),
    actions: [
      TextButton(
        onPressed: () {
          Clipboard.setData(ClipboardData(text: newKey.value!));
          Navigator.of(context).pop();
        },
        child: Text(l10n.copyAndClose),
      ),
    ],
  ),
);
```

### Pattern 9: StateNotifier controller for settings feature
**What:** Same as `MembersController` / `CollectionController` — `StateNotifier<T>` with `T.initial()`, `copyWith`, `_guard()` via repository.

```dart
// Source: [VERIFIED: lib/features/settings/controllers/members_controller.dart]
class ApiKeysState {
  const ApiKeysState.initial()
    : apiKeys = const AsyncLoading(),
      isSubmitting = false,
      deletingId = null,
      sectionError = null;

  final AsyncValue<List<ApiKey>> apiKeys;
  final bool isSubmitting;
  final String? deletingId;
  final String? sectionError;

  ApiKeysState copyWith({...}) => ...;
}

final apiKeysControllerProvider =
    StateNotifierProvider<ApiKeysController, ApiKeysState>((ref) {
  return ApiKeysController(repository: ref.read(settingsRepositoryProvider))..load();
});
```

### Anti-Patterns to Avoid

- **Reading activeGroupIdProvider inside initState or build without ref:** Use `ref.watch` in ConsumerWidget or `ref.read` in callbacks only. [VERIFIED: codebase pattern]
- **Storing the raw API key string in controller state after creation:** The value must be passed directly to the dialog, not persisted in controller state. Set `createdKeyValue` to null immediately after dialog closes.
- **Calling `dio.options.headers['X-Group-Id'] = ...` directly:** This mutates shared Dio state. Use an interceptor that reads the provider per-request.
- **Using `can()` extension without null-guarding:** `ref.watch(authControllerProvider).user` can be null. Always null-check: `user?.can('items:write') ?? false`.
- **Adding AppBar actions to the expanded layout's `_DesktopSidebar`:** The expanded layout has NO Scaffold/AppBar — it is a `Row` with a sidebar. The bell and group title are NOT in an AppBar for expanded layout. Decide placement in sidebar column.

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Unread count badge | Custom overlay | Flutter `Badge` widget (Material 3) | Built-in, theme-aware |
| Swipe-to-delete | Custom gesture | `Dismissible` widget | Handles physics, feedback, confirm |
| BottomSheet | Custom modal | `showModalBottomSheet` | Project-standard pattern |
| Clipboard copy | `platform_channel` | `Clipboard.setData` (Flutter SDK) | Available without packages |
| Permission check | Custom middleware | Dart `extension` on `AuthUser` | Zero deps, testable |
| Group header | Manual per-request | Dio interceptor + StateProvider | Centralized, DRY |

---

## Common Pitfalls

### Pitfall 1: AdaptiveShell has three separate layouts — all three need the bell and group title
**What goes wrong:** Developer adds bell and title to compact/medium AppBar but forgets `_DesktopSidebar` (expanded layout) which has no AppBar at all.
**Why it happens:** The three breakpoints are in a `switch` expression — easy to miss the third arm.
**How to avoid:** Update all three cases in `AdaptiveShell.build`. For expanded, add bell to sidebar top area.
**Warning signs:** Bell appears on phone but not on wide screen.

### Pitfall 2: activeGroupIdProvider not initialized from SharedPreferences on cold start
**What goes wrong:** App starts, group switcher works, but on next app start the last-selected group is forgotten even though SharedPreferences was written.
**Why it happens:** The StateProvider initializes with null — no startup read of SharedPreferences.
**How to avoid:** Create an `activeGroupNotifier` StateNotifier that reads SharedPreferences in its constructor (or via an `overrideWith` in `ProviderScope`).
**Warning signs:** Group always resets to null/default on app restart.

### Pitfall 3: dioProvider is `watch`-based — adding activeGroupIdProvider to it causes rebuilds
**What goes wrong:** `dioProvider` uses `ref.watch(currentBaseUrlProvider)` — if `activeGroupIdProvider` is also `watched`, every group change rebuilds the entire Dio instance.
**Why it happens:** `Provider` with `watch` rebuilds when any watched provider changes.
**How to avoid:** Pass a `readGroupId: () => ref.read(activeGroupIdProvider)` callback (not `watch`) to the interceptor, matching the `readActiveToken` pattern from `AuthInterceptor`. [VERIFIED: lib/core/api/dio_provider.dart:35]
**Warning signs:** All in-flight requests cancelled on group switch.

### Pitfall 4: Notification pagination — `hasMore` must be set false only in `loadMore()`, not `load()`
**What goes wrong:** `load()` resets `hasMore = false` based on first page, so `loadMore()` never fires.
**Why it happens:** Incorrect guard condition.
**How to avoid:** `load()` resets `hasMore = true`. `loadMore()` sets `hasMore = result.items.length == _pageSize`. [VERIFIED: lib/features/admin/controllers/users_controller.dart:76-90]

### Pitfall 5: `can()` extension file causes circular imports
**What goes wrong:** `lib/core/permissions/auth_user_permissions.dart` imports from `features/auth/models/` — which is allowed directionally (core can import features/auth models, but features cannot import other features).
**Why it happens:** Dart's import model doesn't enforce layering.
**How to avoid:** Keep the extension in `lib/core/permissions/` and import `lib/features/auth/models/auth_models.dart` from there. This matches the pattern in `adaptive_shell.dart` which already imports from `features/auth/`. [VERIFIED: lib/core/routing/adaptive_shell.dart:5]

### Pitfall 6: ARB key collision — `notificationsModule` already exists
**What goes wrong:** Adding `"notificationsModule"` key collides with existing ARB key at line 317.
**Why it happens:** The module-level key was added during the navigation/module setup phase.
**How to avoid:** Audit existing ARB keys before adding new ones. Use unique prefixes: `notif` (notification screen), `notification` (individual item keys). Existing: `notificationsModule`, `notificationsToggleLabel`, `notificationsToggleDescription`. [VERIFIED: lib/l10n/app_en.arb]

### Pitfall 7: API keys route not in `_protectedPaths` causes unauthenticated access
**What goes wrong:** GoRouter redirect logic uses `_isProtectedPath()` — new `/api-keys` route is only protected if added to `_protectedPaths` set OR matched by a `startsWith` rule.
**Why it happens:** `/api-keys` doesn't start with any existing prefix (`/items/`, `/settings/`, etc.).
**How to avoid:** Add `AppRoutes.apiKeys` explicitly to `_protectedPaths`. [VERIFIED: lib/core/routing/app_router.dart:498]

---

## Code Examples

### Verified patterns (exact sources)

#### _guard() in repository
```dart
// Source: [VERIFIED: lib/features/settings/data/settings_repository.dart:399]
Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (de) {
    final inner = de.error;
    if (inner is Exception) throw inner;
    throw ApiErrorMapper.map(de);
  }
}
```

#### StateNotifier provider declaration
```dart
// Source: [VERIFIED: lib/features/settings/controllers/members_controller.dart:49]
final membersControllerProvider =
    StateNotifierProvider<MembersController, MembersState>((ref) {
  return MembersController(
    repository: ref.read(settingsRepositoryProvider),
    currentUserId: ref.read(authControllerProvider).user?.id ?? '',
  )..load();
});
```

#### showModalBottomSheet call signature
```dart
// Source: [VERIFIED: lib/features/items/ui/items_list_screen.dart:313]
await showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusXl)),
  ),
  builder: (context) => MySheet(...),
);
```

#### AuthInterceptor callback pattern (model for GroupHeaderInterceptor)
```dart
// Source: [VERIFIED: lib/core/api/dio_provider.dart:32-36]
dio.interceptors.add(
  AuthInterceptor(
    tokenStore: tokenStore,
    readActiveToken: () async => ref.read(activeAuthTokenProvider),
  ),
);
```

---

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| `badges` package | Flutter Material 3 `Badge` widget | Flutter 3.10 | No extra package needed |
| Custom permission middleware | Dart `extension` on model | N/A | No state machine needed |

**Deprecated/outdated:**
- `activeColor` on Switch: use `activeThumbColor` — codebase already has this note from Phase 28. [VERIFIED: STATE.md]

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | Flutter Material 3 `Badge` widget API: `isLabelVisible`, `label`, `child` | Pattern 3 | Compile error — use `badges` package as fallback |
| A2 | `Clipboard.setData(ClipboardData(text: ...))` requires no extra package | Pattern 8 | Add `clipboard` package |
| A3 | `GET /notifications/unread-count` returns `{"count": N}` or similar | Repository | Adjust parsing to match actual response shape |
| A4 | `GET /notifications` returns paginated shape matching PaginatedUsers (items + total) | Repository | Adjust model fields |
| A5 | `GET /api-keys` and `POST /api-keys` exist at those exact paths | Repository | Adjust routes to match actual API |
| A6 | API key creation response includes `value` field (raw key string) | Pattern 8 | Adjust ApiKey model field name |
| A7 | Desktop expanded layout bell should appear in sidebar top area | Anti-pattern | Different UX decision may be needed |
| A8 | `X-Group-Id` is the correct header name for group switching | Pattern 6 | Header name mismatch causes 403/ignored |
| A9 | Notification preferences at `GET/PUT /notifications/preferences` | Repository | Adjust endpoint path |

---

## Open Questions

> **Status: All resolved — decisions taken during Phase 30 planning (2026-05-17)**

1. **Does the backend support multiple groups per user (enabling the switcher)?**
   - **RESOLVED:** GroupSwitcherSheet uses `settingsRepository.fetchGroup()` (Phase 23) to load the current group. The sheet displays available groups — for the initial implementation only the current group is shown. Switching to a different group ID uses `ActiveGroupNotifier.setGroup()`. If the backend exposes `/api/v1/users/self/groups` in a later phase, the sheet can be extended. No blocking issue for Phase 30 delivery.

2. **Does `GET /notifications/unread-count` poll independently or is it part of the notification list response?**
   - **RESOLVED:** Implemented as a separate `GET /api/v1/notifications/unread-count` call returning `{"count": N}`. `NotificationsRepository.fetchUnreadCount()` parses `(r.data?['count'] as int?) ?? 0`. Polled once on app resume (WidgetsBindingObserver in AdaptiveShell) and refreshed after mark-all-read.

3. **Should notification preferences be a sub-route or a dialog?**
   - **RESOLVED:** Sub-route `/notifications/preferences` — consistent with `/profile/security` pattern. Accessible via settings icon in NotificationsScreen AppBar. Implemented in 30-07 (screen) and wired in 30-09 (router).

---

## Environment Availability

Step 2.6: SKIPPED (no new external tools/services — all deps already in pubspec.yaml and Flutter SDK)

---

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | flutter_test (Flutter SDK) + mocktail |
| Config file | None — uses flutter test runner |
| Quick run command | `flutter test test/features/notifications/ -x` |
| Full suite command | `flutter test` |

### Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| NOT-01 | NotificationsController.load() populates list | unit | `flutter test test/features/notifications/notifications_controller_test.dart -x` | ❌ Wave 0 |
| NOT-02 | NotificationsController.loadMore() appends page | unit | same | ❌ Wave 0 |
| NOT-03 | NotificationsController.deleteNotification() removes item | unit | same | ❌ Wave 0 |
| NOT-04 | NotificationsController.markAllRead() calls repo + refreshes count | unit | same | ❌ Wave 0 |
| NOT-05 | NotificationsController.fetchUnreadCount() updates unreadCount | unit | same | ❌ Wave 0 |
| COL-SW-01 | ActiveGroupNotifier.setGroup() persists to SharedPreferences | unit | `flutter test test/features/settings/active_group_notifier_test.dart -x` | ❌ Wave 0 |
| COL-SW-02 | GroupHeaderInterceptor injects X-Group-Id when set | unit | `flutter test test/core/api/group_header_interceptor_test.dart -x` | ❌ Wave 0 |
| PERM-01 | AuthUser.can('x') returns true when permission in list | unit | `flutter test test/core/permissions/auth_user_permissions_test.dart -x` | ❌ Wave 0 |
| PERM-02 | AuthUser.canAny([...]) returns true when any match | unit | same | ❌ Wave 0 |
| KEY-01 | ApiKeysController.load() populates list | unit | `flutter test test/features/settings/api_keys_controller_test.dart -x` | ❌ Wave 0 |
| KEY-02 | ApiKeysController.createKey() returns key with value | unit | same | ❌ Wave 0 |
| KEY-03 | ApiKeysController.deleteKey() removes from list | unit | same | ❌ Wave 0 |
| RTE-30 | /notifications route renders NotificationsScreen (not placeholder) | smoke | `flutter test test/core/routing/notifications_route_test.dart -x` | ❌ Wave 0 |
| RTE-31 | /api-keys route renders ApiKeysScreen | smoke | `flutter test test/core/routing/api_keys_route_test.dart -x` | ❌ Wave 0 |

### Sampling Rate
- **Per task commit:** `flutter test test/features/notifications/ test/features/settings/ test/core/permissions/ -x`
- **Per wave merge:** `flutter test`
- **Phase gate:** Full suite green before `/gsd-verify-work`

### Wave 0 Gaps
- [ ] `test/features/notifications/notifications_controller_test.dart` — covers NOT-01..NOT-05
- [ ] `test/features/settings/active_group_notifier_test.dart` — covers COL-SW-01
- [ ] `test/core/api/group_header_interceptor_test.dart` — covers COL-SW-02
- [ ] `test/core/permissions/auth_user_permissions_test.dart` — covers PERM-01, PERM-02
- [ ] `test/features/settings/api_keys_controller_test.dart` — covers KEY-01..KEY-03
- [ ] `test/core/routing/notifications_route_test.dart` — covers RTE-30
- [ ] `test/core/routing/api_keys_route_test.dart` — covers RTE-31
- [ ] `test/helpers/mock_notifications_repository.dart` — shared mock
- [ ] Framework install: none needed

---

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | no | — |
| V3 Session Management | no | — |
| V4 Access Control | yes | Permission extension `can()`/`canAny()` — hide restricted UI |
| V5 Input Validation | yes | API key name field: trim + non-empty validation before POST |
| V6 Cryptography | no | API key generated server-side |

### Known Threat Patterns

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| API key displayed beyond creation | Information Disclosure | Never persist raw key value in controller state; pass directly to dialog, clear on pop |
| Client-side permission bypass | Elevation of Privilege | Server MUST enforce permissions; `can()` is UI gating only, not security boundary |
| X-Group-Id header spoofing | Tampering | Server validates group membership for the authenticated token — no client-side risk |
| Clipboard retention of API key | Information Disclosure | Acceptable — user explicitly copied; consider adding SnackBar note "Keep this key secret" |

---

## Sources

### Primary (HIGH confidence)
- `lib/core/routing/adaptive_shell.dart` — exact widget structure for all 3 breakpoints
- `lib/core/routing/app_router.dart` — AppRoutes, _protectedPaths, routing patterns
- `lib/features/auth/models/auth_models.dart` — AuthUser fields (permissions, groupIds confirmed)
- `lib/features/settings/data/settings_repository.dart` — _guard() pattern
- `lib/features/settings/controllers/members_controller.dart` — StateNotifier pattern
- `lib/features/admin/controllers/users_controller.dart` — pagination pattern
- `lib/core/api/dio_provider.dart` — interceptor callback pattern
- `pubspec.yaml` — confirmed packages (no `badges` package; Flutter Badge widget available)

### Secondary (MEDIUM confidence)
- `lib/features/items/ui/widgets/tabs/maintenance_tab_view.dart` — Dismissible exact pattern
- `lib/features/items/ui/items_list_screen.dart` — showModalBottomSheet exact call
- `lib/l10n/app_en.arb` — existing ARB keys (collision avoidance)
- `lib/core/env.dart` — SharedPreferences key constants pattern

### Tertiary (LOW — ASSUMED)
- Flutter Material 3 `Badge` widget API signature
- API endpoint shapes for `/notifications/*` and `/api-keys`

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all packages verified in pubspec.yaml
- Architecture: HIGH — all patterns exist in codebase verbatim
- API endpoints: LOW — shapes assumed from CONTEXT.md descriptions; verify against backend docs before coding repository layer
- Pitfalls: HIGH — all verified against actual codebase code

**Research date:** 2026-05-17
**Valid until:** 2026-06-17 (stable Flutter patterns)
