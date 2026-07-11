# Section 06: Collection Settings Pages Audit

**Handoff lines:** 632-730
**Flutter modules:** settings
**Audited:** 2026-05-17

## Settings Parent and Sidebar

| Handoff Item | Status | Flutter Implementation | Reference |
|---|---|---|---|
| Settings parent route `/settings` | EXISTS | `AppRoutes.settings = '/settings'` | `app_router.dart:178,451` |
| Responsive settings sidebar with 10 nav items | PARTIAL | `SettingsScreen` is a flat `ListView` with section headers (Account, Collection, Access Control, Data, Appearance, Notifications, Server). Lists 10 navigable items plus appearance/notification inline widgets. No responsive sidebar layout (desktop sidebar + mobile list). | `settings_screen.dart:15-127` |
| Nav visibility is permission/module gated | MISSING | No permission or module checks in `SettingsScreen`. All nav items shown unconditionally to all users. | `settings_screen.dart:15-127` |

**Platform Adaptation:** Flutter uses a single scrollable settings list with section headers instead of the handoff's responsive sidebar. This is a valid mobile-first pattern, but the lack of permission gating is a functional gap.

## Sub-section A: General `/settings/general`

**Handoff lines:** 651-659
**Flutter route:** `AppRoutes.settingsCollection = '/settings/collection'` (`app_router.dart:193-195,455`)
**Screen:** `CollectionScreen` (`lib/features/settings/ui/collection_screen.dart:10`)

| # | Handoff Feature | Status | Severity | Reference | Notes |
|---|---|---|---|---|---|
| A1 | Route exists | EXISTS | -- | `app_router.dart:193-195` | Path differs: `/settings/collection` vs `/settings/general` |
| A2 | Load and edit selected collection | EXISTS | -- | `collection_screen.dart:46-55` | `collectionControllerProvider` loads group info and populates form fields |
| A3 | Name field | EXISTS | -- | `collection_screen.dart:119-125` | `TextFormField` with `_nameController`, required validator |
| A4 | Currency field | EXISTS | -- | `collection_screen.dart:127-136` | `DropdownButtonFormField` with 10 currency options |
| A5 | Other group defaults | PARTIAL | Minor | `collection_screen.dart:138-154` | Only `warrantyAlertDays` field. Handoff implies additional group defaults beyond warranty days. |
| A6 | Save button | EXISTS | -- | `collection_screen.dart:79-82` | `TextButton` in AppBar actions, calls `_onSave()` |

**Sub-section A Coverage:** 5/6 (83%) -- partial credit for A5

**Platform Adaptation:** Route path `/settings/collection` instead of `/settings/general`. Functionally equivalent.

### Fix Recommendations (Sub-section A)

| # | Gap | Recommendation |
|---|---|---|
| A5 | Only warranty days as "other group defaults" | Review handoff for additional group defaults (e.g., default location, default condition, date display preferences) and add corresponding form fields to `CollectionScreen`. |

## Sub-section B: Members `/settings/members`

**Handoff lines:** 661-670
**Flutter route:** `AppRoutes.settingsMembers = '/settings/members'` (`app_router.dart:197-199,456`)
**Screen:** `MembersScreen` (`lib/features/settings/ui/members_screen.dart:12`)

| # | Handoff Feature | Status | Severity | Reference | Notes |
|---|---|---|---|---|---|
| B1 | Route exists | EXISTS | -- | `app_router.dart:197-199` | Path matches: `/settings/members` |
| B2 | Search members | EXISTS | -- | `members_screen.dart:37-43` | `TextField` with `onChanged: notifier.setSearchQuery` |
| B3 | Sort table (name, email, role, joined date, 2FA) | MISSING | Major | -- | No sort controls. Members displayed as plain `ListView`, not a sortable table. |
| B4 | Grouped-by-home and standard table modes | MISSING | Major | -- | No grouped view mode. Single flat list only. |
| B5 | Role select for members | EXISTS | -- | `member_list_tile.dart:96-105` | `PopupMenuButton<String>` with owner/editor/viewer options, calls `notifier.updateMemberRole()`. Gated by `canManage` and `!isSelf`. |
| B6 | Remove member action | EXISTS | -- | `member_list_tile.dart:108-158` | `_buildRemoveButton` with confirmation dialog and `notifier.removeMember()`. Gated by `canManage` and `!isSelf`. |
| B7 | Superuser status indicator | MISSING | Minor | -- | `GroupMember` model has no `isSuperuser` field. No visual indicator in `MemberListTile`. |
| B8 | 2FA status indicator | MISSING | Minor | -- | `GroupMember` model has no `twoFactorEnabled` field. No visual indicator in `MemberListTile`. |

**Sub-section B Coverage:** 4/8 (50%)

### Fix Recommendations (Sub-section B)

| # | Gap | Recommendation |
|---|---|---|
| B3 | No sort controls on member list | Add sort dropdown or segmented button above list (sort by name, email, role, joined date). Add sort state to `MembersController`. |
| B4 | No grouped-by-home mode | Add toggle between flat list and grouped-by-home view. Group members by their home/collection in expandable sections. |
| B7 | No superuser indicator | Add `isSuperuser` field to `GroupMember` model. Display shield/star icon badge in `MemberListTile` for superusers. |
| B8 | No 2FA status indicator | Add `twoFactorEnabled` field to `GroupMember` model. Display lock/shield icon in `MemberListTile` for members with 2FA enabled. |

## Sub-section C: Invites `/settings/invites`

**Handoff lines:** 672-679
**Flutter route:** `AppRoutes.settingsInvites = '/settings/invites'` (`app_router.dart:201-203,457`)
**Screen:** `InvitesScreen` (`lib/features/settings/ui/invites_screen.dart:11`)

| # | Handoff Feature | Status | Severity | Reference | Notes |
|---|---|---|---|---|---|
| C1 | Route exists | EXISTS | -- | `app_router.dart:201-203` | Path matches: `/settings/invites` |
| C2 | Create invite action (opens invite modal) | EXISTS | -- | `invites_screen.dart:25-32,97-155` | FAB triggers `_showCreateDialog()` which opens `AlertDialog` with role selector. Permission-gated by `canManage`. |
| C3 | List invitations (mobile cards and desktop table) | PARTIAL | Minor | `invites_screen.dart:49-54` | `ListView.builder` with `InvitationListTile` -- single list format, no desktop table adaptation. |
| C4 | Shows token | EXISTS | -- | `invitation_list_tile.dart:25-26` | Token preview (first 8 chars + "...") displayed as title. |
| C5 | Shows expiry | EXISTS | -- | `invitation_list_tile.dart:41-42,56-76` | `_buildExpiryText` shows "Expires in N days" or "Expired" with color coding. |
| C6 | Shows remaining uses | MISSING | Minor | -- | `GroupInvitation` model has no `remainingUses`/`maxUses` field. Not displayed in tile. |
| C7 | Delete invite action | EXISTS | -- | `invitation_list_tile.dart:101-117` | Delete `IconButton` calls `notifier.deleteInvitation(invitation.id)`. |

**Sub-section C Coverage:** 5.5/7 (79%) -- partial credit for C3

### Fix Recommendations (Sub-section C)

| # | Gap | Recommendation |
|---|---|---|
| C3 | No desktop table adaptation | Add responsive layout: use `DataTable` on wide screens, keep `ListTile` on mobile. |
| C6 | Remaining uses not shown | Add `remainingUses` and `maxUses` fields to `GroupInvitation` model. Display "X/Y uses remaining" in `InvitationListTile` subtitle. |

## Sub-section D: Roles `/settings/roles`

**Handoff lines:** 681-693
**Flutter route:** `AppRoutes.settingsRoles = '/settings/roles'` (`app_router.dart:205-207,458`)
**Screen:** `RolesScreen` (`lib/features/settings/ui/roles_screen.dart:13`)

| # | Handoff Feature | Status | Severity | Reference | Notes |
|---|---|---|---|---|---|
| D1 | Route exists | EXISTS | -- | `app_router.dart:205-207` | Path matches: `/settings/roles` |
| D2 | Load roles and permission categories | EXISTS | -- | `roles_screen.dart:21,116` | `rolesControllerProvider` loads roles; `state.permissions` provides categories for dialog. |
| D3 | Create role | EXISTS | -- | `roles_screen.dart:30-37,110-113,208-215` | FAB triggers `_showRoleDialog()` which calls `notifier.createRole()`. Permission-gated by `canManageRoles`. |
| D4 | Edit role | EXISTS | -- | `roles_screen.dart:62-63,110-113,216-225` | `RoleListTile.onEdit` triggers `_showRoleDialog(existing: role)` which calls `notifier.updateRole()`. |
| D5 | Delete role | EXISTS | -- | `role_list_tile.dart:89-97` | Delete `IconButton` calls `notifier.deleteRole(role.id)`. Gated by `canManage` and `!role.isSystem`. |
| D6 | Form fields: name, description, permissions | EXISTS | -- | `roles_screen.dart:131-144,152-186` | Name `TextField`, description `TextField` (maxLines:2), permissions via `CheckboxListTile` in `ExpansionTile` categories. |
| D7 | Toggle individual permission | EXISTS | -- | `roles_screen.dart:165-179` | `CheckboxListTile` per permission with `onChanged` toggling the `selected` set. |
| D8 | Toggle whole permission category | MISSING | Minor | -- | No category-level toggle. Only individual permissions via `CheckboxListTile`. `ExpansionTile` title has no checkbox or toggle for bulk select. |
| D9 | Role cards show assigned user count | EXISTS | -- | `role_list_tile.dart:56-61` | Displays `'${role.userCount} members'` in subtitle. |
| D10 | Permission switches on role cards | PARTIAL | Minor | `role_list_tile.dart:27-103` | Role cards show name, description, user count, system badge, edit/delete buttons. No inline permission switches on the card -- permissions are only in the edit dialog. |

**Sub-section D Coverage:** 8.5/10 (85%) -- partial credit for D10

### Fix Recommendations (Sub-section D)

| # | Gap | Recommendation |
|---|---|---|
| D8 | No toggle for whole permission category | Add a leading `Checkbox` to each `ExpansionTile` title that selects/deselects all permissions in that category. |
| D10 | No inline permission switches on role cards | Consider adding a collapsed permission summary or quick-toggle switches directly on `RoleListTile` for the most common permissions. |

## Sub-section E: Notifiers `/settings/notifiers`

**Handoff lines:** 695-706
**Flutter route:** `AppRoutes.settingsNotifiers = '/settings/notifiers'` (`app_router.dart:209-211,459`)
**Screen:** `NotifiersScreen` (`lib/features/settings/ui/notifiers_screen.dart:11`)

| # | Handoff Feature | Status | Severity | Reference | Notes |
|---|---|---|---|---|---|
| E1 | Route exists | EXISTS | -- | `app_router.dart:209-211` | Path matches: `/settings/notifiers` |
| E2 | List notifiers | EXISTS | -- | `notifiers_screen.dart:38-57` | `ListView.builder` with `NotifierListTile`. |
| E3 | Create notifier dialog (name, URL, enabled) | EXISTS | -- | `notifiers_screen.dart:99-208` | `_showNotifierDialog()` with name `TextField`, URL `TextField`, enabled `Switch`. |
| E4 | Edit notifier dialog | EXISTS | -- | `notifiers_screen.dart:53-54,99` | Same dialog reused with `existing` parameter. `NotifierListTile.onEdit` triggers edit. |
| E5 | Test notifier | EXISTS | -- | `notifier_list_tile.dart:82-89,110-124` | Test `IconButton` (send icon) calls `notifier.testNotifier(id)` with success/failure snackbar. Loading state tracked via `state.testingId`. |
| E6 | Delete notifier | EXISTS | -- | `notifier_list_tile.dart:91-104` | Delete `IconButton` calls `controller.deleteNotifier(id)`. Loading state tracked via `state.deletingId`. |
| E7 | Telegram wizard entry | MISSING | Major | -- | No Telegram-related code found anywhere in settings module. No wizard, bot setup, or Telegram integration. |

**Sub-section E Coverage:** 6/7 (86%)

### Fix Recommendations (Sub-section E)

| # | Gap | Recommendation |
|---|---|---|
| E7 | No Telegram wizard entry | Add a "Connect Telegram" button/card to `NotifiersScreen` that launches a multi-step Telegram bot setup wizard (bot token input, chat ID verification, test message). |

## Sub-section F: Notification Log `/settings/notification-log`

**Handoff lines:** 708-716
**Flutter route:** NOT REGISTERED
**Screen:** No equivalent screen found.

| # | Handoff Feature | Status | Severity | Reference | Notes |
|---|---|---|---|---|---|
| F1 | Route exists | MISSING | Critical | -- | No `/settings/notification-log` route or equivalent. No `notification_log` grep matches anywhere in codebase. |
| F2 | Filters (topic, status: all/sent/failed) | MISSING | Critical | -- | No notification log screen exists to host filters. |
| F3 | Clear history | MISSING | Major | -- | No notification log screen exists. |
| F4 | Table of events with status/error/date | MISSING | Critical | -- | No notification log screen exists. |

**Sub-section F Coverage:** 0/4 (0%)

### Fix Recommendations (Sub-section F)

| # | Gap | Recommendation |
|---|---|---|
| F1-F4 | Entire notification log screen missing | Create `NotificationLogScreen` at route `/settings/notification-log`. Implement: (1) filter bar with topic dropdown and status segmented button (all/sent/failed), (2) clear history action with confirmation, (3) scrollable list/table of notification events showing status icon, error message, and timestamp. Wire to notification log API endpoint. Add route to `app_router.dart` under settings children. Add nav item to `SettingsScreen`. |

## Sub-section G: Subscription `/settings/subscription`

**Handoff lines:** 718-729
**Flutter route:** `AppRoutes.settingsSubscription = '/settings/subscription'` (`app_router.dart:221-223,462`)
**Screen:** `SubscriptionScreen` (`lib/features/settings/ui/subscription_screen.dart:12`)

| # | Handoff Feature | Status | Severity | Reference | Notes |
|---|---|---|---|---|---|
| G1 | Route exists | EXISTS | -- | `app_router.dart:221-223` | Path matches: `/settings/subscription` |
| G2 | Current plan card | EXISTS | -- | `subscription_screen.dart:64-65,185-285` | `_PlanCard` widget with tier label, status dot, expiry/renewal/cancellation dates. |
| G3 | Status badges | EXISTS | -- | `subscription_screen.dart:227-231` | `Chip` with tier label and color-coded background (`primaryContainer` for premium, `secondaryContainer` for selfHost). Active/inactive status dot. |
| G4 | Usage meters for plan limits | EXISTS | -- | `subscription_screen.dart:76-101,291-342` | Three `_UsageMeter` widgets: Items, Storage, Members. Each shows label, used/max values, `LinearProgressIndicator`, and unlimited handling. |
| G5 | Module availability/warnings | MISSING | Major | -- | No module availability display or warnings. Subscription screen shows plan/usage/billing only. |
| G6 | Manage billing portal action | MISSING | Major | -- | No billing portal button or redirect. No `manageBilling`/`billingPortal` functionality in controller or repository. |
| G7 | Cancel subscription confirmation | EXISTS | -- | `subscription_screen.dart:135-174,375-419` | `_CancelSection` with `_onCancelSubscription()` confirmation dialog. Only shown for active non-free subscriptions. |
| G8 | Upgrade/downgrade actions | PARTIAL | Major | `subscription_screen.dart:69,273-279` | Upgrade button exists (`onUpgrade` navigates to `/subscriptions` paywall). No explicit downgrade action or downgrade confirmation dialog. |
| G9 | Billing history table (date, type, amount, status) | PARTIAL | Minor | `subscription_screen.dart:104-119,348-369` | `_PaymentTile` shows description, date, currency+amount. Does NOT display payment `type` or `status` fields despite them being in `PaymentEntry` model. |
| G10 | Show more/less history | PARTIAL | Minor | `subscription_screen.dart:114,117-119` | `.take(5)` limits initial display. `TextButton` "View All" exists but `onPressed: null` -- non-functional stub. No toggle state. |

**Sub-section G Coverage:** 6.5/10 (65%) -- partial credit for G8, G9, G10

### Fix Recommendations (Sub-section G)

| # | Gap | Recommendation |
|---|---|---|
| G5 | No module availability/warnings | Add a "Modules" section to `SubscriptionScreen` showing enabled/disabled modules with warning badges for modules approaching limits or unavailable on current plan. |
| G6 | No manage billing portal action | Add "Manage Billing" button that calls a `manageBillingPortal()` method on `SubscriptionController` to open the Stripe customer portal (or equivalent) via URL launcher. |
| G8 | No downgrade action or confirmation | Add downgrade option when on premium tier. Include a confirmation dialog warning about feature/data loss before downgrading. |
| G9 | Payment type and status not displayed | Add `type` and `status` fields to `_PaymentTile` display. Show type as leading icon variant and status as trailing badge/chip. |
| G10 | "View All" button is a non-functional stub | Implement show more/less toggle: track `_showAllPayments` state, show all entries when expanded, show `.take(5)` when collapsed. Wire the `TextButton` `onPressed`. |

## Excluded Routes (per CONTEXT.md)

The following compatibility/legacy routes are excluded from this audit:
- `/settings/auth` -- backwards-compat redirect
- `/settings/ai-access` -- backwards-compat redirect
- Other `/settings/*` compat routes

These are not distinct features; they redirect to canonical routes.

## Platform Adaptations (Not Gaps)

| Handoff Path | Flutter Path | Reason |
|---|---|---|
| `/settings/general` | `/settings/collection` | Flutter uses "Collection" as the general settings label |
| Responsive sidebar with nav items | Flat `ListView` with section headers | Mobile-first: scrollable list replaces desktop sidebar pattern |

## Coverage Summary

| Sub-section | Handoff Items | Exists | Partial | Missing | Coverage |
|---|---|---|---|---|---|
| Parent/Sidebar | 3 | 1 | 1 | 1 | 50% |
| A: General | 6 | 4 | 1 | 0 | 83% |
| B: Members | 8 | 4 | 0 | 4 | 50% |
| C: Invites | 7 | 5 | 1 | 1 | 79% |
| D: Roles | 10 | 8 | 1 | 1 | 85% |
| E: Notifiers | 7 | 6 | 0 | 1 | 86% |
| F: Notification Log | 4 | 0 | 0 | 4 | 0% |
| G: Subscription | 10 | 4 | 3 | 3 | 65% |
| **Total** | **55** | **32** | **7** | **15** | **65%** |

**Note:** Partial items counted as 0.5 for percentage. Exact: (32 + 3.5) / 55 = 35.5/55 = 64.5%, rounded to 65%.

Coverage: 35.5/55 (65%)

## Gap Severity Summary

| Severity | Count | Items |
|---|---|---|
| Critical | 4 | F1 (notification-log route), F2 (notification-log filters), F4 (notification-log table), Parent-sidebar nav gating |
| Major | 6 | B3 (sort table), B4 (grouped-by-home mode), E7 (Telegram wizard), G5 (module availability), G6 (billing portal), G8 (downgrade action) |
| Minor | 8 | A5 (other group defaults), B7 (superuser indicator), B8 (2FA indicator), C3 (desktop table), C6 (remaining uses), D8 (category toggle), G9 (payment type/status display), G10 (show more/less stub) |

## Known Stubs

| File | Line | Stub | Reason |
|---|---|---|---|
| `subscription_screen.dart` | 118 | `onPressed: null` on "View All" billing history button | Show more/less toggle not implemented; button is non-functional |
