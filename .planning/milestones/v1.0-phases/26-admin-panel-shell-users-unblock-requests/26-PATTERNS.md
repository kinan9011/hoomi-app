# Phase 26: Admin Panel — Shell, Users, Unblock Requests — Pattern Map

**Mapped:** 2026-05-16
**Files analyzed:** 13 new/modified files
**Analogs found:** 12 / 13

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|-------------------|------|-----------|----------------|---------------|
| `lib/features/admin/models/admin_models.dart` | model | transform | `lib/features/settings/models/settings_models.dart` | exact |
| `lib/features/admin/data/admin_repository.dart` | service | request-response | `lib/features/settings/data/settings_repository.dart` | exact |
| `lib/features/admin/controllers/users_controller.dart` | controller | CRUD | `lib/features/settings/controllers/members_controller.dart` | role-match (+ new pagination) |
| `lib/features/admin/controllers/unblock_requests_controller.dart` | controller | CRUD | `lib/features/settings/controllers/members_controller.dart` | exact |
| `lib/features/admin/ui/admin_shell.dart` | component | request-response | `lib/core/routing/adaptive_shell.dart` | role-match |
| `lib/features/admin/ui/users_screen.dart` | component | CRUD | `lib/features/settings/ui/invites_screen.dart` | role-match |
| `lib/features/admin/ui/unblock_requests_screen.dart` | component | CRUD | `lib/features/settings/ui/invites_screen.dart` | exact |
| `lib/features/admin/ui/widgets/user_list_tile.dart` | component | CRUD | `lib/features/settings/ui/widgets/member_list_tile.dart` | exact |
| `lib/features/admin/ui/widgets/unblock_request_card.dart` | component | CRUD | `lib/features/settings/ui/widgets/invitation_list_tile.dart` | role-match |
| `lib/core/routing/app_router.dart` | config | request-response | self (modification) | exact |
| `lib/core/routing/module_drawer.dart` | component | request-response | self (modification) | exact |
| `lib/l10n/app_en.arb` + `lib/l10n/app_ar.arb` | config | — | self (modification) | exact |
| `test/features/admin/users_controller_test.dart` | test | — | `test/features/settings/members_controller_test.dart` | exact |
| `test/features/admin/unblock_requests_controller_test.dart` | test | — | `test/features/settings/members_controller_test.dart` | exact |

---

## Pattern Assignments

### `lib/features/admin/models/admin_models.dart` (model, transform)

**Analog:** `lib/features/settings/models/settings_models.dart` (lines 1–63)

**Imports pattern** (lines 1–6):
```dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_models.freezed.dart';
part 'admin_models.g.dart';
```

**Core Freezed model pattern** (lines 36–48 of analog — GroupMember shape):
```dart
@freezed
class GroupMember with _$GroupMember {
  const factory GroupMember({
    required String id,
    required String name,
    required String email,
    required String role,
    required DateTime joinedAt,
  }) = _GroupMember;

  factory GroupMember.fromJson(Map<String, dynamic> json) =>
      _$GroupMemberFromJson(json);
}
```
Apply this pattern for `AdminUser`, `PaginatedUsers`, and `UnblockRequest`. Note: `GroupInvitation` (lines 50–63) shows the optional `DateTime?` field pattern.

**After writing:** run `dart run build_runner build --delete-conflicting-outputs`.

---

### `lib/features/admin/data/admin_repository.dart` (service, request-response)

**Analog:** `lib/features/settings/data/settings_repository.dart`

**Imports + provider pattern** (lines 1–14):
```dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';

final adminRepositoryProvider = Provider<AdminRepository>((ref) {
  return AdminRepository(ref.read(dioProvider));
});

class AdminRepository {
  const AdminRepository(this._dio);
  final Dio _dio;
```

**List fetch pattern** (lines 86–97 of analog — `fetchMembers`):
```dart
Future<List<GroupMember>> fetchMembers() async {
  final r = await _guard(
    () => _dio.get<dynamic>('/api/v1/groups/members'),
  );
  final data = r.data;
  final items =
      data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
  return items
      .cast<Map<String, dynamic>>()
      .map(GroupMember.fromJson)
      .toList();
}
```
Apply for `fetchUnblockRequests()`. For `fetchUsers()`, add `queryParameters: {'page': page, 'pageSize': pageSize, if (query.isNotEmpty) 'q': query}`.

**Void action pattern** (lines 99–114 of analog — `removeMember`, `updateMemberRole`):
```dart
Future<void> removeMember(String id) async {
  await _guard(
    () => _dio.delete<void>('/api/v1/groups/members/$id'),
  );
}

Future<void> updateMemberRole(String id, String role) async {
  await _guard(
    () => _dio.put<void>(
      '/api/v1/groups/members/$id/role',
      data: {'role': role},
    ),
  );
}
```
Copy this pattern for `blockUser`, `unblockUser`, `deleteUser`, `assignRole`, `approveUnblockRequest`, `denyUnblockRequest`.

**`_guard()` pattern** (lines 399–409 of analog — copy verbatim):
```dart
Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (de) {
    // If an interceptor already mapped the error to a typed exception, re-throw it.
    final inner = de.error;
    if (inner is Exception) throw inner;
    // Otherwise map from the raw DioException so the original is never swallowed.
    throw ApiErrorMapper.map(de);
  }
}
```

---

### `lib/features/admin/controllers/users_controller.dart` (controller, CRUD + pagination)

**Analog:** `lib/features/settings/controllers/members_controller.dart`

**State class pattern** (lines 7–47 of analog):
```dart
class MembersState {
  const MembersState({
    required this.members,
    required this.searchQuery,
    required this.isRemoving,
    this.removingId,
    this.sectionError,
  });

  const MembersState.initial()
    : members = const AsyncLoading(),
      searchQuery = '',
      isRemoving = false,
      removingId = null,
      sectionError = null;

  final AsyncValue<List<GroupMember>> members;
  final String searchQuery;
  final bool isRemoving;
  final String? removingId;
  final String? sectionError;

  MembersState copyWith({
    AsyncValue<List<GroupMember>>? members,
    String? searchQuery,
    bool? isRemoving,
    String? removingId,
    bool clearRemovingId = false,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return MembersState(
      members: members ?? this.members,
      searchQuery: searchQuery ?? this.searchQuery,
      isRemoving: isRemoving ?? this.isRemoving,
      removingId: clearRemovingId ? null : (removingId ?? this.removingId),
      sectionError:
          clearSectionError ? null : (sectionError ?? this.sectionError),
    );
  }
}
```
Adapt for `UsersState`: replace `List<GroupMember>` with `List<AdminUser>`, add `currentPage`, `hasMore`, `isLoadingMore` fields alongside existing `sectionError`/`actionUserId`.

**Provider pattern** (lines 49–55 of analog):
```dart
final membersControllerProvider =
    StateNotifierProvider<MembersController, MembersState>((ref) {
      return MembersController(
        repository: ref.read(settingsRepositoryProvider),
        currentUserId: ref.read(authControllerProvider).user?.id ?? '',
      )..load();
    });
```
For `usersControllerProvider`, inject only `adminRepositoryProvider` (no `currentUserId` needed).

**`load()` pattern** (lines 81–89 of analog):
```dart
Future<void> load() async {
  state = state.copyWith(members: const AsyncLoading());
  try {
    final data = await _repository.fetchMembers();
    state = state.copyWith(members: AsyncData(data));
  } catch (error, stack) {
    state = state.copyWith(members: AsyncError(error, stack));
  }
}
```

**Action → reload pattern** (lines 115–123 of analog — `updateMemberRole`):
```dart
Future<void> updateMemberRole(String memberId, String role) async {
  state = state.copyWith(clearSectionError: true);
  try {
    await _repository.updateMemberRole(memberId, role);
    await load();
  } catch (error) {
    state = state.copyWith(sectionError: error.toString());
  }
}
```
Apply for `blockUser`, `unblockUser`, `deleteUser`, `assignRole` — all call their repo method then `await load()`.

**Pagination guard (new — no analog):** Add at top of `loadMore()`:
```dart
if (state.isLoadingMore || !state.hasMore) return;
```

---

### `lib/features/admin/controllers/unblock_requests_controller.dart` (controller, CRUD)

**Analog:** `lib/features/settings/controllers/members_controller.dart` — same pattern, simpler state (no pagination).

Use exactly the same `State` + `StateNotifier` structure as `MembersController`. Replace `List<GroupMember>` with `List<UnblockRequest>`, remove `searchQuery`/`isRemoving`/`removingId`, keep `sectionError` + `actionRequestId`. Actions: `approveRequest(id)` and `denyRequest(id, {String? reason})`, both call repo then `await load()`.

---

### `lib/features/admin/ui/admin_shell.dart` (component, request-response)

**Analog:** `lib/core/routing/adaptive_shell.dart`

**Imports + class skeleton** (lines 1–12 of analog):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_localizations.dart';
import '../theme/breakpoints.dart';
import '../theme/hoomi_spacing.dart';
import 'app_router.dart';

class AdminShell extends ConsumerWidget {
  const AdminShell({super.key, required this.child});
  final Widget child;
```

**Breakpoint switch pattern** (lines 23–84 of analog):
```dart
return switch (breakpoint) {
  LayoutBreakpoint.compact => Scaffold(
    appBar: AppBar(title: Text(l10n.adminPanelTitle)),
    drawer: Drawer(child: ...),
    body: child,
  ),
  _ => Scaffold(
    appBar: AppBar(title: Text(l10n.adminPanelTitle)),
    body: Row(
      children: [
        NavigationRail(
          selectedIndex: selectedIndex,
          labelType: NavigationRailLabelType.all,
          destinations: railDestinations,
          onDestinationSelected: onDestinationSelected,
        ),
        const VerticalDivider(width: 1),
        Expanded(child: child),
      ],
    ),
  ),
};
```

**Key difference from AdaptiveShell:** `AdminShell` receives `Widget child` (plain `ShellRoute`), NOT `StatefulNavigationShell`. Do NOT call `navigationShell.goBranch()` — use `context.go()` instead.

**Breakpoint access** (line 19 of analog):
```dart
final breakpoint = context.breakpoint;  // from lib/core/theme/breakpoints.dart
```

**Drawer button pattern** (lines 191–206 of analog — `_DrawerButton`):
```dart
Builder(
  builder: (context) => IconButton(
    tooltip: l10n.openModuleDrawer,
    onPressed: () => Scaffold.of(context).openDrawer(),
    icon: const Icon(Icons.menu),
  ),
)
```

---

### `lib/features/admin/ui/users_screen.dart` (component, CRUD)

**Analog:** `lib/features/settings/ui/invites_screen.dart`

**Screen skeleton** (lines 10–58 of analog):
```dart
class InvitesScreen extends ConsumerWidget {
  const InvitesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(invitesControllerProvider);
    final notifier = ref.read(invitesControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.invitesTitle)),
      body: Column(
        children: [
          if (state.sectionError != null)
            AuthErrorBanner(message: state.sectionError!),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async => notifier.load(),
              child: state.invitations.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: AuthErrorBanner(message: e.toString())),
                data: (items) {
                  if (items.isEmpty) return _buildEmpty(context, ...);
                  return ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 80),
                    itemCount: items.length,
                    itemBuilder: (_, i) => UserListTile(user: items[i]),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
```

**Additions for UsersScreen (no analog):**
- Search bar above the `RefreshIndicator` using `TextField` with `onChanged` + debounce (400ms `Timer`).
- `ScrollController` in `ConsumerStatefulWidget.initState` listening for `extentAfter < 200` → `notifier.loadMore()`.
- Loading-more footer: check `state.isLoadingMore` → append `CircularProgressIndicator` at list bottom via `itemCount: users.length + (state.isLoadingMore ? 1 : 0)`.

---

### `lib/features/admin/ui/unblock_requests_screen.dart` (component, CRUD)

**Analog:** `lib/features/settings/ui/invites_screen.dart` — direct copy, swap `invitesControllerProvider` for `unblockRequestsControllerProvider`, swap `InvitationListTile` for `UnblockRequestCard`. Use `RefreshIndicator` wrapping the card list. No FAB, no search bar.

---

### `lib/features/admin/ui/widgets/user_list_tile.dart` (component, CRUD)

**Analog:** `lib/features/settings/ui/widgets/member_list_tile.dart`

**ListTile + trailing Row pattern** (lines 25–58 of analog):
```dart
return ListTile(
  leading: CircleAvatar(
    radius: 20,
    backgroundColor: colorScheme.primaryContainer,
    child: Text(_initials(member.name, member.email), ...),
  ),
  title: Text(member.name, overflow: TextOverflow.ellipsis, maxLines: 1),
  subtitle: Text(member.email, overflow: TextOverflow.ellipsis, maxLines: 1),
  trailing: Row(
    mainAxisSize: MainAxisSize.min,
    children: [...],
  ),
);
```

**In-progress spinner pattern** (lines 110–116 of analog — 16×16 spinner):
```dart
if (isRemoving) {
  return const SizedBox(
    width: 16,
    height: 16,
    child: CircularProgressIndicator(strokeWidth: 2),
  );
}
```

**AlertDialog confirmation pattern** (lines 124–151 of analog — `_showRemoveDialog`):
```dart
showDialog<void>(
  context: context,
  builder: (ctx) => AlertDialog(
    title: Text(l10n.memberRemoveTitle(member.name)),
    content: Text(l10n.memberRemoveBody),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(ctx),
        child: Text(l10n.memberRemoveCancel),
      ),
      TextButton(
        onPressed: () {
          Navigator.pop(ctx);
          notifier.removeMember(member.id);
        },
        style: TextButton.styleFrom(foregroundColor: colorScheme.error),
        child: Text(l10n.memberRemoveConfirm),
      ),
    ],
  ),
);
```
Apply for Block and Delete confirmations. For the Deny reason dialog, use `TextFormField` inside `AlertDialog.content`.

**PopupMenuButton pattern** (lines 90–99 of analog — role chip popup):
```dart
PopupMenuButton<String>(
  onSelected: (role) => notifier.updateMemberRole(member.id, role),
  itemBuilder: (_) => ['owner', 'editor', 'viewer']
      .map((role) => PopupMenuItem<String>(value: role, child: Text(_capitalize(role))))
      .toList(),
  child: chip,
)
```
For `UserListTile`, use trailing `PopupMenuButton<String>` with `icon: const Icon(Icons.more_vert)` and `onSelected` switch on `'block'`/`'unblock'`/`'assign_role'`/`'delete'`.

---

### `lib/features/admin/ui/widgets/unblock_request_card.dart` (component, CRUD)

**Analog:** `lib/features/settings/ui/widgets/invitation_list_tile.dart` — for the inline spinner (16×16) pattern. Card structure is unique to this phase.

Use `Card` wrapping a `Padding` + `Column` with: requester name, email, reason text, then a `Row` of `TextButton(Approve)` + `TextButton(Deny)` (or `OutlinedButton`). Deny triggers a reason-input `AlertDialog`.

---

### `lib/core/routing/app_router.dart` (config — modification)

**Analog:** self

**ShellRoute insertion point** (line 336 of analog — after `StatefulShellRoute.indexedStack` closing `),`):
```dart
// Insert AFTER the StatefulShellRoute.indexedStack block, still inside routes: [...]
ShellRoute(
  builder: (context, state, child) => AdminShell(child: child),
  routes: [
    GoRoute(
      path: AppRoutes.admin,          // '/admin'
      builder: (context, state) => const AdminUsersScreen(),
    ),
    GoRoute(
      path: AppRoutes.adminUsers,     // '/admin/users'
      builder: (context, state) => const AdminUsersScreen(),
    ),
    GoRoute(
      path: AppRoutes.adminUnblockRequests,  // '/admin/unblock-requests'
      builder: (context, state) => const AdminUnblockScreen(),
    ),
  ],
),
```

**AppRoutes additions** (after line 387 of analog — last static const):
```dart
static const admin = '/admin';
static const adminUsers = '/admin/users';
static const adminUnblockRequests = '/admin/unblock-requests';
```

**Superuser guard** — add inside the `auth.status == AuthStatus.authenticated` block (line 76 of analog), BEFORE the `_authOnlyPaths` check:
```dart
if (currentLocation.startsWith('/admin') &&
    auth.user?.isSuperuser != true) {
  return AppRoutes.dashboard;
}
```

**`_protectedPaths` additions** (line 401 of analog — const Set):
```dart
AppRoutes.admin,
AppRoutes.adminUsers,
AppRoutes.adminUnblockRequests,
```

**`_isProtectedPath()` additions** (line 446–452 of analog):
```dart
bool _isProtectedPath(String path) {
  return _protectedPaths.contains(path) ||
      path.startsWith('${AppRoutes.items}/') ||
      path.startsWith('${AppRoutes.settings}/') ||
      path.startsWith('${AppRoutes.templates}/') ||
      path.startsWith('${AppRoutes.profile}/') ||
      path.startsWith('${AppRoutes.admin}/');   // ADD THIS LINE
}
```

---

### `lib/core/routing/module_drawer.dart` (component — modification)

**Analog:** self

**`ModuleNavigationSections` is a `StatelessWidget`** (line 33 of analog) — it cannot watch providers. Pattern: add `isSuperuser` constructor parameter, read it in `ModuleDrawer.build()` (already a `ConsumerWidget`, line 11).

**ModuleDrawer.build() modification** (lines 18–30 of analog):
```dart
@override
Widget build(BuildContext context, WidgetRef ref) {
  // ADD:
  final isSuperuser = ref.watch(authControllerProvider).user?.isSuperuser ?? false;
  return Drawer(
    child: SafeArea(
      child: ModuleNavigationSections(
        selectedRoute: selectedRoute,
        onNavigate: onNavigate,
        isSuperuser: isSuperuser,   // NEW PARAM
        onSignOut: () {
          ref.read(authControllerProvider.notifier).logout();
        },
      ),
    ),
  );
}
```

**`ModuleNavigationSections` signature addition** (line 33–45 of analog):
```dart
class ModuleNavigationSections extends StatelessWidget {
  const ModuleNavigationSections({
    super.key,
    this.selectedRoute,
    this.onNavigate,
    this.onSignOut,
    this.showHeader = true,
    this.isSuperuser = false,   // NEW
  });
  // ...
  final bool isSuperuser;
```

**Admin section insertion** (in `build()`, after the footer `Divider`, lines 80–96 of analog):
```dart
if (isSuperuser) ...[
  const SizedBox(height: HoomiSpacing.md),
  const Divider(),
  Padding(
    padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
    child: Text(l10n.adminDrawerLabel, style: Theme.of(context).textTheme.titleSmall),
  ),
  const SizedBox(height: HoomiSpacing.xs),
  ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
    ),
    leading: const Icon(Icons.admin_panel_settings_outlined),
    title: Text(l10n.adminPanelTitle),
    selected: selectedRoute?.startsWith('/admin') ?? false,
    onTap: () => _handleTap('/admin/users'),
  ),
],
```

Also update `_DesktopSidebar` in `adaptive_shell.dart` (line 178 — `ModuleNavigationSections(...)`) to pass `isSuperuser`:
```dart
ModuleNavigationSections(
  selectedRoute: currentRoute,
  onNavigate: onNavigate,
  onSignOut: onSignOut,
  showHeader: false,
  isSuperuser: ref.watch(authControllerProvider).user?.isSuperuser ?? false,
)
```
Note: `_DesktopSidebar` is a `StatelessWidget` — it needs `WidgetRef`. Convert it to a `ConsumerWidget` or extract the `isSuperuser` value in `AdaptiveShell.build()` and pass it down as a constructor parameter.

---

### `lib/l10n/app_en.arb` + `lib/l10n/app_ar.arb` (config — modification)

**ARB key format** (lines 1–10 of `app_en.arb`):
```json
{
  "@@locale": "en",
  "adminDrawerLabel": "Admin",
  "@adminDrawerLabel": {
    "description": "Admin section label in module drawer"
  },
  "adminPanelTitle": "Admin Panel",
  ...
}
```
All 23 keys use `admin*` prefix. No `@` metadata needed for simple string keys (the existing file uses `@` only for the first few entries and skips it elsewhere — match the predominant style). Add all 23 keys from RESEARCH.md L10n table.

---

### `test/features/admin/users_controller_test.dart` (test)

**Analog:** `test/features/settings/members_controller_test.dart`

**Full test file structure** (lines 1–104 of analog — copy exactly, adapt names):
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/admin/controllers/users_controller.dart';
import 'package:hoomi_app/features/admin/data/admin_repository.dart';
import 'package:hoomi_app/features/admin/models/admin_models.dart';

class MockAdminRepository extends Mock implements AdminRepository {}

void main() {
  late MockAdminRepository mockRepo;
  late ProviderContainer container;

  setUp(() {
    mockRepo = MockAdminRepository();
    container = ProviderContainer(
      overrides: [
        usersControllerProvider.overrideWith(
          (ref) => UsersController(repository: mockRepo)..load(),
        ),
      ],
    );
  });

  tearDown(() => container.dispose());

  group('UsersController', () {
    test('USR-01: load() populates users with AsyncData<List<AdminUser>>', () async {
      when(() => mockRepo.fetchUsers(page: any(named: 'page'), pageSize: any(named: 'pageSize'), query: any(named: 'query')))
          .thenAnswer((_) async => PaginatedUsers(items: [/* fixtures */], total: 2, page: 1, pageSize: 20));
      await container.read(usersControllerProvider.notifier).load();
      final state = container.read(usersControllerProvider);
      expect(state.users, isA<AsyncData<List<AdminUser>>>());
    });
    // USR-02 through USR-05 follow same when/verify pattern from analog lines 62–103
  });
}
```

---

### `test/features/admin/unblock_requests_controller_test.dart` (test)

**Analog:** `test/features/settings/members_controller_test.dart` — same structure, simpler. Replace `fetchMembers` with `fetchUnblockRequests`, cover UBR-01..UBR-03.

---

## Shared Patterns

### Auth error banner
**Source:** `lib/features/auth/ui/auth_error_banner.dart`
**Apply to:** `AdminUsersScreen`, `AdminUnblockScreen` (for `sectionError`)
```dart
if (state.sectionError != null)
  AuthErrorBanner(message: state.sectionError!),
```

### `sectionError` in controller state
**Source:** `lib/features/settings/controllers/members_controller.dart` lines 13, 27, 43–45
```dart
final String? sectionError;
// in copyWith:
sectionError: clearSectionError ? null : (sectionError ?? this.sectionError),
// in action catch:
state = state.copyWith(sectionError: error.toString());
```

### Breakpoint access
**Source:** `lib/core/routing/adaptive_shell.dart` line 19, imports `lib/core/theme/breakpoints.dart`
```dart
final breakpoint = context.breakpoint;
```

### 16×16 in-progress spinner
**Source:** `lib/features/settings/ui/widgets/member_list_tile.dart` lines 110–116
```dart
const SizedBox(
  width: 16,
  height: 16,
  child: CircularProgressIndicator(strokeWidth: 2),
)
```

### `_guard()` error mapping
**Source:** `lib/features/settings/data/settings_repository.dart` lines 399–409
Copy verbatim into `AdminRepository`. Never hand-roll Dio error handling.

### `AlwaysScrollableScrollPhysics` on list
**Source:** `lib/features/settings/ui/invites_screen.dart` line 47
```dart
physics: const AlwaysScrollableScrollPhysics(),
```
Required so `RefreshIndicator` works even when list is short.

### Provider `overrideWith` in tests
**Source:** `test/features/settings/members_controller_test.dart` lines 33–41
```dart
container = ProviderContainer(
  overrides: [
    membersControllerProvider.overrideWith(
      (ref) => MembersController(repository: mockRepo, currentUserId: 'user-self'),
    ),
  ],
);
```

---

## No Analog Found

| File | Role | Data Flow | Reason |
|------|------|-----------|--------|
| `lib/features/admin/ui/users_screen.dart` (pagination + search) | component | CRUD + batch | No existing controller uses server-side pagination; scroll-based `loadMore()` trigger is new |

For the pagination + scroll trigger, use the standard Flutter `ScrollController` pattern from RESEARCH.md Pattern 10.

---

## Metadata

**Analog search scope:** `lib/features/settings/`, `lib/core/routing/`, `test/features/settings/`
**Files scanned:** 8 analog files read in full
**Pattern extraction date:** 2026-05-16
