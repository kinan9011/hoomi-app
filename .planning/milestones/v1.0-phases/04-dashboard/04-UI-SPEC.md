---
phase: 4
slug: dashboard
status: approved
shadcn_initialized: false
preset: none
created: 2026-05-09
reviewed_at: 2026-05-09T16:35:57+02:00
---

# Phase 4 - UI Design Contract

Visual and interaction contract for Phase 4: Dashboard. Generated inline by `gsd-ui-phase`, verified against the `gsd-ui-checker` dimensions.

## Design System

| Property | Value |
|----------|-------|
| Tool | Flutter Material 3 theme extensions |
| Preset | not applicable |
| Component library | Flutter Material 3 plus Hoomi core widgets |
| Icon library | Flutter Material Icons |
| Font | Plus Jakarta Sans via `google_fonts`; fallback to system sans if unavailable |

Source decisions:
- Reuse the approved Phase 1 through Phase 3 Hoomi design contracts.
- Reuse `HoomiSpacing`, `HoomiColors`, `HoomiTypography`, `HoomiShadows`, `HoomiCard`, `LoadingView`, `ErrorView`, and `EmptyStateView`.
- Reuse `HoomiBreakpoints`: phone `<600dp`, tablet `600-899dp`, desktop `>=900dp`.
- Replace the Phase 3 dashboard placeholder at `/dashboard` with the real authenticated dashboard screen.
- Follow the `ScreenDashboard` high-fidelity reference for the dashboard feel: greeting, home-pulse treatment, compact stat presentation, recent/today feed rhythm, warm Terracotta surfaces, and polished mobile-first hierarchy.
- Translate the reference into existing Flutter tokens rather than importing raw reference values such as 10px gaps, 14px padding, 22px radii, 30px type, negative letter spacing, or decorative background circles.
- English and Arabic ARB strings are required for every visible label, tooltip, status, empty state, inline error, retry action, and disabled/coming-soon affordance.

## Phase UI Scope

Phase 4 must build:
- Dashboard screen header with localized greeting and household/home context when available.
- Home-pulse summary treatment for the strongest dashboard statistic.
- Responsive stats cards for total items, total value, total locations, and maintenance due count when data is available.
- Recent items section using backend item summary data.
- Maintenance due alerts section using maintenance data only.
- Pull-to-refresh for all dashboard sections.
- Section-level loading, empty, and error states so partially loaded dashboard data remains visible.

Phase 4 must not build:
- Item detail navigation, item editing, search/filter workflows, scanner camera behavior, lending workflows, report generation, module management, subscription gating, or warranty-expiring alerts.
- Real quick-action behavior for Scan, Add, Lend, Report, or Manage Modules.
- Placeholder detail sheets or fake navigation from recent item rows.
- Marketing-style hero sections, nested cards, decorative gradients, decorative blobs, or generic chart previews that imply analytics work.

Allowed static affordances:
- A compact quick-action row may appear only if every out-of-phase action is visibly disabled and uses localized coming-soon copy.
- Module tiles may appear only as passive context if they do not add module management behavior, dynamic module counts outside Phase 4 data, or upgrade prompts.

## Layout Contract

Breakpoints:

| Width | Dashboard Pattern | Grid Contract |
|-------|-------------------|---------------|
| `<600dp` | Single-column mobile dashboard | Stats stack in one column; recent items may scroll horizontally if cards remain readable |
| `600-899dp` | Tablet dashboard inside rail shell | Stats use two columns; sections use a two-column layout only when each column has enough width |
| `>=900dp` | Desktop dashboard inside sidebar shell | Stats use three columns; main content has a readable max width while still using available desktop space |

Responsive behavior:
- Keep dashboard content under `SafeArea` and clear of the Phase 3 bottom navigation, rail, and desktop sidebar.
- Use a single vertical scroll container with `RefreshIndicator` so pull-to-refresh is predictable.
- Preserve section content during refresh; show refresh progress without replacing useful content with a whole-screen loading state.
- Initial load with no usable data may show a whole-screen `LoadingView` or `ErrorView`.
- Mixed endpoint failures must render successful sections normally and failed sections as inline error cards.
- Section order is fixed: header, home pulse, stats cards, recent items, maintenance due alerts, optional static quick actions/modules.
- On desktop, do not stretch individual cards beyond readable content. Use max-width constraints, grid gaps, and aligned section headers.
- In Arabic, the dashboard mirrors horizontal alignment, row ordering where direction-sensitive, and icon placement through Flutter directionality.

## Spacing Scale

Declared values (must be multiples of 4):

| Token | Value | Usage |
|-------|-------|-------|
| xs | 4px | Icon gaps, chip icon-to-label gaps, compact metadata spacing |
| sm | 8px | Tight card internals, stat value-to-label gap, row dividers, inline retry spacing |
| md | 16px | Default dashboard padding, card padding, section gaps, recent item row padding |
| lg | 24px | Page padding on phone, section padding, header-to-pulse gap |
| xl | 32px | Tablet and desktop content padding, grid gaps, major section groups |
| 2xl | 48px | Initial empty/error vertical spacing and large dashboard group breaks |
| 3xl | 64px | Desktop top/bottom inset for no-data and first-load states |

Exceptions:
- Minimum touch target: 44px for icon-only toolbar actions, retry actions, and disabled quick actions.
- Density row heights may use existing Hoomi presets: compact 56px, comfortable 64px, cozy 72px.
- Fixed card dimensions, image thumbnails, and responsive grid minimum widths may exceed the spacing scale, but their internal padding and gaps must use the declared tokens.
- Dashboard cards use `HoomiSpacing.radiusMd` 8px. Dialogs or sheets, if a future shell error opens one, remain 16px maximum.

Density contract:

| Preset | Padding Token | Gap Token | List Height |
|--------|---------------|-----------|-------------|
| compact | sm | sm | 56px |
| comfortable | md | md | 64px |
| cozy | lg | lg | 72px |

## Typography

Exactly two weights are allowed in Phase 4: regular 400 and semibold 600.

| Role | Size | Weight | Line Height |
|------|------|--------|-------------|
| Label | 14px | 600 | 1.43 |
| Body | 16px | 400 | 1.50 |
| Heading | 20px | 600 | 1.30 |
| Display | 28px | 600 | 1.20 |

Typography rules:
- Use `Theme.of(context).textTheme`; do not hardcode font sizes in dashboard widgets.
- Use Label for stat labels, chip text, section eyebrow text, metadata, timestamps, disabled quick actions, and retry labels.
- Use Body for recent item names when not promoted, empty/error body copy, and maintenance alert descriptions.
- Use Heading for section headers, card titles, and loaded-dashboard greeting emphasis.
- Use Display only for the home-pulse numeric value or the main greeting on larger layouts; never use Display inside recent item cards or maintenance rows.
- Letter spacing is 0 unless Material controls apply their default internally.
- Arabic uses the same role mapping and must avoid clipping long localized labels in stat cards, chips, and inline retry buttons.

## Color

| Role | Value | Usage |
|------|-------|-------|
| Dominant (60%) | `#FBFAF6` | Dashboard background and broad content area |
| Secondary (30%) | `#FFFFFF`, `#F3F1EC` | Hoomi cards, recent item rows, maintenance alert rows, shell surfaces |
| Accent (10%) | `#B86B45` | Home-pulse summary surface, primary refresh/retry action, active focus ring, selected dashboard tab inherited from shell |
| Destructive | `#C62828` | Not used by Phase 4 unless a future shell-level sign-out surface is visible |
| Success | `#2E7D32` | Healthy/complete stat signal only |
| Warning | `#F9A825` | Maintenance due alert tone and due-soon chips |
| Info | `#1565C0` | Neutral informational inline status only |

Accent reserved for:
- Home-pulse primary summary surface and its contained chips.
- Primary section retry action when a section failed.
- Pull-to-refresh progress indicator.
- Keyboard focus ring on dashboard controls.
- Selected Dashboard destination inherited from the Phase 3 shell.

Do not use accent for every stat icon, every recent item thumbnail, every section header, every quick action, or dashboard controls indiscriminately. Neutral cards and secondary actions use surface, outline, and `onSurfaceVariant` tokens.

Surface rules:
- The home-pulse treatment may use a solid Terracotta accent surface with accessible accent-ink text.
- Stats cards use `HoomiCard` surfaces. Avoid putting stat cards inside another card.
- Recent items and maintenance alerts may be rows inside one section surface or separate cards, but do not nest `HoomiCard` inside `HoomiCard`.
- Warning chips for maintenance due use warning container/tone, not the destructive color.
- Dark mode uses `HoomiColors.dark`; keep the pulse surface readable and avoid blue-first dashboard surfaces.

## Visual Hierarchy

Phone focal point:
- First focal point is the home-pulse summary value.
- Second focal point is the greeting and household context.
- Third focal point is the first actionable section state: failed-section retry, recent items, or maintenance due.

Tablet focal point:
- First focal point is the home-pulse summary and stats grid.
- Second focal point is the section with the most urgent maintenance due item.
- Third focal point is recent item recency.

Desktop focal point:
- First focal point is the home-pulse summary plus stats grid at the top of the content region.
- Second focal point is side-by-side recent items and maintenance due sections when width allows.
- Third focal point is disabled quick actions/modules if included.

Loaded-dashboard hierarchy:
- Header: localized welcome copy, user first name when available, and household/home name when available.
- Pulse: total inventory value if available; otherwise total items.
- Stats: total items, total value, total locations, maintenance due.
- Recent: newest items with name, location, and created date if present.
- Maintenance: due item title, due date/status, and item/location context if present.

Shape and surface:
- Default card radius: 8px.
- Section rows use clear dividers or spacing, not nested card stacks.
- Use icons to distinguish stat types, recent items, maintenance due, refresh, and retry, but icon-only controls require labels/tooltips.
- Avoid decorative gradients, blobs, and purely atmospheric artwork.
- Avoid one-note Terracotta saturation by balancing warm dominant surfaces with neutral white cards, muted text, and semantic warning/success/info colors.

## Interaction Contract

Dashboard load:
- Dashboard controller loads statistics, recent items, and maintenance due alerts in parallel.
- Initial full success renders all sections.
- Initial partial success renders available sections and inline failures for unavailable sections.
- Initial total failure renders `ErrorView` with a localized retry action.
- Refresh retries all dashboard data and keeps previously loaded section data visible until newer data replaces it.

Stats cards:
- Stats cards are read-only in Phase 4.
- Cards may expose semantics labels such as "Total items, 48" and "Maintenance due, 3".
- Do not make stats cards navigate to analytics, item filters, or maintenance workflows in this phase.

Recent items:
- Recent items are display-only in Phase 4.
- Recent item rows/cards must not navigate to item detail, open a placeholder detail sheet, or switch tabs.
- If a future tap affordance is visually unavoidable, the item row must be disabled and expose localized coming-soon semantics.

Maintenance alerts:
- Maintenance alerts mean maintenance due only.
- Do not mix warranty-expiring content into the maintenance alert section.
- Maintenance rows/cards are display-only in Phase 4.
- Inline retry for maintenance alerts retries the maintenance section or all dashboard data, depending on controller shape, without hiding other loaded sections.

Quick actions/modules:
- If included, Scan, Add Item, Lend Item, Create Report, Manage Modules, or similar actions are disabled.
- Disabled actions must use explicit localized coming-soon copy and no fake callbacks.
- These actions must be visually secondary to required dashboard sections.

Accessibility:
- Pull-to-refresh exposes a localized loading semantics label.
- Icon-only toolbar actions and disabled quick actions have localized tooltip and semantic labels.
- Active/failure/empty states are communicated by text and semantics, not color alone.
- Tap targets are at least 44px.
- Inline error cards announce the affected section and the recovery action.
- Arabic mirrors direction-sensitive icons, row layout, section alignment, and horizontal scrolling behavior.

## Copywriting Contract

All copy must be localized through ARB files. Existing generic common action keys such as `save`, `cancel`, `ok`, `submit`, `noResults`, and `somethingWentWrong` must not be used as dashboard CTAs, empty states, or error states.

| Element | Copy |
|---------|------|
| Screen title | Dashboard |
| Greeting eyebrow | Welcome back |
| Greeting with user | Good morning, {firstName} |
| Greeting without user | Good morning |
| Household context | {homeName} inventory |
| Home pulse label | Home Pulse |
| Home pulse value qualifier | insured value |
| Primary CTA | Refresh Dashboard |
| Pull-to-refresh semantics | Refreshing dashboard data |
| Stats section heading | Inventory Snapshot |
| Stat label - total items | Total Items |
| Stat label - total value | Total Value |
| Stat label - locations | Locations |
| Stat label - maintenance due | Maintenance Due |
| Recent section heading | Recent Items |
| Recent empty heading | No recent inventory yet |
| Recent empty body | New inventory items will appear here after they are added. |
| Recent section error | Recent items could not load. Try refreshing this section. |
| Recent retry action | Reload Recent Items |
| Maintenance section heading | Maintenance Due |
| Maintenance empty heading | No maintenance due |
| Maintenance empty body | Items with upcoming maintenance will appear here when they need attention. |
| Maintenance section error | Maintenance alerts could not load. Try refreshing this section. |
| Maintenance retry action | Reload Maintenance Alerts |
| Stats section error | Inventory stats could not load. Try refreshing the dashboard. |
| Stats retry action | Reload Dashboard Stats |
| Whole-screen loading | Loading your dashboard... |
| Whole-screen error | Hoomi could not load your dashboard. Check the connection and try again. |
| Whole-screen retry action | Reload Dashboard |
| Disabled quick action label | Coming Soon |
| Destructive confirmation | none - Phase 4 UI has no user-facing destructive actions |

Localization key guidance:
- Add English and Arabic keys for every row above.
- Currency and dates must use locale-aware formatting.
- Keep stat labels short enough for phone cards in English and Arabic. If Arabic text wraps, preserve card height stability rather than shrinking below readable type sizes.
- Avoid "See all" for recent items or maintenance alerts in Phase 4 because navigation/detail workflows are not implemented yet.

## Component Contracts

| Component | Required States | Visual Contract |
|-----------|-----------------|-----------------|
| `DashboardScreen` | initial loading, loaded, partial loaded, total error, refreshing | Single scrollable dashboard, tokenized padding, `RefreshIndicator`, no shell reshaping |
| `DashboardHeader` | user name available, user name missing, home name available, RTL | Greeting and household context; no editable profile controls |
| `HomePulseCard` | total value available, value missing, loading skeleton, section error | Solid Terracotta focal surface, display value, 2-3 compact chips, no decorative blobs |
| `DashboardStatsGrid` | 1 column, 2 columns, 3 columns, partial stat missing | Responsive grid with stable card sizing and read-only stat cards |
| `StatCard` | loaded value, loading, unavailable, warning tone | Icon, label, value, optional helper text; no navigation |
| `RecentItemsSection` | loaded list, empty, loading, error, refreshing | Section header, display-only item rows/cards, optional horizontal scroll on phone |
| `RecentItemCard` | image available, image missing, location missing, RTL | Thumbnail or neutral icon, item name, location, created date; no tap behavior |
| `MaintenanceAlertsSection` | loaded list, empty, loading, error, refreshing | Warning-tinted section states for due maintenance only |
| `MaintenanceAlertCard` | due soon, overdue, unknown date, RTL | Maintenance title, item/location context, due date/status chip, no edit action |
| `DashboardInlineError` | stats failed, recent failed, maintenance failed | Compact `ErrorView`-style card with section-specific message and retry label |
| `DashboardEmptyState` | no recent items, no maintenance due | Uses `EmptyStateView` pattern with explicit section copy |
| `DashboardQuickActions` | omitted, disabled static actions | Secondary row only; disabled controls with coming-soon labels |

## Data and State Display Contract

Backend-aligned display:
- Use `GET /api/v1/groups/statistics` for inventory statistics.
- Use `GET /api/v1/items` with recent-item query parameters for recent items.
- Use verified `GET /api/v1/maintenance` query/filtering for maintenance due alerts.
- Treat the old source-plan endpoint `/groups/statistics/maintenance` as suspect and do not design UI copy around it.
- Warranty-expiring statistics are explicitly out of scope for the maintenance alerts section.

Skeleton/loading:
- Initial full-screen loading uses `LoadingView`.
- Section loading may use compact skeleton rows or `LoadingView`-style inline status, but skeleton dimensions must be stable and tokenized.
- During refresh, keep existing content visible and add progress affordance only.

Partial failures:
- A failed stats section must not hide recent items or maintenance alerts that loaded.
- A failed recent section must show the Recent Items header plus inline error/retry.
- A failed maintenance section must show the Maintenance Due header plus inline error/retry.

## Registry Safety

| Registry | Blocks Used | Safety Gate |
|----------|-------------|-------------|
| none | none | not required |

No shadcn or third-party component registry is used. Flutter widgets are implemented locally under `lib/features/dashboard/` and reuse local `lib/core/` foundations.

## Checker Sign-Off

- [x] Dimension 1 Copywriting: PASS
- [x] Dimension 2 Visuals: PASS
- [x] Dimension 3 Color: PASS
- [x] Dimension 4 Typography: PASS
- [x] Dimension 5 Spacing: PASS
- [x] Dimension 6 Registry Safety: PASS

**Approval:** approved 2026-05-09
