# Roadmap: Hoomi Flutter App

**Created:** 2026-05-08
**Source:** `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`

## Milestones

- [x] **v1.0 MVP** — Phases 1-31 (shipped 2026-05-17)
- [x] **v2.0 UI Redesign** — Phases 33-40 (shipped 2026-05-20)
- [ ] **v3.0 Complete Web Frontend Parity** — Phases 41-48 (in progress)

## Phases

<details>
<summary>✅ v1.0 MVP (Phases 1-31) — SHIPPED 2026-05-17</summary>

- [x] Phase 1: Project Setup and Design System (6 plans) — completed 2026-05-09
- [x] Phase 2: Networking and Authentication (9 plans) — completed 2026-05-10
- [x] Phase 3: Adaptive Shell and Navigation (5 plans) — completed 2026-05-11
- [x] Phase 4: Dashboard (6 plans) — completed 2026-05-12
- [x] Phase 5: Items List and Search (7 plans) — completed 2026-05-12
- [x] Phase 6: Locations and Tags (6 plans) — completed 2026-05-12
- [x] Phase 7: Item Detail and CRUD (7 plans) — completed 2026-05-13
- [x] Phase 8: Settings and Profile (4 plans) — completed 2026-05-14
- [x] Phase 9: Payments and Subscriptions (7 plans) — completed 2026-05-14
- [x] Phase 10: Scanner and Barcode (4 plans) — completed 2026-05-14
- [x] Phase 11: Item Detail Tabs (4 plans) — completed 2026-05-14
- [x] Phase 12: Item Detail Actions/Sold/Attachments (6 plans) — completed 2026-05-14
- [x] Phase 13: Item Form Missing Fields/Parent-Child (4 plans) — completed 2026-05-15
- [x] Phase 14: Item Form Attachments/OCR (4 plans) — completed 2026-05-15
- [x] Phase 15: Items List Table View/Import-Export (3 plans) — completed 2026-05-15
- [x] Phase 16: Maintenance CRUD and Global Screen (3 plans) — completed 2026-05-15
- [x] Phase 17: Locations Enhancements/Floor Plans (5 plans) — completed 2026-05-16
- [x] Phase 18: Templates Screen (4 plans) — completed 2026-05-16
- [x] Phase 19: Calendar Screen (3 plans) — completed 2026-05-16
- [x] Phase 20: Analytics Screen (5 plans) — completed 2026-05-16
- [x] Phase 21: Reports Screen (5 plans) — completed 2026-05-16
- [x] Phase 22: Profile Security/Account Management (4 plans) — completed 2026-05-16
- [x] Phase 23: Settings Collection/Members/Invites (6 plans) — completed 2026-05-16
- [x] Phase 24: Settings Roles/Notifiers/Shared Links (8 plans) — completed 2026-05-16
- [x] Phase 25: Settings Import-Export/Subscription (6 plans) — completed 2026-05-16
- [x] Phase 26: Admin Panel Shell/Users/Unblock (9 plans) — completed 2026-05-17
- [x] Phase 27: Admin Subscriptions/Collections/Branding (9 plans) — completed 2026-05-17
- [x] Phase 28: Admin Landing/Auth/Backups/Modules (12 plans) — completed 2026-05-17
- [x] Phase 29: Cross-Cutting Auth Enhancements (7 plans) — completed 2026-05-17
- [x] Phase 30: Cross-Cutting Notifications/Collections/Permissions (10 plans) — completed 2026-05-17
- [x] Phase 31: Cross-Cutting Real-Time/Search/Polish (7 plans) — completed 2026-05-17

</details>

<details>
<summary>✅ Post-v1.0 QA (Phase 32) — COMPLETE 2026-05-18</summary>

- [x] Phase 32: UI Completeness Audit Against Design Handoff — completed 2026-05-18
  - **Result:** 63% overall coverage (325/518 items), 146 gaps (34 Critical, 54 Major, 58 Minor)
  - **Report:** `.planning/phases/32-ui-completeness-audit/32-AUDIT-REPORT.md`
  - Plans:
    - [x] 32-01-PLAN.md — Audit Auth and Onboarding section
    - [x] 32-02-PLAN.md — Audit Dashboard section
    - [x] 32-03-PLAN.md — Audit Inventory section
    - [x] 32-04-PLAN.md — Audit Reports and Tools section
    - [x] 32-05-PLAN.md — Audit Account Pages section
    - [x] 32-06-PLAN.md — Audit Collection Settings section
    - [x] 32-07-PLAN.md — Audit Admin Pages section
    - [x] 32-08-PLAN.md — Audit Shell, Reusable Components, and Permissions section
    - [x] 32-09-PLAN.md — Consolidate all sections into final 32-AUDIT-REPORT.md

</details>

<details>
<summary>✅ v2.0 UI Redesign (Phases 33-40) — SHIPPED 2026-05-20</summary>

- [x] **Phase 33: Design System v2** — Token architecture, multi-accent palettes, typography, density, shadows, card style — completed 2026-05-18
- [x] **Phase 34: Shell & Navigation** — More menu screen, raised-FAB scan tab, Home rename, bgRaised bottom bar, Appearance screen — completed 2026-05-20
- [x] **Phase 35: New & Missing Screens** — Splash, Onboarding (3-step), NoCollections, LocationDetail, TagDetail, ConfirmDeleteSheet — completed 2026-05-19
- [x] **Phase 36: Auth UI Restyling** — AuthFormShell v2, Login, Register, 2FA/ForgotPassword/Blocked, PaywallScreen — completed 2026-05-19
- [x] **Phase 37: Dashboard & Items Restyling** — Bento-grid dashboard, Items list/card/detail/edit, Activity and Lending standalone screens — completed 2026-05-19
- [x] **Phase 38: Organize & Workflows Restyling** — Locations tree, Templates grid, Calendar, Maintenance, Reports — completed 2026-05-19
- [x] **Phase 39: Settings & Profile Restyling** — More menu tiles, Home Settings hub, People & Roles tabs, Profile, Security — completed 2026-05-20
- [x] **Phase 40: Sheets, Modals & Polish** — Scanner overlay, Quick-create sheet, Lend/Invite sheets, Notifications, Global search — completed 2026-05-20

</details>

### v3.0 Complete Web Frontend Parity (Phases 41-48)

- [ ] **Phase 41: Auth & Public Flows** — Audit and fix all auth form validations, blocked screen, subscribe flow
- [ ] **Phase 42: Item Detail Completeness** — Move History tab, subitems, attachment grouping, purchase/warranty/insurance/sold sections, QR card, quantity inline edit, duplicate with options, save-as-template, create sub-item, show/hide empty fields
- [x] **Phase 43: Items List Completeness** — #assetId search, custom-field filters, negate tags, photo filter, sort options, reset filter, CSV/JSON export, save-as-template/duplicate from list, query syntax tips
- [x] **Phase 44: Locations, Tags & Templates** — Location detail completeness, tag detail completeness, floor plan interactions, template detail screen, create from template, edit template
- [x] **Phase 45: Reports, Tools & Shared Links** — Label generator all options, BOM report, insurance report, all data-action tools, public shared item viewer, shares management
- [x] **Phase 46: Settings & Account** — Notification log screen, full notifier types, subscription management, profile fields, security (sessions), API keys — completed 2026-05-20
- [x] **Phase 47: Admin & Notifications** — Support-links admin screen, verify all admin screens complete, notification list actions, notification preferences
- [ ] **Phase 48: Calendar, Maintenance & Analytics** — Calendar month/list views + event click-through, maintenance create/edit/filter/snooze, analytics all chart types + filter/drill-down

---

## Phase Details

### Phase 33: Design System v2
**Goal:** The app has a new token architecture that all subsequent phases consume — accent palettes switch globally, surface layers are visually distinct, typography and spacing match the prototype spec, and shadows adapt to mode.
**Depends on:** Nothing (foundational — all other v2.0 phases depend on this)
**Requirements:** DSYS-01, DSYS-02, DSYS-03, DSYS-04, DSYS-05, DSYS-06, DSYS-07
**Success Criteria** (what must be TRUE):
  1. Switching accent palette in Appearance immediately repaints the app with the correct terracotta/forest/indigo/graphite/tan color set across buttons, FAB, chips, and active nav items
  2. Page background, sticky headers, cards, and alt-surface areas are visually distinct layers (bg vs bgRaised vs surface vs surfaceAlt) on any screen
  3. Body text, section titles, display titles, value figures, labels, and muted/placeholder text each render at their spec weight and size using Plus Jakarta Sans
  4. Switching density (compact/comfortable/cozy) repaints row padding and card padding throughout all list screens without restart
  5. Cards render flat/outlined/elevated per user preference; shadows are darker in light mode and near-invisible in dark mode; inkMuted renders correctly for placeholder, disabled, and timestamp text
**Plans:** 5 plans
Plans:
- [x] 33-01-PLAN.md — Add Env keys, rewrite HoomiShadows mode-aware, rewrite HoomiDensityTokens v2
- [x] 33-02-PLAN.md — Rewrite HoomiColors v2 with oklchToColor + HoomiAccentPalette enum
- [x] 33-03-PLAN.md — Expand HoomiTypography semantic fields + create AppearanceNotifier
- [x] 33-04-PLAN.md — Migrate HoomiCard to ConsumerWidget with v2 tokens and density padding
- [x] 33-05-PLAN.md — Replace AppTheme static getters with buildTheme(), wire app.dart, fix theme_selector_tile
**UI hint**: yes

### Phase 34: Shell & Navigation
**Goal:** The app shell matches the prototype navigation contract — More menu replaces the Profile tab, Scan renders as a raised FAB, Dashboard is labeled Home, the bottom bar uses bgRaised, and Appearance is a reachable standalone screen.
**Depends on:** Phase 33
**Requirements:** NAV-01, NAV-02, NAV-03, NAV-04, SCR-07
**Success Criteria** (what must be TRUE):
  1. Tapping the rightmost tab opens a More menu screen listing Profile, Appearance, Home Settings, People & Roles, Security, About, and Sign Out — there is no flat Profile tab
  2. The scan affordance renders as a raised 56dp accent-colored FAB centered above the bottom bar, not a flat tab item
  3. The first tab is labeled "Home" with a home icon (not "Dashboard")
  4. The bottom bar background uses the bgRaised token with a hairlineSoft top border, visually separated from page content
  5. Appearance screen is reachable from the More menu and provides theme mode toggle, accent palette picker (5 options with live preview), card style selector, density selector, and language picker
**Plans:** 4 plans
Plans:
- [x] 34-01-PLAN.md — L10n keys, AppRoutes constants, 4-branch GoRouter restructuring
- [x] 34-02-PLAN.md — AdaptiveShell: Scan FAB + bgRaised NavigationBar
- [x] 34-03-PLAN.md — MoreMenuScreen (7 tiles)
- [x] 34-04-PLAN.md — AppearanceScreen (theme, accent, card style, density, language)
**UI hint**: yes

### Phase 35: New & Missing Screens
**Goal:** All 6 screens absent from v1.0 exist as fully navigable, styled routes — Splash, Onboarding, NoCollections, LocationDetail, TagDetail, and ConfirmDeleteSheet replace the ad-hoc patterns they supersede.
**Depends on:** Phase 33, Phase 34
**Requirements:** SCR-01, SCR-02, SCR-03, SCR-04, SCR-05, SCR-06
**Success Criteria** (what must be TRUE):
  1. App launch shows a centered Hoomi logo on an accent-colored background for ~1.5 s, then navigates to onboarding (first run) or login (returning user)
  2. Onboarding presents 3 steps with illustration placeholder, title, body, page indicator, Skip, and Next/Done; completing it never replays on subsequent launches
  3. An authenticated user with zero collections lands on a NoCollections screen with create-collection and join-collection CTAs — not an empty dashboard
  4. Tapping a location opens LocationDetail showing name, breadcrumb path, item count, child locations list, and floor plan link
  5. Tapping a tag opens TagDetail showing tag name, color swatch, item count, and a paginated list of items with that tag
  6. Destructive actions throughout the app use ConfirmDeleteSheet (icon + title + description + destructive action callback) instead of ad-hoc AlertDialogs
**Plans:** 7 plans
Plans:
- [x] 35-01-PLAN.md — ConfirmDeleteSheet widget + migrate 3 delete dialogs (SCR-06)
- [x] 35-02-PLAN.md — Router scaffolding: AppRoutes constants, /onboarding, /locations/:id, /tags/:id, getLocation repo method
- [x] 35-03-PLAN.md — OnboardingNotifier (firstRunProvider), SplashScreen, router firstRun redirect
- [x] 35-04-PLAN.md — OnboardingScreen 3-step carousel with art placeholders (SCR-02)
- [x] 35-05-PLAN.md — NoCollectionsScreen + DashboardScreen guard (SCR-03)
- [x] 35-06-PLAN.md — LocationDetailController + LocationDetailScreen (SCR-04)
- [x] 35-07-PLAN.md — TagDetailController + TagDetailScreen (SCR-05)
**UI hint**: yes

### Phase 36: Auth UI Restyling
**Goal:** All auth screens (login, register, 2FA, forgot password, blocked, paywall) pixel-match the prototype AuthFormShell v2 layout with the HoomiMark logo, 28/w800 headings, and updated input styling.
**Depends on:** Phase 33
**Requirements:** AUTHU-01, AUTHU-02, AUTHU-03, AUTHU-04
**Success Criteria** (what must be TRUE):
  1. Login screen shows HoomiMark logo, "Welcome back" at 28/w800, subtitle line, server URL + email + password fields with v2 styling, and OIDC provider buttons in AuthFormShell v2 layout
  2. Register screen matches prototype field layout and HoomiMark header with v2 input field styling
  3. 2FA, Forgot Password, and Blocked screens each use AuthFormShell v2 shell with updated heading and input styling
  4. PaywallScreen tier cards display a rounded card, feature list, and per-tier CTA button matching prototype visual style
**Plans:** 5 plans
Plans:
- [x] 36-01-PLAN.md — HoomiMark widget + AuthFormShell v2 restyle
- [x] 36-02-PLAN.md — LoginScreen v2 FieldGroup inputs + OIDC grid
- [x] 36-03-PLAN.md — RegisterScreen + TwoFactor + ForgotPassword + Blocked v2 inputs
- [x] 36-04-PLAN.md — PaywallScreen TierCard HoomiColors migration + inline header
- [x] 36-05-PLAN.md — Phase integration check + human verification
**UI hint**: yes

### Phase 37: Dashboard & Items Restyling
**Goal:** The Home dashboard and all Inventory screens (list, card, detail, edit, activity, lending) pixel-match the prototype — bento-grid stats, large-title TopBars, correct type ramp on data values, and activity/lending as standalone screens.
**Depends on:** Phase 33, Phase 34
**Requirements:** DASH-01, DASH-02, DASH-03, INV-01, INV-02, INV-03, INV-04, INV-05, INV-06
**Success Criteria** (what must be TRUE):
  1. Home dashboard renders subscription-gated stat widgets in a bento grid (Value by Category, Value by Location, Maintenance Costs, Top Value Assets, Warranty Pulse, Upcoming Maintenance, Lent Items)
  2. Dashboard section headers use the SectionHeader component (12.5/regular uppercase label + optional right-aligned action link)
  3. Dashboard stat cards show a large value at 22/w800 with hint text at 11/regular matching the Stat component spec
  4. Items list TopBar shows a 28/w800 large title with an embedded search field below the title row
  5. Item list cards show a 60dp image thumbnail, title at 16/w700, location chip, and right-aligned value badge
  6. Item Detail shows a full-width ~220dp image hero, detail rows with 30dp rounded icon container + 12.5/regular label + 13/w700 value, and attachment file cards
  7. Item Edit form fields, label styles, section headers, and dividers match prototype styling
  8. Item Activity is a standalone screen reachable from Item Detail, showing a chronological timeline with avatar, action description, and timestamp
  9. Item Lending is a standalone screen reachable from Item Detail, showing active and history lending cards with borrower name, date range, and return action
**Plans:** 5 plans
Plans:
- [x] 37-01-PLAN.md — SectionHeader widget + dashboard bento grid + StatCard restyle (DASH-01, DASH-02, DASH-03)
- [x] 37-02-PLAN.md — Items list SliverAppBar + embedded search + ItemCard restyle (INV-01, INV-02)
- [x] 37-03-PLAN.md — Item detail hero + sections restyle + form fields + View Activity/Lending links (INV-03, INV-04)
- [x] 37-04-PLAN.md — ItemActivityScreen + ItemLendingScreen + GoRouter registration (INV-05, INV-06)
- [x] 37-05-PLAN.md — Full analyze sweep + human visual verification (all requirements)
**UI hint**: yes

### Phase 38: Organize & Workflows Restyling
**Goal:** Locations tree, Templates, Calendar, Maintenance, and Reports screens pixel-match the prototype card and header styles; Tag Detail is reachable by tapping any tag in the locations/tags section.
**Depends on:** Phase 33, Phase 34
**Requirements:** ORG-01, ORG-02, ORG-03, WORK-01, WORK-02, WORK-03
**Success Criteria** (what must be TRUE):
  1. Locations tree screen has a large-title TopBar and tree node cards showing location name, item count, and expand/collapse chevron in the new card style
  2. Templates grid cards show icon, template name at 16/w700, field count, and last-used timestamp matching prototype
  3. Tapping a tag in the Locations/Tags section navigates to the TagDetail screen
  4. Calendar event cards show a colored status dot, event title at 16/w700, and date/time meta; tapping navigates to item detail
  5. Maintenance entry cards show a status badge (scheduled/overdue/completed), item name, due date, and a quick-complete action button
  6. Reports screen cards show an icon in accent-soft circle, title at 16/w700, description at 13/regular, and a primary action button
**Plans:** 6 plans
Plans:
- [x] 38-01-PLAN.md — Locations tree SliverAppBar + LocationTreeRow HoomiColors restyle (ORG-01)
- [x] 38-02-PLAN.md — Templates SliverAppBar + SliverGrid + TemplateCard icon circle restyle (ORG-02)
- [x] 38-03-PLAN.md — TagChip onTap + TagBoardSection → TagDetail navigation (ORG-03)
- [x] 38-04-PLAN.md — CalendarScreen SliverAppBar + CalendarEventCard dot status pattern (WORK-01)
- [x] 38-05-PLAN.md — MaintenanceScreen SliverAppBar+TabBar + MaintenanceEntryCard 3-state badge (WORK-02)
- [x] 38-06-PLAN.md — ReportsScreen SliverAppBar + all 3 report cards icon circle restyle (WORK-03)
**UI hint**: yes

### Phase 39: Settings & Profile Restyling
**Goal:** All settings and profile screens (More menu, Home Settings, People & Roles, Profile, Security) pixel-match the prototype layout — icon tiles, section cards, tabbed members screen, avatar profile, and card-layout TOTP/WebAuthn sections.
**Depends on:** Phase 33, Phase 34
**Requirements:** SET-01, SET-02, SET-03, SET-04, SET-05
**Success Criteria** (what must be TRUE):
  1. More menu screen shows icon tiles for Profile, Appearance, Home Settings, People & Roles, Security, About, and Sign Out
  2. Home Settings hub uses section cards with SectionHeader separators and updated ListTile icon + label + chevron style
  3. People & Roles screen has 3 tabs (Members, Roles, Invitations) unified in one screen
  4. Profile screen shows an 80dp circular avatar, name at 20/w700, email at 14/regular, tier badge chip, and action tiles for Edit Profile and Change Password
  5. Security screen TOTP and WebAuthn sections each use a card layout with icon header, description, and action button matching prototype
**Plans:** TBD (created during plan-phase)
**UI hint**: yes

### Phase 40: Sheets, Modals & Polish
**Goal:** All remaining overlay surfaces (scanner, quick-create, lend/invite sheets, notifications, global search) pixel-match the prototype; the app reaches full visual parity with the 37-screen design handoff.
**Depends on:** Phase 37, Phase 38, Phase 39
**Requirements:** MOD-01, MOD-02, MOD-03, MOD-04, MOD-05
**Success Criteria** (what must be TRUE):
  1. Scanner overlay shows a rounded accent-colored 200dp scan frame, torch toggle button, back button, and dark semi-transparent background matching prototype
  2. Quick-create sheet shows a 3-column icon grid (Item, Location, Tag) with accent icons and 13/w700 labels
  3. Lend item sheet and Invite member sheet form fields, spacing, and button styling match prototype
  4. Notifications screen shows card-based items (icon + title + body + timestamp) with swipe-to-dismiss
  5. Global search overlay shows a recent-search chips row and result tiles with 48dp image, title at 16/w700, and location in 13/regular inkSoft
**Plans:** 5 plans
Plans:
- [x] 40-01-PLAN.md — Scan frame accent stroke + radiusLg corners (MOD-01)
- [x] 40-02-PLAN.md — Quick-create 3-column Row grid (MOD-02)
- [x] 40-03-PLAN.md — Lend sheet + Invite dialog FilledButton accent migration (MOD-03)
- [x] 40-04-PLAN.md — NotificationTile Card wrap + type-specific icon containers (MOD-04)
- [x] 40-05-PLAN.md — SearchResultTile 48dp accentSoft circle + surfaceAlt chips (MOD-05)
**UI hint**: yes

---

### Phase 41: Auth & Public Flows
**Goal:** All authentication and public screens match the web frontend's functional behavior — field-level validation feedback, complete registration fields, blocked-account UX, and subscribe/paywall flow all parity web.
**Depends on:** Phase 40 (v2.0 complete)
**Requirements:** AUTH-01, AUTH-02, AUTH-03, AUTH-04
**Success Criteria** (what must be TRUE):
  1. Login, register, forgot-password, and 2FA forms show field-level validation error messages matching web rules (e.g. required, invalid email, password mismatch, invalid 2FA code)
  2. Registration form includes all web fields: name, email, password, confirm-password, and terms-acceptance checkbox; submitting with any field invalid shows the correct inline error
  3. Blocked-account screen shows unblock-request form (message input + submit) when no request is pending, and shows pending/denied states with reason when applicable, matching web `/blocked`
  4. Subscribe screen shows pricing tiers and Stripe checkout path; `/subscribe/success` shows a polling/redirect card that resolves after subscription activation
**Plans:** 5 plans
**UI hint**: yes
Plans:
- [ ] 41-01-PLAN.md — Add l10n keys, UnblockRequest Freezed model, AuthRepository.fetchUnblockRequest()
- [ ] 41-02-PLAN.md — Fix validators on LoginScreen, ForgotPasswordScreen, TwoFactorScreen (AUTH-01)
- [ ] 41-03-PLAN.md — Add confirm-password + terms checkbox to RegisterScreen (AUTH-01, AUTH-02)
- [ ] 41-04-PLAN.md — BlockedScreen server-driven states: loading / pending / denied (AUTH-03)
- [ ] 41-05-PLAN.md — PaywallScreen _isPurchasing inline progress indicator (AUTH-04)

### Phase 42: Item Detail Completeness
**Goal:** Item detail matches all web `/item/:id` tabs and actions — Move History tab is present, all Details-tab sections are visible (purchase, warranty, insurance, sold, subitems, QR card, attachment groups), and all header actions work (duplicate with options, save-as-template, create sub-item, inline quantity, show/hide empty fields).
**Depends on:** Phase 41
**Requirements:** ITEM-01, ITEM-02, ITEM-03, ITEM-04, ITEM-05, ITEM-06, ITEM-07, ITEM-08, ITEM-09, ITEM-10, ITEM-11, ITEM-12, ITEM-13
**Success Criteria** (what must be TRUE):
  1. Item detail has a Move History tab showing location-change events (old location → new location + timestamp) with load-more pagination, matching web `/item/:id/moves`
  2. Details tab shows subitems list, attachments grouped into manuals/attachments/warranty files/receipts, purchase details section, warranty section, insurance section (when insured), and sold/disposed section (when sold)
  3. Items with an assigned asset ID show a QR card with print action; tapping +/- inline buttons increments or decrements quantity without opening the edit form
  4. The item detail actions menu offers "Duplicate" (with options dialog: copy maintenance, attachments, custom fields, child items, name suffix, quantity behavior) and "Save as template"
  5. A "Create sub-item" action in the header creates a new item pre-populated with this item as parent; a show/hide-empty-fields toggle controls whether blank detail rows are visible
**Plans:** 5 plans
**UI hint**: yes
Plans:
- [ ] 42-01-PLAN.md — ARB keys, pubspec printing/pdf, item_models new models + ItemDuplicateRequest/ItemsQuery extensions + build_runner (ITEM-01, 02, 04, 05, 08, 09, 10)
- [ ] 42-02-PLAN.md — ItemsRepository.fetchMoveHistory, move_history_tab_controller, item_detail_controller.patchQuantity (ITEM-01, 09)
- [ ] 42-03-PLAN.md — MoveHistoryTabView widget + 6th tab in ItemDetailScreen (ITEM-01)
- [ ] 42-04-PLAN.md — ItemQrCard widget, itemSubItemsProvider, subitems section + QR card + quantity control in item_detail_sections (ITEM-02, 08, 09)
- [ ] 42-05-PLAN.md — Section fixes (lifetimeWarranty, warrantyExpires, insurance guard), DuplicateItemDialog 6 fields, verify ITEM-07/11/12/13 (ITEM-03–07, 10–13)

### Phase 43: Items List Completeness
**Goal:** The items list matches all web `/items` filter, sort, and action capabilities — #assetId search syntax, custom-field filters, negate tags, photo presence filters, sort options, reset, per-item export and save-as-template, and query syntax tips.
**Depends on:** Phase 41
**Requirements:** ITEMS-01, ITEMS-02, ITEMS-03, ITEMS-04, ITEMS-05, ITEMS-06, ITEMS-07, ITEMS-08, ITEMS-09, ITEMS-10
**Success Criteria** (what must be TRUE):
  1. Typing `#ABC123` in the search bar parses as asset-ID lookup and shows appropriate feedback in the search bar, matching web behavior
  2. The filter panel supports adding one or more custom-field filter rows (select field + select value + add/remove row) and a "negate tags" toggle that excludes items with the selected tags
  3. Filter options include "only with photo" and "only without photo" toggles, and a sort-by selector (name, created date, updated date)
  4. A single reset action clears all active search, filter, and sort state back to defaults
  5. Per-item action dropdown includes "Export CSV" and "Export JSON" for the selected row, "Save as template", and "Duplicate" (with options); a tips popover explains query syntax
**Plans:** 4 plans
**UI hint**: yes
Plans:
- [ ] 43-01-PLAN.md — ItemsQuery model (negateTags + customFieldFilters) + build_runner + DuplicateItemDialog onSuccess patch
- [ ] 43-02-PLAN.md — Repository (fetchCustomFieldNames, exportItems itemIds) + Controller (applyFilters, saveAsTemplate, exportSelected)
- [ ] 43-03-PLAN.md — ItemsFilterSheet negate toggle + custom-field rows + ActiveFilterChips NOT prefix + l10n keys
- [ ] 43-04-PLAN.md — ItemCard PopupMenuButton (save-as-template, duplicate) + BulkActionSheet export button

### Phase 44: Locations, Tags & Templates
**Goal:** Location detail, tag detail, and floor plan are fully functional per web spec; template detail screen exists as a navigable route where users can view, create items from, and edit individual templates.
**Depends on:** Phase 41
**Requirements:** LOC-01, LOC-02, LOC-03, TMPL-01, TMPL-02, TMPL-03
**Success Criteria** (what must be TRUE):
  1. Location detail screen shows all metadata, a paginated list of items at that location, child sub-locations as cards, and all CRUD actions (create item here, edit location, delete location), matching web `/location/:id`
  2. Tag detail screen shows tag color, name, description, a paginated item list, and edit/delete actions, matching web `/tag/:id`
  3. Floor plan is accessible from location detail: user can view the floor plan image, upload or replace the plan, and pin items to positions on the plan
  4. Tapping a template from the templates list opens a template detail screen (`/template/:id`) showing all template fields and metadata
  5. Template detail screen has "Create item from template" and "Edit template" actions that work end-to-end
**Plans:** 5 plans
**UI hint**: yes
Plans:
- [x] 44-01-PLAN.md — TemplatesRepository.fetchTemplate + TemplateDetailController (new file)
- [x] 44-02-PLAN.md — TagDetailController deleteTag/reload + TagDetailScreen description/edit/delete/token-migration
- [x] 44-03-PLAN.md — LocationDetailController items pagination + deleteLocation + reload
- [x] 44-04-PLAN.md — LocationDetailScreen items list/FAB/PopupMenu/floor-plan + app_router floor-plan route
- [x] 44-05-PLAN.md — TemplateDetailScreen (new) + app_router template route + TemplateCard tap wiring

### Phase 45: Reports, Tools & Shared Links
**Goal:** Label generator has all web configuration options; BOM and insurance reports download correctly; all data-action tools run from Settings → Tools; and the public shared-item viewer (`/shared/:token`) works without authentication.
**Depends on:** Phase 41
**Requirements:** RPT-01, RPT-02, RPT-03, RPT-04, SHARE-01, SHARE-02
**Success Criteria** (what must be TRUE):
  1. Label generator screen exposes all web options: sheet dimensions, rows/columns/margins, QR code sizing, start position/count, replace-Hoomi behavior (5 modes), and custom replacement text; generated output is printable
  2. Settings → Tools provides "Download Bill of Materials" and "Download Insurance Report" actions that produce a downloadable file
  3. Settings → Tools data-action buttons work: ensure asset IDs, ensure import references, zero/repair datetime fields, set primary photo, create missing thumbnails — each shows confirmation and result feedback
  4. Navigating to a `/shared/:token` URL opens a public item viewer (no login required) showing the shared collection/item cards; invalid or expired tokens show an appropriate error state
  5. Settings → Shares lists existing share links with scope, expiry, and copy-link action; user can create a new share with optional expiry and location/tag scope, and can delete (revoke) existing shares
**Plans:** 4 plans
**UI hint**: yes
Plans:
- [ ] 45-01-PLAN.md — LabelSheetCard advanced options (RPT-01)
- [ ] 45-02-PLAN.md — Ensure Import References utility action (RPT-04)
- [ ] 45-03-PLAN.md — Create Share with Expiry bottom sheet (SHARE-02)
- [ ] 45-04-PLAN.md — Public Shared Item Viewer /shared/:token (SHARE-01)

### Phase 46: Settings & Account
**Goal:** Collection settings and account screens are feature-complete per web — notification log exists, all notifier types are supported, subscription management is complete, and profile/security/API-keys screens match web `/account/*` in full.
**Depends on:** Phase 41
**Requirements:** SET-01, SET-02, SET-03, ACCT-01, ACCT-02, ACCT-03
**Success Criteria** (what must be TRUE):
  1. Settings → Notifications Log shows a filterable (by topic and status) list of past notification delivery events with type, target, timestamp, and status; user can clear history
  2. Settings → Notifiers supports create/edit/delete/test for Discord, Slack, Telegram, Gotify, Generic Webhook, and other web-supported notifier types
  3. Settings → Subscription shows current plan and usage meters (billing portal URL not exposed by backend API — deferred)
  4. Account → Profile screen allows editing display name and email (avatar/language/currency/date-format deferred — no backend fields)
  5. Account → API Keys already implemented; Account → Security sessions deferred (no backend sessions API endpoint)
**Plans:** 4 plans
Plans:
- [ ] 46-01-PLAN.md — Models (NotificationLogEntry, NotificationLogQuery, NotifierType) + repository methods + build_runner
- [ ] 46-02-PLAN.md — NotificationLogController + NotificationLogScreen + route + settings tile
- [ ] 46-03-PLAN.md — Notifier dialog 5-type expansion (DropdownButtonFormField) + NotifierListTile icon update
- [ ] 46-04-PLAN.md — Profile email editable (ACCT-01); ACCT-02 deferred; ACCT-03 already done
**UI hint**: yes

### Phase 47: Admin & Notifications
**Goal:** The admin panel has a working Support Links screen; all other existing admin screens are verified complete against web; the notification list supports all web actions; and notification preferences cover all event types.
**Depends on:** Phase 41
**Requirements:** ADMIN-01, ADMIN-02, NOTIF-01, NOTIF-02
**Success Criteria** (what must be TRUE):
  1. Admin → Support Links screen lets superusers create, edit, delete, and reorder support links (docs URL, bug report URL, feature request URL, plus additional labeled links with icon and URL), matching web `/admin/support-links`
  2. All existing admin screens (users, subscriptions, collections, branding, auth providers, AI access, backup, unblock requests, modules, landing-page editor) are verified against web and any functional gaps are closed
  3. Notification list supports: mark single notification as read, mark all as read, delete a notification, and filter/group by notification type
  4. Account → Notifications screen lets user configure preferences for all notification event types that web `/account/notifications` exposes
**Plans:** 6 plans
Plans:
- [x] 47-01-PLAN.md — Models: SupportLink, HelpLinks, NotificationPreference, NotificationTrigger; fix AppNotification.type; build_runner (ADMIN-01, NOTIF-01, NOTIF-02)
- [x] 47-02-PLAN.md — NotificationsRepository: fix markAllRead bug; add prefs/trigger methods; remove old pref methods from both repos (NOTIF-01, NOTIF-02)
- [x] 47-03-PLAN.md — AdminRepository: updateSupportLinks + updateHelpLinks + instance settings methods; route constants (ADMIN-01, ADMIN-02)
- [x] 47-04-PLAN.md — Controllers: AdminSupportLinksController; NotificationsController typeFilter; rebuild NotificationPreferencesController (ADMIN-01, NOTIF-01, NOTIF-02)
- [x] 47-05-PLAN.md — UI: AdminSupportLinksScreen; AdminShell index 10; NotificationsScreen filter; NotificationPreferencesScreen rebuild (ADMIN-01, NOTIF-01, NOTIF-02)
- [x] 47-06-PLAN.md — ADMIN-02: AdminInstanceSettingsScreen; AdminShell index 11; spot-check 10 existing screens (ADMIN-02)
**UI hint**: yes

### Phase 48: Calendar, Maintenance & Analytics
**Goal:** Calendar has month and list/agenda views with maintenance event click-through; maintenance list has full create/edit/filter/snooze capability; analytics displays all seven chart types with their filter and drill-down options.
**Depends on:** Phase 41
**Requirements:** CAL-01, MAINT-01, ANA-01
**Success Criteria** (what must be TRUE):
  1. Calendar supports month view and list/agenda view; maintenance events are color-coded by type; tapping an event navigates to the linked item detail; date-range navigation (prev/next month, today) works
  2. Maintenance list supports: create new task, edit existing task, mark complete, snooze, and filter by status (scheduled/overdue/completed) and due-date range; tapping the linked item navigates to item detail
  3. Analytics screen displays all seven chart types: location breakdown, tag breakdown, value over time, maintenance cost, condition distribution, label stats, and purchase date histogram — each with its applicable filter and drill-down interactions matching web behavior
**Plans:** 4 plans
Plans:
- [ ] 48-01-PLAN.md — Calendar list/agenda mode toggle and _buildMonthEventList
- [ ] 48-02-PLAN.md — Maintenance snoozeEntry (repository) + snooze/setDateFilter/MaintenanceDateFilter (controller)
- [ ] 48-03-PLAN.md — Maintenance screen UI: FAB, item picker, date filter chips, snooze sheet on card
- [ ] 48-04-PLAN.md — Analytics 7-section verification (read-only, human checkpoint)
**UI hint**: yes

---

## Dependency Graph

```
v2.0 Phases 33-40 (all complete)
  └── Phase 41: Auth & Public Flows (foundational for v3.0)
        ├── Phase 42: Item Detail Completeness
        ├── Phase 43: Items List Completeness
        ├── Phase 44: Locations, Tags & Templates
        ├── Phase 45: Reports, Tools & Shared Links
        ├── Phase 46: Settings & Account
        ├── Phase 47: Admin & Notifications
        └── Phase 48: Calendar, Maintenance & Analytics
```

Phases 42-48 are mostly independent and can execute in parallel after Phase 41 completes. Phase 41 is foundational because auth forms and flows underpin all other screens.

---

## Progress

| Milestone | Phases | Plans | Status | Shipped |
|-----------|--------|-------|--------|---------|
| v1.0 MVP | 31 | 186 | Complete | 2026-05-17 |
| Post-v1.0 QA | 1 | 9 | Complete | 2026-05-18 |
| v2.0 UI Redesign | 8 | 42 | Complete | 2026-05-20 |
| v3.0 Web Frontend Parity | 8 | TBD | In progress | - |

### v2.0 Progress (complete)

| Phase | Plans Complete | Status | Completed |
|-------|----------------|--------|-----------|
| 33. Design System v2 | 5/5 | Complete | 2026-05-18 |
| 34. Shell & Navigation | 4/4 | Complete | 2026-05-20 |
| 35. New & Missing Screens | 7/7 | Complete | 2026-05-19 |
| 36. Auth UI Restyling | 5/5 | Complete | 2026-05-19 |
| 37. Dashboard & Items Restyling | 5/5 | Complete | 2026-05-19 |
| 38. Organize & Workflows Restyling | 6/6 | Complete | 2026-05-19 |
| 39. Settings & Profile Restyling | TBD | Complete | 2026-05-20 |
| 40. Sheets, Modals & Polish | 5/5 | Complete | 2026-05-20 |

### v3.0 Progress

| Phase | Plans Complete | Status | Completed |
|-------|----------------|--------|-----------|
| 41. Auth & Public Flows | 0/TBD | Not started | - |
| 42. Item Detail Completeness | 0/5 | Not started | - |
| 43. Items List Completeness | 4/4 | Complete | 2026-05-20 |
| 44. Locations, Tags & Templates | 0/TBD | Not started | - |
| 45. Reports, Tools & Shared Links | 0/4 | Not started | - |
| 46. Settings & Account | 0/TBD | Not started | - |
| 47. Admin & Notifications | 6/6 | Complete | 2026-05-20 |
| 48. Calendar, Maintenance & Analytics | 0/4 | Not started | - |

---

## Coverage: v2.0 Requirements

**Total:** 47 requirements mapped to 8 phases — 0 unmapped

| Phase | Requirements | Count |
|-------|-------------|-------|
| 33 | DSYS-01, DSYS-02, DSYS-03, DSYS-04, DSYS-05, DSYS-06, DSYS-07 | 7 |
| 34 | NAV-01, NAV-02, NAV-03, NAV-04, SCR-07 | 5 |
| 35 | SCR-01, SCR-02, SCR-03, SCR-04, SCR-05, SCR-06 | 6 |
| 36 | AUTHU-01, AUTHU-02, AUTHU-03, AUTHU-04 | 4 |
| 37 | DASH-01, DASH-02, DASH-03, INV-01, INV-02, INV-03, INV-04, INV-05, INV-06 | 9 |
| 38 | ORG-01, ORG-02, ORG-03, WORK-01, WORK-02, WORK-03 | 6 |
| 39 | SET-01, SET-02, SET-03, SET-04, SET-05 | 5 |
| 40 | MOD-01, MOD-02, MOD-03, MOD-04, MOD-05 | 5 |

## Coverage: v3.0 Requirements

**Total:** 52 requirements mapped to 8 phases — 0 unmapped

| Phase | Requirements | Count |
|-------|-------------|-------|
| 41 | AUTH-01, AUTH-02, AUTH-03, AUTH-04 | 4 |
| 42 | ITEM-01, ITEM-02, ITEM-03, ITEM-04, ITEM-05, ITEM-06, ITEM-07, ITEM-08, ITEM-09, ITEM-10, ITEM-11, ITEM-12, ITEM-13 | 13 |
| 43 | ITEMS-01, ITEMS-02, ITEMS-03, ITEMS-04, ITEMS-05, ITEMS-06, ITEMS-07, ITEMS-08, ITEMS-09, ITEMS-10 | 10 |
| 44 | LOC-01, LOC-02, LOC-03, TMPL-01, TMPL-02, TMPL-03 | 6 |
| 45 | RPT-01, RPT-02, RPT-03, RPT-04, SHARE-01, SHARE-02 | 6 |
| 46 | SET-01, SET-02, SET-03, ACCT-01, ACCT-02, ACCT-03 | 6 |
| 47 | ADMIN-01, ADMIN-02, NOTIF-01, NOTIF-02 | 4 |
| 48 | CAL-01, MAINT-01, ANA-01 | 3 |

---

*Roadmap created: 2026-05-08*
*Last updated: 2026-05-20 — v3.0 roadmap added (Phases 41-48)*
