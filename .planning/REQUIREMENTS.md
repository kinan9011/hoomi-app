# Requirements: Hoomi Flutter App — v2.0 UI Redesign

**Defined:** 2026-05-18
**Core Value:** Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.

## v2.0 Requirements

Requirements derived from `docs/design/project/Hoomi Mobile App.html` (37-screen Claude Design prototype) and Phase 32 UI audit findings (146 gaps: 34 critical, 54 major, 58 minor).

### Design System (DSYS)

- [ ] **DSYS-01**: User can switch between 5 accent palettes (terracotta, forest, indigo, graphite, tan) from Appearance settings
- [ ] **DSYS-02**: App surfaces correct background layers (bg/bgRaised/surface/surfaceAlt) in all screens — page bg, sticky headers, cards, and alt surfaces are visually distinct
- [ ] **DSYS-03**: App applies updated typography — 28/w800 display titles, 16/w700 section titles, 13/w700 values, 12.5/regular labels, 11/w700 small labels (Plus Jakarta Sans)
- [ ] **DSYS-04**: App applies density-aware spacing via separate rowPad and cardPad tokens across all list items and cards for compact/comfortable/cozy presets
- [ ] **DSYS-05**: Cards render in flat/outlined/elevated style matching user's selected card style preference
- [ ] **DSYS-06**: Shadow tokens adapt to light/dark mode (darker alphas in light, near-invisible in dark)
- [ ] **DSYS-07**: inkMuted token renders at correct color for placeholder, disabled, and timestamp text (tertiary text tier)

### Navigation (NAV)

- [ ] **NAV-01**: Profile tab opens More menu screen listing profile, appearance, home settings, people & roles, security, about, and sign out
- [ ] **NAV-02**: Scan tab renders as a raised 56dp accent-colored FAB positioned above the bottom bar center, not as a flat tab item
- [ ] **NAV-03**: Dashboard tab is labeled "Home" with home icon
- [ ] **NAV-04**: Bottom bar container uses bgRaised token as background with hairlineSoft top border

### New Screens (SCR)

- [ ] **SCR-01**: Splash screen displays centered Hoomi logo on accent-colored background and auto-navigates to onboarding or login after 1.5s
- [ ] **SCR-02**: Onboarding carousel presents 3 steps (illustration, title, body, page indicator), with Skip and Next/Done actions; state persists so it does not replay after first completion
- [ ] **SCR-03**: No Collections screen shows an empty state with create-collection and join-collection CTAs when the authenticated user belongs to zero collections
- [ ] **SCR-04**: Location Detail screen displays location name, breadcrumb path, item count, child locations list, and floor plan link
- [ ] **SCR-05**: Tag Detail screen displays tag name, color swatch, item count, and a paginated list of items with that tag
- [ ] **SCR-06**: ConfirmDeleteSheet is a reusable bottom sheet widget accepting icon, title, description, and destructive action callback; replaces ad-hoc AlertDialogs throughout the app
- [ ] **SCR-07**: Appearance screen is a standalone screen (accessible from More menu) providing theme mode toggle, accent palette picker (5 options with preview), card style selector, density selector, and language picker

### Auth UI Restyling (AUTHU)

- [ ] **AUTHU-01**: Login screen uses new AuthFormShell v2 layout — HoomiMark logo, "Welcome back" heading at 28/w800, subtitle line, server URL + email + password fields with updated visual style, OIDC provider buttons
- [ ] **AUTHU-02**: Register screen matches prototype layout with updated field styling and HoomiMark header
- [ ] **AUTHU-03**: 2FA, Forgot Password, and Blocked screens are restyled with new AuthFormShell v2 (logo, heading, updated inputs)
- [ ] **AUTHU-04**: Plans/Pricing (PaywallScreen) tier cards match prototype visual style (rounded card, feature list, CTA button per tier)

### Dashboard (DASH)

- [ ] **DASH-01**: Home dashboard renders subscription-gated stat widgets in a bento grid layout (Value by Category, Value by Location, Maintenance Costs, Top Value Assets, Warranty Pulse, Upcoming Maintenance, Lent Items)
- [ ] **DASH-02**: Dashboard section headers use new SectionHeader component style (12.5/regular uppercase label + optional action link aligned right)
- [ ] **DASH-03**: Dashboard stat cards use large value (22/w800) + hint text (11/regular) layout matching the Stat component from prototype

### Inventory UI (INV)

- [ ] **INV-01**: Items list screen uses TopBar with large title variant (28/w800 "Items") and search field embedded in the top bar area below the title row
- [ ] **INV-02**: Item list cards match prototype — 60dp image thumbnail, title (16/w700), location chip, value badge aligned right
- [ ] **INV-03**: Item Detail screen uses image hero (full-width, ~220dp), detail rows with 30dp rounded icon container + 12.5/regular label + 13/w700 value, and attachment file cards
- [ ] **INV-04**: Item Edit screen form fields (input height, label style, section header) and section dividers match prototype styling
- [ ] **INV-05**: Item Activity is a standalone screen (not just a tab) reachable from Item Detail, showing a chronological event timeline with avatar, action description, and timestamp
- [ ] **INV-06**: Item Lending is a standalone screen (not just a tab) reachable from Item Detail, showing active and history lending cards with borrower name, date range, and return action

### Organize UI (ORG)

- [ ] **ORG-01**: Locations tree screen uses large-title TopBar and tree node cards showing location name, item count, and expand/collapse chevron with the new card style
- [ ] **ORG-02**: Templates grid cards match prototype — icon, template name (16/w700), field count, last-used timestamp
- [ ] **ORG-03**: Tag Detail screen (SCR-05) is reachable by tapping a tag in the locations/tags section

### Workflows UI (WORK)

- [ ] **WORK-01**: Calendar event cards match prototype — colored status dot, event title (16/w700), date/time meta, tappable to item detail
- [ ] **WORK-02**: Maintenance entry cards match prototype — status badge (scheduled/overdue/completed), item name, due date, quick-complete action button
- [ ] **WORK-03**: Reports screen cards match prototype — icon in accent-soft circle, title (16/w700), description (13/regular), primary action button

### Settings UI (SET)

- [ ] **SET-01**: More menu screen shows icon tiles for: Profile, Appearance, Home Settings, People & Roles, Security, About, Sign Out
- [ ] **SET-02**: Settings hub (Home Settings) screen uses section cards with SectionHeader separators and updated ListTile icon+label+chevron style
- [ ] **SET-03**: People & Roles screen unifies members list, roles management, and invitations into a single tabbed screen (3 tabs)
- [ ] **SET-04**: Profile screen matches prototype — circular avatar (80dp), name (20/w700), email (14/regular), tier badge chip, action tiles (Edit Profile, Change Password)
- [ ] **SET-05**: Security screen TOTP and WebAuthn sections use card layout matching prototype (icon header, description, action button)

### Modals & Overlays (MOD)

- [ ] **MOD-01**: Scanner overlay matches prototype — rounded accent-colored scan frame (200dp), torch toggle button, back button, dark semi-transparent background
- [ ] **MOD-02**: Quick create sheet matches prototype icon grid layout (3 columns: Item, Location, Tag) with accent icons and 13/w700 labels
- [ ] **MOD-03**: Lend item sheet and Invite member sheet form fields, spacing, and button styling match prototype
- [ ] **MOD-04**: Notifications screen uses card-based notification items (icon + title + body + timestamp) with swipe-to-dismiss
- [ ] **MOD-05**: Global search overlay matches prototype — recent search chips row, result tiles with 48dp image, title (16/w700), location (13/regular inkSoft)

## Future Requirements (v3.0+)

- Animated onboarding illustrations (lottie or Rive)
- Custom accent color picker (beyond the 5 presets)
- Per-screen density override
- Dark mode scheduled switching
- Floor plan visual redesign

## Out of Scope

| Feature | Reason |
|---------|--------|
| Backend API changes | v2.0 is UI-only; backend is unchanged |
| New feature development | v2.0 redesigns existing features; no new product capabilities |
| Web platform UI | Scope is mobile/desktop; web not in stated target |
| Admin panel restyling | Admin panel is low-use internal tooling; deferred to v3.0 |
| Animated illustrations | High complexity; onboarding uses static placeholders for v2.0 |

## Traceability

| Requirement | Phase | Status |
|-------------|-------|--------|
| DSYS-01 | Phase 33 | Pending |
| DSYS-02 | Phase 33 | Pending |
| DSYS-03 | Phase 33 | Pending |
| DSYS-04 | Phase 33 | Pending |
| DSYS-05 | Phase 33 | Pending |
| DSYS-06 | Phase 33 | Pending |
| DSYS-07 | Phase 33 | Pending |
| NAV-01 | Phase 34 | Pending |
| NAV-02 | Phase 34 | Pending |
| NAV-03 | Phase 34 | Pending |
| NAV-04 | Phase 34 | Pending |
| SCR-01 | Phase 35 | Pending |
| SCR-02 | Phase 35 | Pending |
| SCR-03 | Phase 35 | Pending |
| SCR-04 | Phase 35 | Pending |
| SCR-05 | Phase 35 | Pending |
| SCR-06 | Phase 35 | Pending |
| SCR-07 | Phase 34 | Pending |
| AUTHU-01 | Phase 36 | Pending |
| AUTHU-02 | Phase 36 | Pending |
| AUTHU-03 | Phase 36 | Pending |
| AUTHU-04 | Phase 36 | Pending |
| DASH-01 | Phase 37 | Pending |
| DASH-02 | Phase 37 | Pending |
| DASH-03 | Phase 37 | Pending |
| INV-01 | Phase 37 | Pending |
| INV-02 | Phase 37 | Pending |
| INV-03 | Phase 37 | Pending |
| INV-04 | Phase 37 | Pending |
| INV-05 | Phase 37 | Pending |
| INV-06 | Phase 37 | Pending |
| ORG-01 | Phase 38 | Pending |
| ORG-02 | Phase 38 | Pending |
| ORG-03 | Phase 38 | Pending |
| WORK-01 | Phase 38 | Pending |
| WORK-02 | Phase 38 | Pending |
| WORK-03 | Phase 38 | Pending |
| SET-01 | Phase 39 | Pending |
| SET-02 | Phase 39 | Pending |
| SET-03 | Phase 39 | Pending |
| SET-04 | Phase 39 | Pending |
| SET-05 | Phase 39 | Pending |
| MOD-01 | Phase 40 | Pending |
| MOD-02 | Phase 40 | Pending |
| MOD-03 | Phase 40 | Pending |
| MOD-04 | Phase 40 | Pending |
| MOD-05 | Phase 40 | Pending |

**Coverage:**
- v2.0 requirements: 47 total
- Mapped to phases: 47
- Unmapped: 0 ✓

---
*Requirements defined: 2026-05-18*
*Last updated: 2026-05-18 after initial definition*
