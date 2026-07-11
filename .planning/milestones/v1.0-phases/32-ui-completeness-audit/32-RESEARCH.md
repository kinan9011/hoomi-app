# Phase 32: UI Completeness Audit Against Design Handoff - Research

**Researched:** 2026-05-17
**Domain:** Flutter UI audit against canonical Nuxt design handoff
**Confidence:** HIGH

## Summary

This phase is a pure audit/verification task -- no libraries to install, no new code to write during this phase. The work is a systematic comparison of the 1153-line UI_FUNCTIONALITY_DESIGN_HANDOFF.md (describing the existing Nuxt frontend) against the Flutter app's 89,086 LOC across 312 files.

The Flutter app has 14 feature modules with GoRouter-based routing, Riverpod StateNotifier controllers, and a feature-first clean architecture. The handoff document describes approximately 70+ routes organized into 8 major sections, plus reusable components and permission/subscription gating rules.

**Primary recommendation:** Execute parallel audits per handoff section (Auth, Dashboard, Inventory, Reports/Tools, Settings, Admin, Account, Shell/Reusable). Each audit agent gets a defined slice of the handoff and a mapping of relevant Flutter files. Output is a single consolidated AUDIT-REPORT.md with per-section coverage scores and gap severity ratings.

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- Exclude compatibility/legacy routes (`/collection/*`, `/settings/auth`, `/admin/roles`) -- backwards-compat redirects, not distinct features
- Web-only features (keyboard shortcuts, URL label/QR routes) audited but flagged as platform-adapted -- Flutter uses different interaction patterns
- Exclude URL alias redirect routes (`/assets/:id`, `/a/:id`) -- these redirect to `/item/:id`
- Public landing page (`/`) included but marked low-priority -- Flutter may handle onboarding differently
- "Exists" = route registered in GoRouter + screen widget class renders
- "Functional" = core actions callable -- buttons/forms trigger correct controller methods (static analysis, not runtime)
- Modals/dialogs verified by: dialog class exists AND is invoked from expected trigger
- Permission/subscription gating verified by: permission checks exist in code (grep for role/subscription guards)
- Report organized by handoff section for easy cross-reference
- 3 severity levels: Critical (route/screen missing), Major (key feature/action missing), Minor (UI detail/option missing)
- Include code references (file path and line number) for each verified item
- Brief one-line fix recommendation per gap
- Parallel agent per handoff section
- Score format: percentage coverage per section + overall (e.g., "Auth: 95% (19/20)")
- Output: `.planning/phases/32-ui-completeness-audit/32-AUDIT-REPORT.md`

### Claude's Discretion
- Internal audit tooling choices (grep patterns, static analysis approach)
- Grouping of minor findings within sections

### Deferred Ideas (OUT OF SCOPE)
None -- discussion stayed within phase scope
</user_constraints>

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Route registration | GoRouter config (`app_router.dart`) | -- | All routes declared centrally |
| Screen rendering | Feature UI (`*_screen.dart`) | Core widgets | Each module owns its screens |
| Dialog/modal invocation | Feature UI widgets | Shell widgets | Dialogs triggered from screens or shell |
| Permission gating | Core permissions + controllers | Feature controllers | Guards in routing redirect + UI conditionals |
| Navigation chrome | Core routing (AdaptiveShell) | Shell widgets | Sidebar, drawer, app bar owned by shell |
| Data fetching | Feature controllers (StateNotifier) | Feature repositories (Dio) | Controllers manage state, repos call API |

## Route Mapping: Handoff vs Flutter Codebase

### Route Existence Matrix

This is the core deliverable research. Every handoff route is mapped below.

#### Public/Auth Routes

| Handoff Route | Flutter Route | Screen File | Status |
|---------------|---------------|-------------|--------|
| `/` (landing) | NOT REGISTERED | -- | MISSING (low-priority per decision) |
| `/login` | `AppRoutes.login` = `/login` | `auth/ui/login_screen.dart` | EXISTS |
| `/login` (register mode) | `AppRoutes.register` = `/register` | `auth/ui/register_screen.dart` | EXISTS (separate route, not mode toggle) |
| `/forgot-password` | `AppRoutes.forgotPassword` = `/forgot-password` | `auth/ui/forgot_password_screen.dart` | EXISTS |
| `/2fa` | `AppRoutes.verifyTwoFactor` = `/verify-2fa` | `auth/ui/two_factor_screen.dart` | EXISTS (path differs: `/verify-2fa` vs `/2fa`) |
| `/blocked` | `AppRoutes.blocked` = `/blocked` | `auth/ui/blocked_screen.dart` | EXISTS |
| `/subscribe` | `AppRoutes.subscriptions` = `/subscriptions` | `payments/ui/screens/paywall_screen.dart` | EXISTS (path differs: `/subscriptions` vs `/subscribe`) |
| `/subscribe/success` | NOT REGISTERED | -- | MISSING |
| `/no-collections` | NOT REGISTERED | -- | MISSING |

[VERIFIED: lib/core/routing/app_router.dart grep]

#### App Core Routes

| Handoff Route | Flutter Route | Screen File | Status |
|---------------|---------------|-------------|--------|
| `/home` | `AppRoutes.dashboard` = `/dashboard` | `dashboard/ui/dashboard_screen.dart` | EXISTS (path differs: `/dashboard` vs `/home`) |
| `/items` | `AppRoutes.items` = `/items` | `items/ui/items_list_screen.dart` | EXISTS |
| `/locations` | `AppRoutes.locations` = `/locations` | `locations/ui/locations_screen.dart` | EXISTS |
| `/location/:id` | NOT REGISTERED | -- | MISSING -- no location detail route |
| `/tag/:id` | NOT REGISTERED | -- | MISSING -- no tag detail route |
| `/assets/:id` | EXCLUDED per decision | -- | N/A |
| `/a/:id` | EXCLUDED per decision | -- | N/A |
| `/label/:id` | NOT REGISTERED | -- | PLATFORM-ADAPTED (QR label handled via `scanner/ui/qr_label/`) |
| `/templates` | `AppRoutes.templates` = `/templates` | `templates/ui/templates_screen.dart` | EXISTS |
| `/template/:id` | NOT REGISTERED | -- | MISSING -- no template detail route |
| `/maintenance` | `AppRoutes.maintenance` = `/maintenance` | `maintenance/ui/maintenance_screen.dart` | EXISTS |
| `/calendar` | `AppRoutes.calendar` = `/calendar` | `calendar/ui/calendar_screen.dart` | EXISTS |
| `/reports` | `AppRoutes.reports` = `/reports` | `reports/ui/reports_screen.dart` | EXISTS |
| `/reports/label-generator` | NOT REGISTERED (separate route) | `reports/ui/widgets/label_sheet_card.dart` | PARTIAL -- label generation is a card within `/reports`, not a separate route |
| `/shared/:token` | NOT REGISTERED | -- | MISSING |

[VERIFIED: lib/core/routing/app_router.dart grep + file listing]

#### Item Detail Routes

| Handoff Route | Flutter Route | Screen File | Status |
|---------------|---------------|-------------|--------|
| `/item/:id` | `/items/:id` | `items/ui/item_detail_screen.dart` | EXISTS (path prefix differs: `/items/` vs `/item/`) |
| `/item/:id/edit` | `/items/:id/edit` | `items/ui/item_form_screen.dart` | EXISTS |
| `/item/:id/maintenance` | In-screen tab | `items/ui/widgets/tabs/maintenance_tab_view.dart` | EXISTS (tab, not route) |
| `/item/:id/activity` | In-screen tab | `items/ui/widgets/tabs/activity_tab_view.dart` | EXISTS (tab, not route) |
| `/item/:id/moves` | Activity tab filter chip | `items/ui/widgets/activity_filter_chip_row.dart` | EXISTS (D-12: moves is a filter in activity tab, not separate tab/route) |
| `/item/:id/lending` | In-screen tab | `items/ui/widgets/tabs/lending_tab_view.dart` | EXISTS (tab, not route) |
| `/item/:id/history` | In-screen tab | `items/ui/widgets/tabs/condition_history_tab_view.dart` | EXISTS (tab, not route) |

**Note:** Flutter uses tabs within `ItemDetailScreen` instead of separate routes. This is a valid platform adaptation. The 5 tabs are: Details, Maintenance, Lending, Activity, Condition History.

[VERIFIED: grep of item_detail_screen.dart TabBar]

#### Account Routes

| Handoff Route | Flutter Route | Screen File | Status |
|---------------|---------------|-------------|--------|
| `/account` (parent) | `AppRoutes.profile` = `/profile` | `profile/ui/profile_screen.dart` | EXISTS (path differs) |
| `/account/profile` | `/settings/edit-profile` | `profile/ui/edit_profile_screen.dart` | EXISTS (path differs) |
| `/account/security` | `/profile/security` | `profile/ui/security_screen.dart` | EXISTS |
| `/account/appearance` | NOT REGISTERED (separate screen) | -- | MISSING -- theme/appearance settings have section in settings but no dedicated screen |
| `/account/notifications` | `/notifications/preferences` | `notifications/ui/notification_preferences_screen.dart` | EXISTS (path differs) |
| `/account/api-keys` | `AppRoutes.apiKeys` = `/api-keys` | `settings/ui/api_keys_screen.dart` | EXISTS (path differs) |
| `/account/homes` | NOT REGISTERED | -- | MISSING -- no homes/collections membership screen |

[VERIFIED: app_router.dart + profile_screen.dart grep]

#### Collection Settings Routes

| Handoff Route | Flutter Route | Screen File | Status |
|---------------|---------------|-------------|--------|
| `/settings` (parent) | `AppRoutes.settings` = `/settings` | `settings/ui/settings_screen.dart` | EXISTS |
| `/settings/general` | `/settings/collection` | `settings/ui/collection_screen.dart` | EXISTS (path differs) |
| `/settings/members` | `/settings/members` | `settings/ui/members_screen.dart` | EXISTS |
| `/settings/invites` | `/settings/invites` | `settings/ui/invites_screen.dart` | EXISTS |
| `/settings/roles` | `/settings/roles` | `settings/ui/roles_screen.dart` | EXISTS |
| `/settings/notifiers` | `/settings/notifiers` | `settings/ui/notifiers_screen.dart` | EXISTS |
| `/settings/notification-log` | NOT REGISTERED | -- | MISSING |
| `/settings/shares` | `/settings/shares` | `settings/ui/shares_screen.dart` | EXISTS |
| `/settings/tools` | `/settings/tools` | `settings/ui/tools_screen.dart` | EXISTS |
| `/settings/imports` | NOT REGISTERED (separate screen) | -- | PARTIAL -- import/export CSV in items list and tools screen |
| `/settings/trash` | `/settings/trash` | `settings/ui/trash_screen.dart` | EXISTS |
| `/settings/subscription` | `/settings/subscription` | `settings/ui/subscription_screen.dart` | EXISTS |
| Compat routes (`/settings/auth`, etc.) | EXCLUDED per decision | -- | N/A |

[VERIFIED: app_router.dart nested settings routes]

#### Admin Routes

| Handoff Route | Flutter Route | Screen File | Status |
|---------------|---------------|-------------|--------|
| `/admin` (parent) | `AppRoutes.admin` = `/admin` | Redirects to `AdminUsersScreen` | EXISTS |
| `/admin/settings` | NOT REGISTERED | -- | MISSING -- no admin instance settings screen |
| `/admin/users` | `AppRoutes.adminUsers` = `/admin/users` | `admin/ui/admin_users_screen.dart` | EXISTS |
| `/admin/subscriptions` | `AppRoutes.adminSubscriptions` = `/admin/subscriptions` | `admin/ui/admin_subscriptions_screen.dart` | EXISTS |
| `/admin/collections` | `AppRoutes.adminCollections` = `/admin/collections` | `admin/ui/admin_collections_screen.dart` | EXISTS |
| `/admin/branding` | `AppRoutes.adminBranding` = `/admin/branding` | `admin/ui/admin_branding_screen.dart` | EXISTS |
| `/admin/auth` | `AppRoutes.adminAuth` = `/admin/auth` | `admin/ui/admin_auth_screen.dart` | EXISTS |
| `/admin/ai-access` | `AppRoutes.adminAi` = `/admin/ai` | `admin/ui/admin_ai_screen.dart` | EXISTS (path differs: `/admin/ai` vs `/admin/ai-access`) |
| `/admin/support-links` | NOT REGISTERED | -- | MISSING |
| `/admin/backup` | `AppRoutes.adminBackup` = `/admin/backup` | `admin/ui/admin_backup_screen.dart` | EXISTS |
| `/admin/unblock-requests` | `AppRoutes.adminUnblockRequests` = `/admin/unblock-requests` | `admin/ui/admin_unblock_screen.dart` | EXISTS |
| `/admin/modules` | `AppRoutes.adminModules` = `/admin/modules` | `admin/ui/admin_modules_screen.dart` | EXISTS |
| `/admin/landing-page` | `AppRoutes.adminLandingPage` = `/admin/landing-page` | `admin/ui/admin_landing_page_screen.dart` | EXISTS |
| `/admin/roles` | EXCLUDED per decision | -- | N/A |

[VERIFIED: app_router.dart ShellRoute for admin + admin_shell.dart navigation]

## Missing Routes Summary

### Critical (route/screen entirely absent)

| # | Handoff Route | Description | Impact |
|---|---------------|-------------|--------|
| C1 | `/location/:id` | Location detail page with items list, child locations, edit/delete | Cannot view single location details |
| C2 | `/tag/:id` | Tag detail page with items list, edit/delete tag | Cannot view/edit individual tags |
| C3 | `/template/:id` | Template detail/edit page | Cannot inspect/edit individual templates |
| C4 | `/shared/:token` | Public shared inventory view (unauthenticated) | Shared links non-functional |
| C5 | `/admin/settings` | Instance settings (registration, security, limits, subscription config) | Admin cannot configure instance |
| C6 | `/admin/support-links` | Support/help link configuration | Admin cannot manage support links |
| C7 | `/subscribe/success` | Post-payment subscription activation polling | Subscription flow incomplete |
| C8 | `/no-collections` | Empty state for users with no collections | New users have no landing screen |
| C9 | `/settings/notification-log` | Notification delivery log | Cannot audit notification delivery |
| C10 | `/account/homes` | Homes/collections membership page | Cannot manage collection membership from account |
| C11 | `/account/appearance` | Theme/appearance preferences (seed color, dark mode, date/time format, timezone) | No dedicated appearance settings |
| C12 | `/` (landing) | Public landing page (low-priority per decision) | No public-facing entry point |

[VERIFIED: each route searched in app_router.dart with zero matches]

## Global Shell Feature Mapping

### Handoff Shell Elements vs Flutter Implementation

| Shell Feature | Handoff Location | Flutter Implementation | Status |
|---------------|-----------------|----------------------|--------|
| Collapsible sidebar | `layouts/default.vue` | `adaptive_shell.dart` + `module_drawer.dart` | EXISTS |
| Top bar: sidebar trigger | Shell | `_DrawerButton` in adaptive_shell | EXISTS |
| Top bar: global search | Shell | `_SearchButton` + `GlobalSearchOverlay` | EXISTS |
| Top bar: notification bell | Shell | `NotificationBell` widget | EXISTS |
| Top bar: scanner button | Shell | `ScannerScreen` as tab (branch 3) | EXISTS (different: full tab, not button-triggered) |
| Top bar: profile menu | Shell | Profile as tab (branch 5) | DIFFERENT -- profile is a nav tab, not a popover menu |
| Top bar: theme toggle | Shell | NOT FOUND in shell | MISSING |
| Top bar: help/support links | Shell | NOT FOUND in shell | MISSING |
| Top bar: settings/admin links | Shell | Navigation via drawer | EXISTS (in drawer, not top bar) |
| Sidebar: greeting | Shell header | NOT FOUND | MISSING |
| Sidebar: collection selector | Shell | `CollectionSwitcherTitle` + `GroupSwitcherSheet` | EXISTS |
| Sidebar: Create dropdown | Shell | `QuickCreateFab` + `QuickCreateSheet` | EXISTS (FAB, not dropdown) |
| Module states (locked/warned) | `modules.json` | `NavigationDestinations` + module gating | NEEDS VERIFICATION per screen |
| Subscription banners | Shell | NEEDS VERIFICATION | NEEDS VERIFICATION |
| Keyboard shortcuts | Shell | `KeyboardShortcutsDialog` | EXISTS (platform-adapted) |

[VERIFIED: adaptive_shell.dart grep, shell/widgets/ file listing]

### Global Singleton Modals/Dialogs

| Handoff Modal | Flutter Equivalent | Status |
|---------------|--------------------|--------|
| Subscription blocked modal | NOT FOUND | MISSING |
| Confirm modal | Ad-hoc `showDialog` per screen | EXISTS (pattern, not singleton) |
| Outdated app modal | NOT FOUND | MISSING |
| Item create modal | `QuickCreateSheet` -> routes to `/items/new` | EXISTS (navigates to form screen, not modal) |
| Wipe inventory dialog | `tools_screen.dart` confirmation | EXISTS |
| Tag create modal | NOT FOUND as global modal | NEEDS VERIFICATION |
| Location create modal | `LocationFormSheet` | EXISTS |
| Barcode lookup modal | Scanner screen / barcode in item form | EXISTS (different flow) |
| Quick menu modal | `QuickCreateSheet` | EXISTS |
| Scanner modal | `ScannerScreen` (full tab) | EXISTS (different: full screen, not modal) |
| Collection create/join modals | NOT FOUND | MISSING |

[VERIFIED: grep for each modal class name across lib/]

## Dashboard Widget Mapping

| Handoff Widget | Flutter Widget | Status |
|----------------|---------------|--------|
| Value by Category | `DashboardStatsGrid` / `StatCard` | NEEDS DEEP VERIFICATION |
| Value by Location | `DashboardStatsGrid` / `StatCard` | NEEDS DEEP VERIFICATION |
| Maintenance Costs | `MaintenanceAlertsSection` | EXISTS (different name, verify content) |
| Top Value Assets | `RecentItemsSection` | PARTIAL (recent items, not top value) |
| Warranty Pulse | `HomePulseCard` | EXISTS (verify scope matches) |
| Upcoming Maintenance | `MaintenanceAlertsSection` | EXISTS |
| Lent Items | NOT FOUND as separate widget | MISSING |

[VERIFIED: dashboard widget file listing]

## Feature Module Size and Audit Section Mapping

For the parallel agent approach, each handoff section maps to specific feature modules:

| Audit Section | Handoff Lines | Feature Modules | Files | LOC | Recommended Agent |
|---------------|---------------|-----------------|-------|-----|-------------------|
| **Auth** | 84-153 (auth/subscribe/blocked) | auth, payments | 28 files | 4,981 | Agent 1 |
| **Dashboard** | 155-175 (home dashboard) | dashboard | 13 files | 2,864 | Agent 2 |
| **Inventory** | 177-466 (items, locations, tags, templates, maintenance, calendar) | items, locations, tags, templates, maintenance, calendar | 95 files | 32,406 | Agent 3 (largest) |
| **Reports/Tools** | 468-536 (reports, settings/tools, imports) | reports, settings (partial) | 13+ files | 1,146+ | Agent 4 |
| **Account** | 566-630 (account/profile pages) | profile | 15 files | 2,441 | Agent 5 |
| **Settings** | 632-730 (collection settings) | settings | 39 files | 9,262 | Agent 6 |
| **Admin** | 752-975 (admin pages) | admin | 34 files | 10,458 | Agent 7 |
| **Shell/Reusable** | 18-60 + 976-1060 (shell, components, permissions) | shell, core/routing, core/permissions, scanner, notifications, search | 26+ files | ~3,000 | Agent 8 |

**Note:** Inventory section is the largest by far. Consider splitting into sub-agents: Items (items module), Locations/Tags (locations + tags), and Templates/Maintenance/Calendar.

## File Path Conventions

| Pattern | Path Template | Example |
|---------|---------------|---------|
| Screen files | `lib/features/{module}/ui/{name}_screen.dart` | `admin/ui/admin_users_screen.dart` |
| Widget files | `lib/features/{module}/ui/widgets/{name}.dart` | `items/ui/widgets/item_card.dart` |
| Dialog/Sheet files | `lib/features/{module}/ui/widgets/{name}_dialog.dart` or `_sheet.dart` | `items/ui/widgets/item_delete_dialog.dart` |
| Tab views | `lib/features/{module}/ui/widgets/tabs/{name}_tab_view.dart` | `items/ui/widgets/tabs/activity_tab_view.dart` |
| Controllers | `lib/features/{module}/data/{name}_controller.dart` | `items/data/item_detail_controller.dart` |
| Repositories | `lib/features/{module}/data/{name}_repository.dart` | `items/data/items_repository.dart` |
| Models | `lib/features/{module}/models/{name}_models.dart` | `items/models/item_models.dart` |
| Routing | `lib/core/routing/app_router.dart` | Central route definitions |
| Permissions | `lib/core/permissions/auth_user_permissions.dart` | Permission extension methods |
| Shell widgets | `lib/features/shell/widgets/{name}.dart` | `shell/widgets/notification_bell.dart` |

[VERIFIED: find command listing all .dart files]

## Permission and Subscription Gating Verification Strategy

The handoff specifies these permission categories:
- Item create/edit/delete actions
- Location/tag/member/role/share/notifier/report/tool actions
- Settings nav items gated by permission/admin role
- Admin section requires auth + subscription + admin middleware
- Notifications UI gated by module enabled state
- Module nav/dashboard widgets gated by subscription/module status
- Subscription banners for suspended/past-due/warned states

**Flutter implementation approach:**
- `lib/core/permissions/auth_user_permissions.dart` -- `resource:action` permission strings
- GoRouter redirect in `app_router.dart` -- admin routes check `isSuperuser`
- Per-screen conditional rendering based on `ref.watch(authControllerProvider)`
- Module drawer uses `NavigationDestinations` with module gating

**Audit method:** For each permission-gated feature in the handoff, grep the corresponding screen file for permission checks. Presence of `hasPermission`, `isSuperuser`, `subscription`, or `module` checks counts as "gated."

[VERIFIED: auth_user_permissions.dart + app_router.dart redirect logic]

## Platform Adaptation Notes

These handoff features require different treatment in Flutter (flagged, not gaps):

| Web Feature | Flutter Adaptation | Reason |
|-------------|-------------------|--------|
| URL-based routes (`/item/:id`, `/location/:id`) | GoRouter paths (`/items/:id`) | Path conventions differ; functionally equivalent |
| Keyboard shortcuts (`Shift+1/2/3`) | `KeyboardShortcutsDialog` + keyboard actions in AdaptiveShell | Desktop/web only; mobile uses FAB |
| URL label/QR routes (`/label/:id`) | QR label sheet/exporter in scanner module | Mobile generates QR natively, no URL route needed |
| URL alias routes (`/assets/:id`, `/a/:id`) | NOT IMPLEMENTED | Excluded per decision (web-only deep links) |
| Browser-based CSV download | File picker / share sheet for export | Platform file handling differs |
| Layout: sidebar as permanent rail vs drawer | `AdaptiveShell` responsive breakpoints | Adapts between drawer (mobile) and rail (desktop) |
| `/login` login+register mode toggle | Separate `/login` and `/register` routes | Flutter uses two screens instead of mode toggle |
| Nuxt `layouts/default.vue` single shell | `StatefulShellRoute.indexedStack` with 5 branches | GoRouter equivalent |

[VERIFIED: app_router.dart shell structure analysis]

## Architecture Patterns

### Audit Execution Pattern

Each agent follows this static analysis protocol:

```
For each handoff item:
1. ROUTE CHECK: grep app_router.dart for route path
2. SCREEN CHECK: verify screen widget file exists and is imported
3. FEATURE CHECK: grep screen file for expected features (buttons, forms, actions)
4. DIALOG CHECK: verify dialog/sheet class exists and is invoked
5. PERMISSION CHECK: grep for permission guards on gated features
6. SCORE: mark as exists/partial/missing with severity
```

### Item Detail Tab Structure (Flutter-specific adaptation)

The handoff uses separate routes for item detail sub-pages. Flutter implements these as in-screen tabs:

```
ItemDetailScreen (TabBarView with 5 tabs):
  [0] DetailsTabView    -- corresponds to /item/:id (details)
  [1] MaintenanceTabView -- corresponds to /item/:id/maintenance
  [2] LendingTabView    -- corresponds to /item/:id/lending
  [3] ActivityTabView   -- corresponds to /item/:id/activity + /item/:id/moves (via filter chip)
  [4] ConditionHistoryTabView -- corresponds to /item/:id/history
```

Edit is a separate route: `/items/:id/edit` -> `ItemFormScreen`.

[VERIFIED: item_detail_screen.dart TabBar + tab view imports]

### Settings Screen Structure (Flutter-specific adaptation)

The handoff uses `/account/*` and `/settings/*` as separate parent routes with sidebars. Flutter merges account and collection settings into a single `/settings` route with sections:

```
SettingsScreen sections:
  - Account: change password, subscription, sign out
  - Collection: collection settings, members, invites
  - Access Control: roles, API keys, notifiers, shares
  - Data: tools, trash
  - Appearance: (section exists but minimal content)
  - Notifications: (section exists but minimal content)
  - Server: about
```

Profile is a separate nav tab at `/profile` with sub-route `/profile/security`.

[VERIFIED: settings_screen.dart ListTile navigation grep]

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Route existence check | Manual file inspection | `grep -rn` on `app_router.dart` for path strings | Single source of truth for all routes |
| Feature completeness check | Runtime testing | Static grep of screen widget source for expected classes/methods | Faster, deterministic, no device needed |
| Permission gating check | Manual code reading | `grep -rn "hasPermission\|isSuperuser\|subscription\|module"` per screen | Catches all guard patterns |
| Dialog invocation check | Manual tracing | `grep -rn "show.*Dialog\|show.*Sheet\|showModalBottomSheet"` per trigger context | Finds all invocation sites |

## Common Pitfalls

### Pitfall 1: Path Mismatch False Positives
**What goes wrong:** Routes exist but under different paths (e.g., `/home` vs `/dashboard`, `/item/:id` vs `/items/:id`). Agents may report these as missing.
**Why it happens:** Flutter app was built with its own path conventions, not matching the Nuxt frontend exactly.
**How to avoid:** The mapping table above documents all known path differences. Agents must consult this table before marking a route as missing.
**Warning signs:** Route reported as "missing" when a similar-purpose screen exists under a different path.

### Pitfall 2: Tab-vs-Route Confusion
**What goes wrong:** Handoff lists separate routes for item detail sub-pages (`/item/:id/activity`, `/item/:id/moves`), but Flutter implements these as tabs within a single screen.
**Why it happens:** Intentional platform adaptation (D-12 decision documented in codebase).
**How to avoid:** Check for tab implementations when a sub-route appears "missing." Moves specifically is a filter chip in the Activity tab, not a separate tab.
**Warning signs:** Item detail sub-routes all reported as missing.

### Pitfall 3: Merged Screen False Negatives
**What goes wrong:** Handoff has separate screens (e.g., `/settings/imports` separate from `/settings/tools`) but Flutter combines them into one screen.
**Why it happens:** Flutter combined related functionality into fewer screens.
**How to avoid:** Check if the functionality exists within an adjacent screen before marking as missing.
**Warning signs:** Feature marked missing when it actually lives in a combined screen.

### Pitfall 4: Modal-to-Screen Adaptation
**What goes wrong:** Handoff describes modal dialogs (e.g., item create modal), but Flutter uses full screens or bottom sheets.
**Why it happens:** Mobile-first Flutter patterns prefer full screens and bottom sheets over overlaid modals.
**How to avoid:** Verify the functionality exists in any UI form (screen, sheet, or dialog), not just the exact modal pattern.
**Warning signs:** Features reported missing when they exist as sheets or screens.

### Pitfall 5: Double-Counting in Coverage Scores
**What goes wrong:** A single Flutter screen covers multiple handoff items, inflating or deflating coverage scores depending on counting method.
**Why it happens:** Flutter's consolidated approach means one screen can satisfy multiple handoff checklist items.
**How to avoid:** Count at the handoff-item level (each handoff checklist item is one unit), not at the screen level.
**Warning signs:** Coverage percentages that don't match intuition about feature completeness.

## Audit Section Breakdown for Parallel Agents

### Section 1: Auth and Onboarding (Agent 1)
**Handoff scope:** Lines 84-153 (Public/Auth pages)
**Handoff items:** `/`, `/login`, `/forgot-password`, `/2fa`, `/blocked`, `/subscribe`, `/subscribe/success`, `/no-collections`
**Flutter files to check:**
- `lib/core/routing/app_router.dart` (auth routes, redirects)
- `lib/features/auth/ui/login_screen.dart`
- `lib/features/auth/ui/register_screen.dart`
- `lib/features/auth/ui/forgot_password_screen.dart`
- `lib/features/auth/ui/two_factor_screen.dart`
- `lib/features/auth/ui/blocked_screen.dart`
- `lib/features/payments/ui/screens/paywall_screen.dart`
- `lib/features/payments/ui/screens/self_host_purchase_screen.dart`
**Expected items:** ~20 checkable features
**Known gaps:** `/subscribe/success`, `/no-collections`, `/` (landing, low-priority)

### Section 2: Dashboard (Agent 2)
**Handoff scope:** Lines 155-175 (Home Dashboard)
**Handoff items:** Dashboard widgets (7 named), widget behavior, responsive layout
**Flutter files to check:**
- `lib/features/dashboard/ui/dashboard_screen.dart`
- `lib/features/dashboard/ui/widgets/dashboard_stats_grid.dart`
- `lib/features/dashboard/ui/widgets/home_pulse_card.dart`
- `lib/features/dashboard/ui/widgets/maintenance_alerts_section.dart`
- `lib/features/dashboard/ui/widgets/recent_items_section.dart`
- `lib/features/dashboard/ui/widgets/stat_card.dart`
- `lib/features/dashboard/ui/widgets/dashboard_header.dart`
**Expected items:** ~15 checkable features
**Known gaps:** Lent Items widget likely missing

### Section 3: Inventory (Agent 3 -- largest, consider sub-splitting)
**Handoff scope:** Lines 177-466 (Items, Locations, Tags, Templates, Maintenance, Calendar)
**Sub-sections:**
- **Items list** (`/items`): search, filters, options, card/table views, bulk actions, import/export
- **Item create modal**: fields, templates, conditions, photos, OCR, barcode, duplicate detection
- **Item detail** (`/item/:id` + sub-tabs): header, details, maintenance, activity, moves, lending, condition history
- **Item edit** (`/item/:id/edit`): all form fields, attachments, advanced fields
- **Locations** (`/locations`, `/location/:id`): tree, expand/collapse, location detail
- **Tags** (`/tag/:id`): tag detail
- **Templates** (`/templates`, `/template/:id`): list, create, detail
- **Maintenance** (`/maintenance`): global maintenance list
- **Calendar** (`/calendar`): month/week views, filters, events
**Flutter files to check:** All 95 files in items, locations, tags, templates, maintenance, calendar modules
**Expected items:** ~80 checkable features
**Known gaps:** `/location/:id`, `/tag/:id`, `/template/:id` routes missing

### Section 4: Reports and Tools (Agent 4)
**Handoff scope:** Lines 468-536 (Reports, Settings/Tools, Settings/Imports, Settings/Trash)
**Flutter files to check:**
- `lib/features/reports/ui/reports_screen.dart`
- `lib/features/reports/ui/widgets/insurance_report_card.dart`
- `lib/features/reports/ui/widgets/label_sheet_card.dart`
- `lib/features/reports/ui/widgets/bom_report_card.dart`
- `lib/features/settings/ui/tools_screen.dart`
- `lib/features/settings/ui/trash_screen.dart`
**Expected items:** ~25 checkable features
**Known gaps:** `/reports/label-generator` as separate route, `/settings/imports` as separate screen

### Section 5: Account (Agent 5)
**Handoff scope:** Lines 566-630 (Account pages)
**Flutter files to check:**
- `lib/features/profile/ui/profile_screen.dart`
- `lib/features/profile/ui/edit_profile_screen.dart`
- `lib/features/profile/ui/security_screen.dart`
- `lib/features/settings/ui/api_keys_screen.dart`
- `lib/features/settings/ui/change_password_screen.dart`
- `lib/features/notifications/ui/notification_preferences_screen.dart`
**Expected items:** ~20 checkable features
**Known gaps:** `/account/appearance`, `/account/homes`

### Section 6: Collection Settings (Agent 6)
**Handoff scope:** Lines 632-730 (Collection settings pages)
**Flutter files to check:**
- `lib/features/settings/ui/settings_screen.dart`
- `lib/features/settings/ui/collection_screen.dart`
- `lib/features/settings/ui/members_screen.dart`
- `lib/features/settings/ui/invites_screen.dart`
- `lib/features/settings/ui/roles_screen.dart`
- `lib/features/settings/ui/notifiers_screen.dart`
- `lib/features/settings/ui/shares_screen.dart`
- `lib/features/settings/ui/subscription_screen.dart`
**Expected items:** ~30 checkable features
**Known gaps:** `/settings/notification-log`

### Section 7: Admin (Agent 7)
**Handoff scope:** Lines 752-975 (Admin pages)
**Flutter files to check:**
- All files in `lib/features/admin/ui/` and `lib/features/admin/ui/widgets/`
- `lib/features/admin/controllers/` for functionality verification
**Expected items:** ~50 checkable features
**Known gaps:** `/admin/settings`, `/admin/support-links`

### Section 8: Shell, Reusable Components, and Permissions (Agent 8)
**Handoff scope:** Lines 18-82 (App Shell) + Lines 976-1060 (Reusable Components + Permissions + Responsive)
**Flutter files to check:**
- `lib/core/routing/adaptive_shell.dart`
- `lib/core/routing/module_drawer.dart`
- `lib/core/routing/navigation_destinations.dart`
- `lib/features/shell/widgets/` (all)
- `lib/features/search/ui/global_search_overlay.dart`
- `lib/features/scanner/ui/scanner_screen.dart`
- `lib/core/permissions/auth_user_permissions.dart`
**Expected items:** ~40 checkable features
**Known gaps:** Theme toggle in shell, help/support links, greeting, collection create/join modals, subscription blocked modal, outdated app modal

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | Dashboard widgets map to named handoff widgets (e.g., HomePulseCard = Warranty Pulse) | Dashboard Widget Mapping | Coverage score for dashboard could be wrong -- agents must verify content, not just file existence |
| A2 | Permission gating can be verified by grep for permission-related strings | Permission Strategy | Some guards may use patterns not caught by grep (e.g., conditional rendering based on user role without explicit "permission" string) |
| A3 | ~240 total checkable items across all 8 sections | Section Breakdown | If actual count differs significantly, coverage percentages won't be comparable across audits |

## Open Questions

1. **Template detail route implementation**
   - What we know: `TemplatesScreen` exists with `TemplateCard` and `TemplateFormSheet`. No `/template/:id` route.
   - What's unclear: Does the template form sheet serve as both create and edit, making a detail route unnecessary?
   - Recommendation: Agent 3 should verify if `TemplateFormSheet` covers view/edit use cases.

2. **Shared links functionality**
   - What we know: `SharesScreen` exists for managing shares. No `/shared/:token` public view route.
   - What's unclear: Is the public shared view intentionally deferred for Flutter (web-only feature)?
   - Recommendation: Flag as MISSING but note it may be a web-only feature.

3. **Admin settings consolidation**
   - What we know: No `/admin/settings` route. Some admin settings (registration, security, limits) may be distributed across other admin screens.
   - What's unclear: Whether instance-level settings are embedded within another admin screen.
   - Recommendation: Agent 7 should search admin screen files for setting-related fields.

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | N/A -- this phase is a static code audit, not a feature implementation |
| Config file | N/A |
| Quick run command | N/A |
| Full suite command | `flutter test` (existing tests remain green, no code changes) |

### Phase Requirements -> Test Map
| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| AUDIT-01 | Route mapping complete | manual-only | Grep-based static analysis | N/A |
| AUDIT-02 | Feature mapping complete | manual-only | Grep-based static analysis | N/A |
| AUDIT-03 | Gap severity classified | manual-only | Agent judgment | N/A |
| AUDIT-04 | Coverage scores computed | manual-only | Count-based arithmetic | N/A |

### Sampling Rate
- **Per task commit:** `flutter analyze` (no new code, just docs)
- **Per wave merge:** N/A (documentation output only)
- **Phase gate:** AUDIT-REPORT.md exists with all 8 sections scored

### Wave 0 Gaps
None -- this phase produces a report file, not executable code.

## Security Domain

This phase is a read-only audit producing a gap analysis report. No code changes, no new endpoints, no data handling. Security domain is not applicable.

## Sources

### Primary (HIGH confidence)
- `lib/core/routing/app_router.dart` -- all route definitions, AppRoutes constants, GoRouter configuration
- `lib/features/*/ui/*_screen.dart` -- all screen widget files verified via `find` command
- `lib/features/*/ui/widgets/*_dialog.dart`, `*_sheet.dart`, `*_modal.dart` -- all dialog/sheet files
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/frontend/UI_FUNCTIONALITY_DESIGN_HANDOFF.md` -- canonical handoff (1153 lines, read in full)

### Secondary (MEDIUM confidence)
- `lib/core/permissions/auth_user_permissions.dart` -- permission system structure (read class declaration only)
- Dashboard widget files -- file names suggest purpose but content not deeply verified

### Tertiary (LOW confidence)
- Dashboard widget content mapping (A1 in assumptions) -- inferred from file names, not verified content

## Metadata

**Confidence breakdown:**
- Route mapping: HIGH -- every handoff route checked against `app_router.dart` with grep
- Feature mapping: MEDIUM -- screen files verified to exist, but deep feature-level content requires agent verification
- Pitfalls: HIGH -- based on verified structural differences between handoff and Flutter app

**Research date:** 2026-05-17
**Valid until:** Indefinite (codebase snapshot, not library version dependent)
