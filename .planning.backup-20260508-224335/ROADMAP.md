# Roadmap: Hoomi App v1.0

**Created:** 2026-04-16
**Milestone:** v1.0 — Full-featured Hoomi client with subscription & self-hosting support

## Phase Overview

| Phase | Name | Description | Requirements | Est. Effort |
|-------|------|-------------|-------------|-------------|
| 01 | Core Infrastructure | 3/5 | In Progress|  |
| 02 | Authentication | Login, register, secure token, 2FA, session management | AUTH-01–08 | Medium |
| 03 | Adaptive Shell | 2/3 | In Progress|  |
| 04 | Dashboard | 3/3 | Complete   | 2026-04-16 |
| 05 | Items List & Search | 2/2 | Complete   | 2026-04-16 |
| 06 | Item Detail & CRUD | Item detail view, create, edit, delete, photos, attachments | ITEM-05–13 | High |
| 07 | Locations & Tags | Tree view locations, tag management, filtering integration | LOC-01–06, TAG-01–04 | Medium |
| 08 | Maintenance & Lending | Maintenance schedules/history, lending/checkout flows | MAINT-01–05, LEND-01–04 | Medium |
| 09 | Sharing | Share links, public viewer, manage shares | SHARE-01–03 | Low |
| 10 | Subscription & Payment | Tiers, RevenueCat/Stripe, self-hosting purchase, restore | SUB-01–08 | High |
| 11 | Collections & Groups | Multi-collection, members, RBAC, invitations | COLL-01–06 | High |
| 12 | Profile & Settings | User profile, password change, theme, server URL config | PROF-01–02, SET-01–04 | Low |
| 13 | Notifications | Notification center, preferences, read status | NOTIF-01–03 | Low |
| 14 | Backups & Reports | Backup management, export, import, PDF report generation | BACK-01–04, RPT-01–02 | Medium |
| 15 | Global Search | Unified search across entities with deep linking | SRCH-01–02 | Low |
| 16 | Barcode & Templates | QR/barcode scanning, label generation, item templates | ADV-01–03 | Medium |
| 17 | Advanced Features | Move history, consumables, condition, audit log, API keys, duplicates | ADV-04–09 | Medium |

---

## Phase 01 — Core Infrastructure

**Goal:** Establish the foundational design system, network layer, and error handling that every feature screen will build upon.

**Requirements:** CORE-01, CORE-02, CORE-03, CORE-04, CORE-05, CORE-06

**Details:**
- Refine Material 3 theme with comprehensive design tokens (colors, typography, spacing, radius)
- Light and dark mode ColorScheme definitions
- Multi language app definitions, supported languages now are english and arabic
- Configure Dio with base URL, auth token interceptor, error mapping interceptor, logging interceptor
- Map API error responses to typed error classes (AuthError, NetworkError, ServerError, ValidationError)
- Build reusable state widgets: `LoadingView`, `ErrorView`, `EmptyStateView`
- Define responsive breakpoint constants and `LayoutBreakpoint` helper
- Set up `flutter_secure_storage` for token persistence foundation
- make env.dart file where we define all variables centerlized
- make config golder which will contains all secrets in config.props and will have google configs,

**Depends on:** Nothing (first phase)

**Plans:** 3/5 plans executed
- [ ] 01-01-PLAN.md — Design Tokens, Pubspec, & Theme Foundation
- [x] 01-02-PLAN.md — Persistence & Exceptions Framework
- [x] 01-03-PLAN.md — Dio Networking Layer
- [ ] 01-04-PLAN.md — Localization & Breakpoints
- [x] 01-05-PLAN.md — Foundation Widgets

---

## Phase 02 — Authentication

**Goal:** Complete auth flow — login, register, secure token management, 2FA, and session persistence.

**Requirements:** AUTH-01, AUTH-02, AUTH-03, AUTH-04, AUTH-05, AUTH-06, AUTH-07, AUTH-08

**Details:**
- Login screen with email/password, form validation, error handling
- Registration screen with all required fields
- Token management: store in flutter_secure_storage, auto-refresh on 401
- Dio interceptor: queue requests during refresh, retry after success, redirect on failure
- Logout: clear all stored tokens and local state, redirect to login
- 2FA setup screen (TOTP QR display, verification code input)
- 2FA verification during login (if enabled on account)
- GoRouter redirect guard: unauthenticated → login screen

**Depends on:** Phase 01

**Plans:** 3 plans defined
- [ ] 02-01-PLAN.md — Auth Infrastructure & Reactive State
- [ ] 02-02-PLAN.md — Auth UI (Login & Registration)
- [ ] 02-03-PLAN.md — Token Refresh & 2FA

---

## Phase 03 — Adaptive Shell

**Goal:** Build the responsive navigation scaffold that adapts between phone, tablet, and desktop layouts. All feature screens render inside this shell.

**Requirements:** NAV-01, NAV-02, NAV-03, NAV-04, NAV-05

**Details:**
- `AdaptiveShell` widget using `StatefulShellRoute` with GoRouter
- Compact layout (<600px): `NavigationBar` (bottom)
- Medium layout (600-900px): `NavigationRail` (left side, collapsed)
- Expanded layout (>900px): `NavigationDrawer` (permanent sidebar with labels)
- Navigation destinations: Dashboard, Items, Locations, More (expandable menu for Settings, Profile, etc.)
- State preservation across breakpoint transitions (selected tab, scroll position)
- Deep link support for all top-level and nested routes

**Depends on:** Phase 02

**Plans:** 2/3 plans executed
- [x] 03-01-PLAN.md — Routes & Branches Foundation
- [x] 03-02-PLAN.md — Adaptive Shell Widget
- [ ] 03-03-PLAN.md — Navigation Refinement & State Verification

---

## Phase 04 — Dashboard

**Goal:** Build the home screen showing inventory overview statistics, recent items, and maintenance alerts.

**Requirements:** DASH-01, DASH-02, DASH-03, DASH-04

**Details:**
- Statistics cards: total items, total value, items per top location, total locations
- Recent items section with thumbnail grid/list
- Upcoming maintenance alerts section
- Responsive card layout: single column (compact), 2-column (medium), 3-column grid (expanded)
- Pull-to-refresh
- Dashboard data loaded from API statistics endpoints

**Depends on:** Phase 03

**Plans:** 5 plans defined (3 complete, 2 gap-closure pending)
- [x] 04-01-PLAN.md — Dashboard Data Layer
- [x] 04-02-PLAN.md — Dashboard Widgets
- [x] 04-03-PLAN.md — Dashboard Responsive Refactor
- [ ] 04-04-PLAN.md — Auth Bootstrap Synchronization for Protected Dashboard Startup
- [ ] 04-05-PLAN.md — Dashboard Auth Gate & Cold-Start Regression Coverage

---

## Phase 05 — Items List & Search

**Goal:** Build the items listing screen with search, filtering, sorting, and pagination. Responsive grid on wider screens.

**Requirements:** ITEM-01, ITEM-02, ITEM-03, ITEM-04, ITEM-14

**Details:**
- Items list with infinite scroll / pagination
- Search bar with debounced text input
- Filter panel: by location (dropdown), by tag (chips), by status
- Sort dropdown: name, date created, date updated, value (asc/desc)
- Compact layout: vertical list with item cards
- Expanded layout: grid layout with larger cards showing thumbnails
- Item card: thumbnail, name, location, value, tag chips
- Pull-to-refresh
- Loading shimmer while fetching

**Depends on:** Phase 04

---

## Phase 06 — Item Detail & CRUD

**Goal:** Build item detail view with all fields, photo gallery, attachments, and full CRUD operations including bulk editing.

**Requirements:** ITEM-05, ITEM-06, ITEM-07, ITEM-08, ITEM-09, ITEM-10, ITEM-11, ITEM-12, ITEM-13

**Details:**
- Item detail screen: all standard fields + custom fields display
- Photo gallery with full-screen viewer, swipe, zoom
- Add photos: camera capture + gallery picker
- Reorder photos
- Attachment list: view, download, upload, delete
- Create item form: all fields, location picker, tag picker
- Edit item form: pre-filled with current values
- Delete with confirmation dialog
- Bulk selection mode on items list: select multiple → edit/delete/move batch
- Responsive detail layout: single column (compact), two-panel (expanded: list + detail side-by-side)

**Depends on:** Phase 05

---

## Phase 07 — Locations & Tags

**Goal:** Build location tree view with CRUD and tag management with item filtering integration.

**Requirements:** LOC-01, LOC-02, LOC-03, LOC-04, LOC-05, LOC-06, TAG-01, TAG-02, TAG-03, TAG-04

**Details:**
- Location tree view with collapsible nodes showing hierarchy
- Create location: name, description, parent location picker
- Edit/delete location with confirmation
- Location detail: items at this location with count
- Assign items to location (from item edit or bulk action)
- Tag list/grid view
- Create/edit/delete tags with name and optional color
- Tag filtering: tap tag to filter items list
- Tag chips integrated into item cards and detail views

**Depends on:** Phase 06

---

## Phase 08 — Maintenance & Lending

**Goal:** Build maintenance tracking (schedules, history, overdue indicators) and lending/checkout functionality.

**Requirements:** MAINT-01, MAINT-02, MAINT-03, MAINT-04, MAINT-05, LEND-01, LEND-02, LEND-03, LEND-04

**Details:**
- Maintenance tab on item detail: list of schedules
- Create/edit maintenance entry: type, interval, next due date, notes
- Mark maintenance complete → creates history entry, advances next due
- Maintenance history list with date, action, notes
- Overdue visual indicators (red badge, highlighted card)
- Dashboard maintenance widget feeds from this data
- Lending dialog: set borrower name, due date, notes
- Active lendings list (filterable: all items or per item)
- Return item flow: mark as returned → updates status
- Overdue lending highlighting

**Depends on:** Phase 06

---

## Phase 09 — Sharing

**Goal:** Build share link generation and management for items/collections.

**Requirements:** SHARE-01, SHARE-02, SHARE-03

**Details:**
- Share button on item detail → generates share link via API
- Copy link to clipboard
- Manage active share links: view, revoke
- Share link settings: expiry, password protection (if backend supports)
- Public viewer: accessible via deep link (web)

**Depends on:** Phase 06

---

## Phase 10 — Subscription & Payment

**Goal:** Build subscription tier comparison, payment flows (RevenueCat for mobile, Stripe for web), self-hosting purchase, and feature gating.

**Requirements:** SUB-01, SUB-02, SUB-03, SUB-04, SUB-05, SUB-06, SUB-07, SUB-08

**Details:**
- Subscription tiers screen: comparative pricing table with feature list per tier
- Payment flow (mobile): RevenueCat integration — product loading, purchase, receipt validation
- Payment flow (web): Stripe checkout session → redirect to Stripe → return with status
- Self-hosting one-time purchase: separate product in RevenueCat / Stripe
- Current subscription status card: tier name, status, next billing date, cancel link
- Cancel flow: redirect to App Store subscriptions / Google Play / Stripe portal
- Restore purchases button: RevenueCat `restorePurchases()` / platform restore
- Feature gating: `SubscriptionGuard` widget checks `allowedModules` before rendering gated content
- Upgrade/downgrade prompts at gated features

**Depends on:** Phase 03 (shell for navigation)

---

## Phase 11 — Collections & Groups

**Goal:** Build multi-collection management with member invitations and role-based access control.

**Requirements:** COLL-01, COLL-02, COLL-03, COLL-04, COLL-05, COLL-06

**Details:**
- Collections list screen
- Create collection: name, description
- Collection detail: member list with roles
- Invite member: email invite generation
- Role assignment: owner, admin, member, viewer
- Accept/decline invitation flow
- Collection switcher in navigation (if user belongs to multiple)
- Shared inventory view: items visible to all collection members

**Depends on:** Phase 06

---

## Phase 12 — Profile & Settings

**Goal:** Build user profile management and app settings including self-hosting server URL configuration.

**Requirements:** PROF-01, PROF-02, SET-01, SET-02, SET-03, SET-04

**Details:**
- Profile screen: display name, email, avatar (if supported)
- Edit profile form
- Change password flow: current password → new password → confirm
- Settings screen: app preferences section
- Theme toggle: light/dark/system
- Server URL field: visible only if self-hosting purchased (from Phase 10)
- URL validation: format check, connectivity test (ping `/v1/status`)
- Reset to cloud URL button
- Settings gear icon on login screen → links to self-hosting plan

**Depends on:** Phase 10 (self-hosting purchase check)

---

## Phase 13 — Notifications

**Goal:** Build in-app notification center with preferences management.

**Requirements:** NOTIF-01, NOTIF-02, NOTIF-03

**Details:**
- Notification list screen with unread/read state
- Notification badge on navigation icon
- Mark as read (individual and mark all)
- Notification preferences screen: toggle notification types
- Link notifications to related entities (item, lending, maintenance)

**Depends on:** Phase 03

---

## Phase 14 — Backups & Reports

**Goal:** Build backup management (create, export, import) and PDF report generation.

**Requirements:** BACK-01, BACK-02, BACK-03, BACK-04, RPT-01, RPT-02

**Details:**
- Backup history list from API
- Create manual backup button → triggers backend job
- Download/export backup as file
- Import backup: file picker → upload → confirmation
- Insurance report: select items/locations → generate PDF → share/save
- Bill of materials/value summary report
- PDF generation using `pdf` + `printing` packages

**Depends on:** Phase 06

---

## Phase 15 — Global Search

**Goal:** Build unified search across all entity types with deep linking to results.

**Requirements:** SRCH-01, SRCH-02

**Details:**
- Global search bar accessible from shell (app bar)
- Search across items, locations, tags simultaneously
- Results grouped by entity type with icons
- Tap result → navigate to entity detail (deep link)
- Recent searches history
- Debounced input with minimum character threshold

**Depends on:** Phase 07 (needs locations + tags screens)

---

## Phase 16 — Barcode & Templates

**Goal:** Build barcode/QR scanning for item lookup, label generation, and item templates.

**Requirements:** ADV-01, ADV-02, ADV-03

**Details:**
- Barcode/QR scanner using `mobile_scanner` package
- Scan to find: lookup item by barcode → navigate to detail
- Scan to add: pre-fill item creation from barcode data
- QR label generation: generate printable QR code for item
- Share/print QR label
- Item templates list from API
- Create item from template: pre-filled form with template values
- Save item as template

**Depends on:** Phase 06

---

## Phase 17 — Advanced Features

**Goal:** Build remaining advanced features: move history, consumables, condition tracking, audit log, API keys, and duplicate detection.

**Requirements:** ADV-04, ADV-05, ADV-06, ADV-07, ADV-08, ADV-09

**Details:**
- Item move history: timeline view of location changes
- Consumable tracking: quantity field, increment/decrement, low-stock threshold alert
- Item condition tracking: condition selector (new, good, fair, poor), condition history
- Activity/audit log viewer: list of actions with user, timestamp, entity
- API keys management: list, create, edit permissions, revoke
- Duplicate detection: warning when creating item similar to existing (name/barcode match)

**Depends on:** Phase 06

---

## Dependency Graph

```
Phase 01 (Core)
  └── Phase 02 (Auth)
        └── Phase 03 (Shell)
              ├── Phase 04 (Dashboard)
              │     └── Phase 05 (Items List)
              │           └── Phase 06 (Item Detail)
              │                 ├── Phase 07 (Locations & Tags)
              │                 │     └── Phase 15 (Search)
              │                 ├── Phase 08 (Maintenance & Lending)
              │                 ├── Phase 09 (Sharing)
              │                 ├── Phase 11 (Collections)
              │                 ├── Phase 14 (Backups & Reports)
              │                 ├── Phase 16 (Barcode & Templates)
              │                 └── Phase 17 (Advanced Features)
              ├── Phase 10 (Subscription & Payment)
              │     └── Phase 12 (Profile & Settings)
              └── Phase 13 (Notifications)
```

## Parallel Execution Opportunities

After Phase 06 completes, several phases can run in parallel:
- **Wave A:** Phase 07, Phase 08, Phase 09 (all depend on Phase 06 only)
- **Wave B:** Phase 10, Phase 11, Phase 13 (depend on Phase 03/06)
- **Wave C:** Phase 14, Phase 15, Phase 16, Phase 17 (depend on Phase 06/07)
- Phase 12 depends on Phase 10 completing first

---
*Roadmap created: 2026-04-16*
*Last updated: 2026-04-16 after initial definition*
