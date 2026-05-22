# Roadmap: Hoomi Flutter App

**Created:** 2026-05-08
**Source:** `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`

## Milestones

- [x] **v1.0 MVP** — Phases 1-31 (shipped 2026-05-17)
- [x] **v2.0 UI Redesign** — Phases 33-40 (shipped 2026-05-20)
- [x] **v3.0 Complete Web Frontend Parity** — Phases 41-48 (shipped 2026-05-21) — [archive](.planning/milestones/v3.0-ROADMAP.md)
- [x] **v4.0 Pantry Module** — Phases 49-61 (shipped 2026-05-21)
- [ ] **v5.0 Extended Modules** — Phases 62-65 (planned)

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

> ✅ **v3.0 Complete** (2026-05-21) — 8 phases, 37 plans, 51/52 requirements satisfied. [Full archive](.planning/milestones/v3.0-ROADMAP.md)

### v4.0 Pantry Module (Phases 49-61)

- [x] **Phase 49: Shared Pantry Infrastructure** — Enums, API paths, WsEvent extensions, route constants, base l10n keys
- [x] **Phase 50: Food Models** — All Freezed data models for Food domain (categories, items, batches, audit, barcode, warnings, stats)
- [x] **Phase 51: Food Repository + Controllers** — FoodRepository (17 API calls), list/detail/categories controllers
- [x] **Phase 52: Food UI Screens** — Food dashboard, items list, create, detail, categories + router wiring
- [x] **Phase 53: Supplies Models + Data** — Supplies models, repository (12 endpoints), controllers (mirrors Food, simpler)
- [x] **Phase 54: Supplies UI Screens** — Supplies list, detail, categories + shared batch widgets with Food
- [x] **Phase 55: Shopping Models** — Freezed models for stores, lists, items, analytics, SSE events
- [x] **Phase 56: Shopping Data + SSE** — ShoppingRepository (22 endpoints), analytics, first SSE integration in app
- [x] **Phase 57: Shopping UI Screens** — Lists, detail with real-time, trip mode, analytics, stores
- [x] **Phase 58: Recipe Models** — Freezed models for recipes, ingredients, steps, photos, tags, meal plans
- [x] **Phase 59: Recipe Data + Controllers** — RecipesRepository (27 endpoints), MealPlanRepository, all controllers
- [x] **Phase 60: Recipe UI Screens** — Recipes list, detail, create/import, tags, meal plan calendar
- [x] **Phase 61: Cross-Domain Integration** — Dashboard widgets, cross-domain search, WebSocket invalidation, deep links, premium gate

### v5.0 Extended Modules (Phases 62-65)

- [ ] **Phase 62: 3D Printing Models & Data** — API paths, Freezed models (Filament/Spool/PrintJob + analytics DTOs), repository (22 endpoints), 5 controllers, route wiring
- [ ] **Phase 63: 3D Printing UI Screens** — Dashboard (5 KPI cards + 3 charts), spool create/detail, materials library, 12 widgets, dashboard integration
- [x] **Phase 64: Subscription Tracker Models & Data** — API paths, Freezed models (TrackedSubscription + stats DTOs), repository (13 endpoints), 3 controllers, route wiring — completed 2026-05-22
- [x] **Phase 65: Subscription Tracker UI Screens** — Overview dashboard, list/filter, create/edit, detail with lifecycle actions, expenses history, 6 widgets, dashboard integration (completed 2026-05-22)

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

### Phase 49: Shared Pantry Infrastructure

**Goal:** Common enums, API path constants, WebSocket event variants, route constants, and base localization keys are defined and shared across all 4 pantry domains.
**Depends on:** v3.0 complete (Phase 48)
**Requirements:** PINF-01, PINF-02
**Success Criteria:**

  1. `PantryUnit` enum covers all 21 unit types from backend; `MealSlot`, `ShoppingListStatus`, `RecipeReadinessStatus` enums match backend values
  2. API path constants for all 78 pantry endpoints are defined and grouped by domain
  3. WebSocket `WsEvent` has variants for `foodMutated`, `suppliesMutated`, `shoppingMutated`, `recipeMutated`
  4. GoRouter sub-route constants registered for all pantry detail/create/category screens
  5. Base l10n keys for all 4 domains added to both `app_en.arb` and `app_ar.arb`

**Plans:** 2 plans
Plans:

- [x] 49-01-PLAN.md — Create pantry_enums.dart and pantry_api_paths.dart
- [x] 49-02-PLAN.md — Extend WsEvent, add pantry GoRoutes, add l10n keys

**UI hint**: no

### Phase 50: Food Models

**Goal:** All Freezed data models for the Food domain are defined, generated, and match backend DTO shapes.
**Depends on:** Phase 49
**Requirements:** (supports FOOD-01–FOOD-10)
**Success Criteria:**

  1. `FoodItemOut` model has computed `quantity`/`expiryDate`/`price` fields matching batch-aggregated backend shape
  2. All `*Create`, `*Update`, `*Out`, `*Query` models for categories, items, batches, audit log, barcode, warnings, stats, price history are defined
  3. `build_runner` generates `.freezed.dart` and `.g.dart` without errors

**Plans:** 2 plans
Plans:

- [ ] 50-01-PLAN.md — Define all Food domain Freezed models in food_models.dart
- [ ] 50-02-PLAN.md — Run build_runner to generate .freezed.dart and .g.dart

**UI hint**: no

### Phase 51: Food Repository + Controllers

**Goal:** Full data layer for Food domain — repository wrapping 17 API endpoints, list/detail/categories controllers with pagination and filters.
**Depends on:** Phase 50
**Requirements:** (supports FOOD-01–FOOD-10)
**Success Criteria:**

  1. `FoodRepository` implements all 17 Food API calls using `_guard()` pattern
  2. `FoodController` supports paginated list with category/location/status filters, pull-to-refresh, and infinite scroll
  3. `FoodDetailController` manages single-item detail state including batch CRUD and consume actions
  4. `FoodCategoriesController` handles category list with CRUD
  5. All providers are wired and flutter analyze passes

**Plans:** 4 plans
Plans:

- [ ] 51-01-PLAN.md — FoodRepository: all 17 Food API methods with _guard() + PantryApiPaths constants
- [ ] 51-02-PLAN.md — FoodController: StateNotifier list with FoodItemQuery, pagination, infinite scroll, pull-to-refresh
- [ ] 51-03-PLAN.md — FoodDetailController: .family detail controller with batch CRUD + consume + re-fetch
- [ ] 51-04-PLAN.md — FoodCategoriesController: category list + CRUD + full dart analyze verification

**UI hint**: no

### Phase 52: Food UI Screens

**Goal:** All 5 Food pages (dashboard, items list, create, detail, categories) and ~12 widgets are implemented; `/pantry` placeholder replaced with real Food dashboard.
**Depends on:** Phase 51
**Requirements:** FOOD-01, FOOD-02, FOOD-03, FOOD-04, FOOD-05, FOOD-06, FOOD-07, FOOD-08, FOOD-09, FOOD-10
**Success Criteria:**

  1. Food dashboard shows stats grid (total, expiring, value, health), expiry alerts, and recent items
  2. Food items screen paginates with filters; infinite scroll and pull-to-refresh work
  3. Create form handles all fields including first batch, category picker, barcode scanner
  4. Detail screen shows aggregated data, batch list, consume/mark-consumed actions, warnings, price history
  5. Categories screen supports inline CRUD; `/pantry` route loads FoodDashboardScreen

**Plans:** 6 plans
Plans:

- [ ] 52-01-PLAN.md — L10n keys, foodStatsProvider, FoodController.createItem() (Wave 0)
- [ ] 52-02-PLAN.md — Display widgets: FoodItemCard, FoodStatsGrid, FoodWarningBanner, FoodExpiryAlertRow, FoodBarcodeField, FoodBarcodeScanScreen
- [ ] 52-03-PLAN.md — Interactive widgets: FoodFilterSheet, FoodConsumeSheet, FoodCategoryPickerSheet, FoodBatchRow, FoodCategoryRow, FoodPriceHistorySection, FoodRecentItemsSection
- [ ] 52-04-PLAN.md — FoodDashboardScreen + FoodItemsListScreen
- [ ] 52-05-PLAN.md — FoodItemCreateScreen + FoodItemDetailScreen + FoodCategoriesScreen
- [ ] 52-06-PLAN.md — Router wiring: replace all food placeholders, add barcode-scan route

**UI hint**: yes

### Phase 53: Supplies Models + Data

**Goal:** Supplies domain models, repository (12 endpoints), and controllers — mirrors Food structure, simpler (no consume/audit/warnings/barcode).
**Depends on:** Phase 49
**Requirements:** (supports SUPP-01–SUPP-04)
**Success Criteria:**

  1. Freezed models for supplies categories, items, batches, and queries are defined and generated
  2. `SuppliesRepository` implements all 12 API calls including restock
  3. Controllers for list, detail, and categories are wired with providers

**Plans:** 5 plans
Plans:

- [ ] 59-01-PLAN.md — RecipesRepository (all 27 recipe API methods + provider)
- [ ] 59-02-PLAN.md — MealPlanRepository (meal plans + entries CRUD + shopping list + nutrition)
- [ ] 59-03-PLAN.md — RecipeListController + RecipeTagsController
- [ ] 59-04-PLAN.md — RecipeDetailController + MealPlanCalendarController
- [ ] 59-05-PLAN.md — WebSocket recipeMutated wiring + flutter analyze sweep

**UI hint**: no

### Phase 54: Supplies UI Screens

**Goal:** All 3 Supplies pages (list, detail, categories) implemented; shared batch widgets extracted from Food for reuse.
**Depends on:** Phase 53, Phase 52
**Requirements:** SUPP-01, SUPP-02, SUPP-03, SUPP-04
**Success Criteria:**

  1. Supplies list paginates with category filters and restock action
  2. Supplies detail shows batches with restock and edit
  3. `PantryBatchCard` / `PantryBatchFormSheet` shared between Food and Supplies
  4. Categories screen supports CRUD

**Plans:** 4 plans
Plans:

- [x] 54-01-PLAN.md — Shared pantry batch widgets + l10n keys
- [x] 54-02-PLAN.md — Supplies list screen + list widgets
- [x] 54-03-PLAN.md — Supplies detail + create screens
- [x] 54-04-PLAN.md — Categories screen + router wiring

**UI hint**: yes

### Phase 55: Shopping Models

**Goal:** All Freezed models for Shopping domain including stores, lists, items, analytics, and SSE event types.
**Depends on:** Phase 49
**Requirements:** (supports SHOP-01–SHOP-09)
**Success Criteria:**

  1. Models for stores, lists (with status/budget/template), items (with food/supplies linking), and queries are defined
  2. Analytics models cover spending, frequency, and seasonal data shapes
  3. SSE event model defined for real-time list updates

**Plans:** 2 plans
Plans:

- [ ] 55-01-PLAN.md — Add ShoppingItemStatus + ShoppingSSEEventType enums to pantry_enums.dart; scaffold lib/features/shopping/ dirs
- [ ] 55-02-PLAN.md — Create shopping_models.dart with all 26 Freezed classes + run build_runner

**UI hint**: no

### Phase 56: Shopping Data + SSE

**Goal:** Full data layer for Shopping (22 endpoints) plus first SSE real-time integration in the Flutter app.
**Depends on:** Phase 55
**Requirements:** (supports SHOP-01–SHOP-09)
**Success Criteria:**

  1. `ShoppingRepository` implements all 22 API calls including templates and item photos
  2. `ShoppingAnalyticsRepository` implements spending, frequency, seasonal endpoints
  3. `ShoppingSSEService` provides `Stream<ShoppingSSEEvent>` per list with auto-reconnect
  4. Controllers for lists, detail (with SSE), and stores are wired

**Plans:** 5 plans
Plans:

- [ ] 56-01-PLAN.md — ShoppingRepository (27 methods, 7 sections, all shopping REST endpoints)
- [ ] 56-02-PLAN.md — ShoppingAnalyticsRepository + ShoppingSSEService with Riverpod family providers
- [ ] 56-03-PLAN.md — ShoppingListsController (paginated list + CRUD + createFromTemplate)
- [ ] 56-04-PLAN.md — ShoppingDetailController (single list + item mutations + SSE subscription)
- [ ] 56-05-PLAN.md — ShoppingStoresController (stores + aisles CRUD) + wsEventListenerProvider shoppingMutated wiring

**UI hint**: no

### Phase 57: Shopping UI Screens

**Goal:** All 5 Shopping pages (lists, detail, trip, analytics, stores) and ~16 widgets with real-time SSE updates.
**Depends on:** Phase 56, Phase 52, Phase 54
**Requirements:** SHOP-01, SHOP-02, SHOP-03, SHOP-04, SHOP-05, SHOP-06, SHOP-07, SHOP-08, SHOP-09
**Success Criteria:**

  1. Lists screen shows active/completed/archived tabs with template section
  2. Detail screen renders items checklist with SSE real-time updates; toggle, add, complete flow work
  3. Trip screen groups items by aisle for store-optimized shopping
  4. Analytics screen shows spending charts, frequency table, seasonal suggestions
  5. Stores screen supports CRUD with aisle management; `/shopping` route loads ShoppingListsScreen

**Plans:** 6 plans
Plans:

- [ ] 57-01-PLAN.md — ShoppingAnalyticsController + ShoppingListsScreen + ShoppingTemplatesScreen
- [ ] 57-02-PLAN.md — ShoppingListDetailScreen + item widgets + ShoppingCompleteSheet + ShoppingAddItemSheet
- [ ] 57-03-PLAN.md — ShoppingTripScreen + ShoppingTripItemRow + ShoppingStorePicker
- [ ] 57-04-PLAN.md — ShoppingAnalyticsScreen + analytics chart widgets
- [ ] 57-05-PLAN.md — ShoppingStoresScreen + ShoppingStoreDetailScreen + store widgets
- [ ] 57-06-PLAN.md — Router wiring (replace all 9 /shopping/* placeholders)

**UI hint**: yes

### Phase 58: Recipe Models

**Goal:** All Freezed models for Recipes and Meal Plans.
**Depends on:** Phase 49
**Requirements:** (supports RECP-01–RECP-09, MEAL-01–MEAL-02)
**Success Criteria:**

  1. `RecipeOut` includes full nested structure (ingredients, steps, photos, tags, readiness, related recipes)
  2. Ingredient models include availability status and food/supplies item links
  3. Meal plan models with date, slot, and recipe reference are defined
  4. Import/scrape request/response models match backend shapes

**Plans:** 1 plan
Plans:

- [x] 58-01-PLAN.md — Fix pantry_enums bug + author all 27 recipe/meal-plan Freezed models + build_runner

**UI hint**: no

### Phase 59: Recipe Data + Controllers

**Goal:** Full data layer for Recipes (27 endpoints) and Meal Plans (3 endpoints).
**Depends on:** Phase 58
**Requirements:** (supports RECP-01–RECP-09, MEAL-01–MEAL-02)
**Success Criteria:**

  1. `RecipesRepository` implements all 27 API calls (CRUD, import, scrape, ingredients, steps, photos, tags, links, favorite, add-to-list)
  2. `MealPlanRepository` implements CRUD endpoints
  3. Controllers for recipe list, detail, tags, and meal plan calendar are wired

**Plans:** 5 plans
Plans:

- [ ] 59-01-PLAN.md — RecipesRepository (all 27 recipe API methods + provider)
- [ ] 59-02-PLAN.md — MealPlanRepository (meal plans + entries CRUD + shopping list + nutrition)
- [ ] 59-03-PLAN.md — RecipeListController + RecipeTagsController
- [ ] 59-04-PLAN.md — RecipeDetailController + MealPlanCalendarController
- [ ] 59-05-PLAN.md — WebSocket recipeMutated wiring + flutter analyze sweep

**UI hint**: no

### Phase 60: Recipe UI Screens

**Goal:** All 5 Recipe pages (list, detail, create/import, tags, meal plan) and ~12 widgets.
**Depends on:** Phase 59, Phase 52, Phase 54, Phase 57
**Requirements:** RECP-01, RECP-02, RECP-03, RECP-04, RECP-05, RECP-06, RECP-07, RECP-08, RECP-09, MEAL-01, MEAL-02
**Success Criteria:**

  1. Recipes screen shows grid/list with search, filters, and readiness badges
  2. Detail screen shows cover, metadata, ingredients with availability, steps, gallery, tags, related
  3. Create screen supports manual entry and URL import with scrape preview
  4. Tags screen has CRUD; meal plan shows calendar with slot assignment
  5. `/recipes` route loads RecipesScreen

**Plans:** 6 plans
Plans:

- [ ] 60-01-PLAN.md — Display widget library (RecipeCard, ReadinessBadge, FilterSheet, IngredientRow, StepRow, GalleryStrip, TagChip, TagRow)
- [ ] 60-02-PLAN.md — Interactive widgets (RecipeAddToListSheet, RecipeCreateForm, RecipeScrapePreview, MealPlanDaySheet)
- [ ] 60-03-PLAN.md — RecipesScreen + RecipeDetailScreen
- [ ] 60-04-PLAN.md — RecipeCreateScreen + RecipeTagsScreen
- [ ] 60-05-PLAN.md — MealPlanCalendarScreen
- [ ] 60-06-PLAN.md — Router wiring + flutter analyze sweep

**UI hint**: yes

### Phase 61: Cross-Domain Integration

**Goal:** Dashboard widgets, cross-domain search, WebSocket invalidation, deep links, and premium gate all verified working end-to-end.
**Depends on:** Phases 52, 54, 57, 60
**Requirements:** PINT-01, PINT-02, PINT-03
**Success Criteria:**

  1. Dashboard food expiry widget shows expiring-soon count with item previews
  2. Dashboard shopping list widget shows active list progress
  3. Cross-domain search returns unified results from food, supplies, recipes, shopping
  4. WebSocket events invalidate correct controllers (food mutation refreshes recipe readiness)
  5. All pantry deep links work (/pantry, /shopping, /recipes, and sub-routes)
  6. Premium gate blocks free users from pantry modules

**Plans:** 3 plans
Plans:

- [ ] 61-01-PLAN.md — WebSocket invalidation (food/supplies/recipe handlers) + premium gate router redirects
- [ ] 61-02-PLAN.md — Dashboard Pantry Snapshot widgets (PantryExpiryWidget + ActiveShoppingListWidget)
- [ ] 61-03-PLAN.md — Cross-domain search extension (GlobalSearchOverlay parallel pantry searches)

**UI hint**: yes

### Phase 62: 3D Printing Models & Data

**Goal:** Complete data layer for 3D Printing module — API paths, Freezed models, repository, controllers, and route wiring. No UI.
**Depends on:** Nothing (independent of v4.0)
**Requirements:** PRNT-01, PRNT-02, PRNT-03, PRNT-04
**Success Criteria:**

  1. `printing_models.dart` defines all Freezed models (Filament, Spool, PrintJob + analytics DTOs) with correct JSON serialization matching Go backend
  2. `printing_repository.dart` provides typed methods for all 22+ printing API endpoints with `_guard()` error handling
  3. 5 Riverpod controllers (spools list, spool detail, filaments, analytics, stats provider) compile and manage state correctly
  4. GoRouter routes registered for `/3d-printing` with nested routes and premium subscription gate
  5. `flutter analyze` reports 0 errors after `build_runner`

**Plans:** TBD
**UI hint**: no

### Phase 63: 3D Printing UI Screens

**Goal:** All 4 printing screens functional with charts, forms, and dashboard widget.
**Depends on:** Phase 62
**Requirements:** PRNT-05, PRNT-06, PRNT-07
**Success Criteria:**

  1. Dashboard screen shows 5 KPI stat cards, consumption chart, spend chart, material donut, spool list, and low stock alerts
  2. Create screen form submits valid spools with material selector, weight, price, and location
  3. Detail screen shows spool info with weight gauge, edit fields, and print job CRUD
  4. Materials screen provides full CRUD for filament/resin definitions
  5. Dashboard integration widget shows top 4 active spools with weight gauges
  6. All screens navigable and `flutter analyze` reports 0 errors

**Plans:** 6 plans
Plans:

- [ ] 63-01-PLAN.md — L10n keys + PrintingWeightGauge + PrintingStatsGrid (PRNT-05)
- [ ] 63-02-PLAN.md — Chart widgets + spool/filament card widgets (PRNT-05, PRNT-07)
- [ ] 63-03-PLAN.md — Modal sheets + PrintingJobTile + FilamentFormDialog (PRNT-06, PRNT-07)
- [ ] 63-04-PLAN.md — PrintingDashboardScreen (PRNT-05)
- [ ] 63-05-PLAN.md — PrintingSpoolCreateScreen + PrintingSpoolDetailScreen (PRNT-06)
- [ ] 63-06-PLAN.md — PrintingMaterialsScreen + PrintingSpoolsWidget + dashboard integration (PRNT-07)

**UI hint**: yes

### Phase 64: Subscription Tracker Models & Data

**Goal:** Complete data layer for Subscription Tracker module — API paths, Freezed models, repository, controllers, and route wiring. No UI.
**Depends on:** Nothing (independent, runs parallel with Phase 62)
**Requirements:** SUBT-01, SUBT-02, SUBT-03, SUBT-04
**Success Criteria:**

  1. `subscription_tracker_models.dart` defines all Freezed models (TrackedSubscription + stats DTOs) with correct JSON serialization
  2. `subscription_tracker_repository.dart` provides typed methods for all 13+ endpoints including lifecycle actions
  3. 3 Riverpod controllers (list, detail with lifecycle, stats providers) compile and manage state correctly
  4. GoRouter routes registered for `/subscription-tracker` with nested routes and premium gate
  5. Navigation destination updated from paywall to subscription tracker in module drawer
  6. `flutter analyze` reports 0 errors after `build_runner`

**Plans:** 3 plans
Plans:

- [x] 64-01-PLAN.md — API paths + Freezed models (TrackedSubscription + stats DTOs) + codegen
- [x] 64-02-PLAN.md — Repository (13 endpoints) + list/detail controllers + stats providers
- [x] 64-03-PLAN.md — GoRouter route wiring + navigation destination + l10n keys

**UI hint**: no

### Phase 65: Subscription Tracker UI Screens

**Goal:** All 5 tracker screens functional with lifecycle management and dashboard widget.
**Depends on:** Phase 64
**Requirements:** SUBT-05, SUBT-06, SUBT-07
**Success Criteria:**

  1. Dashboard screen shows 4 stat cards, spend-by-category chart, multi-currency breakdown, upcoming renewals
  2. List screen provides searchable, filterable table with category and status chips
  3. Create/edit screen handles full subscription form with dynamic category creation and billing cycle selection
  4. Detail screen shows status banner with conditional lifecycle actions (pause/resume/cancel/reactivate)
  5. Expenses screen shows 12-month bar chart and subscriptions table with monthly amounts
  6. Dashboard integration widget shows monthly total with trend indicator
  7. All screens navigable and `flutter analyze` reports 0 errors

**Plans:** 8/8 plans complete
Plans:
**Wave 1**

- [x] 65-01-PLAN.md — L10n keys audit + route gap fix (AppRoutes.subscriptionTrackerEdit + :id/edit GoRoute)

**Wave 2** *(blocked on Wave 1 completion)*

- [x] 65-02-PLAN.md — CategoryBadge + BillingCycleBadge + SubscriptionTrackerStatsGrid + SpendBreakdownChart widgets
- [x] 65-03-PLAN.md — MonthlyExpenseChart (fl_chart BarChart) + SubscriptionCard widgets

**Wave 3** *(blocked on Wave 2 completion)*

- [x] 65-04-PLAN.md — PauseSubscriptionSheet + SubscriptionTrackerDashboardScreen
- [x] 65-05-PLAN.md — SubscriptionTrackerListScreen + SubscriptionTrackerExpensesScreen

**Wave 4** *(blocked on Wave 3 completion)*

- [x] 65-06-PLAN.md — SubscriptionTrackerCreateScreen (create + edit, D-06)
- [x] 65-07-PLAN.md — SubscriptionTrackerDetailScreen (status banner + lifecycle actions, D-02/D-03)

**Wave 5** *(blocked on Wave 4 completion)*

- [x] 65-08-PLAN.md — SubscriptionTrackerWidget + dashboard integration (D-05) + router wiring sweep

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

v3.0 Complete (Phase 48)
  └── Phase 49: Shared Pantry Infrastructure
        ├── Phase 50 → 51 → 52: Food (Models → Data → UI)
        ├── Phase 53 → 54: Supplies (Data → UI)
        ├── Phase 55 → 56 → 57: Shopping (Models → Data+SSE → UI)
        ├── Phase 58 → 59 → 60: Recipes (Models → Data → UI)
        └── All → Phase 61: Cross-Domain Integration

v4.0 Complete (Phase 61)
  ├── Phase 62 → Phase 63: 3D Printing (Data → UI)
  └── Phase 64 → Phase 65: Subscription Tracker (Data → UI)
  (Phase 62 ∥ Phase 64, Phase 63 ∥ Phase 65)
```

Phases 42-48 are mostly independent and can execute in parallel after Phase 41 completes. Phase 41 is foundational because auth forms and flows underpin all other screens.
Phases 62+64 (data layers) run in parallel. Phases 63+65 (UI layers) run in parallel after their respective data phases.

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

### v3.0 Progress (Complete — shipped 2026-05-21)

All 8 phases complete. 51/52 requirements satisfied. Archive: `.planning/milestones/v3.0-ROADMAP.md`

---

### v5.0 Progress

| Phase | Plans Complete | Status | Completed |
|-------|----------------|--------|-----------|
| 62. 3D Printing Models & Data | 3/3 | Complete | 2026-05-22 |
| 63. 3D Printing UI Screens | 5/5 | Complete | 2026-05-22 |
| 64. Subscription Tracker Models & Data | 3/3 | Complete | 2026-05-22 |
| 65. Subscription Tracker UI Screens | 8/8 | Complete   | 2026-05-22 |

### v4.0 Progress

| Phase | Plans Complete | Status | Completed |
|-------|----------------|--------|-----------|
| 49. Shared Pantry Infrastructure | 2/2 | Complete | 2026-05-21 |
| 50. Food Models | 2/2 | Complete | 2026-05-21 |
| 51. Food Repository + Controllers | 4/4 | Complete | 2026-05-21 |
| 52. Food UI Screens | 6/6 | Complete | 2026-05-21 |
| 53. Supplies Models + Data | 2/2 | Complete | 2026-05-21 |
| 54. Supplies UI Screens | 4/4 | Complete | 2026-05-21 |
| 55. Shopping Models | 2/2 | Complete | 2026-05-21 |
| 56. Shopping Data + SSE | 5/5 | Complete | 2026-05-21 |
| 57. Shopping UI Screens | 6/6 | Complete | 2026-05-21 |
| 58. Recipe Models | 1/1 | Complete | 2026-05-21 |
| 59. Recipe Data + Controllers | 5/5 | Complete | 2026-05-21 |
| 60. Recipe UI Screens | 6/6 | Complete | 2026-05-21 |
| 61. Cross-Domain Integration | 3/3 | Complete | 2026-05-21 |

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

## Coverage: v4.0 Requirements

**Total:** 38 requirements mapped to 13 phases — 0 unmapped

| Phase | Requirements | Count |
|-------|-------------|-------|
| 49 | PINF-01, PINF-02 | 2 |
| 50-52 | FOOD-01, FOOD-02, FOOD-03, FOOD-04, FOOD-05, FOOD-06, FOOD-07, FOOD-08, FOOD-09, FOOD-10 | 10 |
| 53-54 | SUPP-01, SUPP-02, SUPP-03, SUPP-04 | 4 |
| 55-57 | SHOP-01, SHOP-02, SHOP-03, SHOP-04, SHOP-05, SHOP-06, SHOP-07, SHOP-08, SHOP-09 | 9 |
| 58-60 | RECP-01, RECP-02, RECP-03, RECP-04, RECP-05, RECP-06, RECP-07, RECP-08, RECP-09, MEAL-01, MEAL-02 | 11 |
| 61 | PINT-01, PINT-02, PINT-03 | 3 |

---

## Coverage: v5.0 Requirements

**Total:** 14 requirements mapped to 4 phases — 0 unmapped

| Phase | Requirements | Count |
|-------|-------------|-------|
| 62 | PRNT-01, PRNT-02, PRNT-03, PRNT-04 | 4 |
| 63 | PRNT-05, PRNT-06, PRNT-07 | 3 |
| 64 | SUBT-01, SUBT-02, SUBT-03, SUBT-04 | 4 |
| 65 | SUBT-05, SUBT-06, SUBT-07 | 3 |

---

*Roadmap created: 2026-05-08*
*Last updated: 2026-05-22 — Phase 64 complete*
