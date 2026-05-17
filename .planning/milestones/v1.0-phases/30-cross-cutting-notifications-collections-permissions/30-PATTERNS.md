# Phase 30: Cross-Cutting — Notifications, Collections, Permissions - Pattern Map

**Mapped:** 2026-05-17
**Files analyzed:** 11 new/modified files
**Analogs found:** 10 / 11

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|---|---|---|---|---|
| `lib/core/permissions/auth_user_permissions.dart` | utility | transform | `lib/features/auth/models/auth_models.dart` | role-match (extension on same model) |
| `lib/features/notifications/data/notifications_repository.dart` | repository | CRUD + request-response | `lib/features/settings/data/settings_repository.dart` | exact |
| `lib/features/notifications/controllers/notifications_controller.dart` | controller | CRUD + pagination | `lib/features/admin/controllers/users_controller.dart` | exact |
| `lib/features/notifications/models/notification_models.dart` | model | transform | `lib/features/settings/models/settings_models.dart` | exact |
| `lib/features/notifications/ui/notifications_screen.dart` | screen | request-response | `lib/features/admin/ui/admin_users_screen.dart` | exact |
| `lib/features/shell/widgets/notification_bell.dart` | widget | event-driven | `lib/core/routing/adaptive_shell.dart` (actions) | role-match |
| `lib/features/shell/widgets/collection_switcher.dart` | widget | event-driven | `lib/features/items/ui/items_list_screen.dart` (showModalBottomSheet) | role-match |
| `lib/features/settings/data/settings_repository.dart` | repository | CRUD | self (extend) | self-extension |
| `lib/features/settings/models/settings_models.dart` | model | transform | self (extend) | self-extension |
| `lib/features/settings/ui/api_keys_screen.dart` | screen | CRUD | `lib/features/admin/ui/admin_users_screen.dart` | role-match |
| `lib/core/routing/app_router.dart` | config | request-response | self (extend) | self-extension |

---

## Pattern Assignments

### `lib/core/permissions/auth_user_permissions.dart` (utility, transform)

**Analog:** `lib/features/auth/models/auth_models.dart`

**Imports pattern** — copy exactly:
```dart
import 'package:hoomi/features/auth/models/auth_models.dart';
```

**Core pattern** — pure Dart extension, no Riverpod, no codegen:
```dart
extension AuthUserPermissions on AuthUser {
  bool can(String permission) => permissions.contains(permission);
  bool canAny(List<String> perms) => perms.any(permissions.contains);
}
```

**Usage pattern in widgets** — null-guard is mandatory:
```dart
// ref.watch(authControllerProvider).user is nullable
final user = ref.watch(authControllerProvider).user;
if (user?.can('items:write') ?? false)
  IconButton(icon: const Icon(Icons.add), onPressed: _onCreate),
```

**Notes:**
- `AuthUser.permissions` confirmed as `@Default(<String>[]) List<String> permissions` at `lib/features/auth/models/auth_models.dart:59`
- Zero codegen — no `part` directives needed
- Import in widgets via `package:hoomi/core/permissions/auth_user_permissions.dart`
- `adaptive_shell.dart` already imports `features/auth/auth_controller.dart` — same directional import is safe here

---

### `lib/features/notifications/data/notifications_repository.dart` (repository, CRUD + request-response)

**Analog:** `lib/features/settings/data/settings_repository.dart`

**Imports pattern** (lines 1-14 of analog):
```dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../models/notification_models.dart';
```

**Provider declaration pattern** (analog line 12-14):
```dart
final notificationsRepositoryProvider = Provider<NotificationsRepository>((ref) {
  return NotificationsRepository(ref.read(dioProvider));
});
```

**Constructor pattern** (analog lines 16-19):
```dart
class NotificationsRepository {
  const NotificationsRepository(this._dio);
  final Dio _dio;
```

**Core CRUD method pattern** — GET list (analog lines 22-27):
```dart
Future<PaginatedResult<AppNotification>> fetchNotifications({
  required int page,
  required int pageSize,
}) async {
  final r = await _guard(
    () => _dio.get<Map<String, dynamic>>(
      '/api/v1/notifications',
      queryParameters: {'page': page, 'pageSize': pageSize},
    ),
  );
  return PaginatedResult.fromJson(r.data ?? {}, AppNotification.fromJson);
}

Future<int> fetchUnreadCount() async {
  final r = await _guard(
    () => _dio.get<Map<String, dynamic>>('/api/v1/notifications/unread-count'),
  );
  return (r.data?['count'] as int?) ?? 0;
}

Future<void> deleteNotification(String id) async {
  await _guard(
    () => _dio.delete<void>('/api/v1/notifications/$id'),
  );
}

Future<void> markAllRead() async {
  await _guard(
    () => _dio.put<void>('/api/v1/notifications/read-all', data: {}),
  );
}
```

**_guard() pattern** — copy verbatim from analog lines 399-409:
```dart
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

---

### `lib/features/notifications/controllers/notifications_controller.dart` (controller, CRUD + pagination)

**Analog:** `lib/features/admin/controllers/users_controller.dart` (lines 1-165)

**Imports pattern** (analog lines 1-4):
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/notifications_repository.dart';
import '../models/notification_models.dart';
```

**State class pattern** — copy UsersState shape, add `unreadCount` (analog lines 6-57):
```dart
class NotificationsState {
  const NotificationsState({
    required this.notifications,
    required this.currentPage,
    required this.hasMore,
    required this.isLoadingMore,
    required this.unreadCount,
    this.sectionError,
  });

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

  NotificationsState copyWith({
    AsyncValue<List<AppNotification>>? notifications,
    int? currentPage,
    bool? hasMore,
    bool? isLoadingMore,
    int? unreadCount,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return NotificationsState(
      notifications: notifications ?? this.notifications,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      unreadCount: unreadCount ?? this.unreadCount,
      sectionError: clearSectionError ? null : (sectionError ?? this.sectionError),
    );
  }
}
```

**Provider declaration pattern** (analog lines 59-64):
```dart
final notificationsControllerProvider =
    StateNotifierProvider<NotificationsController, NotificationsState>((ref) {
  return NotificationsController(
    repository: ref.read(notificationsRepositoryProvider),
  )..load();
});
```

**load() pattern** — resets `hasMore = true` (analog lines 74-93, CRITICAL — see pitfall 4):
```dart
Future<void> load() async {
  state = state.copyWith(
    notifications: const AsyncLoading(),
    currentPage: 1,
    hasMore: true,   // MUST be true here, not false
  );
  try {
    final result = await _repository.fetchNotifications(page: 1, pageSize: _pageSize);
    state = state.copyWith(notifications: AsyncData(result.items), currentPage: 1);
  } catch (e, st) {
    state = state.copyWith(notifications: AsyncError(e, st));
  }
}
```

**loadMore() pattern** — sets `hasMore` based on result size (analog lines 95-119):
```dart
static const _pageSize = 20;

Future<void> loadMore() async {
  if (state.isLoadingMore || !state.hasMore) return;
  final existing = (state.notifications as AsyncData<List<AppNotification>>).value;
  state = state.copyWith(isLoadingMore: true);
  try {
    final nextPage = state.currentPage + 1;
    final result = await _repository.fetchNotifications(page: nextPage, pageSize: _pageSize);
    state = state.copyWith(
      notifications: AsyncData([...existing, ...result.items]),
      currentPage: nextPage,
      hasMore: result.items.length == _pageSize,  // only set false here
      isLoadingMore: false,
    );
  } catch (e) {
    state = state.copyWith(isLoadingMore: false, sectionError: e.toString());
  }
}
```

**fetchUnreadCount() pattern** — called on app resume + after markAllRead:
```dart
Future<void> fetchUnreadCount() async {
  try {
    final count = await _repository.fetchUnreadCount();
    state = state.copyWith(unreadCount: count);
  } catch (_) {
    // Silent — badge simply shows stale count
  }
}
```

---

### `lib/features/notifications/models/notification_models.dart` (model, transform)

**Analog:** `lib/features/settings/models/settings_models.dart` (lines 1-75)

**File header pattern** (analog lines 1-6):
```dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_models.freezed.dart';
part 'notification_models.g.dart';
```

**freezed model pattern** (analog lines 22-33 — GroupInfo as template):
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
  }) = _AppNotification;

  factory AppNotification.fromJson(Map<String, dynamic> json) =>
      _$AppNotificationFromJson(json);
}

@freezed
class NotificationPreferences with _$NotificationPreferences {
  const factory NotificationPreferences({
    @Default(true) bool emailEnabled,
    @Default(true) bool pushEnabled,
  }) = _NotificationPreferences;

  factory NotificationPreferences.fromJson(Map<String, dynamic> json) =>
      _$NotificationPreferencesFromJson(json);
}
```

**Notes:**
- Run `dart run build_runner build --delete-conflicting-outputs` after creating this file
- All model field names must match backend JSON keys; use `@JsonKey(name: 'snake_case')` if needed

---

### `lib/features/notifications/ui/notifications_screen.dart` (screen, request-response)

**Analog:** `lib/features/admin/ui/admin_users_screen.dart` (lines 1-80+)

**Class declaration pattern** — ConsumerStatefulWidget (analog lines 15-45):
```dart
class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.extentAfter < 200) {
      ref.read(notificationsControllerProvider.notifier).loadMore();
    }
  }
```

**Scaffold + AppBar with action pattern** (analog lines 59-80):
```dart
return Scaffold(
  appBar: AppBar(
    title: Text(l10n.notificationsTitle),
    actions: [
      IconButton(
        icon: const Icon(Icons.done_all),
        tooltip: l10n.notificationsMarkAllRead,
        onPressed: () => ref.read(notificationsControllerProvider.notifier).markAllRead(),
      ),
    ],
  ),
  body: state.notifications.when(
    loading: () => const LoadingView(),
    error: (e, _) => ErrorView(message: e.toString(), onRetry: () =>
        ref.read(notificationsControllerProvider.notifier).load()),
    data: (items) => items.isEmpty
        ? const EmptyStateView()
        : ListView.builder(
            controller: _scrollController,
            itemCount: items.length + (state.isLoadingMore ? 1 : 0),
            itemBuilder: (context, i) {
              if (i == items.length) return const Center(child: CircularProgressIndicator());
              return _buildDismissibleTile(items[i]);
            },
          ),
  ),
);
```

**Dismissible tile pattern** — copy from `lib/features/items/ui/widgets/tabs/maintenance_tab_view.dart` lines 107-146:
```dart
Widget _buildDismissibleTile(AppNotification notification) {
  return Dismissible(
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
        await ref.read(notificationsControllerProvider.notifier).deleteNotification(notification.id);
      } catch (_) {
        await ref.read(notificationsControllerProvider.notifier).load();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.notificationDeleteError)),
          );
        }
      }
    },
    child: NotificationTile(notification: notification),
  );
}
```

**Unread border visual** — apply in NotificationTile:
```dart
// Colored left border for unread items
Container(
  decoration: notification.isRead
      ? null
      : BoxDecoration(
          border: Border(
            left: BorderSide(
              color: Theme.of(context).colorScheme.primary,
              width: 4,
            ),
          ),
        ),
  child: ListTile(...),
)
```

---

### `lib/features/shell/widgets/notification_bell.dart` (widget, event-driven)

**Analog:** `lib/core/routing/adaptive_shell.dart` (actions area)

**Imports pattern:**
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../notifications/controllers/notifications_controller.dart';
import '../../../core/routing/app_router.dart';
import '../../../l10n/app_localizations.dart';
```

**Core Badge + IconButton pattern** — Flutter Material 3 Badge (no external package):
```dart
class NotificationBell extends ConsumerWidget {
  const NotificationBell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final unreadCount = ref.watch(notificationsControllerProvider).unreadCount;

    return Badge(
      isLabelVisible: unreadCount > 0,
      label: Text(unreadCount > 99 ? '99+' : '$unreadCount'),
      child: IconButton(
        icon: const Icon(Icons.notifications_outlined),
        tooltip: l10n.notificationsBell,
        onPressed: () => context.go(AppRoutes.notifications),
      ),
    );
  }
}
```

**Integration in AdaptiveShell** — add to ALL three layout arms. Compact/medium: add to `AppBar(actions: [const NotificationBell()])`. Expanded (`_DesktopSidebar`): add to the sidebar Column above the navigation ListTiles (lines 150-165 of adaptive_shell.dart). The expanded layout has no AppBar — place in sidebar top area.

**AdaptiveShell modification** — change `ConsumerWidget` → already is `ConsumerWidget` (line 12). Add `ref.watch(notificationsControllerProvider).unreadCount` watch here OR delegate entirely to the `NotificationBell` widget (preferred — widget self-contains the watch).

---

### `lib/features/shell/widgets/collection_switcher.dart` (widget, event-driven)

**Analog:** `lib/features/items/ui/items_list_screen.dart` lines 309-343 (showModalBottomSheet)

**Imports pattern:**
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../features/settings/models/settings_models.dart';
import '../../../l10n/app_localizations.dart';
```

**Tappable title pattern** — replaces `Text(l10n.appTitle)` in AppBar title:
```dart
class CollectionSwitcherTitle extends ConsumerWidget {
  const CollectionSwitcherTitle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final groupName = ref.watch(activeGroupNotifierProvider)?.name ?? '';
    return GestureDetector(
      onTap: () => _showGroupSwitcher(context, ref),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(groupName),
          const Icon(Icons.expand_more, size: 18),
        ],
      ),
    );
  }
```

**BottomSheet call pattern** — copy from items_list_screen.dart lines 313-343:
```dart
  Future<void> _showGroupSwitcher(BuildContext context, WidgetRef ref) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (context) => GroupSwitcherSheet(
        onSelect: (GroupInfo group) {
          ref.read(activeGroupNotifierProvider.notifier).setGroup(group);
          Navigator.of(context).pop();
        },
      ),
    );
  }
}
```

**activeGroupNotifierProvider** — new StateNotifierProvider:
```dart
// In a new file: lib/features/settings/controllers/active_group_notifier.dart
final activeGroupNotifierProvider =
    StateNotifierProvider<ActiveGroupNotifier, GroupInfo?>((ref) {
  return ActiveGroupNotifier(ref.read(settingsRepositoryProvider))..init();
});

class ActiveGroupNotifier extends StateNotifier<GroupInfo?> {
  ActiveGroupNotifier(this._repository) : super(null);
  final SettingsRepository _repository;

  Future<void> init() async {
    // Read persisted group ID from SharedPreferences, then fetch GroupInfo
    // Falls back to null (default group) if none stored
  }

  Future<void> setGroup(GroupInfo group) async {
    state = group;
    // Write group.id to SharedPreferences (Env key constant)
  }
}
```

**Dio group header injection** — add to `dioProvider` in `lib/core/api/dio_provider.dart`. Model exactly after the AuthInterceptor callback pattern (dio_provider.dart lines 31-36):
```dart
// In dioProvider, after AuthInterceptor:
dio.interceptors.add(
  GroupHeaderInterceptor(
    readGroupId: () => ref.read(activeGroupIdProvider),  // ref.READ not watch
  ),
);
```

```dart
// New file: lib/core/api/interceptors/group_header_interceptor.dart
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

---

### `lib/features/settings/data/settings_repository.dart` (self-extension, CRUD)

**Extend with new API key methods** — append before `_guard()` (after line 397 of existing file):

```dart
// --- Notifications ---

Future<NotificationPreferences> fetchNotificationPreferences() async {
  final r = await _guard(
    () => _dio.get<Map<String, dynamic>>('/api/v1/notifications/preferences'),
  );
  return NotificationPreferences.fromJson(r.data ?? {});
}

Future<void> updateNotificationPreferences(NotificationPreferences prefs) async {
  await _guard(
    () => _dio.put<void>('/api/v1/notifications/preferences', data: prefs.toJson()),
  );
}

// --- API Keys ---

Future<List<ApiKey>> fetchApiKeys() async {
  final r = await _guard(
    () => _dio.get<List<dynamic>>('/api/v1/api-keys'),
  );
  return (r.data ?? [])
      .cast<Map<String, dynamic>>()
      .map(ApiKey.fromJson)
      .toList();
}

Future<ApiKey> createApiKey(String name) async {
  final r = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      '/api/v1/api-keys',
      data: {'name': name},
    ),
  );
  return ApiKey.fromJson(r.data ?? {});
}

Future<void> deleteApiKey(String id) async {
  await _guard(
    () => _dio.delete<void>('/api/v1/api-keys/$id'),
  );
}
```

**Imports to add** (top of file, alongside existing imports):
```dart
import '../models/settings_models.dart'; // already imported
// notification_models import NOT needed here — add NotificationPreferences to settings_models.dart
// or import from notifications feature if kept separate
```

---

### `lib/features/settings/models/settings_models.dart` (self-extension, transform)

**Add ApiKey model** — append to end of file (after line 80+). Copy GroupInfo pattern (lines 22-33):

```dart
/// An API key returned by GET /api/v1/api-keys.
@freezed
class ApiKey with _$ApiKey {
  const factory ApiKey({
    required String id,
    required String name,
    required DateTime createdAt,
    DateTime? lastUsedAt,
    String? value,   // only present in POST response (creation); null in list responses
  }) = _ApiKey;

  factory ApiKey.fromJson(Map<String, dynamic> json) =>
      _$ApiKeyFromJson(json);
}
```

**Notes:**
- `value` field is nullable — populated only on creation response, null in GET /api/v1/api-keys list
- After editing, re-run `dart run build_runner build --delete-conflicting-outputs`

---

### `lib/features/settings/ui/api_keys_screen.dart` (screen, CRUD)

**Analog:** `lib/features/admin/ui/admin_users_screen.dart`

**Class pattern** — ConsumerStatefulWidget (analog lines 15-45):
```dart
class ApiKeysScreen extends ConsumerStatefulWidget {
  const ApiKeysScreen({super.key});

  @override
  ConsumerState<ApiKeysScreen> createState() => _ApiKeysScreenState();
}

class _ApiKeysScreenState extends ConsumerState<ApiKeysScreen> {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(apiKeysControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.apiKeysTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: l10n.apiKeysCreate,
            onPressed: () => _showCreateDialog(context, ref),
          ),
        ],
      ),
      body: state.apiKeys.when(
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(
          message: e.toString(),
          onRetry: () => ref.read(apiKeysControllerProvider.notifier).load(),
        ),
        data: (keys) => keys.isEmpty
            ? const EmptyStateView()
            : ListView.builder(
                itemCount: keys.length,
                itemBuilder: (context, i) => _buildKeyTile(context, ref, keys[i]),
              ),
      ),
    );
  }
```

**"Show once" dialog pattern** — copy from RESEARCH.md Pattern 8:
```dart
  Future<void> _showCreateDialog(BuildContext context, WidgetRef ref) async {
    // Show name input, then call createApiKey, then show value dialog
    final nameController = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.apiKeysCreateTitle),
        content: TextField(
          controller: nameController,
          decoration: InputDecoration(labelText: l10n.apiKeysNameLabel),
          autofocus: true,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.cancel)),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.create)),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final name = nameController.text.trim();
    if (name.isEmpty) return;

    final newKey = await ref.read(apiKeysControllerProvider.notifier).createKey(name);
    if (!mounted || newKey?.value == null) return;

    // Show value ONCE — never stored in state after this dialog closes
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.apiKeyCreatedTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.apiKeyCreatedBody),
            const SizedBox(height: 8),
            SelectableText(
              newKey!.value!,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontFamily: 'monospace'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: newKey.value!));
              Navigator.pop(ctx);
            },
            child: Text(l10n.copyAndClose),
          ),
        ],
      ),
    );
  }
```

**ApiKeysController** — copy MembersController shape (members_controller.dart lines 49-128):
```dart
class ApiKeysState {
  const ApiKeysState({
    required this.apiKeys,
    required this.isSubmitting,
    this.deletingId,
    this.sectionError,
  });

  const ApiKeysState.initial()
    : apiKeys = const AsyncLoading(),
      isSubmitting = false,
      deletingId = null,
      sectionError = null;

  final AsyncValue<List<ApiKey>> apiKeys;
  final bool isSubmitting;
  final String? deletingId;
  final String? sectionError;

  ApiKeysState copyWith({
    AsyncValue<List<ApiKey>>? apiKeys,
    bool? isSubmitting,
    String? deletingId,
    bool clearDeletingId = false,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return ApiKeysState(
      apiKeys: apiKeys ?? this.apiKeys,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      deletingId: clearDeletingId ? null : (deletingId ?? this.deletingId),
      sectionError: clearSectionError ? null : (sectionError ?? this.sectionError),
    );
  }
}

final apiKeysControllerProvider =
    StateNotifierProvider<ApiKeysController, ApiKeysState>((ref) {
  return ApiKeysController(
    repository: ref.read(settingsRepositoryProvider),
  )..load();
});
```

---

### `lib/core/routing/app_router.dart` (config, request-response)

**Analog:** self-extension

**Add to AppRoutes class** (after line 460, `notifications = '/notifications'`):
```dart
static const apiKeys = '/settings/api-keys';
```

**Note:** Using `/settings/api-keys` (not `/api-keys`) ensures it is covered by the existing `_isProtectedPath` `startsWith('${AppRoutes.settings}/')` rule (line 552) — no need to add to `_protectedPaths` set explicitly.

**Replace notifications placeholder route** (line 274-277 of app_router.dart):
```dart
// BEFORE:
path: AppRoutes.notifications,
builder: (context, state) =>
    _buildPlaceholderScreen(context, AppRoutes.notifications),

// AFTER:
path: AppRoutes.notifications,
builder: (context, state) => const NotificationsScreen(),
```

**Add api-keys route** — add after settingsTools/settingsTrash routes (within the `settings` GoRoute children):
```dart
GoRoute(
  path: AppRoutes.apiKeys,
  builder: (context, state) => const ApiKeysScreen(),
),
```

**Import to add** (top of app_router.dart, with other settings imports):
```dart
import '../../features/notifications/ui/notifications_screen.dart';
import '../../features/settings/ui/api_keys_screen.dart';
```

---

## Shared Patterns

### _guard() Error Handling
**Source:** `lib/features/settings/data/settings_repository.dart` lines 399-409
**Apply to:** `notifications_repository.dart` — copy verbatim
```dart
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

### StateNotifier State Class Shape
**Source:** `lib/features/settings/controllers/members_controller.dart` lines 7-47
**Apply to:** `notifications_controller.dart`, `ApiKeysController`
- Always include `const XxxState.initial()` factory
- Always include `copyWith` with `clearXxx = false` boolean flags for nullable fields
- State starts as `AsyncLoading()` — never `AsyncData([])`

### StateNotifierProvider Declaration
**Source:** `lib/features/settings/controllers/members_controller.dart` lines 49-55
**Apply to:** All new controllers
```dart
final xxxControllerProvider =
    StateNotifierProvider<XxxController, XxxState>((ref) {
  return XxxController(repository: ref.read(xxxRepositoryProvider))..load();
});
```

### freezed Model File Structure
**Source:** `lib/features/settings/models/settings_models.dart` lines 1-6
**Apply to:** `notification_models.dart`
```dart
// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';
part 'xxx_models.freezed.dart';
part 'xxx_models.g.dart';
```

### Dio Interceptor Callback Pattern (ref.read, NOT watch)
**Source:** `lib/core/api/dio_provider.dart` lines 31-36
**Apply to:** `GroupHeaderInterceptor` wiring in `dioProvider`
```dart
// CRITICAL: use ref.read (callback), never ref.watch — prevents Dio rebuild on state change
dio.interceptors.add(
  GroupHeaderInterceptor(
    readGroupId: () => ref.read(activeGroupIdProvider),
  ),
);
```

### ConsumerStatefulWidget + ScrollController for paginated screens
**Source:** `lib/features/admin/ui/admin_users_screen.dart` lines 15-45
**Apply to:** `notifications_screen.dart`
- `initState`: create `ScrollController` + `addListener`
- `dispose`: dispose controller
- Listener: `if (position.extentAfter < 200) controller.loadMore()`

### showModalBottomSheet call signature
**Source:** `lib/features/items/ui/items_list_screen.dart` lines 313-343
**Apply to:** `collection_switcher.dart`
```dart
await showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusXl)),
  ),
  builder: (context) => MySheet(...),
);
```

### Dismissible swipe-to-delete
**Source:** `lib/features/items/ui/widgets/tabs/maintenance_tab_view.dart` lines 113-146
**Apply to:** `notifications_screen.dart` notification tiles
- Always `direction: DismissDirection.endToStart`
- Always wrap `onDismissed` in try/catch; on error call `load()` + show SnackBar
- Key: `ValueKey(item.id)`

---

## No Analog Found

| File | Role | Data Flow | Reason |
|---|---|---|---|
| `lib/core/api/interceptors/group_header_interceptor.dart` | middleware | request-response | No existing group-header interceptor; model after `AuthInterceptor` shape — read `lib/core/api/interceptors/auth_interceptor.dart` before implementing |

---

## Critical Warnings for Planner

1. **Three AdaptiveShell layouts** — bell and group title must be added to all three switch arms (compact AppBar, medium AppBar, expanded `_DesktopSidebar`). The expanded layout has no AppBar — place in sidebar Column.

2. **`/settings/api-keys` not `/api-keys`** — using `settings/` prefix means it's auto-protected by the existing `startsWith('/settings/')` check (app_router.dart line 552). No `_protectedPaths` entry needed.

3. **`AppRoutes.notifications` already exists at line 460 and is already in `_protectedPaths` at line 521** — do not add duplicate.

4. **Pagination `hasMore` flag**: `load()` must reset `hasMore = true`. `loadMore()` sets `hasMore = result.items.length == _pageSize`. Reversed logic = broken pagination (verified pitfall in RESEARCH.md).

5. **API key `value` field**: never persist in controller state after dialog closes. Pass `ApiKey` directly to dialog, then discard. `createKey()` should return `ApiKey?` (nullable) not store it in state.

6. **ARB collision**: `notificationsModule` key already exists at app_en.arb line 317. Use prefixes `notif` (screen-level) and `notification` (item-level) for new keys.

7. **`activeGroupIdProvider` must use `ref.read` callback** in Dio interceptor, not `ref.watch` — prevents full Dio instance rebuild on every group switch.

---

## Metadata

**Analog search scope:** `lib/features/settings/`, `lib/features/admin/`, `lib/features/items/`, `lib/core/routing/`, `lib/core/api/`, `lib/features/auth/models/`
**Files scanned:** 10 source files read directly
**Pattern extraction date:** 2026-05-17
