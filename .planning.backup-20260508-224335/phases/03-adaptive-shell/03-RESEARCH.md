# Phase 03: Adaptive Shell - Research

**Researched:** 2026-04-16
**Domain:** Responsive Navigation with `StatefulShellRoute`
**Confidence:** HIGH

## Summary

Phase 03 focuses on implementing a responsive navigation shell for the Hoomi app using `GoRouter`'s `StatefulShellRoute`. This allows the app to maintain separate navigation stacks for different tabs (Dashboard, Items, Locations, More) and preserve their state (e.g., scroll positions, deep-link depth) when switching between branches.

The shell will adapt its UI based on the `LayoutBreakpoint` system defined in Phase 01:
- **Compact (<600px)**: Bottom `NavigationBar`.
- **Medium (600-900px)**: `NavigationRail` (collapsed sidebar).
- **Expanded (>900px)**: `NavigationDrawer` (permanent sidebar).

**Primary recommendation:** Build a custom `AdaptiveShell` widget using `LayoutBuilder` and the `LayoutBreakpointContextX` extension to switch between `Scaffold` configurations while sharing the `StatefulNavigationShell` instance to maintain state across breakpoint transitions.

<user_constraints>
## User Constraints (from 03-CONTEXT.md)

### Locked Decisions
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

### the agent's Discretion
- **"More" Screen Design**: Implementation of the expandable menu/list for the "More" section.
- **Drawer/Rail Headers**: Adding logos or user info headers to the navigation sidebar.
- **Stateful Navigation Shell Implementation**: Whether to use `StatefulShellRoute.indexedStack` or a custom container. (Recommendation: `indexedStack` for simplicity and performance).

### Deferred Ideas (OUT OF SCOPE)
- **Offline-first sync engine**: Out of scope for v1.
- **Social features**: Not in backend.
- **Custom app theming beyond light/dark**: Defer to v2.
</user_constraints>

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| NAV-01 | Bottom navigation bar on compact (phone) layout | Material 3 `NavigationBar` is the recommended component for <600px width. [VERIFIED: Material.io] |
| NAV-02 | Navigation rail on medium (tablet) layout | `NavigationRail` with `labelType: NavigationRailLabelType.all` fits 600-900px width. [VERIFIED: Material.io] |
| NAV-03 | Sidebar navigation on expanded (desktop) layout | Permanent `NavigationDrawer` inside a `Row` is the M3 standard for >900px width. [VERIFIED: official Flutter docs] |
| NAV-04 | Navigation state preserved across layout changes | `StatefulShellRoute.indexedStack` maintains parallel navigators in memory, preserving state. [VERIFIED: go_router docs] |
| NAV-05 | Deep linking support for all major screens | `GoRouter` paths map directly to shell branches and nested routes. [VERIFIED: go_router docs] |
</phase_requirements>

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Shell Navigation | Browser/Client | — | `go_router` handles client-side routing and stack management. |
| Responsive Layout | Browser/Client | — | Flutter `LayoutBuilder` and `MediaQuery` drive layout switching. |
| State Preservation | Browser/Client | — | `StatefulShellRoute` maintains in-memory navigator states. |
| Deep Link Handling | OS / Client | — | OS routes URLs to the app; `GoRouter` maps URLs to routes. |

## Standard Stack

### Core
| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| `go_router` | ^14.1.4 | Declarative routing with stateful nested navigation. | Official recommendation for complex Flutter routing. [VERIFIED: pub.dev] |
| `flutter_riverpod` | ^2.5.1 | State management for router configuration and auth state. | Project standard for reactive state. |

### Supporting
| Library | Version | Purpose | When to Use |
|---------|---------|---------|--------------|
| `flutter_adaptive_scaffold` | ^0.3.0 | Pre-built adaptive navigation components. | Considered as an alternative, but custom implementation provides more control. |

**Installation:**
```bash
# Already in project
flutter pub get
```

## Architecture Patterns

### System Architecture Diagram
The `StatefulShellRoute` acts as the root container for featured routes.

```mermaid
graph TD
    A[GoRouter] --> B{Auth Status?}
    B -- Unauthenticated --> C[Login/Register Screen]
    B -- Authenticated --> D[StatefulShellRoute]
    D -- Shell Builder --> E[AdaptiveShell Widget]
    E -- Compact --> F[NavigationBar]
    E -- Medium --> G[NavigationRail]
    E -- Expanded --> H[NavigationDrawer]
    D -- Branches --> I[Navigator Branch 0: Dashboard]
    D -- Branches --> J[Navigator Branch 1: Items]
    D -- Branches --> K[Navigator Branch 2: Locations]
    D -- Branches --> L[Navigator Branch 3: More]
```

### Recommended Project Structure
```
lib/src/
├── features/
│   ├── dashboard/ presentation/ dashboard_screen.dart
│   ├── items/ presentation/ items_list_screen.dart
│   ├── locations/ presentation/ locations_tree_screen.dart
│   └── settings/ presentation/ more_menu_screen.dart
├── routing/
│   ├── app_router.dart      # Main router config with StatefulShellRoute
│   └── adaptive_shell.dart  # Adaptive UI widget
```

### Pattern 1: StatefulShellRoute with Adaptive Scaffold
Using `StatefulShellRoute.indexedStack` to maintain parallel branch states.

**Example Implementation (Shell Builder):**
```typescript
// Source: https://pub.dev/documentation/go_router/latest/go_router/StatefulShellRoute-class.html
StatefulShellRoute.indexedStack(
  builder: (context, state, navigationShell) {
    return AdaptiveShell(navigationShell: navigationShell);
  },
  branches: [
    StatefulShellBranch(routes: [GoRoute(path: '/dashboard', ...)]),
    StatefulShellBranch(routes: [GoRoute(path: '/items', ...)]),
    StatefulShellBranch(routes: [GoRoute(path: '/locations', ...)]),
    StatefulShellBranch(routes: [GoRoute(path: '/more', ...)]),
  ],
)
```

### Anti-Patterns to Avoid
- **Using standard `ShellRoute`**: This would lose the scroll position and sub-route depth when switching tabs (e.g., navigating from `/items/123` to Dashboard and back would return to `/items` root).
- **Manual layout switching in every screen**: All screens should be "dumb" children of the `AdaptiveShell`, which handles responsiveness centrally.

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Branch Navigation | Custom `IndexedStack` management | `StatefulShellRoute` | Handles history, URL synchronization, and Navigator persistence automatically. |
| M3 Navigation | Custom sidebar/bottom bar widgets | `NavigationBar`, `NavigationRail`, `NavigationDrawer` | Follows exact Material 3 spec for padding, elevation, and accessibility. |

## Common Pitfalls

### Pitfall 1: Global Key Collision
**What goes wrong:** `GoRouter` fails to switch branches correctly or loses state if `Navigator` keys are reused or missing.
**How to avoid:** Assign a unique `GlobalKey<NavigatorState>` to each `StatefulShellBranch`.

### Pitfall 2: Scaffold State Loss
**What goes wrong:** Rebuilding a different `Scaffold` (e.g., switching from Bottom Nav to Side Rail) might reset local UI state if the branch container isn't handled carefully.
**How to avoid:** Pass the `navigationShell` widget directly into the `body` or `Expanded` child of the new `Scaffold`.

## Code Examples

### Custom AdaptiveShell
```dart
// Based on Hoomi Breakpoints
class AdaptiveShell extends StatelessWidget {
  const AdaptiveShell({required this.navigationShell, super.key});
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    if (context.isCompact) {
      return Scaffold(
        body: navigationShell,
        bottomNavigationBar: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: navigationShell.goBranch,
          destinations: _destinations,
        ),
      );
    }
    
    return Scaffold(
      body: Row(
        children: [
          if (context.isMedium)
            NavigationRail(
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: navigationShell.goBranch,
              destinations: _railDestinations,
            )
          else // Expanded
            NavigationDrawer(
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: navigationShell.goBranch,
              children: _drawerItems,
            ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(child: navigationShell),
        ],
      ),
    );
  }
}
```

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| `ShellRoute` | `StatefulShellRoute` | GoRouter v7.0 | Parallel stacks preserve state across tabs. |
| `BottomNavigationBar` | `NavigationBar` | Material 3 | Better accessibility and modern M3 "pill" indicators. |

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `StatefulShellRoute.indexedStack` preserves state across `Scaffold` structural changes. | Architecture | Slight flicker or state reset during window resizing. [ASSUMED] |

## Open Questions

1. **How should "More" menu items (Settings, Profile) be represented in the drawer?**
   - Recommendation: In the `NavigationDrawer`, list them as individual destinations below a divider. In the `NavigationBar`, they are links within the `/more` screen.
2. **Should the app bar be global or per-screen?**
   - Recommendation: Per-screen `Scaffold` inside the branches to allow screen-specific actions (e.g., search button on items list).

## Environment Availability

| Dependency | Required By | Available | Version | Fallback |
|------------|------------|-----------|---------|----------|
| Flutter SDK | Core runtime | ✓ | 3.29.0 | — |
| go_router | Routing | ✓ | 14.1.4 | — |
| Material 3 | UI Components | ✓ | Built-in | — |

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | Flutter Test (package:test) |
| Quick run command | `flutter test test/routing/` |

### Phase Requirements → Test Map
| Req ID | Behavior | Test Type | Automated Command |
|--------|----------|-----------|-------------------|
| NAV-01 | Bottom Nav visible on narrow screens | Widget | `flutter test test/routing/shell_test.dart` |
| NAV-02 | Nav Rail visible on medium screens | Widget | `flutter test test/routing/shell_test.dart` |
| NAV-04 | Scroll position preserved across tabs | Integration | `flutter test test/routing/state_preservation_test.dart` |

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V5 Input Validation | yes | Deep link parameters must be validated/sanitized. |
| V4 Access Control | yes | Shell must be guarded by `GoRouter.redirect` (Auth check). |

## Sources

### Primary (HIGH confidence)
- `go_router` docs - `StatefulShellRoute` usage.
- `flutter.dev` - Material 3 Adaptive Navigation guidelines.
- `lib/src/utils/breakpoints.dart` - Project breakpoint definitions.

### Secondary (MEDIUM confidence)
- Community examples on `AdaptiveScaffold` vs `StatefulShellRoute` integration.

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH - go_router is the industry standard.
- Architecture: HIGH - M3 adaptive patterns are well-documented.
- Pitfalls: MEDIUM - State preservation across major Scaffold swaps can be tricky.

**Research date:** 2026-04-16
**Valid until:** 2026-05-16
