---
phase: 3
slug: adaptive-shell-and-navigation
status: approved
shadcn_initialized: false
preset: none
created: 2026-05-09
reviewed_at: 2026-05-09T10:24:57+02:00
---

# Phase 3 - UI Design Contract

Visual and interaction contract for Phase 3: Adaptive Shell and Navigation. Generated inline by `gsd-ui-phase`, verified against the `gsd-ui-checker` dimensions.

## Design System

| Property | Value |
|----------|-------|
| Tool | Flutter Material 3 theme extensions |
| Preset | not applicable |
| Component library | Flutter Material 3 plus Hoomi core widgets |
| Icon library | Flutter Material Icons |
| Font | Plus Jakarta Sans via `google_fonts`; fallback to system sans if unavailable |

Source decisions:
- Reuse the approved Phase 1 and Phase 2 Hoomi design contracts.
- Reuse `HoomiBreakpoints`: phone `<600dp`, tablet `600-899dp`, desktop `>=900dp`.
- Replace the temporary Phase 2 authenticated placeholder with `MaterialApp.router`, GoRouter auth routes, `StatefulShellRoute` branches, and an adaptive authenticated shell.
- Show all five primary destinations and planned modules as route-ready placeholders; do not implement later feature content.
- English and Arabic ARB strings are required for every visible label, placeholder, tooltip, status, and route title.

## Phase UI Scope

Phase 3 must build:
- Auth-aware router loading, auth-only, 2FA, and protected-shell route states.
- Adaptive authenticated shell:
  - Phone: app bar hamburger plus bottom `NavigationBar`.
  - Tablet: compact `NavigationRail` plus hamburger-triggered temporary module drawer.
  - Desktop: permanent sidebar combining primary destinations, module sections, and footer actions.
- Five primary tabs: Dashboard, Items, Scan, Analytics, and Profile.
- Module navigation with pinned modules, all modules, Settings, and Sign Out in the footer.
- Reusable route-ready placeholder screens for every primary tab and visible module.
- Direct deep links for every visible tab and module placeholder.

Phase 3 must not build:
- Real dashboard data, item lists, scanner camera behavior, analytics charts, profile editing, settings forms, subscription gating, or upgrade prompts.
- Dynamic module counts, badges, subscription tiers, module metadata from backend data, or fake snackbar-only behavior.
- Marketing-style hero sections, decorative gradients, nested cards, or feature previews that imply completed functionality.

## Layout Contract

Breakpoints:

| Width | Shell Pattern | Navigation Contract |
|-------|---------------|---------------------|
| `<600dp` | Phone shell | Bottom `NavigationBar` for five tabs; app-bar menu button opens module drawer |
| `600-899dp` | Tablet shell | Compact `NavigationRail` for five tabs; app-bar menu button opens module drawer |
| `>=900dp` | Desktop shell | Permanent sidebar contains five tabs, module sections, Settings, and Sign Out |

Responsive behavior:
- Preserve the selected branch and per-tab stack when resizing across breakpoints.
- Keep content under `SafeArea` and avoid controls hidden behind bottom navigation.
- Use `StatefulShellRoute` branches for the five primary tabs so each tab keeps its own navigation stack.
- Sidebar width should remain stable between 280px and 320px. Rail width follows Material defaults and must not expand into a mini sidebar on tablet.
- Main content uses full available width but constrains placeholder copy to a readable measure of 560px.

Navigation structure:
- Primary destinations are always ordered: Dashboard, Items, Scan, Analytics, Profile.
- Pinned modules appear before All Modules in drawer/sidebar content.
- Footer actions are always ordered: Settings, Sign Out.
- Not-yet-implemented modules navigate to placeholders; they are not disabled and do not show paywall copy.

## Spacing Scale

Declared values (must be multiples of 4):

| Token | Value | Usage |
|-------|-------|-------|
| xs | 4px | Icon gaps, selected indicator inset, compact helper spacing |
| sm | 8px | Navigation item inner gaps, drawer section gaps, tooltip offsets |
| md | 16px | Default shell padding, drawer row padding, placeholder element gap |
| lg | 24px | Page padding, drawer section padding, app-bar-to-content gap |
| xl | 32px | Desktop content padding, sidebar-to-content spacing, placeholder group gap |
| 2xl | 48px | Major screen section breaks and empty placeholder vertical spacing |
| 3xl | 64px | Large placeholder vertical inset on desktop |

Exceptions:
- Minimum touch target: 44px for icon-only app-bar, rail, drawer, and sidebar actions.
- Bottom navigation height follows Material 3 defaults.
- Navigation rail width follows Material 3 defaults.
- Desktop sidebar width may use 280px to 320px fixed values because it is a stable navigation region, not spacing.

Density contract:

| Preset | Padding Token | Gap Token | List Height |
|--------|---------------|-----------|-------------|
| compact | sm | sm | 56px |
| comfortable | md | md | 64px |
| cozy | lg | lg | 72px |

## Typography

Exactly two weights are allowed in Phase 3: regular 400 and semibold 600.

| Role | Size | Weight | Line Height |
|------|------|--------|-------------|
| Label | 14px | 600 | 1.43 |
| Body | 16px | 400 | 1.50 |
| Heading | 20px | 600 | 1.30 |
| Display | 28px | 600 | 1.20 |

Typography rules:
- Use `Theme.of(context).textTheme`; do not hardcode font sizes in shell, drawer, or placeholder widgets.
- Use Label for navigation labels, drawer row labels, tooltips, section labels, disabled action labels, and footer actions.
- Use Heading for placeholder titles and drawer/sidebar section headings when visible.
- Use Body for placeholder descriptions and route-loading messages.
- Use Display only when a full placeholder page needs one main title; never use Display inside compact navigation rows.
- Letter spacing is 0 unless Material controls apply their default internally.
- Arabic uses the same role mapping and must respect RTL mirroring, text alignment, and drawer/sidebar placement.

## Color

| Role | Value | Usage |
|------|-------|-------|
| Dominant (60%) | `#FBFAF6` | App background and broad protected-shell content surface |
| Secondary (30%) | `#FFFFFF`, `#F3F1EC` | Sidebar, drawer, app bar, navigation rail, placeholder containers |
| Accent (10%) | `#B86B45` | Active destination indicator, active nav icon/label, focus ring, primary disabled placeholder action treatment |
| Destructive | `#C62828` | Sign-out footer action only when styled as a danger action |
| Success | `#2E7D32` | Optional implemented/available module status only |
| Warning | `#F9A825` | Optional coming-next status only; do not use for subscription gating in this phase |
| Info | `#1565C0` | Optional neutral route/loading status only |

Accent reserved for:
- Active primary tab indicator and active tab icon/label.
- Active drawer/sidebar module row indicator when the route matches.
- Keyboard focus ring on navigation controls.
- Hoomi mark in the desktop sidebar header if shown.
- Disabled placeholder action styling only when paired with coming-soon copy.

Do not use accent for every icon, every drawer row, every text button, or every module section heading. Neutral navigation items use `onSurfaceVariant`; selected items use accent with sufficient contrast.

Surface rules:
- Phone bottom navigation and app bar use secondary surfaces, not transparent overlays.
- Tablet rail and drawer use secondary surfaces with outline dividers.
- Desktop sidebar uses a persistent secondary surface with one subtle border between sidebar and content.
- Placeholder screens use broad dominant background and at most one `HoomiCard` surface for centered content.

## Visual Hierarchy

Phone focal point:
- First focal point is the active tab content title.
- Second focal point is the bottom navigation active item.
- Third focal point is the app-bar hamburger for module access.

Tablet focal point:
- First focal point is the active tab content title.
- Second focal point is the rail selected icon.
- Third focal point is the module drawer trigger.

Desktop focal point:
- First focal point is the active content area.
- Second focal point is the selected sidebar destination.
- Third focal point is the module grouping in the sidebar.

Placeholder focal point:
- A large relevant icon appears first.
- The feature title appears second.
- A concise coming-next description appears third.
- A disabled action, when useful, appears fourth with explicit coming-soon copy.

Shape and surface:
- Default card radius: 8px.
- Drawer/sidebar selected row radius: 8px.
- Drawer and sheet radius: 16px maximum.
- Avoid cards inside cards. A placeholder page may use one `HoomiCard`; module rows inside drawer/sidebar are rows, not cards.
- Avoid decorative gradients, blobs, illustrations, and marketing-style hero composition.

## Interaction Contract

Auth routing:
- Logged-out users opening protected routes are redirected to login while preserving a valid intended location.
- Successful login restores the intended protected route; invalid or missing intended locations fall back to `/dashboard`.
- Authenticated users opening `/login`, `/register`, or `/verify-2fa` redirect to `/dashboard`.
- While session auth is checking, show the existing localized session-loading state. Do not show login or protected shell content optimistically.
- While 2FA is required, force `/verify-2fa`; protected shell routes remain inaccessible until final token verification completes.

Primary navigation:
- Tapping a primary destination switches the active `StatefulShellRoute` branch.
- Re-tapping the current destination should return that branch to its root if GoRouter branch APIs allow it; otherwise leave the current stack unchanged rather than rebuilding the shell.
- Each branch exposes a direct route: `/dashboard`, `/items`, `/scan`, `/analytics`, `/profile`.
- Bottom navigation, rail, and sidebar all expose semantic labels for each destination.

Module drawer/sidebar:
- Phone and tablet use an explicit app-bar hamburger button with localized semantics label `Open Module Drawer`.
- Desktop does not show the hamburger button; modules are visible in the permanent sidebar.
- Pinned modules and All Modules use static definitions with label, icon, route, section, and status.
- Every visible module route opens a placeholder page.
- Settings opens a placeholder route in Phase 3 unless a later settings implementation exists.
- Sign Out calls the auth controller logout flow and returns to login.

Placeholder screens:
- Use one reusable feature placeholder component configured by title, description, icon, and optional disabled action.
- Disabled actions must be visibly disabled and use localized coming-soon copy; do not attach fake callbacks.
- Placeholder pages must be deep-link safe and must not require feature data providers.
- Route errors use `ErrorView` with a specific recovery action.

Accessibility:
- Icon-only controls have localized semantic labels and tooltip labels.
- Navigation rows expose selected state where Flutter semantics support it.
- Active state is communicated by indicator, label weight, and semantics, not color alone.
- Tap targets are at least 44px.
- Drawer/sidebar content remains keyboard navigable on desktop.
- Arabic mirrors direction-sensitive icons, drawer placement, rail/sidebar side, padding, and alignment where Flutter localization directionality supports it.

## Copywriting Contract

All copy must be localized through ARB files. Existing generic common action keys such as `save`, `cancel`, and `noResults` must not be used as primary placeholder or navigation action labels.

| Element | Copy |
|---------|------|
| App bar title | Hoomi |
| Module drawer semantic label | Open Module Drawer |
| Desktop sidebar header | Hoomi |
| Primary CTA | Open Dashboard Placeholder |
| Disabled placeholder action | Coming Soon |
| Empty state heading | Feature Coming Next |
| Empty state body | This route is ready. The full feature arrives in a later phase. |
| Error state | Hoomi could not open this route. Return to Dashboard and try again. |
| Error recovery action | Return to Dashboard |
| Sign-out action | Sign Out of Hoomi |
| Destructive confirmation | Sign Out of Hoomi: no confirmation required because no remote data is deleted; the action only clears the local session and returns to login. |

Primary destination labels:

| Destination | Label | Placeholder Title | Placeholder Body |
|-------------|-------|-------------------|------------------|
| Dashboard | Dashboard | Dashboard Coming Next | Your home inventory overview will appear here after the dashboard phase. |
| Items | Items | Items Coming Next | Search, filters, and inventory lists will appear here after the items phase. |
| Scan | Scan | Scanner Coming Next | Barcode and QR scanning will appear here after the scanner phase. |
| Analytics | Analytics | Analytics Coming Next | Charts and inventory insights will appear here after the analytics work is ready. |
| Profile | Profile | Profile Coming Next | Profile details and account controls will appear here after the profile phase. |

Module labels:

| Section | Modules |
|---------|---------|
| Pinned Modules | Inventory, Pantry, Shopping, Recipes |
| All Modules | 3D Printing, Subscriptions, Chores, Equipment, Backups, Notifications, Collections |
| Footer | Settings, Sign Out |

Localization key guidance:
- Reuse existing `dashboard`, `items`, `scan`, `analytics`, `profile`, `settings`, `signOut`, and `signOutOfHoomi` keys.
- Add explicit keys for module labels, section labels, `openModuleDrawer`, each placeholder title/body, `comingSoon`, and `returnToDashboard`.
- Avoid `noResults` for placeholders because Phase 3 placeholders are intentional route readiness states, not search result states.

## Component Contracts

| Component | Required States | Visual Contract |
|-----------|-----------------|-----------------|
| `AppRouter` | checking session, unauthenticated, 2FA required, authenticated, redirect fallback | Router-driven state only; no parallel `home` switching |
| `AdaptiveShell` | phone, tablet, desktop | Breakpoint-selected shell that preserves active branch and uses Hoomi surfaces |
| `HoomiBottomNavigation` | default, selected, disabled none | Five destinations only, Material 3 `NavigationBar`, selected item uses accent |
| `HoomiNavigationRail` | default, selected, focus | Five destinations only, compact rail, labels available through semantics/tooltips |
| `HoomiSidebar` | default, selected route, footer actions | Permanent desktop navigation surface, stable width, no nested cards |
| `ModuleDrawer` | pinned modules, all modules, footer | Temporary drawer on phone/tablet, static module rows with icons and labels |
| `FeaturePlaceholderView` | primary tab, module, settings | Icon, title, body, optional disabled action, no data provider dependency |
| `RouteLoadingView` | session checking, branch loading if needed | Uses `LoadingView` with localized message and semantics label |
| `RouteErrorView` | unknown route, route failure | Uses `ErrorView` with `Return to Dashboard` recovery action |

## Registry Safety

| Registry | Blocks Used | Safety Gate |
|----------|-------------|-------------|
| none | none | not required |

No shadcn or third-party component registry is used. Flutter widgets are implemented locally under `lib/core/routing/`, `lib/core/widgets/`, and feature placeholder folders.

## Checker Sign-Off

- [x] Dimension 1 Copywriting: PASS
- [x] Dimension 2 Visuals: PASS
- [x] Dimension 3 Color: PASS
- [x] Dimension 4 Typography: PASS
- [x] Dimension 5 Spacing: PASS
- [x] Dimension 6 Registry Safety: PASS

**Approval:** approved 2026-05-09
