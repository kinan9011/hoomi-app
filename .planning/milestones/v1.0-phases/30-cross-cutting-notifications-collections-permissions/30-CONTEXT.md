# Phase 30: Cross-Cutting — Notifications, Collections, Permissions - Context

<domain>
Phase 30 adds four cross-cutting capabilities: (1) notification bell in app bar with unread count badge + full notifications screen, (2) collection switcher via app bar title tap, (3) permission-based UI gating via `can`/`canAny` extension on `AuthUser`, and (4) API keys screen with CRUD. Routes: `/notifications` (replaces placeholder), `/api-keys` (new).
</domain>

<decisions>

### Notification Bell and Screen
- Bell icon in top-right of AdaptiveShell app bar with a red dot/count badge showing unread count
- Tap bell → navigate to `/notifications`
- Unread count polled once on app resume + refreshed after mark-all-read action
- Notification list: swipe right-to-left to delete individual items
- "Mark all read" action in app bar of NotificationsScreen
- Unread items show a colored left border to distinguish them visually
- Pagination via scroll-to-bottom load-more (same pattern as other list screens)
- Notification preferences accessible from within NotificationsScreen (settings icon or sub-route)

### Collection Switcher
- Current group name displayed as tappable title in AdaptiveShell app bar
- Tap on title opens a BottomSheet listing all available groups (from `GET /api/v1/groups`)
- Selecting a group: update active group ID in a provider → update Dio `X-Group-Id` header → refresh current screen
- Active group name persists in local storage (SharedPreferences) across app restarts
- Group switching is global state — all screens react to it via the group provider

### Permission-Based UI Gating
- `can(String permission)` extension method on `AuthUser` — checks `permissions.contains(permission)`
- `canAny(List<String> perms)` extension — checks any match
- Widgets use `ref.watch(authUserProvider).can('items:write')` to conditionally hide actions
- Actions are **hidden** (not disabled) when permission is absent — cleaner UX
- Permission strings follow `resource:action` convention (e.g. `items:write`, `members:manage`)
- Apply gating at minimum to: item CRUD actions, member management, invite creation, role assignment

### API Keys Screen
- New screen at `/api-keys` accessible from Settings menu
- CRUD: list keys, create (name-only form), copy key value on creation (shown once), delete with confirmation
- API key value shown in a dialog once on creation then never again
- Each key in list shows: name, created date, last-used date (if available), delete button
- `AppRoutes.apiKeys = '/api-keys'` added to constants and `_protectedPaths`

### Claude's Discretion
- New feature directory: `lib/features/notifications/` for notification-specific code
- API keys code under `lib/features/settings/` (extends existing settings feature)
- Permission helpers in `lib/core/permissions/` as a standalone extension file
- Follow existing patterns: `_guard()`, freezed models, `Notifier`/`StateNotifier`, ARB keys

</decisions>

<code_context>

### Reusable Assets
- `AdaptiveShell` — top-level shell with app bar; extend to add bell icon and group name title
- `AuthUser.permissions` (List<String>) + `AuthUser.groupRole` — already in model
- `GroupInfo` freezed model in `settings_models.dart` — reuse for switcher list
- `SettingsRepository` — extend with notification and API key CRUD methods
- `_guard()` pattern in all repositories — reuse exactly
- `AppRoutes.notifications` — already defined as `/notifications`
- Existing pagination pattern (load-more on scroll) used in items/members lists
- `SharedPreferences` already used (see `Env.notificationsEnabledKey`)

### Established Patterns
- `Notifier<T>` or `StateNotifier<T>` with copyWith state classes
- Riverpod `NotifierProvider` / `StateNotifierProvider`
- freezed + json_serializable for all models
- GoRoute under StatefulShellRoute branches (notifications is already wired)
- EN + AR ARB localization for all user-facing strings
- Pull-to-refresh + load-more pagination

### Integration Points
- `AdaptiveShell` app bar needs bell widget + group title widget
- `app_router.dart`: replace `/notifications` placeholder with real `NotificationsScreen`; add `/api-keys` route
- `_protectedPaths` set: add `AppRoutes.apiKeys`
- `Dio` client: add interceptor or provider for active group header injection
- `AuthUser` model: add `can`/`canAny` extension (separate file, no model changes)

</code_context>

<specifics>
- Permission gating: **hide** restricted actions, not disable them
- Collection switcher in app bar title (not drawer) — tappable, opens BottomSheet
- API key value shown **once** on creation in a copy-dialog, never shown again in list
- Notification unread count badge: red dot with number (0 = no badge)
</specifics>

<deferred>
- Push notification (FCM/APNs) integration — out of scope for Phase 30
- Real-time notification streaming (WebSocket) — Phase 31
- Collection create/delete from switcher — separate settings flow
</deferred>
