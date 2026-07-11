# Phase 34: Shell & Navigation - Context

**Gathered:** 2026-05-18
**Status:** Ready for planning

<domain>
## Phase Boundary

The app shell matches the prototype navigation contract — More menu replaces the Profile tab, Scan renders as a raised FAB, Dashboard is labeled Home, the bottom bar uses bgRaised, and Appearance is a reachable standalone screen.

**Requirements:** NAV-01, NAV-02, NAV-03, NAV-04, SCR-07

**Success Criteria:**
1. Tapping the rightmost tab opens a More menu screen listing Profile, Appearance, Home Settings, People & Roles, Security, About, and Sign Out — there is no flat Profile tab
2. Scan affordance renders as a raised 56dp accent-colored FAB centered above the bottom bar, not a flat tab item
3. First tab is labeled "Home" with a home icon (not "Dashboard")
4. Bottom bar background uses bgRaised token with a hairlineSoft top border
5. Appearance screen is reachable from More menu and provides theme mode toggle, accent palette picker (5 options with live preview), card style selector, density selector, and language picker

**Out of scope for Phase 34:**
- Feature screen token migration (Phases 35–40)
- More menu list tile design/styling (Phase 39 handles Settings & Profile screen restyling)

</domain>

<decisions>
## Implementation Decisions

### GoRouter Shell Architecture (Scan FAB)
- **D-01:** Remove scan from `StatefulShellBranch` list entirely — 4 branches remain: dashboard (0), items (1), analytics (2), more (3)
- **D-02:** `/scan` route moves out of the shell branches — becomes a top-level `GoRoute` pushed on top of the shell (no bottom bar when scanning)
- **D-03:** FAB in `adaptive_shell.dart` calls `context.go(AppRoutes.scan)` directly — no branch index involved
- **D-04:** `primaryDestinations` in `navigation_destinations.dart` drops scan entry; scan index shift: analytics 3→2, more 4→3 (profile removed, more added)

### More Menu Tab
- **D-05:** Profile `StatefulShellBranch` replaced with More branch at route `/more`
- **D-06:** New `MoreMenuScreen` widget at `lib/features/shell/ui/more_menu_screen.dart` (shell feature, not settings)
- **D-07:** More menu lists 7 items: Profile, Appearance, Home Settings, People & Roles, Security, About, Sign Out — each navigates to its existing route
- **D-08:** Sign Out on More menu uses existing `authControllerProvider.notifier.logout()` pattern
- **D-09:** `/more` added to `AppRoutes` constants; `HoomiNavigationDestination` updated with id='more', label via l10n key

### Dashboard Rename
- **D-10:** `dashboard` destination: icon changes to `Icons.home_outlined`, label key changes to `l10n.home` (or `l10n.dashboard` renamed — check existing l10n key before creating new one)
- **D-11:** Route stays `/dashboard` — no route change, only label/icon update

### Bottom Bar Styling (NAV-04)
- **D-12:** `NavigationBar` in `adaptive_shell.dart` wrapped with `ColoredBox(color: HoomiColors.bgRaised)` or `backgroundColor: HoomiColors.bgRaised` property
- **D-13:** `hairlineSoft` top border added — `DecoratedBox` or `Container` with `Border(top: BorderSide(color: HoomiColors.hairlineSoft, width: 0.5))` above NavigationBar

### Appearance Screen (SCR-07)
- **D-14:** New `AppearanceScreen` at `lib/features/settings/ui/appearance_screen.dart`
- **D-15:** Reads/writes `appearanceNotifierProvider` directly (AppearanceNotifier from Phase 33)
- **D-16:** Accent palette picker: 5 swatch tiles (one per HoomiAccentPalette value). Tapping a swatch calls `notifier.updateAccentPalette(palette)` — app repaints immediately (the running app IS the live preview). No separate preview widget.
- **D-17:** Swatch tile shows: filled circle in accent primary color, label (e.g., "Terracotta"), checkmark indicator when selected
- **D-18:** Reuses existing `language_selector_tile.dart` widget for language picker section
- **D-19:** Reuses existing `theme_selector_tile.dart` widget for theme mode toggle (or adapts it)
- **D-20:** Card style selector: 3 options (flat/outlined/elevated) rendered as segmented-style row or radio tiles
- **D-21:** Density selector: 3 options (compact/comfortable/cozy) — same pattern as card style

### Desktop/Adaptive Shell Parity
- **D-22:** Desktop sidebar `_DesktopSidebar` gets a "More" group section replacing the Profile direct link — lists same 7 More menu items as direct navigation links (no bottom sheet/overlay needed on desktop)
- **D-23:** Navigation rail (tablet) removes scan item, adds More as bottom item
- **D-24:** FAB only rendered on mobile (inside `NavigationBar` wrapper) — desktop uses existing Cmd+N quick create shortcut
- **D-25:** Dashboard label renamed "Home" universally (sidebar, rail, bottom bar)

### Claude's Discretion
- Exact More menu tile layout/styling (icon size, padding) — follow Phase 39 direction for settings screen patterns; basic ListTile is fine for now
- FAB size/elevation/offset above NavigationBar — follow 56dp spec, standard `FloatingActionButton` or custom
- `AppRoutes.more` constant naming convention — follow existing pattern in app_router.dart

</decisions>

<specifics>
## Specific Ideas

- FAB positioned centered above bottom bar using `Scaffold.floatingActionButton` + `FloatingActionButtonLocation.centerDocked` or custom Stack overlay in AdaptiveShell
- HoomiColors tokens `bgRaised` and `hairlineSoft` are available from Phase 33 — use them directly
- More menu Sign Out should show confirmation or go directly (match existing sign-out behavior in desktop sidebar)
- L10n key for "Home" — check if `l10n.home` already exists before adding; if `l10n.dashboard` is reusable with string update, prefer that

</specifics>

<canonical_refs>
## Canonical References

### Design & Requirements
- `docs/design/project/Hoomi Mobile App.html` — 37-screen prototype; nav bar and More menu screen reference
- `.planning/REQUIREMENTS.md` §NAV, §SCR-07 — locked requirements for this phase
- `.planning/ROADMAP.md` §Phase 34 — success criteria

### Phase 33 Output (foundational)
- `lib/core/theme/hoomi_colors.dart` — HoomiColors.bgRaised, HoomiColors.hairlineSoft tokens
- `lib/features/settings/data/appearance_notifier.dart` — AppearanceNotifier, AppearanceState, appearanceNotifierProvider

### Shell Infrastructure
- `lib/core/routing/adaptive_shell.dart` — main shell widget (mobile + desktop + rail)
- `lib/core/routing/navigation_destinations.dart` — primaryDestinations, HoomiNavigationDestination
- `lib/core/routing/app_router.dart` — GoRouter branches, AppRoutes constants, scan/profile branches to restructure

### Existing Reusable Widgets
- `lib/features/settings/ui/widgets/language_selector_tile.dart` — language picker tile
- `lib/features/settings/ui/widgets/theme_selector_tile.dart` — theme mode tile

</canonical_refs>

<code_context>
## Existing Code Insights

### Current Shell Branch Indices (BEFORE Phase 34)
```
index 0 → dashboard → /dashboard → DashboardScreen
index 1 → items     → /items     → ItemsListScreen (with sub-routes)
index 2 → scan      → /scan      → ScannerScreen       ← REMOVE this branch
index 3 → analytics → /analytics → AnalyticsScreen
index 4 → profile   → /profile   → ProfileScreen (with sub-routes)  ← REPLACE with More
```

### Target Shell Branch Indices (AFTER Phase 34)
```
index 0 → dashboard → /dashboard → DashboardScreen  (icon+label change)
index 1 → items     → /items     → ItemsListScreen
index 2 → analytics → /analytics → AnalyticsScreen
index 3 → more      → /more      → MoreMenuScreen   ← NEW
```
`/scan` → top-level GoRoute (no shell, full-screen push)

### AppearanceNotifier (Phase 33 output)
- `appearanceNotifierProvider` → `AppearanceNotifier` with `updateAccentPalette()`, `updateDensity()`, `updateCardStyle()`, `updateThemeMode()`
- All 4 fields persist to SharedPreferences automatically

### Desktop Sidebar Pattern
- `_DesktopSidebar` in `adaptive_shell.dart` currently renders footer destinations (Settings, Sign Out) separately
- Profile link rendered via `primaryDestinations.last` — needs refactoring to show More menu items inline

### Quick Create FAB
- Existing `QuickCreateFab.show(context, ref)` pattern for modal FAB — scan FAB is a navigation FAB, different pattern (navigate vs show modal)

</code_context>

<deferred>
## Deferred Ideas

- More menu tile visual redesign (icon tiles, card layout) — Phase 39 handles Settings & Profile restyling
- Profile screen content restyling — Phase 39
- Home Settings hub, People & Roles screen — Phase 39

</deferred>

---

*Phase: 34-shell-and-navigation*
*Context gathered: 2026-05-18*
