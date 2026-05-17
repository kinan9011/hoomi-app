# Phase 31: Cross-Cutting -- Real-Time Updates, Global Search, Polish - Pattern Map

**Mapped:** 2026-05-17
**Files analyzed:** 19 (9 new source, 2 modified, 8 new tests)
**Analogs found:** 19 / 19

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|-------------------|------|-----------|----------------|---------------|
| `lib/core/websocket/websocket_service.dart` | service | streaming | `lib/core/api/auth_token_store.dart` + `lib/core/api/dio_provider.dart` | role-match |
| `lib/core/websocket/websocket_event.dart` | model | event-driven | `lib/features/notifications/models/notification_models.dart` | exact |
| `lib/core/websocket/websocket_provider.dart` | provider | event-driven | `lib/core/api/dio_provider.dart` + `lib/features/notifications/controllers/notifications_controller.dart` | role-match |
| `lib/features/search/ui/global_search_overlay.dart` | component | request-response | `lib/features/items/ui/items_list_screen.dart` + `lib/features/items/ui/widgets/items_search_field.dart` | role-match |
| `lib/features/search/ui/search_result_tile.dart` | component | request-response | `lib/features/items/ui/widgets/item_card.dart` | exact |
| `lib/features/search/data/recent_searches_store.dart` | service | CRUD | `lib/core/api/server_config_provider.dart` (SharedPreferencesServerStore) | exact |
| `lib/features/shell/widgets/quick_create_fab.dart` | component | event-driven | `lib/features/shell/widgets/notification_bell.dart` | exact |
| `lib/features/shell/widgets/quick_create_sheet.dart` | component | event-driven | `lib/features/shell/widgets/group_switcher_sheet.dart` | exact |
| `lib/features/shell/widgets/keyboard_shortcuts_dialog.dart` | component | request-response | `lib/features/shell/widgets/group_switcher_sheet.dart` | role-match |
| `lib/core/routing/adaptive_shell.dart` (MODIFY) | component | event-driven | self -- existing file | exact |
| `pubspec.yaml` (MODIFY) | config | -- | self | exact |
| `test/core/websocket/websocket_service_test.dart` | test | unit | `test/features/analytics/analytics_controller_test.dart` | role-match |
| `test/core/websocket/websocket_provider_test.dart` | test | unit | `test/features/analytics/analytics_controller_test.dart` | role-match |
| `test/features/search/global_search_overlay_test.dart` | test | widget | `test/core/routing/adaptive_shell_test.dart` | role-match |
| `test/features/search/recent_searches_store_test.dart` | test | unit | `test/core/permissions/auth_user_permissions_test.dart` | role-match |
| `test/features/shell/quick_create_fab_test.dart` | test | widget | `test/core/routing/adaptive_shell_test.dart` | role-match |
| `test/features/shell/quick_create_sheet_test.dart` | test | widget | `test/core/routing/adaptive_shell_test.dart` | role-match |
| `test/core/routing/adaptive_shell_shortcuts_test.dart` | test | widget | `test/core/routing/adaptive_shell_test.dart` | exact |
| `test/features/items/item_form_shortcuts_test.dart` | test | widget | `test/core/routing/adaptive_shell_test.dart` | role-match |

---

## Pattern Assignments

### `lib/core/websocket/websocket_service.dart` (service, streaming)

**Analog:** `lib/core/api/auth_token_store.dart` (lines 1-27) + `lib/core/api/dio_provider.dart` (lines 1-51)

**Imports pattern** -- follow core service style (auth_token_store.dart lines 1-5):
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../auth/secure_storage_provider.dart';
import '../env.dart';
```
For WebSocket service, adapt to:
```dart
import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:web_socket_channel/web_socket_channel.dart';

import 'websocket_event.dart';
```

**Provider registration pattern** (auth_token_store.dart lines 7-9):
```dart
final authTokenStoreProvider = Provider<AuthTokenStore>((ref) {
  return AuthTokenStore(ref.read(secureStorageProvider));
});
```

**Service class pattern** -- constructor with dependencies (auth_token_store.dart lines 11-27):
```dart
class AuthTokenStore {
  const AuthTokenStore(this._storage);

  final FlutterSecureStorage _storage;

  Future<String?> readToken() {
    return _storage.read(key: Env.authTokenKey);
  }

  Future<void> writeToken(String token) {
    return _storage.write(key: Env.authTokenKey, value: token);
  }

  Future<void> clearToken() {
    return _storage.delete(key: Env.authTokenKey);
  }
}
```

**URL derivation pattern** (dio_provider.dart lines 15-19):
```dart
final dioProvider = Provider<Dio>((ref) {
  final baseUrl = ref.watch(currentBaseUrlProvider);
  final tokenStore = ref.watch(authTokenStoreProvider);
  final timeout = Duration(seconds: Env.requestTimeoutSeconds);
```
WebSocket URL should derive from `currentBaseUrlProvider`, replacing `http` with `ws`.

**Auth token access pattern** (dio_provider.dart lines 13, 36):
```dart
final activeAuthTokenProvider = StateProvider<String?>((ref) => null);
// ...
readActiveToken: () async => ref.read(activeAuthTokenProvider),
```

---

### `lib/core/websocket/websocket_event.dart` (model, event-driven)

**Analog:** `lib/features/notifications/models/notification_models.dart` (lines 1-51)

**Freezed model file pattern** (notification_models.dart lines 1-6):
```dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_models.freezed.dart';
part 'notification_models.g.dart';
```

**Freezed class with fromJson pattern** (notification_models.dart lines 9-23):
```dart
@freezed
class AppNotification with _$AppNotification {
  const factory AppNotification({
    required String id,
    required String title,
    required String message,
    required bool isRead,
    required DateTime createdAt,
    String? actionUrl,
    String? type,
  }) = _AppNotification;

  factory AppNotification.fromJson(Map<String, dynamic> json) =>
      _$AppNotificationFromJson(json);
}
```

**For WsEvent union type** -- use freezed union pattern. No existing codebase analog uses freezed unions, but the standard freezed pattern applies. Follow item_models.dart conventions for `@JsonKey` and `@Default` annotations.

---

### `lib/core/websocket/websocket_provider.dart` (provider, event-driven)

**Analog:** `lib/core/api/dio_provider.dart` (lines 1-51) + `lib/features/notifications/controllers/notifications_controller.dart` (lines 1-57)

**Provider definition pattern** (dio_provider.dart lines 15-17):
```dart
final dioProvider = Provider<Dio>((ref) {
  final baseUrl = ref.watch(currentBaseUrlProvider);
  final tokenStore = ref.watch(authTokenStoreProvider);
```

**StateNotifierProvider pattern** (notifications_controller.dart lines 52-57):
```dart
final notificationsControllerProvider =
    StateNotifierProvider<NotificationsController, NotificationsState>((ref) {
  return NotificationsController(
    repository: ref.read(notificationsRepositoryProvider),
  )..load();
});
```

**Provider invalidation targets** -- controllers that WS events should invalidate:
- `itemsControllerProvider` (items_controller.dart line 118)
- `dashboardControllerProvider` (imported in adaptive_shell_test.dart line 14)
- `taxonomyControllerProvider` (imported in items_list_screen.dart line 16)
- `notificationsControllerProvider` (notifications_controller.dart line 52)

---

### `lib/features/search/ui/global_search_overlay.dart` (component, request-response)

**Analog:** `lib/features/items/ui/items_list_screen.dart` (lines 1-505) + `lib/features/items/ui/widgets/items_search_field.dart` (lines 1-106)

**ConsumerStatefulWidget pattern** (items_list_screen.dart lines 33-54):
```dart
class ItemsListScreen extends ConsumerStatefulWidget {
  const ItemsListScreen({super.key});

  @override
  ConsumerState<ItemsListScreen> createState() => _ItemsListScreenState();
}

class _ItemsListScreenState extends ConsumerState<ItemsListScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
```

**Debounced search pattern** (items_controller.dart lines 197-203):
```dart
void updateSearch(String value) {
  _searchDebounce?.cancel();
  _searchDebounce = Timer(const Duration(milliseconds: 350), () {
    unawaited(
      _applyQuery(state.query.copyWith(search: value.trim(), page: 1)),
    );
  });
}
```

**Search field TextField pattern** (items_search_field.dart lines 40-63):
```dart
TextField(
  controller: controller,
  onChanged: onChanged,
  onSubmitted: onSubmitted,
  decoration: InputDecoration(
    hintText: hintText,
    prefixIcon: const Icon(Icons.search),
    suffixIcon: controller.text.isNotEmpty
        ? IconButton(
            tooltip: l10n.itemsClearSearch,
            onPressed: () {
              controller.clear();
              onChanged('');
            },
            icon: const Icon(Icons.close),
          )
        : null,
  ),
),
```

**GoRouter navigation from result** (items_list_screen.dart line 231):
```dart
onOpenItem: (itemId) =>
    context.go(AppRoutes.itemDetail(itemId)),
```

**Localization access pattern** (items_list_screen.dart line 58):
```dart
final l10n = AppLocalizations.of(context)!;
```

**Empty state pattern** (items_list_screen.dart lines 206-214):
```dart
EmptyStateView(
  icon: Icons.inventory_2_outlined,
  title: state.hasActiveQuery
      ? l10n.itemsNoResultsTitle
      : l10n.itemsEmptyTitle,
  subtitle: state.hasActiveQuery
      ? l10n.itemsNoResultsBody
      : l10n.itemsEmptyBody,
),
```

---

### `lib/features/search/ui/search_result_tile.dart` (component, request-response)

**Analog:** `lib/features/items/ui/widgets/item_card.dart`

**Pattern:** Small stateless widget displaying `ItemSummary` data. Copy the imports pattern, theme usage, and `HoomiSpacing` constants from existing item widgets. Use `ConsumerWidget` if accessing providers, otherwise `StatelessWidget`.

**Widget callback pattern** (items_search_field.dart lines 7-12):
```dart
const ItemsSearchField({
  super.key,
  required this.controller,
  required this.hintText,
  // ... callbacks
  required this.onChanged,
});
```

---

### `lib/features/search/data/recent_searches_store.dart` (service, CRUD)

**Analog:** `lib/core/api/server_config_provider.dart` (lines 7-52)

**SharedPreferences store pattern** (server_config_provider.dart lines 13-27):
```dart
class SharedPreferencesServerStore implements ServerPreferencesStore {
  SharedPreferencesServerStore(this._preferences);

  final SharedPreferencesAsync _preferences;

  @override
  Future<String?> getString(String key) => _preferences.getString(key);

  @override
  Future<void> setString(String key, String value) =>
      _preferences.setString(key, value);

  @override
  Future<void> remove(String key) => _preferences.remove(key);
}
```

**SharedPreferencesAsync usage in controller** (items_controller.dart lines 132, 374-376):
```dart
final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

// Reading:
final stored = await _prefs.getString(Env.itemsViewModeKey);

// Writing:
await _prefs.setString(Env.itemsViewModeKey, mode.name);
```

**Env constants key pattern** (env.dart lines 21-52):
```dart
/// SharedPreferences key for items list view mode. Values: 'grid' (default), 'table'.
static const String itemsViewModeKey = 'items_view_mode';
```
Add `static const String recentSearchesKey = 'recent_searches';` and `static const int globalSearchDebounceMsec = 300;` to `Env`.

---

### `lib/features/shell/widgets/quick_create_fab.dart` (component, event-driven)

**Analog:** `lib/features/shell/widgets/notification_bell.dart` (lines 1-33)

**Self-contained ConsumerWidget in shell** (notification_bell.dart lines 1-33):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../l10n/app_localizations.dart';
import '../../notifications/controllers/notifications_controller.dart';

class NotificationBell extends ConsumerWidget {
  const NotificationBell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final unreadCount =
        ref.watch(notificationsControllerProvider).unreadCount;

    return Badge(
      isLabelVisible: unreadCount > 0,
      label: Text(unreadCount > 99 ? '99+' : '$unreadCount'),
      child: IconButton(
        icon: Icon(unreadCount > 0
            ? Icons.notifications
            : Icons.notifications_outlined),
        tooltip: l10n.notifBell,
        onPressed: () => context.go(AppRoutes.notifications),
      ),
    );
  }
}
```

**Permission gating pattern** (auth_user_permissions.dart lines 1-10):
```dart
import 'package:hoomi_app/features/auth/models/auth_models.dart';

extension AuthUserPermissions on AuthUser {
  bool can(String permission) => permissions.contains(permission);
  bool canAny(List<String> perms) => perms.any(permissions.contains);
}
```

**Auth state watch for permissions** (adaptive_shell.dart lines 174-175):
```dart
final isSuperuser =
    ref.watch(authControllerProvider).user?.isSuperuser ?? false;
```
For FAB, use: `final user = ref.watch(authControllerProvider).user;` then `user.can('items:write')`.

---

### `lib/features/shell/widgets/quick_create_sheet.dart` (component, event-driven)

**Analog:** `lib/features/shell/widgets/group_switcher_sheet.dart` (lines 1-111)

**Bottom sheet widget structure** (group_switcher_sheet.dart lines 49-109):
```dart
return Container(
  padding: const EdgeInsets.only(bottom: HoomiSpacing.lg),
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      const SizedBox(height: HoomiSpacing.sm),
      Container(
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.outlineVariant,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
      const SizedBox(height: HoomiSpacing.md),
      Text(l10n.groupSwitcherTitle,
          style: Theme.of(context).textTheme.titleMedium),
      const SizedBox(height: HoomiSpacing.sm),
      // ... ListTile options ...
    ],
  ),
);
```

**Bottom sheet invocation pattern** (collection_switcher.dart lines 34-45):
```dart
Future<void> _showGroupSwitcher(BuildContext context) async {
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusXl),
      ),
    ),
    builder: (_) => const GroupSwitcherSheet(),
  );
}
```

**Navigation from sheet** (group_switcher_sheet.dart lines 95-99):
```dart
onTap: () {
  // perform action
  Navigator.of(context).pop();
},
```

---

### `lib/features/shell/widgets/keyboard_shortcuts_dialog.dart` (component, request-response)

**Analog:** `lib/features/shell/widgets/group_switcher_sheet.dart` (dialog layout)

**Dialog pattern:** Use `showDialog` with `AlertDialog` or `SimpleDialog`. Follow the same imports and theme patterns as `group_switcher_sheet.dart`. The dialog lists keyboard shortcuts in a `Column` of `ListTile`s with leading `Text` for the key combo and title `Text` for the action description.

**Theme and spacing pattern** (group_switcher_sheet.dart lines 1-5):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
```

---

### `lib/core/routing/adaptive_shell.dart` (MODIFY -- add search, shortcuts, WS banner)

**Current structure** (adaptive_shell.dart lines 1-241):

**AppBar actions pattern** (lines 56-57):
```dart
actions: const [NotificationBell()],
```
Add search icon button before `NotificationBell()` in actions list.

**Existing imports to extend** (lines 1-13):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/auth_controller.dart';
import '../../features/notifications/controllers/notifications_controller.dart';
import '../../features/shell/widgets/collection_switcher.dart';
import '../../features/shell/widgets/notification_bell.dart';
import '../../l10n/app_localizations.dart';
import '../theme/breakpoints.dart';
import '../theme/hoomi_spacing.dart';
import 'module_drawer.dart';
import 'navigation_destinations.dart';
```
Add imports for search overlay, quick create sheet, keyboard shortcuts dialog, and WS provider.

**ConsumerStatefulWidget with WidgetsBindingObserver** (lines 15-44):
```dart
class AdaptiveShell extends ConsumerStatefulWidget {
  const AdaptiveShell({super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;

  @override
  ConsumerState<AdaptiveShell> createState() => _AdaptiveShellState();
}

class _AdaptiveShellState extends ConsumerState<AdaptiveShell>
    with WidgetsBindingObserver {
```

**Build method structure** (lines 46-114) -- the `switch (breakpoint)` returns different Scaffolds per breakpoint. The `Shortcuts`+`Actions` wrapper should wrap the entire return value.

**Desktop sidebar** (lines 156-223) -- `NotificationBell` at line 191. Add search icon similarly.

---

## Shared Patterns

### Authentication State Access
**Source:** `lib/features/auth/auth_controller.dart` lines 52-60, 216-225
**Apply to:** `websocket_provider.dart` (connect on authenticated, disconnect on logout), `quick_create_fab.dart` (permission gating)
```dart
final authControllerProvider = StateNotifierProvider<AuthController, AuthState>(
  (ref) {
    return AuthController(
      read: ref.read,
      repository: ref.read(authRepositoryProvider),
      tokenStore: ref.read(authTokenStoreProvider),
    )..checkSession();
  },
);

// Logout lifecycle (line 216-225):
Future<void> logout() async {
  try {
    await _repository.logout();
  } catch (_) {
  } finally {
    await _clearSession();
    state = const AuthState(status: AuthStatus.unauthenticated);
  }
}
```

### Permission Gating
**Source:** `lib/core/permissions/auth_user_permissions.dart` lines 1-10
**Apply to:** `quick_create_fab.dart`, `quick_create_sheet.dart`
```dart
extension AuthUserPermissions on AuthUser {
  bool can(String permission) => permissions.contains(permission);
  bool canAny(List<String> perms) => perms.any(permissions.contains);
}
```

### Error Handling
**Source:** `lib/core/api/app_exception.dart` (referenced), `lib/features/notifications/controllers/notifications_controller.dart` lines 67-86
**Apply to:** `websocket_service.dart` (connection errors), `recent_searches_store.dart` (storage errors)
```dart
// Silent failure pattern (notifications_controller.dart lines 140-149):
Future<void> fetchUnreadCount() async {
  try {
    final count = await _repository.fetchUnreadCount();
    if (mounted) {
      state = state.copyWith(unreadCount: count);
    }
  } catch (_) {
    // Silent failure -- badge shows stale count
  }
}
```

### Localization
**Source:** `lib/l10n/app_localizations.dart` (used everywhere)
**Apply to:** All UI files -- search overlay, FAB, sheet, dialog
```dart
final l10n = AppLocalizations.of(context)!;
```

### Env Constants
**Source:** `lib/core/env.dart` lines 1-53
**Apply to:** `recent_searches_store.dart`, `websocket_service.dart`, `global_search_overlay.dart`
```dart
// Existing constants to reference:
static const int searchMinChars = 2;        // line 49
static const int searchDebounceMsec = 400;  // line 52

// New constants to add:
static const String recentSearchesKey = 'recent_searches';
static const int globalSearchDebounceMsec = 300;
static const int wsMaxBackoffSeconds = 30;
```

### Bottom Sheet Invocation
**Source:** `lib/features/shell/widgets/collection_switcher.dart` lines 34-45
**Apply to:** `quick_create_fab.dart` (opens `quick_create_sheet.dart`)
```dart
await showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(
      top: Radius.circular(HoomiSpacing.radiusXl),
    ),
  ),
  builder: (_) => const GroupSwitcherSheet(),
);
```

### StateNotifier + copyWith State
**Source:** `lib/features/notifications/controllers/notifications_controller.dart` lines 6-50
**Apply to:** Any new controller if needed for search overlay state
```dart
class NotificationsState {
  const NotificationsState({
    required this.notifications,
    // ...
  });

  const NotificationsState.initial()
    : notifications = const AsyncLoading(),
      // ...

  NotificationsState copyWith({
    AsyncValue<List<AppNotification>>? notifications,
    // ...
  }) {
    return NotificationsState(
      notifications: notifications ?? this.notifications,
      // ...
    );
  }
}
```

### Test Patterns

**Unit test with mocktail** (analytics_controller_test.dart lines 1-11, 42-53):
```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mocktail/mocktail.dart';

class MockAnalyticsRepository extends Mock implements AnalyticsRepository {}

void main() {
  late MockAnalyticsRepository mockRepo;
  late ProviderContainer container;

  setUp(() {
    mockRepo = MockAnalyticsRepository();
  });

  tearDown(() {
    container.dispose();
  });
```

**Widget test with ProviderScope overrides** (adaptive_shell_test.dart lines 212-258):
```dart
Future<void> pumpShellApp(
  WidgetTester tester, {
  required double width,
  String initialLocation = AppRoutes.dashboard,
}) async {
  tester.view.physicalSize = Size(width, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final container = ProviderContainer();
  addTearDown(container.dispose);
  // ... fake controllers ...

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authControllerProvider.overrideWith((ref) => controller),
        dashboardControllerProvider.overrideWith((ref) => dashboardController),
        itemsControllerProvider.overrideWith((ref) => itemsController),
        // ...
      ],
      child: const HoomiApp(),
    ),
  );
  await tester.pumpAndSettle();
}
```

**Fake controller pattern** (adaptive_shell_test.dart lines 115-129):
```dart
class _ShellTestController extends AuthController {
  _ShellTestController({
    required super.read,
    required super.repository,
    required super.tokenStore,
  }) {
    state = const AuthState(
      status: AuthStatus.authenticated,
      user: _authenticatedUser,
    );
  }

  @override
  Future<void> checkSession() async {}
}
```

**Simple unit test pattern** (auth_user_permissions_test.dart lines 1-36):
```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/permissions/auth_user_permissions.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';

void main() {
  group('AuthUserPermissions', () {
    test('PERM-01: can() returns true when permission present in list', () {
      const user = AuthUser(
        id: 'u1',
        name: 'Test',
        email: 't@t.com',
        isSuperuser: false,
        isBlocked: false,
        isOwner: false,
        permissions: ['items:write'],
      );
      expect(user.can('items:write'), isTrue);
    });
  });
}
```

---

## No Analog Found

| File | Role | Data Flow | Reason |
|------|------|-----------|--------|
| (none) | -- | -- | All files have analogs in the existing codebase |

**Note:** `StreamProvider` is not yet used anywhere in the codebase. The `websocket_provider.dart` file introduces this pattern for the first time. The planner should reference RESEARCH.md Pattern 2 for the StreamProvider usage pattern, combined with the existing `Provider`/`StateNotifierProvider` registration conventions from `dio_provider.dart` and `notifications_controller.dart`.

---

## Metadata

**Analog search scope:** `lib/core/`, `lib/features/shell/`, `lib/features/items/`, `lib/features/notifications/`, `lib/features/auth/`, `lib/features/dashboard/`, `test/core/`, `test/features/`
**Files scanned:** 28 source files read, 12 directories searched
**Pattern extraction date:** 2026-05-17
