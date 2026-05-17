# Phase 26: Admin Panel — Shell, Users, Unblock Requests - Context

**Gathered:** 2026-05-16
**Status:** Ready for planning

<domain>
## Phase Boundary

Build the admin panel shell with superuser guard and two management screens: Users (search, list, block/unblock, delete, role assignment) and Unblock Requests (list, approve, deny). Add admin entry to the module drawer (superuser only) and register `/admin`, `/admin/users`, `/admin/unblock-requests` routes.

</domain>

<decisions>
## Implementation Decisions

### Admin Shell Layout
- Nested `ShellRoute` under `/admin` — not a primary tab branch. Admin is a module drawer module, not a main nav destination.
- Add "Admin" section at the bottom of `ModuleNavigationSections`, visible only when `isSuperuser`, with a shield/admin icon.
- Superuser guard: redirect to `/dashboard` if `!isSuperuser` (matches the existing auth guard redirect pattern).
- Admin internal navigation: `NavigationRail` on medium/desktop, `Drawer` on compact — mirrors `AdaptiveShell` pattern.

### Users Screen UX
- `ListView` with `ListTile` rows + search bar at top (admin user lists can be very large).
- Trailing 3-dot `PopupMenuButton` per row with: Block/Unblock, Assign Role, Delete.
- Server-side search with debounce + page-based pagination.
- Confirmation `AlertDialog` required for destructive actions (block, delete); role assignment is immediate.

### Unblock Requests Screen
- Card list — each `Card` shows requester name, email, and reason/message.
- Inline Approve/Deny action buttons in each card; Deny shows a reason/comment dialog.
- Reuse existing `EmptyStateView` widget with "No pending requests" message.
- Pull-to-refresh as the reload mechanism.

### API Integration
- Server-side page-based pagination for the users list; load-all for unblock requests (typically small).
- `sectionError: String?` in controller state — same pattern as settings controllers.
- Separate `AdminRepository` class under `lib/features/admin/data/` isolating all `/admin/*` API routes.
- Full `load()` reload after each action (safe for admin, avoids stale state).

### Claude's Discretion
- Exact icon choices for admin nav items (shield, manage_accounts, etc.)
- Whether role assignment is a dialog with dropdown or a bottom sheet
- Exact page size for user pagination (suggest 20)
- L10n key naming conventions (follow existing `admin*` prefix pattern)

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `AuthUser.isSuperuser: bool` — guard field already in the model
- `EmptyStateView` — reuse for empty users/requests lists
- `ErrorView` — reuse for load failures
- `LoadingView` — reuse during initial load
- `HoomiCard`, `HoomiSpacing`, `HoomiColors` — design system tokens
- `StateNotifier<XState>` + `StateNotifierProvider` — controller pattern from settings controllers
- `SubscriptionGuard` — reference pattern for conditional drawer tiles

### Established Patterns
- Feature structure: `lib/features/admin/{data,models,ui}/`
- Controllers: `StateNotifier<XState>` with `sectionError`, `AsyncValue` for list data
- Repository: Dio-based, throws `AppException`, `ref.read(dioProvider)`
- Routing: `AppRoutes` constants + GoRoute declarations in `app_router.dart`
- `_protectedPaths` set + `_isProtectedPath()` for auth guard coverage
- Module drawer: `ModuleNavigationSections` in `module_drawer.dart`

### Integration Points
- `app_router.dart` — add `ShellRoute`/`GoRoute` for `/admin/**`, add to `_protectedPaths`
- `module_drawer.dart` — add admin section with `isSuperuser` condition
- `app_localizations_en.arb` + `app_localizations_ar.arb` — add `admin*` l10n keys
- `auth_controller.dart` — read `authControllerProvider` to get `user.isSuperuser` in guard/drawer

</code_context>

<specifics>
## Specific Ideas

- Admin shell should feel like a self-contained sub-app within Hoomi — its own nav rail/drawer separate from the main shell's bottom bar.
- The module drawer admin entry should only appear (not just be disabled) when `isSuperuser` is true — conditional rendering, not `SubscriptionGuard`.
- Role assignment for users: a dialog with a `DropdownButtonFormField` showing available roles.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>
