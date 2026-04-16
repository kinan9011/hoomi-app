# Phase 03 — Adaptive Shell: Context

## Decisions

- **Use `StatefulShellRoute` from `go_router`**: For stateful nested navigation that preserves branch state (scroll position, etc.) across tab switching. [NAV-04, NAV-05]
- **Responsive Layout Components**:
    - **Compact (<600px)**: `NavigationBar` (bottom bar). [NAV-01]
    - **Medium (600-900px)**: `NavigationRail` (side rail). [NAV-02]
    - **Expanded (>900px)**: `NavigationDrawer` (permanent sidebar). [NAV-03]
- **Breakpoints**: Use the existing `HoomiBreakpoints` and `LayoutBreakpoint` from `lib/src/utils/breakpoints.dart`.
- **Navigation Destinations**:
    1. Dashboard (`/dashboard`)
    2. Items (`/items`)
    3. Locations (`/locations`)
    4. More (`/more`) — including links to Settings, Profile, etc.
- **Deep Linking**: All branch roots and nested routes must support direct URL access.

## the agent's Discretion

- **"More" Screen Design**: Implementation of the expandable menu/list for the "More" section.
- **Drawer/Rail Headers**: Adding logos or user info headers to the navigation sidebar.
- **Stateful Navigation Shell Implementation**: Whether to use `StatefulShellRoute.indexedStack` or a custom container. (Recommendation: `indexedStack` for simplicity and performance).

## Deferred Ideas

- **Offline-first sync engine**: Out of scope for v1.
- **Social features**: Not in backend.
- **Custom app theming beyond light/dark**: Defer to v2.
