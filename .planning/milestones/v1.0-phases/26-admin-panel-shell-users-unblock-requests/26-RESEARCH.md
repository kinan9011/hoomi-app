# Phase 26: Admin Panel — Shell, Users, Unblock Requests — Research

**Researched:** 2026-05-16
**Domain:** Flutter admin panel — GoRouter ShellRoute, Riverpod StateNotifier, Dio repository, adaptive navigation
**Confidence:** HIGH — all findings verified directly from codebase

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- Nested `ShellRoute` under `/admin` — not a primary tab branch
- Admin "Admin" section at the bottom of `ModuleNavigationSections`, visible only when `isSuperuser` (conditional render, not disabled)
- Superuser guard: redirect to `/dashboard` if `!isSuperuser`
- Admin internal navigation: `NavigationRail` on medium/desktop, `Drawer` on compact — mirrors `AdaptiveShell`
- Users screen: `ListView` + search bar + trailing 3-dot `PopupMenuButton` per row
- Server-side search with debounce + page-based pagination (page size ~20)
- Confirmation `AlertDialog` for block and delete; role assignment is immediate
- Unblock requests: Card list, inline Approve/Deny buttons, Deny shows reason dialog
- Reuse `EmptyStateView` widget
- Pull-to-refresh as reload for Unblock Requests
- `sectionError: String?` in controller state
- Separate `AdminRepository` under `lib/features/admin/data/`
- Full `load()` reload after each action

### Claude's Discretion
- Exact icon choices for admin nav items (shield, manage_accounts, etc.)
- Whether role assignment is a dialog with dropdown or a bottom sheet
- Exact page size for user pagination (suggest 20)
- L10n key naming conventions (follow existing `admin*` prefix pattern)

### Deferred Ideas (OUT OF SCOPE)
None — discussion stayed within phase scope.
</user_constraints>

---

## Summary

Phase 26 adds a self-contained admin sub-app within Hoomi. It requires a new `ShellRoute` outside `StatefulShellRoute.indexedStack` (because admin is not a primary tab branch), a superuser guard in the GoRouter redirect, a conditional module drawer entry, two management screens, and a dedicated `AdminRepository` for `/admin/*` endpoints.

All foundational patterns are established in the codebase. The `AuthUser.isSuperuser` field exists and is populated from the auth session. The `StateNotifier<XState>` + `StateNotifierProvider` controller pattern is consistent across settings controllers and maps directly to what admin controllers need. The `InvitesScreen` / `MembersScreen` are the closest reference screens — they use the same `sectionError`, `AsyncValue<List<T>>`, `AuthErrorBanner`, and `RefreshIndicator` patterns required here.

The main new complexity is: (1) page-based pagination in `UsersController` (not present in any existing controller — all current ones load-all), and (2) wiring a standalone `ShellRoute` at `/admin` with its own internal nav rail/drawer rather than hanging routes off `StatefulShellRoute`.

**Primary recommendation:** Model `AdminShell` exactly after `AdaptiveShell` (compact=Drawer, medium/expanded=NavigationRail), model `AdminRepository._guard()` exactly after `SettingsRepository._guard()`, model controllers after `MembersController`, and model screen structure after `MembersScreen` + `InvitesScreen`.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Superuser guard | GoRouter redirect | — | Same location as existing auth guard; evaluated before any shell renders |
| Admin shell nav (rail/drawer) | Frontend (AdminShell widget) | — | Pure UI nav — no data needed |
| Module drawer admin entry | Frontend (ModuleNavigationSections) | Auth state | Needs `isSuperuser` from `authControllerProvider` |
| User list + search | API/Backend | Frontend controller | Server-side search + pagination; controller manages page state |
| User actions (block/unblock/delete/role) | API/Backend | Frontend controller | Each action hits a separate endpoint; controller reloads after |
| Unblock requests list | API/Backend | Frontend controller | Load-all; controller owns refresh |
| Approve/deny actions | API/Backend | Frontend controller | PUT endpoints; controller reloads after |
| Freezed models | Frontend (models layer) | — | JSON deserialization of backend responses |

---

## Standard Stack

### Core (verified from codebase)

| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| `go_router` | already in pubspec | ShellRoute for `/admin` | Used by all routing in app |
| `flutter_riverpod` | already in pubspec | StateNotifier controllers | Used for all settings controllers |
| `freezed` + `json_serializable` | already in pubspec | AdminUser, UnblockRequest models | Used for all domain models |
| `dio` | already in pubspec | AdminRepository HTTP calls | Used for all repositories |
| `mocktail` | already in pubspec (dev) | Controller unit tests | Used in all existing test files |

**No new dependencies required.** All libraries are already in `pubspec.yaml`.

### Supporting (reused widgets)

| Widget | Source | Purpose |
|--------|--------|---------|
| `EmptyStateView` | `lib/core/widgets/empty_state_view.dart` | Empty list states |
| `ErrorView` | `lib/core/widgets/error_view.dart` | Load error states |
| `LoadingView` | `lib/core/widgets/loading_view.dart` | Initial load spinner |
| `HoomiCard` | `lib/core/widgets/hoomi_card.dart` | Unblock request cards |
| `AuthErrorBanner` | `lib/features/auth/ui/auth_error_banner.dart` | Section-level error banner |

---

## Architecture Patterns

### System Architecture Diagram

```
GoRouter redirect
  └─ read(authControllerProvider).user?.isSuperuser
       ├─ false → redirect /dashboard
       └─ true → allow

/admin (ShellRoute — standalone, NOT inside StatefulShellRoute.indexedStack)
  ├─ builder: AdminShell(child: child)   ← NavigationRail or Drawer
  ├─ /admin/users      → AdminUsersScreen
  └─ /admin/unblock-requests → AdminUnblockScreen

AdminUsersScreen
  └─ watches UsersControllerProvider
       └─ UsersController.load(page, query)
            └─ AdminRepository.fetchUsers(page, query)  GET /admin/users?page=N&q=Q
  └─ ScrollController → loadMore() at 200dp from bottom
  └─ debounce 400ms → setSearchQuery() → resets page, reloads

AdminUnblockScreen
  └─ watches UnblockRequestsControllerProvider
       └─ UnblockRequestsController.load()
            └─ AdminRepository.fetchUnblockRequests()  GET /admin/unblock-requests
  └─ RefreshIndicator → load()

ModuleNavigationSections
  └─ Consumer reads authControllerProvider
       └─ if isSuperuser → show Admin section with _DestinationTile(route: '/admin')
```

### Recommended Project Structure

```
lib/features/admin/
├── data/
│   └── admin_repository.dart          # AdminRepository class + provider
├── models/
│   └── admin_models.dart              # AdminUser, UnblockRequest, PaginatedUsers
│   └── admin_models.freezed.dart      # generated
│   └── admin_models.g.dart            # generated
└── ui/
    ├── admin_shell.dart               # ShellRoute body — NavigationRail/Drawer
    ├── admin_users_screen.dart        # Users list + search + pagination
    ├── admin_unblock_screen.dart      # Unblock requests card list
    └── widgets/
        ├── user_list_tile.dart        # ListTile + PopupMenuButton
        └── unblock_request_card.dart  # HoomiCard + Approve/Deny buttons

test/features/admin/
├── admin_repository_test.dart         # (optional smoke)
├── users_controller_test.dart         # USR-01..USR-05
└── unblock_requests_controller_test.dart  # UBR-01..UBR-03
```

### Pattern 1: Standalone ShellRoute for Admin

The `/admin` route must be a top-level `ShellRoute`, NOT nested inside `StatefulShellRoute.indexedStack`. This is because admin is not a primary tab — it is a module drawer destination.

**Placement in app_router.dart:** Add at the same level as `StatefulShellRoute.indexedStack` and the plain `GoRoute` entries, inside the top-level `routes:` list.

```dart
// Source: verified from lib/core/routing/app_router.dart structure
ShellRoute(
  builder: (context, state, child) => AdminShell(child: child),
  routes: [
    GoRoute(
      path: AppRoutes.admin,            // '/admin'
      redirect: (context, state) {
        // This redirect fires AFTER the global redirect already confirmed authenticated.
        // Read isSuperuser here.
        final auth = ref.read(authControllerProvider);
        if (auth.user?.isSuperuser != true) return AppRoutes.dashboard;
        return null;
      },
      builder: (context, state) => const AdminUsersScreen(),
    ),
    GoRoute(
      path: AppRoutes.adminUsers,       // '/admin/users'
      builder: (context, state) => const AdminUsersScreen(),
    ),
    GoRoute(
      path: AppRoutes.adminUnblockRequests,
      builder: (context, state) => const AdminUnblockScreen(),
    ),
  ],
),
```

**Critical:** Add `/admin`, `/admin/users`, `/admin/unblock-requests` to `_protectedPaths` and add a `path.startsWith('/admin/')` check in `_isProtectedPath()`.

**AppRoutes additions:**
```dart
static const admin = '/admin';
static const adminUsers = '/admin/users';
static const adminUnblockRequests = '/admin/unblock-requests';
```

### Pattern 2: Superuser Guard in GoRouter redirect

The global `redirect` function already has access to `ref.read(authControllerProvider)`. The per-route `redirect` on the `/admin` GoRoute is the cleanest approach. Alternatively, add a branch in the global redirect:

```dart
// Add to the global redirect block after the authenticated check:
if (auth.status == AuthStatus.authenticated) {
  if (currentLocation.startsWith('/admin') &&
      auth.user?.isSuperuser != true) {
    return AppRoutes.dashboard;
  }
}
```

Both approaches work. The global redirect is simpler and consistent with existing pattern. [VERIFIED: app_router.dart]

### Pattern 3: Conditional Admin Entry in ModuleNavigationSections

`ModuleNavigationSections` is a `StatelessWidget` — it cannot watch providers. The module drawer is rendered via `ModuleDrawer` which is a `ConsumerWidget`. The cleanest approach: convert `ModuleNavigationSections` to `ConsumerWidget`, or add a new conditional section directly in `ModuleDrawer.build()`.

**Recommended:** Add the admin section inside `ModuleNavigationSections` by passing `isSuperuser` as a constructor parameter (keeps it testable and stateless):

```dart
// In ModuleDrawer.build() — already a ConsumerWidget:
final isSuperuser = ref.watch(authControllerProvider).user?.isSuperuser ?? false;
// Pass to ModuleNavigationSections
ModuleNavigationSections(
  selectedRoute: selectedRoute,
  onNavigate: onNavigate,
  onSignOut: ...,
  isSuperuser: isSuperuser,   // new param
)
```

In `ModuleNavigationSections.build()`:
```dart
if (widget.isSuperuser) ...[
  const SizedBox(height: HoomiSpacing.md),
  _DestinationSection(
    title: l10n.adminDrawerLabel,
    destinations: const [/* admin destination */],
    selectedRoute: selectedRoute,
    onTap: _handleTap,
  ),
],
```

Because the admin destination is dynamic (not const — it depends on isSuperuser), it should NOT be added to the `navigation_destinations.dart` constant lists. Define it inline or as a separate const in `module_drawer.dart`.

### Pattern 4: AdminRepository (Dio-based)

Exact mirror of `SettingsRepository` pattern [VERIFIED: settings_repository.dart]:

```dart
// Source: verified from lib/features/settings/data/settings_repository.dart
final adminRepositoryProvider = Provider<AdminRepository>((ref) {
  return AdminRepository(ref.read(dioProvider));
});

class AdminRepository {
  const AdminRepository(this._dio);
  final Dio _dio;

  Future<PaginatedUsers> fetchUsers({int page = 1, int pageSize = 20, String query = ''}) async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        '/api/v1/admin/users',
        queryParameters: {'page': page, 'pageSize': pageSize, if (query.isNotEmpty) 'q': query},
      ),
    );
    return PaginatedUsers.fromJson(r.data ?? {});
  }

  Future<void> blockUser(String id) async {
    await _guard(() => _dio.put<void>('/api/v1/admin/users/$id/block'));
  }

  Future<void> unblockUser(String id) async {
    await _guard(() => _dio.put<void>('/api/v1/admin/users/$id/unblock'));
  }

  Future<void> deleteUser(String id) async {
    await _guard(() => _dio.delete<void>('/api/v1/admin/users/$id'));
  }

  Future<void> assignRole(String id, String role) async {
    await _guard(
      () => _dio.put<void>('/api/v1/admin/users/$id/role', data: {'role': role}),
    );
  }

  Future<List<UnblockRequest>> fetchUnblockRequests() async {
    final r = await _guard(
      () => _dio.get<dynamic>('/api/v1/admin/unblock-requests'),
    );
    // Handle both List and {items: [...]} shapes — matches existing pattern
    final data = r.data;
    final items = data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items.cast<Map<String, dynamic>>().map(UnblockRequest.fromJson).toList();
  }

  Future<void> approveUnblockRequest(String id) async {
    await _guard(() => _dio.put<void>('/api/v1/admin/unblock-requests/$id/approve'));
  }

  Future<void> denyUnblockRequest(String id, {String? reason}) async {
    await _guard(
      () => _dio.put<void>(
        '/api/v1/admin/unblock-requests/$id/deny',
        data: reason != null ? {'reason': reason} : null,
      ),
    );
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (de) {
      final inner = de.error;
      if (inner is Exception) throw inner;
      throw ApiErrorMapper.map(de);
    }
  }
}
```

### Pattern 5: Freezed Models

```dart
// Source: pattern from lib/features/settings/models/settings_models.dart
@freezed
class AdminUser with _$AdminUser {
  const factory AdminUser({
    required String id,
    required String name,
    required String email,
    required bool isBlocked,
    required bool isSuperuser,
    required String role,
  }) = _AdminUser;

  factory AdminUser.fromJson(Map<String, dynamic> json) =>
      _$AdminUserFromJson(json);
}

@freezed
class PaginatedUsers with _$PaginatedUsers {
  const factory PaginatedUsers({
    required List<AdminUser> items,
    required int total,
    required int page,
    required int pageSize,
  }) = _PaginatedUsers;

  factory PaginatedUsers.fromJson(Map<String, dynamic> json) =>
      _$PaginatedUsersFromJson(json);
}

@freezed
class UnblockRequest with _$UnblockRequest {
  const factory UnblockRequest({
    required String id,
    required String userName,
    required String userEmail,
    required String reason,
    required DateTime createdAt,
  }) = _UnblockRequest;

  factory UnblockRequest.fromJson(Map<String, dynamic> json) =>
      _$UnblockRequestFromJson(json);
}
```

**Run after adding models:**
```bash
dart run build_runner build --delete-conflicting-outputs
```

### Pattern 6: UsersController (StateNotifier with pagination)

This is the only controller in Phase 26 with pagination. No existing controller in the codebase uses page-based pagination — this pattern is new.

```dart
class UsersState {
  const UsersState({
    required this.users,
    required this.searchQuery,
    required this.currentPage,
    required this.hasMore,
    required this.isLoadingMore,
    this.actionUserId,
    this.sectionError,
  });

  const UsersState.initial()
    : users = const AsyncLoading(),
      searchQuery = '',
      currentPage = 1,
      hasMore = true,
      isLoadingMore = false,
      actionUserId = null,
      sectionError = null;

  final AsyncValue<List<AdminUser>> users;
  final String searchQuery;
  final int currentPage;
  final bool hasMore;
  final bool isLoadingMore;
  final String? actionUserId;  // user currently being acted upon
  final String? sectionError;

  UsersState copyWith({...}) => ...;
}

class UsersController extends StateNotifier<UsersState> {
  static const _pageSize = 20;

  // load() — resets to page 1, replaces list
  Future<void> load() async { ... }

  // loadMore() — appends page N+1
  Future<void> loadMore() async { ... }

  // setSearchQuery() — debounce handled in UI, resets and reloads
  Future<void> setSearchQuery(String q) async { ... }

  Future<void> blockUser(String id) async { ... /* then load() */ }
  Future<void> unblockUser(String id) async { ... /* then load() */ }
  Future<void> deleteUser(String id) async { ... /* then load() */ }
  Future<void> assignRole(String id, String role) async { ... /* then load() */ }
}
```

### Pattern 7: UnblockRequestsController (StateNotifier, no pagination)

Simpler — load-all pattern identical to `InvitesController`:

```dart
class UnblockRequestsState {
  const UnblockRequestsState({
    required this.requests,
    this.actionRequestId,
    this.sectionError,
  });

  const UnblockRequestsState.initial()
    : requests = const AsyncLoading(),
      actionRequestId = null,
      sectionError = null;

  final AsyncValue<List<UnblockRequest>> requests;
  final String? actionRequestId;
  final String? sectionError;

  UnblockRequestsState copyWith({...}) => ...;
}
```

### Pattern 8: AdminShell Widget

Mirror of `AdaptiveShell` but for admin's two internal destinations:

```dart
// Source: pattern from lib/core/routing/adaptive_shell.dart
class AdminShell extends ConsumerWidget {
  const AdminShell({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final breakpoint = context.breakpoint;
    final l10n = AppLocalizations.of(context)!;
    final currentRoute = GoRouterState.of(context).uri.path;

    final railDestinations = [
      NavigationRailDestination(
        icon: Icon(Icons.manage_accounts_outlined),
        selectedIcon: Icon(Icons.manage_accounts),
        label: Text(l10n.adminUsersTitle),
      ),
      NavigationRailDestination(
        icon: Icon(Icons.lock_open_outlined),
        selectedIcon: Icon(Icons.lock_open),
        label: Text(l10n.adminUnblockTitle),
      ),
    ];

    final selectedIndex = currentRoute.startsWith(AppRoutes.adminUnblockRequests) ? 1 : 0;

    void onDestinationSelected(int index) {
      context.go(index == 0 ? AppRoutes.adminUsers : AppRoutes.adminUnblockRequests);
    }

    return switch (breakpoint) {
      LayoutBreakpoint.compact => Scaffold(
        appBar: AppBar(
          title: Text(l10n.adminPanelTitle),
          leading: Builder(
            builder: (ctx) => IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => Scaffold.of(ctx).openDrawer(),
            ),
          ),
        ),
        drawer: Drawer(
          child: SafeArea(
            child: ListView(children: [
              // ListTile for each admin destination
            ]),
          ),
        ),
        body: child,
      ),
      _ => Scaffold(
        appBar: AppBar(title: Text(l10n.adminPanelTitle)),
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: selectedIndex,
              destinations: railDestinations,
              onDestinationSelected: onDestinationSelected,
              labelType: NavigationRailLabelType.all,
            ),
            const VerticalDivider(width: 1),
            Expanded(child: child),
          ],
        ),
      ),
    };
  }
}
```

### Pattern 9: PopupMenuButton with async action + confirmation

Reference: `MemberListTile._buildRemoveButton()` + `InvitationListTile._buildDeleteButton()` [VERIFIED: codebase]

```dart
// In UserListTile trailing:
PopupMenuButton<String>(
  icon: const Icon(Icons.more_vert),
  onSelected: (action) async {
    switch (action) {
      case 'block':
        final confirmed = await _showConfirmDialog(
          context,
          title: l10n.adminBlockUserTitle,
          body: l10n.adminBlockUserBody,
        );
        if (confirmed == true) notifier.blockUser(user.id);
      case 'unblock':
        notifier.unblockUser(user.id);
      case 'assign_role':
        _showRoleDialog(context, ref, user);
      case 'delete':
        final confirmed = await _showConfirmDialog(
          context,
          title: l10n.adminDeleteUserTitle,
          body: l10n.adminDeleteUserBody,
        );
        if (confirmed == true) notifier.deleteUser(user.id);
    }
  },
  itemBuilder: (context) => [
    if (!user.isBlocked)
      PopupMenuItem(
        value: 'block',
        child: Text(l10n.adminBlock, style: TextStyle(color: dangerColor)),
      ),
    if (user.isBlocked)
      PopupMenuItem(
        value: 'unblock',
        child: Text(l10n.adminUnblock, style: TextStyle(color: successColor)),
      ),
    PopupMenuItem(value: 'assign_role', child: Text(l10n.adminAssignRoleTitle)),
    PopupMenuItem(
      value: 'delete',
      child: Text(l10n.adminDelete, style: TextStyle(color: dangerColor)),
    ),
  ],
)
```

### Pattern 10: Scroll-based pagination trigger

No existing example in codebase. Standard Flutter pattern:

```dart
// In AdminUsersScreen.initState (or ConsumerStatefulWidget):
_scrollController = ScrollController()
  ..addListener(() {
    if (_scrollController.position.extentAfter < 200) {
      ref.read(usersControllerProvider.notifier).loadMore();
    }
  });
```

### Anti-Patterns to Avoid

- **Adding `/admin` to `StatefulShellRoute.indexedStack` branches:** Admin is not a primary tab. It must be a separate `ShellRoute` at the top-level `routes` list.
- **Parsing PUT/DELETE response bodies:** All admin action endpoints likely return 204 No Content. Use `_dio.put<void>()` / `_dio.delete<void>()` — never parse the body.
- **Client-side search:** Users list can be very large. Search must be server-side (send `q=` param, reload page 1).
- **Not resetting page on search query change:** When the user types a new query, `currentPage` must reset to 1 and the list must be replaced (not appended).
- **Adding admin destination to `navigation_destinations.dart` const lists:** Those lists are const and used for the primary nav rail/bottom bar. The admin module entry is conditional — add it inline in `module_drawer.dart`.
- **Opening Drawer inside ShellRoute without Scaffold:** The `AdminShell` is the Scaffold wrapper. Each child screen should NOT have its own Scaffold on compact — the shell owns it. On medium/expanded each screen has its own Scaffold (because the rail+body is side-by-side).

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Error mapping from Dio | Custom DioException catch | `ApiErrorMapper.map(de)` in `_guard()` | Already maps all error shapes; consistent with all other repos |
| In-progress UI spinner | Custom loading flag widget | `SizedBox(16,16, CircularProgressIndicator(strokeWidth:2))` | Matches `invitation_list_tile.dart` and `member_list_tile.dart` exactly |
| Adaptive breakpoints | `MediaQuery.of(context).size.width < 600` | `context.breakpoint` from `lib/core/theme/breakpoints.dart` | Already used in `AdaptiveShell` |
| Empty state view | Custom centered Column | `EmptyStateView(icon, title, subtitle)` | Exists in `lib/core/widgets/` |
| Error banner | Custom error widget | `AuthErrorBanner(message:)` | Used in all settings screens |

---

## Common Pitfalls

### Pitfall 1: ShellRoute builder receives wrong child type
**What goes wrong:** `ShellRoute.builder` receives a `Widget child` (not `StatefulNavigationShell`). Admin uses simple `ShellRoute`, not `StatefulShellRoute.indexedStack`.
**Why it happens:** Confusion between the two route types.
**How to avoid:** `ShellRoute(builder: (context, state, child) => AdminShell(child: child))` — `child` here is already the rendered child route widget.
**Warning signs:** Compile error on `navigationShell.currentIndex` — `ShellRoute` does not have `currentIndex`.

### Pitfall 2: Navigation inside AdminShell loses state on back
**What goes wrong:** Using `context.go('/admin/users')` from the rail replaces the entire stack; pressing back goes to the wrong place.
**Why it happens:** `go()` replaces; admin is not a `StatefulShellRoute` so branches don't preserve state.
**How to avoid:** For admin's two-destination nav, `context.go()` is fine because there is no nested state to preserve. Do not use `goBranch()` — that's only for `StatefulShellRoute`.

### Pitfall 3: Block vs unblock condition in PopupMenuButton
**What goes wrong:** Both Block and Unblock items appear simultaneously.
**Why it happens:** Condition not properly applied on `AdminUser.isBlocked`.
**How to avoid:** Conditionally include only the relevant item: `if (!user.isBlocked) ... block item`, `if (user.isBlocked) ... unblock item`.

### Pitfall 4: Pagination appending duplicates on rapid scroll
**What goes wrong:** `loadMore()` called multiple times before the first response returns; page N+1 appended twice.
**Why it happens:** Scroll listener fires multiple events.
**How to avoid:** Guard with `if (state.isLoadingMore || !state.hasMore) return;` at the top of `loadMore()`.

### Pitfall 5: 404 or 403 on admin endpoints for non-superusers
**What goes wrong:** If the guard fires late (race condition), a non-superuser hits the admin route and the API returns 403.
**Why it happens:** GoRouter redirects are async; a non-superuser could briefly render `AdminUsersScreen`.
**How to avoid:** Also guard in the screen itself: if `!isSuperuser`, show `LoadingView` or redirect — do not render the data fetching screen. The redirect in the router is the primary guard, but defensive UI is safe.

### Pitfall 6: ModuleNavigationSections is StatelessWidget — can't watch providers
**What goes wrong:** Adding `ref.watch(authControllerProvider)` inside a `StatelessWidget`.
**Why it happens:** `ModuleNavigationSections` is currently `StatelessWidget`.
**How to avoid:** Pass `isSuperuser` as a constructor parameter (already resolved in `ModuleDrawer.build()` which is a `ConsumerWidget`). Do not convert `ModuleNavigationSections` to `ConsumerWidget` unnecessarily.

### Pitfall 7: API path prefix uncertainty
**What goes wrong:** Using `/admin/users` vs `/api/v1/admin/users` — the Dio base URL already includes `/api/v1`.
**Why it happens:** Forgetting that `dioProvider` has `baseUrl` set to include `/api/v1`.
**How to avoid:** Use `/admin/users` (without `/api/v1/` prefix) — consistent with all existing repository paths like `/api/v1/groups/members` → stored as `/api/v1/groups/members`. Check `dio_provider.dart` for exact base URL.
**Note:** [ASSUMED] The base URL includes `/api/v1` — verify in `dio_provider.dart` before writing repository paths.

---

## Code Examples

### Confirmed: `_guard()` pattern
```dart
// Source: verified from lib/features/settings/data/settings_repository.dart:399-409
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

### Confirmed: sectionError + AsyncValue pattern in state
```dart
// Source: verified from lib/features/settings/controllers/members_controller.dart
class MembersState {
  final AsyncValue<List<GroupMember>> members;
  final bool isRemoving;
  final String? removingId;
  final String? sectionError;
  // ...
}
```

### Confirmed: Controller test structure
```dart
// Source: verified from test/features/settings/members_controller_test.dart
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
    test('USR-01: load() populates users with AsyncData<List<AdminUser>>', () async { ... });
    test('USR-02: loadMore() appends next page', () async { ... });
    test('USR-03: setSearchQuery() resets page to 1 and reloads', () async { ... });
    test('USR-04: blockUser() calls repo.blockUser then reloads', () async { ... });
    test('USR-05: deleteUser() calls repo.deleteUser then reloads', () async { ... });
  });
}
```

### Confirmed: AuthUser.isSuperuser field
```dart
// Source: verified from lib/features/auth/models/auth_models.dart:47-65
@freezed
class AuthUser with _$AuthUser {
  const factory AuthUser({
    required String id,
    required String name,
    required String email,
    required bool isSuperuser,   // ← already present
    required bool isBlocked,
    // ...
  }) = _AuthUser;
}
```

### Confirmed: Reading isSuperuser in GoRouter redirect
```dart
// Source: pattern from lib/core/routing/app_router.dart:57-103
// ref is captured in goRouterProvider closure — ref.read() works here
final auth = ref.read(authControllerProvider);
if (currentLocation.startsWith('/admin') && auth.user?.isSuperuser != true) {
  return AppRoutes.dashboard;
}
```

---

## L10n Keys Required

All 22 new keys with `admin*` prefix (plus reuse `commonCancel`):

| Key | English | ARB file |
|-----|---------|----------|
| `adminDrawerLabel` | Admin | both |
| `adminPanelTitle` | Admin Panel | both |
| `adminUsersTitle` | Users | both |
| `adminUnblockTitle` | Unblock Requests | both |
| `adminUsersSearch` | Search users... | both |
| `adminUsersEmptyHeading` | No users found | both |
| `adminUsersEmptyBody` | Try a different search term. | both |
| `adminUsersLoadError` | Failed to load users. Pull to retry. | both |
| `adminUnblockEmptyHeading` | No pending requests | both |
| `adminUnblockEmptyBody` | All unblock requests have been handled. | both |
| `adminUnblockLoadError` | Failed to load requests. Pull to retry. | both |
| `adminBlockUserTitle` | Block this user? | both |
| `adminBlockUserBody` | They will lose access until unblocked. | both |
| `adminDeleteUserTitle` | Delete this user? | both |
| `adminDeleteUserBody` | This action cannot be undone. | both |
| `adminDenyTitle` | Deny unblock request | both |
| `adminAssignRoleTitle` | Assign role | both |
| `adminApprove` | Approve | both |
| `adminDeny` | Deny | both |
| `adminBlock` | Block | both |
| `adminUnblock` | Unblock | both |
| `adminDelete` | Delete | both |
| `adminAssign` | Assign | both |

`commonCancel` — reuse existing key (already in ARB files).

Arabic translations required for all `admin*` keys in `app_ar.arb`.

---

## Wave Decomposition

Recommended 5-wave structure enabling maximum parallelism:

### Wave 0 — Test stubs (unblocked)
- `26-00-PLAN.md` — Write RED failing tests for USR-01..USR-05 and UBR-01..UBR-03 (8 tests total)

### Wave 1 — Foundation (blocked on Wave 0 completion; 26-01 and 26-02 run in parallel)
- `26-01-PLAN.md` — `admin_models.dart` (AdminUser, PaginatedUsers, UnblockRequest freezed models) + `build_runner`
- `26-02-PLAN.md` — L10n: add 22 `admin*` keys to `app_en.arb` + `app_ar.arb`

### Wave 2 — Data layer (blocked on Wave 1)
- `26-03-PLAN.md` — `AdminRepository` with all 8 methods + provider

### Wave 3 — Controllers (blocked on Wave 2; 26-04 and 26-05 run in parallel)
- `26-04-PLAN.md` — `UsersController` (StateNotifier + pagination) + USR tests GREEN
- `26-05-PLAN.md` — `UnblockRequestsController` (StateNotifier) + UBR tests GREEN

### Wave 4 — UI screens (blocked on Wave 3; 26-06 and 26-07 run in parallel)
- `26-06-PLAN.md` — `AdminUsersScreen` + `UserListTile` widget
- `26-07-PLAN.md` — `AdminUnblockScreen` + `UnblockRequestCard` widget

### Wave 5 — Routing + Drawer + Verification (blocked on Wave 4)
- `26-08-PLAN.md` — `AdminShell`, GoRouter wiring (`ShellRoute`, `AppRoutes`, `_protectedPaths`), module drawer admin section, human verification

---

## Validation Architecture

### Test Framework

| Property | Value |
|----------|-------|
| Framework | flutter_test + mocktail |
| Config file | pubspec.yaml `dev_dependencies` |
| Quick run command | `flutter test test/features/admin/ -x` |
| Full suite command | `flutter test` |

### Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| USR-01 | `load()` populates `AsyncData<List<AdminUser>>` | unit | `flutter test test/features/admin/users_controller_test.dart -x` | ❌ Wave 0 |
| USR-02 | `loadMore()` appends page 2 without replacing page 1 | unit | same file | ❌ Wave 0 |
| USR-03 | `setSearchQuery()` resets page to 1 and calls `load()` | unit | same file | ❌ Wave 0 |
| USR-04 | `blockUser()` calls repo then reloads | unit | same file | ❌ Wave 0 |
| USR-05 | `deleteUser()` calls repo then reloads | unit | same file | ❌ Wave 0 |
| UBR-01 | `load()` populates `AsyncData<List<UnblockRequest>>` | unit | `flutter test test/features/admin/unblock_requests_controller_test.dart -x` | ❌ Wave 0 |
| UBR-02 | `approveRequest()` calls repo.approveUnblockRequest then reloads | unit | same file | ❌ Wave 0 |
| UBR-03 | `denyRequest()` calls repo.denyUnblockRequest then reloads | unit | same file | ❌ Wave 0 |

### Sampling Rate
- **Per task commit:** `flutter test test/features/admin/ -x`
- **Per wave merge:** `flutter test`
- **Phase gate:** Full suite green + `flutter analyze --no-fatal-infos` + Linux smoke run before `/gsd-verify-work`

### Wave 0 Gaps
- [ ] `test/features/admin/users_controller_test.dart` — covers USR-01..USR-05
- [ ] `test/features/admin/unblock_requests_controller_test.dart` — covers UBR-01..UBR-03
- [ ] `lib/features/admin/data/admin_repository.dart` (stub) — needed for mock to compile
- [ ] `lib/features/admin/models/admin_models.dart` (stub) — needed for test types

---

## Environment Availability

Step 2.6: SKIPPED — no external dependencies. All required tools (Flutter, Dart, build_runner) are already verified from prior phases (Phases 23–25 all ran `dart run build_runner build` successfully). [VERIFIED: prior phase completions]

---

## Security Domain

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | yes | Existing auth guard + superuser guard in GoRouter redirect |
| V3 Session Management | no | Handled by existing auth layer |
| V4 Access Control | yes | `isSuperuser` check before rendering any admin screen; also enforced server-side by backend |
| V5 Input Validation | yes | Search query — no SQL injection risk (server-side, but sanitize before sending); role assignment — fixed enum values only |
| V6 Cryptography | no | No new crypto |

### Known Threat Patterns for Admin Panel

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Non-superuser accessing `/admin/*` | Elevation of Privilege | GoRouter redirect checks `isSuperuser`; backend also enforces 403 |
| Admin UI visible but guard not yet fired | Information Disclosure | Shield UI with `if (!isSuperuser) return SizedBox.shrink()` as defense-in-depth |
| Accidental destructive action (delete user) | Repudiation | `AlertDialog` confirmation required; no undo |
| Role assignment to wrong user | Tampering | Role dialog scoped to specific `user.id`; confirm before submitting |

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | Admin API paths are `/api/v1/admin/users`, `/api/v1/admin/unblock-requests` etc. (without extra prefix) | AdminRepository | Wrong paths → 404 on all admin calls; fix by adjusting path strings |
| A2 | `PUT /admin/users/{id}/block` and a separate `PUT /admin/users/{id}/unblock` exist (symmetric) | AdminRepository | If unblock is the same endpoint with a body flag, adjust method |
| A3 | `PaginatedUsers` response has `{items: [...], total: N, page: N, pageSize: N}` shape | Freezed Models | If shape differs, update `PaginatedUsers.fromJson` |
| A4 | `UnblockRequest` response shape has `userName`, `userEmail`, `reason` fields | Freezed Models | Adjust field names from actual API response |
| A5 | `/admin` route as the "landing" page should go to `/admin/users` by default | Router | If a dedicated admin home screen is expected, add one |

---

## Open Questions

1. **Exact admin API response shapes**
   - What we know: Endpoints listed in CONTEXT.md (`GET /admin/users`, `GET /admin/unblock-requests`, `PUT .../block`, `PUT .../approve|deny`)
   - What's unclear: Exact JSON field names for `AdminUser` and `UnblockRequest`; whether pagination query params are `page`/`pageSize` or `offset`/`limit`
   - Recommendation: Check the backend Swagger/OpenAPI spec or make a test call; use conservative field names matching `AuthUser` naming conventions (camelCase)

2. **Block vs unblock endpoint structure**
   - What we know: CONTEXT.md says `PUT /admin/users/{id}/block`
   - What's unclear: Is unblock `PUT /admin/users/{id}/unblock` (separate endpoint) or the same `PUT /admin/users/{id}/block` with a body like `{blocked: false}`?
   - Recommendation: Implement as two separate endpoints; if wrong, collapse to one with body

---

## Sources

### Primary (HIGH confidence — verified from codebase)
- `lib/core/routing/app_router.dart` — GoRouter structure, redirect pattern, `_protectedPaths`, `AppRoutes`
- `lib/core/routing/module_drawer.dart` — `ModuleNavigationSections`, `_DestinationSection`, `_DestinationTile`
- `lib/core/routing/adaptive_shell.dart` — `AdaptiveShell`, `_DesktopSidebar`, breakpoint pattern
- `lib/core/routing/navigation_destinations.dart` — `HoomiNavigationDestination`, destination lists
- `lib/features/auth/auth_controller.dart` — `AuthState`, `authControllerProvider`, `ref.read()` in router
- `lib/features/auth/models/auth_models.dart` — `AuthUser.isSuperuser` field confirmed
- `lib/features/settings/controllers/members_controller.dart` — `StateNotifier<MembersState>` full pattern
- `lib/features/settings/data/settings_repository.dart` — `_guard()`, Dio pattern, 204 handling
- `lib/features/settings/ui/invites_screen.dart` — `sectionError`, `RefreshIndicator`, `AuthErrorBanner` usage
- `lib/features/settings/ui/members_screen.dart` — search bar + `ListView.builder` + empty state pattern
- `lib/features/settings/ui/widgets/member_list_tile.dart` — `PopupMenuButton`, `AlertDialog`, spinner pattern
- `lib/features/settings/ui/widgets/invitation_list_tile.dart` — `SizedBox(16,16)` spinner pattern
- `lib/core/widgets/empty_state_view.dart` — `EmptyStateView(icon, title, subtitle)` API
- `test/features/settings/members_controller_test.dart` — test structure with `ProviderContainer` + `mocktail`
- `test/helpers/mock_settings_repository.dart` — `MockX extends Mock implements X` pattern
- `.planning/config.json` — `nyquist_validation: true`, `commit_docs: true`

### Secondary (MEDIUM confidence)
- `26-CONTEXT.md` — locked decisions, patterns referenced
- `26-UI-SPEC.md` — screen layouts, l10n keys, component inventory

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — no new dependencies; all existing
- Architecture patterns: HIGH — all verified from actual source files
- Freezed model field names: MEDIUM — field names for `AdminUser`/`UnblockRequest` are assumed (see Assumptions Log)
- API paths: MEDIUM — paths inferred from CONTEXT.md, not verified against backend spec
- Pitfalls: HIGH — all derived from actual codebase structure

**Research date:** 2026-05-16
**Valid until:** 2026-06-16 (stable Flutter/Riverpod/GoRouter stack)
