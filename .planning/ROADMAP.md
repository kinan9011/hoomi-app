# Roadmap: Hoomi Flutter App

**Created:** 2026-05-08
**Source:** `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`

## Milestones

- [x] **v1.0 MVP** — Phases 1-31 (shipped 2026-05-17)
- [ ] **v2.0 UI Redesign** — Phases 33-40 (in progress)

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

### v2.0 UI Redesign (Phases 33-40)

- [ ] **Phase 33: Design System v2** — Token architecture, multi-accent palettes, typography, density, shadows, card style
- [ ] **Phase 34: Shell & Navigation** — More menu screen, raised-FAB scan tab, Home rename, bgRaised bottom bar, Appearance screen
- [ ] **Phase 35: New & Missing Screens** — Splash, Onboarding (3-step), NoCollections, LocationDetail, TagDetail, ConfirmDeleteSheet
- [ ] **Phase 36: Auth UI Restyling** — AuthFormShell v2, Login, Register, 2FA/ForgotPassword/Blocked, PaywallScreen
- [ ] **Phase 37: Dashboard & Items Restyling** — Bento-grid dashboard, Items list/card/detail/edit, Activity and Lending standalone screens
- [ ] **Phase 38: Organize & Workflows Restyling** — Locations tree, Templates grid, Calendar, Maintenance, Reports
- [ ] **Phase 39: Settings & Profile Restyling** — More menu tiles, Home Settings hub, People & Roles tabs, Profile, Security
- [ ] **Phase 40: Sheets, Modals & Polish** — Scanner overlay, Quick-create sheet, Lend/Invite sheets, Notifications, Global search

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
- [ ] 33-01-PLAN.md — Add Env keys, rewrite HoomiShadows mode-aware, rewrite HoomiDensityTokens v2
- [ ] 33-02-PLAN.md — Rewrite HoomiColors v2 with oklchToColor + HoomiAccentPalette enum
- [ ] 33-03-PLAN.md — Expand HoomiTypography semantic fields + create AppearanceNotifier
- [ ] 33-04-PLAN.md — Migrate HoomiCard to ConsumerWidget with v2 tokens and density padding
- [ ] 33-05-PLAN.md — Replace AppTheme static getters with buildTheme(), wire app.dart, fix theme_selector_tile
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
**Plans:** 5 plans
Plans:
- [ ] 33-01-PLAN.md — Add Env keys, rewrite HoomiShadows mode-aware, rewrite HoomiDensityTokens v2
- [ ] 33-02-PLAN.md — Rewrite HoomiColors v2 with oklchToColor + HoomiAccentPalette enum
- [ ] 33-03-PLAN.md — Expand HoomiTypography semantic fields + create AppearanceNotifier
- [ ] 33-04-PLAN.md — Migrate HoomiCard to ConsumerWidget with v2 tokens and density padding
- [ ] 33-05-PLAN.md — Replace AppTheme static getters with buildTheme(), wire app.dart, fix theme_selector_tile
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
  5. Tapping a tag opens TagDetail showing tag name, color swatch, item count, and a paginated item list
  6. Destructive actions throughout the app use ConfirmDeleteSheet (icon + title + description + destructive action callback) instead of ad-hoc AlertDialogs
**Plans:** 5 plans
Plans:
- [ ] 33-01-PLAN.md — Add Env keys, rewrite HoomiShadows mode-aware, rewrite HoomiDensityTokens v2
- [ ] 33-02-PLAN.md — Rewrite HoomiColors v2 with oklchToColor + HoomiAccentPalette enum
- [ ] 33-03-PLAN.md — Expand HoomiTypography semantic fields + create AppearanceNotifier
- [ ] 33-04-PLAN.md — Migrate HoomiCard to ConsumerWidget with v2 tokens and density padding
- [ ] 33-05-PLAN.md — Replace AppTheme static getters with buildTheme(), wire app.dart, fix theme_selector_tile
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
- [ ] 33-01-PLAN.md — Add Env keys, rewrite HoomiShadows mode-aware, rewrite HoomiDensityTokens v2
- [ ] 33-02-PLAN.md — Rewrite HoomiColors v2 with oklchToColor + HoomiAccentPalette enum
- [ ] 33-03-PLAN.md — Expand HoomiTypography semantic fields + create AppearanceNotifier
- [ ] 33-04-PLAN.md — Migrate HoomiCard to ConsumerWidget with v2 tokens and density padding
- [ ] 33-05-PLAN.md — Replace AppTheme static getters with buildTheme(), wire app.dart, fix theme_selector_tile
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
- [ ] 33-01-PLAN.md — Add Env keys, rewrite HoomiShadows mode-aware, rewrite HoomiDensityTokens v2
- [ ] 33-02-PLAN.md — Rewrite HoomiColors v2 with oklchToColor + HoomiAccentPalette enum
- [ ] 33-03-PLAN.md — Expand HoomiTypography semantic fields + create AppearanceNotifier
- [ ] 33-04-PLAN.md — Migrate HoomiCard to ConsumerWidget with v2 tokens and density padding
- [ ] 33-05-PLAN.md — Replace AppTheme static getters with buildTheme(), wire app.dart, fix theme_selector_tile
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
**Plans:** 5 plans
Plans:
- [ ] 33-01-PLAN.md — Add Env keys, rewrite HoomiShadows mode-aware, rewrite HoomiDensityTokens v2
- [ ] 33-02-PLAN.md — Rewrite HoomiColors v2 with oklchToColor + HoomiAccentPalette enum
- [ ] 33-03-PLAN.md — Expand HoomiTypography semantic fields + create AppearanceNotifier
- [ ] 33-04-PLAN.md — Migrate HoomiCard to ConsumerWidget with v2 tokens and density padding
- [ ] 33-05-PLAN.md — Replace AppTheme static getters with buildTheme(), wire app.dart, fix theme_selector_tile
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
**Plans:** 5 plans
Plans:
- [ ] 33-01-PLAN.md — Add Env keys, rewrite HoomiShadows mode-aware, rewrite HoomiDensityTokens v2
- [ ] 33-02-PLAN.md — Rewrite HoomiColors v2 with oklchToColor + HoomiAccentPalette enum
- [ ] 33-03-PLAN.md — Expand HoomiTypography semantic fields + create AppearanceNotifier
- [ ] 33-04-PLAN.md — Migrate HoomiCard to ConsumerWidget with v2 tokens and density padding
- [ ] 33-05-PLAN.md — Replace AppTheme static getters with buildTheme(), wire app.dart, fix theme_selector_tile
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
- [ ] 33-01-PLAN.md — Add Env keys, rewrite HoomiShadows mode-aware, rewrite HoomiDensityTokens v2
- [ ] 33-02-PLAN.md — Rewrite HoomiColors v2 with oklchToColor + HoomiAccentPalette enum
- [ ] 33-03-PLAN.md — Expand HoomiTypography semantic fields + create AppearanceNotifier
- [ ] 33-04-PLAN.md — Migrate HoomiCard to ConsumerWidget with v2 tokens and density padding
- [ ] 33-05-PLAN.md — Replace AppTheme static getters with buildTheme(), wire app.dart, fix theme_selector_tile
**UI hint**: yes

---

## Dependency Graph

```
Phase 33 (Design System v2)
  └── Phase 34 (Shell & Navigation)
        ├── Phase 35 (New & Missing Screens)
        ├── Phase 36 (Auth UI Restyling)
        ├── Phase 37 (Dashboard & Items Restyling) ───┐
        ├── Phase 38 (Organize & Workflows Restyling) ─┤
        └── Phase 39 (Settings & Profile Restyling) ───┤
                                                       └── Phase 40 (Sheets, Modals & Polish)
```

Phases 37 and 38 can execute in parallel after Phase 34 completes. Phase 40 is the convergence phase and depends on 37, 38, and 39.

---

## Progress

| Milestone | Phases | Plans | Status | Shipped |
|-----------|--------|-------|--------|---------|
| v1.0 MVP | 31 | 186 | Complete | 2026-05-17 |
| Post-v1.0 QA | 1 | 9 | Complete | 2026-05-18 |
| v2.0 UI Redesign | 8 | TBD | In progress | - |

| Phase | Plans Complete | Status | Completed |
|-------|----------------|--------|-----------|
| 33. Design System v2 | 0/5 | Not started | - |
| 34. Shell & Navigation | 0/? | Not started | - |
| 35. New & Missing Screens | 0/? | Not started | - |
| 36. Auth UI Restyling | 0/? | Not started | - |
| 37. Dashboard & Items Restyling | 0/? | Not started | - |
| 38. Organize & Workflows Restyling | 0/? | Not started | - |
| 39. Settings & Profile Restyling | 0/? | Not started | - |
| 40. Sheets, Modals & Polish | 0/? | Not started | - |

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

---

*Roadmap created: 2026-05-08*
*Last updated: 2026-05-18 — v2.0 UI Redesign phases added (Phases 33-40)*
