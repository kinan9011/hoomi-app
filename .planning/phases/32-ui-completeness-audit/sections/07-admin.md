# Section 7: Admin Pages

Audited against: `UI_FUNCTIONALITY_DESIGN_HANDOFF.md` lines 752-975
Flutter app: `/home/kinan/Other/Develope/hoomi_app/`

## Route Audit

| # | Handoff Item | Handoff Ref | Flutter File:Line | Status | Severity | Fix |
|---|---|---|---|---|---|---|
| R1 | `/admin` (parent, redirects to /admin/users) | L756 | `lib/core/routing/app_router.dart:385-386` (`AppRoutes.admin` -> `AdminUsersScreen`) | EXISTS | - | - |
| R2 | `/admin/settings` | L774 | N/A | MISSING | Critical | Add `/admin/settings` route with `AdminSettingsScreen` covering registration, security, limits, subscription system, and landing page config. No distributed settings found in other admin screens. |
| R3 | `/admin/users` | L799 | `lib/core/routing/app_router.dart:389-390` (`AppRoutes.adminUsers`) | EXISTS | - | - |
| R4 | `/admin/subscriptions` | L810 | `lib/core/routing/app_router.dart:397-398` (`AppRoutes.adminSubscriptions`) | EXISTS | - | - |
| R5 | `/admin/collections` | L845 | `lib/core/routing/app_router.dart:401-402` (`AppRoutes.adminCollections`) | EXISTS | - | - |
| R6 | `/admin/branding` | L856 | `lib/core/routing/app_router.dart:405-406` (`AppRoutes.adminBranding`) | EXISTS | - | - |
| R7 | `/admin/auth` | L869 | `lib/core/routing/app_router.dart:413-414` (`AppRoutes.adminAuth`) | EXISTS | - | - |
| R8 | `/admin/ai-access` -> `/admin/ai` (Flutter) | L877 | `lib/core/routing/app_router.dart:417-418` (`AppRoutes.adminAi`) | EXISTS | - | - |
| R9 | `/admin/support-links` | L892 | N/A | MISSING | Critical | Add `/admin/support-links` route with `AdminSupportLinksScreen` for docs URL, bug report URL, feature request URL, and additional custom links. |
| R10 | `/admin/backup` | L906 | `lib/core/routing/app_router.dart:421-422` (`AppRoutes.adminBackup`) | EXISTS | - | - |
| R11 | `/admin/unblock-requests` | L939 | `lib/core/routing/app_router.dart:393-394` (`AppRoutes.adminUnblockRequests`) | EXISTS | - | - |
| R12 | `/admin/modules` | L949 | `lib/core/routing/app_router.dart:425-426` (`AppRoutes.adminModules`) | EXISTS | - | - |
| R13 | `/admin/landing-page` | L958 | `lib/core/routing/app_router.dart:409-410` (`AppRoutes.adminLandingPage`) | EXISTS | - | - |
| R14 | `/admin/roles` | Excluded | N/A | EXCLUDED | - | Excluded per CONTEXT.md as compatibility/legacy route. |

## Feature Audit

### Admin Parent and Sidebar (lines 756-772)

| # | Route | Feature | Flutter File:Line | Status | Severity | Fix |
|---|---|---|---|---|---|---|
| F1 | `/admin` | Admin parent route redirects to `/admin/users` | `lib/core/routing/app_router.dart:385-386` (default `AdminUsersScreen`) | EXISTS | - | - |
| F2 | `/admin` | Responsive admin sidebar (NavigationRail on wide, Drawer on compact) | `lib/features/admin/ui/admin_shell.dart:200-231` (breakpoint switch) | EXISTS | - | - |
| F3 | `/admin` | Sidebar has 10 nav items (Users, Unblock, Subscriptions, Collections, Branding, Landing Page, Auth, AI, Backup, Modules) | `lib/features/admin/ui/admin_shell.dart:55-106` (10 `NavigationRailDestination` items) | PARTIAL | Major | Handoff specifies 11 nav items (including Instance Settings and Support Links). Shell has 10 items; missing Instance Settings and Support Links entries but includes Landing Page which is not in handoff sidebar list. |
| F4 | `/admin` | Unblock requests nav shows count badge | N/A | MISSING | Major | Admin shell does not render a badge on the Unblock Requests nav item. Add a badge widget driven by pending request count from `unblockRequestsControllerProvider`. |
| F5 | `/admin` | Admin middleware (auth + subscription + admin check) | `lib/core/routing/app_router.dart:98-100` (redirect non-superuser away from `/admin`) | EXISTS | - | - |

### Sub-section A: Instance Settings `/admin/settings` (lines 774-797)

| # | Route | Feature | Flutter File:Line | Status | Severity | Fix |
|---|---|---|---|---|---|---|
| F6 | `/admin/settings` | Route exists | N/A | MISSING | Critical | No `/admin/settings` route registered. Create `AdminSettingsScreen` with full instance config form. |
| F7 | `/admin/settings` | Registration: allow registration | N/A | MISSING | Critical | Not found in any admin screen. Add to new settings screen. |
| F8 | `/admin/settings` | Registration: invite only | N/A | MISSING | Critical | Not found in any admin screen. Add to new settings screen. |
| F9 | `/admin/settings` | Security: require 2FA | N/A | MISSING | Critical | Not found in any admin screen. Add to new settings screen. |
| F10 | `/admin/settings` | Collection defaults: currency | N/A | MISSING | Critical | Not found in any admin screen. Add to new settings screen. |
| F11 | `/admin/settings` | Collection defaults: timezone | N/A | MISSING | Critical | Not found in any admin screen. Add to new settings screen. |
| F12 | `/admin/settings` | Limits: storage, max collections/members | N/A | MISSING | Critical | Not found in any admin screen. Add to new settings screen. |
| F13 | `/admin/settings` | Subscription system: enable subscriptions, free tier, owner role, Stripe config | N/A | MISSING | Critical | Not found in any admin screen. Add to new settings screen. |
| F14 | `/admin/settings` | Landing page: enable, link to editor | N/A | MISSING | Critical | Not found in any admin screen. Add toggle + link to `/admin/landing-page`. |
| F15 | `/admin/settings` | Save settings action | N/A | MISSING | Critical | Part of missing settings screen. |

### Sub-section B: Users `/admin/users` (lines 799-808)

| # | Route | Feature | Flutter File:Line | Status | Severity | Fix |
|---|---|---|---|---|---|---|
| F16 | `/admin/users` | Search users | `lib/features/admin/ui/admin_users_screen.dart:69-77` (`TextField` with `_onSearchChanged`) | EXISTS | - | - |
| F17 | `/admin/users` | Sort by name, email, homes, joined, 2FA | N/A | MISSING | Major | `UsersController` has no sort field or `sortBy` method. Add sort dropdown with backend query params. |
| F18 | `/admin/users` | Per-user homes/collections display | N/A | MISSING | Major | `AdminUser` model lacks `homes`/`collections` fields. Only shows name/email. Add homes/collections data to model and display. |
| F19 | `/admin/users` | Per-home role select | `lib/features/admin/ui/widgets/user_list_tile.dart:196-239` (`_showRoleDialog` with role dropdown) | PARTIAL | Minor | Role dialog exists but assigns a global role, not per-home role. The handoff implies per-collection role assignment. |
| F20 | `/admin/users` | Block/unblock user with confirmation | `lib/features/admin/ui/widgets/user_list_tile.dart:78-99` (block/unblock menu items) + `lib/features/admin/ui/widgets/user_list_tile.dart:133-145` (block with confirm dialog, unblock direct) | EXISTS | - | - |
| F21 | `/admin/users` | Delete/remove user with confirmation | `lib/features/admin/ui/widgets/user_list_tile.dart:100-120` (delete menu item) + `lib/features/admin/ui/widgets/user_list_tile.dart:152-165` (delete with confirm dialog) | EXISTS | - | - |

### Sub-section C: Subscriptions `/admin/subscriptions` (lines 810-843)

| # | Route | Feature | Flutter File:Line | Status | Severity | Fix |
|---|---|---|---|---|---|---|
| F22 | `/admin/subscriptions` | Tier management: list tiers | `lib/features/admin/ui/admin_subscriptions_screen.dart:109-146` (`_buildTiersTab` with `ListView.builder`) | EXISTS | - | - |
| F23 | `/admin/subscriptions` | Create tier (FAB + dialog) | `lib/features/admin/ui/admin_subscriptions_screen.dart:93-97` (FAB) + `lib/features/admin/ui/admin_subscriptions_screen.dart:285-452` (`_TierDialog`) | EXISTS | - | - |
| F24 | `/admin/subscriptions` | Edit tier | `lib/features/admin/ui/widgets/tier_list_tile.dart:37` (onTap -> onEdit) + `lib/features/admin/ui/admin_subscriptions_screen.dart:137` (`onEdit: () => _openTierDialog(context, tiers[i])`) | EXISTS | - | - |
| F25 | `/admin/subscriptions` | Delete tier with confirmation | `lib/features/admin/ui/widgets/tier_list_tile.dart:94-107` (delete action + confirm dialog) | EXISTS | - | - |
| F26 | `/admin/subscriptions` | Tier fields: name | `lib/features/admin/ui/admin_subscriptions_screen.dart:393-399` (`_nameCtrl` field) | EXISTS | - | - |
| F27 | `/admin/subscriptions` | Tier fields: slug | N/A | MISSING | Minor | `AdminSubscriptionTier` model and `_TierDialog` lack a `slug` field. Add slug text field to tier form. |
| F28 | `/admin/subscriptions` | Tier fields: active switch | N/A | MISSING | Minor | No `active` boolean in tier model or dialog. Add active switch to `_TierDialog`. |
| F29 | `/admin/subscriptions` | Tier fields: max collections, storage, AI calls, API rate, max members, max guests | `lib/features/admin/ui/admin_subscriptions_screen.dart:401-409` (`_limitsCtrl` as raw JSON) | PARTIAL | Major | Tier limits are a generic JSON map, not individual typed fields per handoff spec. Replace with discrete form fields for each limit. |
| F30 | `/admin/subscriptions` | Tier fields: price/currency | `lib/features/admin/ui/admin_subscriptions_screen.dart:411-420` (`_priceCtrl`) | PARTIAL | Minor | Price field exists but no separate currency selector. Add currency dropdown. |
| F31 | `/admin/subscriptions` | Tier fields: trial duration | N/A | MISSING | Minor | No trial duration field in tier model or dialog. Add trial days field. |
| F32 | `/admin/subscriptions` | Tier fields: Stripe link | `lib/features/admin/ui/admin_subscriptions_screen.dart:422-428` (`_stripeLinkCtrl`) | EXISTS | - | - |
| F33 | `/admin/subscriptions` | User subscription list with tier/status/assigned-by/expiry/notes | `lib/features/admin/ui/admin_subscriptions_screen.dart:148-230` (`_buildUsersTab`) + `lib/features/admin/ui/widgets/user_tier_list_tile.dart` | PARTIAL | Major | User tier list tile shows email and tier name only. `UserSubscription` model lacks `status`, `assignedBy`, `expiry`, and `notes` fields. |
| F34 | `/admin/subscriptions` | Manage user sheet (assign tier, expiration, quick-add, notes) | `lib/features/admin/ui/widgets/user_tier_list_tile.dart:48-66` (inline dropdown tier assign) | PARTIAL | Major | Only inline tier dropdown exists. No manage sheet with expiration date, quick-add durations (30d/3mo/1yr), or notes field. |
| F35 | `/admin/subscriptions` | Bulk assign default/free subscriptions | `lib/features/admin/ui/admin_subscriptions_screen.dart:210-278` (bulk action bar with tier dropdown + apply) | EXISTS | - | - |
| F36 | `/admin/subscriptions` | Stripe-managed subscription override warning | N/A | MISSING | Major | No warning shown when reassigning a Stripe-managed subscription. Add confirmation dialog warning about Stripe override. |

### Sub-section D: Collections `/admin/collections` (lines 845-855)

| # | Route | Feature | Flutter File:Line | Status | Severity | Fix |
|---|---|---|---|---|---|---|
| F37 | `/admin/collections` | Search collections | N/A | MISSING | Major | `AdminCollectionsScreen` has no search field. `CollectionsController` has no `setSearchQuery`. Add search text field with debounced query. |
| F38 | `/admin/collections` | Sort by name, owners, member count, created, require 2FA | N/A | MISSING | Major | No sort functionality in collections screen or controller. Add sort dropdown. |
| F39 | `/admin/collections` | Copy collection ID | N/A | MISSING | Minor | No copy-ID action on `CollectionListTile`. Add copy icon button using `Clipboard.setData`. |
| F40 | `/admin/collections` | View members | N/A | MISSING | Major | No view-members action on `CollectionListTile`. `AdminCollection` model has `ownerEmail` and `itemCount` but no member list. Add members expansion or dialog. |
| F41 | `/admin/collections` | Delete collection with confirmation | `lib/features/admin/ui/widgets/collection_list_tile.dart:62-95` (`_confirmDelete` dialog + `deleteCollection`) | EXISTS | - | - |
| F42 | `/admin/collections` | Table and mobile card layouts | `lib/features/admin/ui/widgets/collection_list_tile.dart` (ListTile only) | PARTIAL | Minor | Uses `ListTile` on all screen sizes. No table layout for wider screens and no distinct card layout for mobile. Functional but not matching responsive design spec. |

### Sub-section E: Branding `/admin/branding` (lines 857-867)

| # | Route | Feature | Flutter File:Line | Status | Severity | Fix |
|---|---|---|---|---|---|---|
| F43 | `/admin/branding` | App name form | `lib/features/admin/ui/admin_branding_screen.dart:100-106` (`_appNameCtrl` TextFormField) | EXISTS | - | - |
| F44 | `/admin/branding` | Logo upload | `lib/features/admin/ui/admin_branding_screen.dart:215-219` (`OutlinedButton.icon` -> `_pickLogo`) | EXISTS | - | - |
| F45 | `/admin/branding` | Logo delete | `lib/features/admin/ui/admin_branding_screen.dart:221-230` (`TextButton.icon` -> `deleteLogo`) | EXISTS | - | - |
| F46 | `/admin/branding` | Login page links (icon, label, URL, add/remove, save) | N/A | MISSING | Major | Branding screen has Support URL and Privacy URL fields but no dynamic login page links list (icon select, label, URL, add/remove). The handoff specifies a configurable list of footer links. |

### Sub-section F: Authentication `/admin/auth` (lines 869-875)

| # | Route | Feature | Flutter File:Line | Status | Severity | Fix |
|---|---|---|---|---|---|---|
| F47 | `/admin/auth` | List auth providers | `lib/features/admin/ui/admin_auth_screen.dart:38-58` (`ListView.builder` with `AuthProviderListTile`) | EXISTS | - | - |
| F48 | `/admin/auth` | Provider list/form components | `lib/features/admin/ui/widgets/auth_provider_list_tile.dart` + `lib/features/admin/ui/widgets/auth_provider_dialog.dart` | EXISTS | - | - |
| F49 | `/admin/auth` | Configure auth provider entries (create/edit/delete) | `lib/features/admin/ui/admin_auth_screen.dart:22-28` (FAB -> create dialog) + `lib/features/admin/ui/widgets/auth_provider_list_tile.dart:112-115` (edit/delete) + `lib/features/admin/ui/widgets/auth_provider_dialog.dart:47-71` (save create/update) | EXISTS | - | - |

### Sub-section G: AI Access `/admin/ai-access` (lines 877-890)

| # | Route | Feature | Flutter File:Line | Status | Severity | Fix |
|---|---|---|---|---|---|---|
| F50 | `/admin/ai` | Enable AI access switch | N/A | MISSING | Major | `AdminAiScreen` shows MCP config settings as dynamic key-value fields but no explicit "Enable AI access" toggle switch. Add a dedicated `SwitchListTile` for AI access enable/disable. |
| F51 | `/admin/ai` | Save MCP/API key config | `lib/features/admin/ui/admin_ai_screen.dart:131-144` (FilledButton -> `_save`) | EXISTS | - | - |
| F52 | `/admin/ai` | List API keys across users | N/A | MISSING | Critical | No API key listing in `AdminAiScreen`. Screen only shows MCP config form. Add API key list section. |
| F53 | `/admin/ai` | Create API key dialog (name, expiry, module permissions, access level) | N/A | MISSING | Critical | No create-key dialog. Add `CreateApiKeyDialog` with name, expiry, module permissions, read-only/read-write access fields. |
| F54 | `/admin/ai` | One-time key reveal and copy | N/A | MISSING | Critical | No key reveal/copy UI. Add one-time display dialog after key creation with copy-to-clipboard. |
| F55 | `/admin/ai` | Revoke key confirmation | N/A | MISSING | Critical | No revoke key action. Add revoke button per key row with confirmation dialog. |

### Sub-section H: Support Links `/admin/support-links` (lines 892-904)

| # | Route | Feature | Flutter File:Line | Status | Severity | Fix |
|---|---|---|---|---|---|---|
| F56 | `/admin/support-links` | Route exists | N/A | MISSING | Critical | No route or screen. Create `AdminSupportLinksScreen`. |
| F57 | `/admin/support-links` | Docs URL | N/A | MISSING | Critical | Part of missing screen. |
| F58 | `/admin/support-links` | Bug report URL | N/A | MISSING | Critical | Part of missing screen. |
| F59 | `/admin/support-links` | Feature request URL | N/A | MISSING | Critical | Part of missing screen. |
| F60 | `/admin/support-links` | Additional support links (label, URL, icon, add/remove) | N/A | MISSING | Critical | Part of missing screen. |
| F61 | `/admin/support-links` | Save action | N/A | MISSING | Critical | Part of missing screen. |

Note: The branding screen has `supportUrl` and `privacyUrl` fields (`admin_branding_screen.dart:112-142`) which partially overlap with the support links concept, but these are simple URL fields, not the full configurable links list from the handoff.

### Sub-section I: Backup `/admin/backup` (lines 906-938)

| # | Route | Feature | Flutter File:Line | Status | Severity | Fix |
|---|---|---|---|---|---|---|
| F62 | `/admin/backup` | Tabs (Export/Import merged into Files tab + Schedules tab) | `lib/features/admin/ui/admin_backup_screen.dart:223-241` (TabBar with Files and Schedules tabs) | PARTIAL | Minor | Handoff specifies 3 tabs (Export, Import, Schedules). Flutter merges Export+Import into a single "Files" tab with separate buttons. Functionally equivalent. |
| F63 | `/admin/backup` | Export: select modules | `lib/features/admin/ui/admin_backup_screen.dart:67` (`startExport(['all'])`) | PARTIAL | Minor | Passes hardcoded `['all']` instead of module selection UI. Add module checkboxes to export dialog. |
| F64 | `/admin/backup` | Export: start export job | `lib/features/admin/ui/admin_backup_screen.dart:47-68` (`_showExportDialog` confirm -> `startExport`) | EXISTS | - | - |
| F65 | `/admin/backup` | Export: shows active job progress | `lib/features/admin/ui/admin_backup_screen.dart:303-313` (`_ExportProgressBanner` with `LinearProgressIndicator`) | EXISTS | - | - |
| F66 | `/admin/backup` | Export: file list with download/delete | `lib/features/admin/ui/admin_backup_screen.dart:281-301` (`ListView.builder` of `_buildBackupTile`) + `lib/features/admin/ui/admin_backup_screen.dart:317-367` (share/download + delete buttons) | EXISTS | - | - |
| F67 | `/admin/backup` | Import: drag-drop/choose .zip | `lib/features/admin/ui/admin_backup_screen.dart:85-97` (`FilePicker.platform.pickFiles` in import dialog) | PARTIAL | Minor | File picker exists but no drag-drop support (Flutter limitation on mobile). Web drag-drop would need separate implementation. |
| F68 | `/admin/backup` | Import: validate archive | N/A | MISSING | Minor | Import dialog does not show a validation step before import. Add archive validation with module listing after file selection. |
| F69 | `/admin/backup` | Import: module selection and strategy | `lib/features/admin/ui/admin_backup_screen.dart:119-136` (`DropdownButtonFormField` for merge/replace strategy) | PARTIAL | Minor | Strategy selector exists (merge/replace) but no per-module selection. Add module checkboxes to import dialog. |
| F70 | `/admin/backup` | Import: start import job | `lib/features/admin/ui/admin_backup_screen.dart:147-155` (FilledButton -> `importBackup`) | EXISTS | - | - |
| F71 | `/admin/backup` | Import: shows active job progress | N/A | MISSING | Minor | No import progress indicator shown (only export has `_ExportProgressBanner`). Add similar progress banner for import. |
| F72 | `/admin/backup` | Schedules: list schedules | `lib/features/admin/ui/admin_backup_screen.dart:373-396` (`_buildSchedulesTab` with `ListView.builder`) | EXISTS | - | - |
| F73 | `/admin/backup` | Schedules: create/edit schedule | `lib/features/admin/ui/widgets/schedule_dialog.dart` (create/edit dialog with label + cron) + `lib/features/admin/ui/admin_backup_screen.dart:209-217` (FAB -> create) + `lib/features/admin/ui/admin_backup_screen.dart:410-413` (edit menu) | EXISTS | - | - |
| F74 | `/admin/backup` | Schedules: enable/disable schedule | N/A | MISSING | Major | No enable/disable toggle on schedule tiles. `BackupSchedule` model lacks `enabled` field. Add switch toggle per schedule. |
| F75 | `/admin/backup` | Schedules: delete schedule with confirmation | `lib/features/admin/ui/admin_backup_screen.dart:414-416` (delete menu) + `lib/features/admin/ui/admin_backup_screen.dart:436-465` (`_confirmDeleteSchedule` dialog) | EXISTS | - | - |
| F76 | `/admin/backup` | Schedules: test destinations | N/A | MISSING | Major | No test-destination action. `BackupController` lacks `testDestination` method. Add test button per schedule with feedback. |

### Sub-section J: Unblock Requests `/admin/unblock-requests` (lines 940-948)

| # | Route | Feature | Flutter File:Line | Status | Severity | Fix |
|---|---|---|---|---|---|---|
| F77 | `/admin/unblock-requests` | Filter tabs (pending, approved, denied) | N/A | MISSING | Major | `AdminUnblockScreen` shows a flat list with no filter tabs. `UnblockRequest` model lacks `status` field. Add TabBar with pending/approved/denied filters. |
| F78 | `/admin/unblock-requests` | Request cards show user/message/status | `lib/features/admin/ui/widgets/unblock_request_card.dart:25-91` (`HoomiCard` with userName, userEmail, reason) | PARTIAL | Minor | Card shows user name/email and reason but no status chip (pending/approved/denied). Add status indicator. |
| F79 | `/admin/unblock-requests` | Approve request | `lib/features/admin/ui/widgets/unblock_request_card.dart:81-83` (FilledButton -> `approveRequest`) | EXISTS | - | - |
| F80 | `/admin/unblock-requests` | Deny request with reason | `lib/features/admin/ui/widgets/unblock_request_card.dart:94-133` (`_onDeny` dialog with reason TextField) | EXISTS | - | - |
| F81 | `/admin/unblock-requests` | Cancel deny inline form | N/A | MISSING | Minor | Deny dialog has cancel button to dismiss, but no inline cancel-deny form as described in handoff. Current dialog pattern is functionally similar. |

### Sub-section K: Modules `/admin/modules` (lines 950-956)

| # | Route | Feature | Flutter File:Line | Status | Severity | Fix |
|---|---|---|---|---|---|---|
| F82 | `/admin/modules` | Loads module status | `lib/features/admin/ui/admin_modules_screen.dart:28-29` (`modulesControllerProvider` with refresh) | EXISTS | - | - |
| F83 | `/admin/modules` | Shows current/latest version and update availability | N/A | MISSING | Major | `AppModule` model has only `id`, `name`, `description`, `enabled`. No `version`, `latestVersion`, or `updateAvailable` fields. Add version info to model and display. |
| F84 | `/admin/modules` | Module cards with icon, enabled state, warning/locked, switches | `lib/features/admin/ui/admin_modules_screen.dart:61-105` (`_ModuleTile` Card with `SwitchListTile`, icon, name, description) | PARTIAL | Minor | Card has icon + switch + name/description. Missing warning/locked state indicators. Add conditional warning/locked chip per module. |
| F85 | `/admin/modules` | Admin can toggle modules | `lib/features/admin/ui/admin_modules_screen.dart:98-102` (`onChanged: toggleModule`) | EXISTS | - | - |

### Sub-section L: Landing Page `/admin/landing-page` (lines 958-974)

| # | Route | Feature | Flutter File:Line | Status | Severity | Fix |
|---|---|---|---|---|---|---|
| F86 | `/admin/landing-page` | Save action | `lib/features/admin/ui/admin_landing_page_screen.dart:146-158` (FilledButton -> `_save`) | EXISTS | - | - |
| F87 | `/admin/landing-page` | Mode tabs (Visual, Code) | N/A | MISSING | Major | Screen only has a single HTML code editor. No tab switching between Visual and Code modes. Add TabBar with Visual/Code tabs. |
| F88 | `/admin/landing-page` | Code mode: code editor | `lib/features/admin/ui/admin_landing_page_screen.dart:123-143` (TextFormField with monospace font, multiline) | EXISTS | - | - |
| F89 | `/admin/landing-page` | Code mode: preview action | N/A | MISSING | Minor | No preview button for the HTML content. Add preview action that renders HTML in a WebView or dialog. |
| F90 | `/admin/landing-page` | Visual mode: hero section (title, subtitle, CTA text/link) | N/A | MISSING | Major | No visual mode at all. Add form fields for hero title, subtitle/body, CTA text, CTA link. |
| F91 | `/admin/landing-page` | Visual mode: features section (add/remove, icon, title, description) | N/A | MISSING | Major | Add dynamic list builder for features with icon name, title, and description fields. |
| F92 | `/admin/landing-page` | Visual mode: testimonials section (add/remove, quote, author) | N/A | MISSING | Major | Add dynamic list builder for testimonials with quote/body, author name, author title. |
| F93 | `/admin/landing-page` | Visual mode: CTA section (heading, subheading, button text/link) | N/A | MISSING | Major | Add CTA section form fields. |
| F94 | `/admin/landing-page` | Visual mode: pricing section note (read-only) | N/A | MISSING | Minor | Add read-only note explaining pricing is managed by subscription tiers. |
| F95 | `/admin/landing-page` | Unsaved changes guard | `lib/features/admin/ui/admin_landing_page_screen.dart:50-82` (`PopScope` with dirty check + discard dialog) | EXISTS | - | - |

## Platform Adaptations

| # | Handoff Item | Adaptation | Notes |
|---|---|---|---|
| PA1 | `/admin/ai-access` route path | Flutter uses `/admin/ai` instead of `/admin/ai-access` | Functionally equivalent; shorter path. Route constant `AppRoutes.adminAi = '/admin/ai'` at `app_router.dart:490`. |
| PA2 | Admin sidebar as permanent rail | Flutter uses responsive breakpoint: `NavigationRail` on medium+ screens, `Drawer` on compact | `admin_shell.dart:200-231` switches layout at breakpoint. Functionally equivalent responsive pattern. |
| PA3 | Backup Export/Import as separate tabs | Flutter merges into single "Files" tab with Export and Import buttons | `admin_backup_screen.dart:248-314`. Export and Import actions coexist on one tab. Functionally equivalent. |
| PA4 | Tier limits as individual fields | Flutter uses generic JSON map for limits | `_TierDialog` has `_limitsCtrl` as JSON text field vs handoff's discrete fields. Functional but less user-friendly. |
| PA5 | `/admin/roles` | Excluded per CONTEXT.md as compatibility/legacy route | Not audited. |

## Coverage

- Checked: 95 items (14 routes + 81 features, excluding R14/PA5)
- Exists: 39
- Partial: 13
- Missing: 42
- Excluded: 1
- Coverage: 45.5/94 (48%)

Formula: (Exists + 0.5 * Partial) / (Total - Excluded) = (39 + 0.5 * 13) / (95 - 1) = 45.5/94 = 48%

### Gap Summary by Severity

| Severity | Count | Items |
|---|---|---|
| Critical | 18 | R2, R9, F6-F15 (Instance Settings: 10 items), F52-F55 (AI API keys: 4 items), F56-F61 (Support Links: 6 items) |
| Major | 18 | F3, F4, F17, F18, F29, F33, F34, F36, F37, F38, F40, F46, F50, F74, F76, F77, F83, F87, F90-F93 |
| Minor | 15 | F19, F27, F28, F30, F31, F39, F42, F62, F63, F67, F68, F69, F71, F78, F81, F84, F89, F94 |

### Critical Gap Summary

1. **`/admin/settings` (Instance Settings)** - Entire screen missing. No registration, security, limits, subscription system, or landing page configuration. 10 features affected.
2. **`/admin/support-links`** - Entire screen missing. No docs URL, bug report URL, feature request URL, or custom links. 6 features affected.
3. **`/admin/ai` (API Keys)** - MCP config save exists, but API key management (list, create, reveal, revoke) is entirely absent. 4 features affected.
