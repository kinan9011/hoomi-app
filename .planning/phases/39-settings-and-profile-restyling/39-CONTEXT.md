# Phase 39: Settings & Profile Restyling — Context

## Goal
All settings and profile screens (More menu, Home Settings, People & Roles, Profile, Security) pixel-match the prototype layout — icon tiles, section cards, tabbed members screen, avatar profile, and card-layout TOTP/WebAuthn sections.

## Requirements
SET-01, SET-02, SET-03, SET-04, SET-05

## Success Criteria
1. More menu screen shows icon tiles for Profile, Appearance, Home Settings, People & Roles, Security, About, and Sign Out
2. Home Settings hub uses section cards with SectionHeader separators and updated ListTile icon + label + chevron style
3. People & Roles screen has 3 tabs (Members, Roles, Invitations) unified in one screen
4. Profile screen shows an 80dp circular avatar, name at 20/w700, email at 14/regular, tier badge chip, and action tiles for Edit Profile and Change Password
5. Security screen TOTP and WebAuthn sections each use a card layout with icon header, description, and action button matching prototype

---

## Decisions

### More Menu Icon Tiles — SET-01
- Icon container: 40dp circle with `accentSoft` fill for all 6 navigation tiles
- Icon color inside containers: `accent` (filled variant)
- Sign Out tile: plain `Icon(Icons.logout, color: hoomiColors.danger)` — no container; danger actions stay uncontained
- AppBar: keep plain `AppBar` (tab root screen, not drill-down)
- Pattern matches icon tile treatment established in Phases 37–38

### Home Settings Hub — SET-02
- Replace private `_SectionHeader` with shared `lib/core/widgets/section_header.dart`
- ListTile leading icons: 40dp `accentSoft` circle containers with `accent` icon color
- Section grouping: wrap each section in `Card(color: colors.surfaceAlt, elevation: 0)` with `HoomiSpacing.radiusMd` border radius
- AppBar: plain `AppBar` with title at 28/w700 (HoomiTypography large-title)
- Design token access: `Theme.of(context).extension<HoomiColors>()!`

### People & Roles Unification — SET-03
- Create new `PeopleAndRolesScreen` with `DefaultTabController` + `TabBar` (3 tabs: Members, Roles, Invitations)
- Keep existing `MembersScreen`, `RolesScreen`, `InvitesScreen` as source — extract their list body content into the tabs
- Update `AppRoutes.settingsMembers` to route to `PeopleAndRolesScreen`
- Single context-aware FAB that changes action/tooltip based on `TabController.index` (index 0 → add member, index 1 → add role, index 2 → create invite)
- TabBar uses `HoomiColors.accent` indicator

### Profile Screen — SET-04
- Avatar: existing `ProfileAvatar(user: user, size: 80)` — keep, already correct
- Name: migrate from `theme.textTheme.headlineSmall` → `HoomiTypography.title2` (20/w700/ink)
- Email: migrate from `bodyMedium + colorScheme.onSurfaceVariant` → `HoomiTypography.body` (14/regular/inkMuted)
- Tier badge: `TierBadge()` as centered `Chip` below email — keep existing widget
- Replace redundant `ListTile` for name/email (below avatar) with clean action tiles only:
  - Edit Profile tile: `ListTile` with 40dp accentSoft icon container, `Icons.person_outline`, chevron trailing
  - Change Password tile: `ListTile` with 40dp accentSoft icon container, `Icons.lock_outline`, chevron trailing
- Remove the `IconButton(Icons.edit_outlined)` from AppBar actions (replaced by Edit Profile tile)

### Security Screen Card Layout — SET-05
- Wrap `SecurityTotpSection` and `SecurityWebAuthnSection` each in `Card(color: colors.surfaceAlt, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd)))`
- Each card widget gets: 48dp `accentSoft` circle icon header + section title 16/w700/ink in a `Row`
- Primary action buttons: `FilledButton` with accent background (matches Phase 38 report card pattern)
- `SecurityAuthLinksSection` and `SecurityDangerZone`: unchanged (only TOTP + WebAuthn get card treatment per SET-05)
- Icon header pattern: `Row([Container(48dp accentSoft circle, child: Icon(accent)), SizedBox(w: 12), Text(title, 16/w700)])`

### Shared Patterns (carry-forward from Phases 33–38)
- Design token access: `Theme.of(context).extension<HoomiColors>()!`
- SectionHeader widget: `lib/core/widgets/section_header.dart`
- Card style: `Card(color: colors.surfaceAlt, elevation: 0)` with `HoomiSpacing.radiusMd` border radius
- Icon container: `Container(width: 40, height: 40, decoration: BoxDecoration(color: colors.accentSoft, borderRadius: BorderRadius.circular(HoomiSpacing.radiusSm)), child: Icon(icon, color: colors.accent, size: 20))`
- Larger card icon header: same pattern at 48dp with icon size 24
- AppBar typography: 28/w700 for screen titles
- FilledButton: accent background for primary card actions

### Claude's Discretion
- Exact padding inside cards and between card sections
- Tab indicator width/style beyond using accent color
- Whether to use `TabBarView` or index-switching for tab content in `PeopleAndRolesScreen`
- Preserve all existing logic (permissions checks, error banners, refresh indicators, FAB actions)

## Code Context

### Files to Modify
- `lib/features/shell/ui/more_menu_screen.dart` — restyle 7 tiles with icon containers (SET-01)
- `lib/features/settings/ui/settings_screen.dart` — section cards + SectionHeader + icon containers (SET-02)
- `lib/features/settings/ui/members_screen.dart` — extract list body for tab reuse (SET-03)
- `lib/features/settings/ui/roles_screen.dart` — extract list body for tab reuse (SET-03)
- `lib/features/settings/ui/invites_screen.dart` — extract list body for tab reuse (SET-03)
- `lib/features/profile/ui/profile_screen.dart` — typography migration + action tile layout (SET-04)
- `lib/features/profile/ui/widgets/security_totp_section.dart` — card wrap + icon header + FilledButton (SET-05)
- `lib/features/profile/ui/widgets/security_webauthn_section.dart` — card wrap + icon header + FilledButton (SET-05)

### Files to Create
- `lib/features/settings/ui/people_and_roles_screen.dart` — new unified tabbed screen (SET-03)

### Key Patterns from Prior Phases
- `lib/features/reports/ui/reports_screen.dart` — SliverAppBar + report card pattern (Phase 38 reference)
- `lib/features/maintenance/ui/maintenance_screen.dart` — TabController + TabBar pattern (Phase 38 reference)
- `lib/core/widgets/section_header.dart` — shared SectionHeader widget

## Deferred Ideas
- None
