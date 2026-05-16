# Phase 23: Settings — Collection, Members, Invites - Context

**Gathered:** 2026-05-16
**Status:** Ready for planning

<domain>
## Phase Boundary

Phase 23 adds three settings sub-screens: Collection (edit group name, currency, warranty days), Members (list+search+role+remove), and Invites (create+list+copy+delete). All three are GoRoute children under `/settings`. Extends existing settings feature — no new feature directory needed.

</domain>

<decisions>
## Implementation Decisions

### Screen Architecture
- Three ListTile entries on SettingsScreen pushing to `/settings/collection`, `/settings/members`, `/settings/invites`
- Separate controllers: `CollectionController`, `MembersController`, `InvitesController` (NotifierProvider each)
- Currency selector: `DropdownButton` with predefined currency list (USD, EUR, GBP, AED, SAR, etc.)
- Models added to existing `settings_models.dart` — `GroupMember`, `GroupInvitation`, `GroupInfo` (no new models file)

### Members UX
- Client-side filter on loaded members list (no server search param)
- Role assignment via `PopupMenuButton` on each member tile (inline, no navigation)
- Remove member: `AlertDialog` with member display name confirmation
- Logged-in user: disable remove + role-change for own user ID (prevent self-removal)

### Invites UX
- Create invite: `AlertDialog` with optional role `DropdownButton`
- Copy invite link: `Clipboard.setData` from `flutter/services` + SnackBar confirmation (zero new deps)
- Expiry display: relative time ("expires in 3 days") if backend returns expiry field
- Accept invite flow: deferred to Phase 29 (deep link/Auth Enhancements)

### Repository and Data
- Extend existing `lib/features/settings/data/settings_repository.dart` with group/member/invite methods
- Permission gating: backend enforces — UI shows all options, handles 403 with error banner; no client-side role checks
- Data loading: fetch once on screen open + pull-to-refresh (same pattern as SecurityScreen)
- Localization: 25-30 new ARB keys in EN + AR

### Claude's Discretion
- Warranty alert days: numeric TextField with integer validation (days)
- Member tile: avatar initials circle (same as ProfileAvatar pattern) + display name + email + role chip
- Invitation tile: token preview (first 8 chars) + created date + expiry + copy button + delete icon
- Error display: AuthErrorBanner pattern for screen-level errors

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/features/settings/data/settings_repository.dart` — extend with 8 new methods
- `lib/features/settings/models/settings_models.dart` — add 3 new freezed models
- `lib/features/settings/ui/settings_screen.dart` — add 3 new ListTile entries
- `lib/features/profile/ui/widgets/profile_avatar.dart` — member avatar pattern
- `lib/features/auth/ui/auth_error_banner.dart` — error banner
- `lib/core/routing/app_router.dart` — add 3 GoRoute children under /settings

### Established Patterns
- Feature code under `lib/features/settings/` (already exists)
- Hand-crafted Dio repositories with `_guard()` wrapping
- Riverpod NotifierProvider with `State.initial()` + `copyWith()`
- freezed + json_serializable for all models
- GoRoute children nested under parent routes
- EN + AR ARB localization

### Integration Points
- `lib/core/routing/app_router.dart` — add `/settings/collection`, `/settings/members`, `/settings/invites`
- `AppRoutes` constants — add `settingsCollection`, `settingsMembers`, `settingsInvites`
- `_protectedPaths` — add all 3 new routes
- `lib/l10n/` — add EN + AR ARB entries

</code_context>

<specifics>
## Specific Ideas

No specific UI references beyond Material 3 with Hoomi theme — standard list-tile screens with section headers.

</specifics>

<deferred>
## Deferred Ideas

- Accept invite deep link flow — Phase 29 (Auth Enhancements)
- Client-side permission gating based on user role — backend enforces, not needed in Phase 23
- Group delete (DELETE /groups) — not in scope for Phase 23

</deferred>
