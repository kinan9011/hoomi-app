# Phase 24: Settings — Roles, Notifiers, Shared Links - Context

**Gathered:** 2026-05-16
**Status:** Ready for planning

<domain>
## Phase Boundary

Phase 24 adds three settings sub-screens: Roles (CRUD custom group roles with per-permission toggles), Notifiers (webhook CRUD + test fire), and Shared Links (create public share links, list, copy, revoke). All three are GoRoute children under `/settings`. Extends existing settings feature directory — no new feature directory needed.

API endpoints:
- Roles: `GET/POST /roles`, `GET/PUT/DELETE /roles/{id}`, `GET /permissions`
- Notifiers: `GET /notifiers`, `POST /notifiers`, `PUT /notifiers/{id}`, `DELETE /notifiers/{id}`, `POST /notifiers/test`
- Shares: `GET /shares`, `POST /shares`, `DELETE /shares/{id}`

</domain>

<decisions>
## Implementation Decisions

### Roles Screen Design
- Permission editing: `CheckboxListTile` per permission grouped by category, loaded from `GET /permissions` API (returns `[{name, permissions}]` grouped array)
- Create/Edit flow: single reusable `AlertDialog` with name field, description field, and scrollable permissions checklist (StatefulBuilder for local checkbox state)
- System roles (`isSystem: true`): show lock icon, hide Edit/Delete buttons — read-only display
- Permission source: fetch from `/permissions` API at screen load (cached in controller state, not refetched every dialog open)

### Notifiers Screen Design
- URL field hint: show subtitle "Shoutrrr URL (e.g. ntfy://topic)" under URL TextField
- Test button: inline `IconButton` in each list tile → `POST /notifiers/test` with `{notifierId}` → result SnackBar (success/failure)
- Create/Edit: single reusable `AlertDialog` with name, URL, isActive `Switch`
- Active toggle: `Switch` in list tile trailing for quick toggle (calls PUT endpoint) + also in create/edit dialog

### Shared Links Screen Design
- Create dialog: simple — no filters in this phase (POST with empty body creates open share); expiry/location filter deferred
- Token display: show first 8 chars of `shareToken` UUID + "..." prefix with copy button (same InvitationListTile pattern)
- Copy link: construct `{baseUrl}/share/{shareToken}` URL (analogous to invite link pattern)
- Revoke: direct delete with optimistic remove from state + error SnackBar on failure; no confirm dialog (quick action)

### Architecture and Navigation
- 3 new GoRoute children under `/settings`: `roles`, `notifiers`, `shares`
- 3 new `AppRoutes` constants: `settingsRoles`, `settingsNotifiers`, `settingsShares`
- 3 new entries in `_protectedPaths`
- 3 new section ListTile entries on `SettingsScreen` under a new "Access Control" section header (between Collection and Appearance sections)
- Controllers: `RolesController`, `NotifiersController`, `SharesController` (NotifierProvider each, same pattern as Phase 23)
- Models: add to `lib/features/settings/models/settings_models.dart` — `GroupRole`, `RolePermissionCategory`, `GroupNotifier`, `GroupShare`
- Repository: extend `lib/features/settings/data/settings_repository.dart` with ~10 new methods (roles: 5, notifiers: 5, shares: 3)

### Claude's Discretion
- Role permission list in dialog: group headers with `ExpansionTile` per category for readability (avoids overwhelming flat list)
- Notifier test: pass `{id: notifierId}` JSON body to POST /notifiers/test endpoint
- Share list tile: show created date + expiry if present (same pattern as InvitationListTile)
- Error display: AuthErrorBanner pattern for screen-level errors; SnackBar for inline action results

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/features/settings/data/settings_repository.dart` — extend with ~13 new methods
- `lib/features/settings/models/settings_models.dart` — add 4 new freezed models
- `lib/features/settings/ui/settings_screen.dart` — add 3 new ListTile entries under "Access Control" section
- `lib/features/settings/ui/widgets/invitation_list_tile.dart` — token prefix + copy button pattern for ShareListTile
- `lib/features/auth/ui/auth_error_banner.dart` — error banner
- `lib/core/api/dio_provider.dart` — for constructing share copy URL (baseUrl)
- `lib/core/routing/app_router.dart` — add 3 GoRoute children under /settings

### Established Patterns
- Feature code under `lib/features/settings/` (already exists)
- Hand-crafted Dio repositories with `_guard()` wrapping
- Riverpod NotifierProvider + `ConsumerStatefulWidget` or `ConsumerWidget`
- freezed + json_serializable for all models
- GoRoute children nested under parent routes
- EN + AR ARB localization (25-30 new keys expected)
- AlertDialog with StatefulBuilder for stateful dialog forms (established in InvitesScreen)
- Consumer inside AlertDialog for async state (established in InvitesScreen)
- `dioProvider.options.baseUrl` for link construction (established in InvitationListTile)

### Backend API Shapes
- `RoleOut`: `{id, name, description, permissions: [string], isSystem, groupId, userCount}`
- `RoleCreate/Update`: `{name, description, permissions: [string]}`
- `PermissionCategory`: `{name: string, permissions: [string]}` (from GET /permissions)
- `NotifierOut`: `{id, userId, groupId, createdAt, updatedAt, name, isActive, url}`
- `NotifierCreate`: `{name, isActive, url}` (url must be valid Shoutrrr URL)
- `NotifierUpdate`: `{name, isActive, url?}` (url optional)
- `ItemShareOut`: `{id, shareToken (UUID), expiresAt?, locationId?, tagIds, itemIds, createdAt, groupId}`
- `ItemShareCreate`: `{expiresAt?, locationId?, tagIds?, itemIds?}` (all optional)

### Integration Points
- `lib/core/routing/app_router.dart` — add `/settings/roles`, `/settings/notifiers`, `/settings/shares`
- `AppRoutes` constants — add `settingsRoles`, `settingsNotifiers`, `settingsShares`
- `_protectedPaths` — add all 3 new routes
- `lib/l10n/` — add EN + AR ARB entries

</code_context>

<specifics>
## Specific Ideas

- Roles permission editor: `ExpansionTile` per category makes the long list manageable without being overwhelming
- Notifiers URL validation: show inline error if URL is empty; format validation is backend-enforced (Shoutrrr)
- Shares token copy: reuse exact same copy-to-clipboard + SnackBar pattern from `InvitationListTile`

</specifics>

<deferred>
## Deferred Ideas

- Share create with location/expiry filters — deferred to a later phase per Phase 24 simplification decision
- Accept invite deep-link flow — already deferred in Phase 23 to Phase 29
- Admin role assignment (assigning custom roles to members) — that's a Member management concern, tracked separately

</deferred>
