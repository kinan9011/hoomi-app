# Phase 34: Shell & Navigation — Research

**Researched:** 2026-05-18
**Domain:** Flutter GoRouter / StatefulShellRoute, AdaptiveShell, L10n, AppearanceNotifier
**Confidence:** HIGH (all findings from direct codebase inspection)

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- D-01: Remove scan `StatefulShellBranch` entirely — 4 branches remain: dashboard (0), items (1), analytics (2), more (3)
- D-02: `/scan` becomes a top-level `GoRoute` pushed on top of the shell
- D-03: FAB calls `context.go(AppRoutes.scan)` directly
- D-04: `primaryDestinations` drops scan entry; index shift: analytics 3→2, profile replaced by more at 3
- D-05: Profile `StatefulShellBranch` replaced with More branch at `/more`
- D-06: `MoreMenuScreen` at `lib/features/shell/ui/more_menu_screen.dart`
- D-07: More menu lists 7 items: Profile, Appearance, Home Settings, People & Roles, Security, About, Sign Out
- D-08: Sign Out uses `authControllerProvider.notifier.logout()`
- D-09: `/more` added to `AppRoutes`, `HoomiNavigationDestination` gets id='more'
- D-10: Dashboard icon → `Icons.home_outlined`, label key → `l10n.home`
- D-11: Route stays `/dashboard`
- D-12: `NavigationBar` uses `bgRaised` as background color
- D-13: `hairlineSoft` top border via `DecoratedBox`/`Container` above NavigationBar
- D-14: `AppearanceScreen` at `lib/features/settings/ui/appearance_screen.dart`
- D-15: Reads/writes `appearanceNotifierProvider` directly
- D-16: 5 swatch tiles; tap calls `notifier.setAccentPalette(palette)` — live repaint
- D-17: Swatch tile: filled circle in accent color, label, checkmark when selected
- D-18: Reuses `language_selector_tile.dart`
- D-19: Reuses `theme_selector_tile.dart`
- D-20: Card style selector: 3 options (flat/outlined/elevated) — segmented or radio tiles
- D-21: Density selector: 3 options (compact/comfortable/cozy)
- D-22: Desktop sidebar gets "More" group replacing Profile direct link
- D-23: Navigation rail: removes scan, adds More as last item
- D-24: FAB only on mobile; desktop uses Cmd+N quick create
- D-25: Dashboard label renamed "Home" everywhere

### Claude's Discretion
- Exact More menu tile layout/styling — basic ListTile is fine
- FAB size/elevation/offset — follow 56dp spec
- `AppRoutes.more` constant naming — follow existing pattern

### Deferred Ideas (OUT OF SCOPE)
- More menu tile visual redesign — Phase 39
- Profile screen content restyling — Phase 39
- Home Settings hub, People & Roles screen — Phase 39
</user_constraints>

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| NAV-01 | Profile tab opens More menu screen listing profile, appearance, home settings, people & roles, security, about, sign out | D-05/D-06/D-07 confirmed; `/profile` and `/settings/about` routes already exist in branch 0 |
| NAV-02 | Scan renders as raised 56dp accent FAB above bottom bar center, not flat tab | `FloatingActionButtonLocation.centerDocked` confirmed; existing FAB pattern in items/dashboard screens |
| NAV-03 | Dashboard tab labeled "Home" with home icon | `l10n.dashboard` string exists — needs new `home` key OR string update; `Icons.home_outlined` confirmed |
| NAV-04 | Bottom bar uses bgRaised token + hairlineSoft top border | `HoomiColors.bgRaised` and `HoomiColors.hairlineSoft` tokens confirmed in Phase 33 output |
| SCR-07 | Appearance screen with theme toggle, 5-option accent picker, card style, density, language | All four setters confirmed on `AppearanceNotifier`; all enum values confirmed |
</phase_requirements>

---

## Summary

The current shell has 5 `StatefulShellBranch` entries (dashboard, items, scan, analytics, profile). Phase 34 restructures it to 4 branches by removing scan (moves to top-level route) and replacing profile with a new More branch. Every index reference in `adaptive_shell.dart` (`selectedIndex`, `goBranch()`) is purely driven by `widget.navigationShell.currentIndex` — no hardcoded integers in the switch — so the index shift is safe as long as `primaryDestinations` and the branches stay in sync.

The FAB for scan is a navigation FAB (not a modal FAB like `QuickCreateFab`). Flutter's `Scaffold.floatingActionButton` + `FloatingActionButtonLocation.centerDocked` is the standard pattern. The compact Scaffold in `adaptive_shell.dart` already has a `bottomNavigationBar`; adding `floatingActionButton` + `centerDocked` makes the FAB dock in the notch above the bar. The `NavigationBar` widget supports a notch implicitly when a FAB is docked.

The `AppearanceScreen` is purely additive — it wires four already-implemented setters (`setThemeMode`, `setAccentPalette`, `setDensity`, `setCardStyle`) from `AppearanceNotifier` to UI widgets. No new state management needed. The two existing tiles (`ThemeSelectorTile`, `LanguageSelectorTile`) can be embedded directly.

**Primary recommendation:** Follow all locked decisions verbatim. The only design judgment is the scan FAB layout and the accent swatch tile widget (new, ~30 lines each).

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Bottom bar index routing | Shell (AdaptiveShell) | GoRouter (StatefulShellRoute) | Shell owns UI; GoRouter owns state |
| Scan navigation | GoRouter top-level route | Shell FAB (trigger) | Scan has no bottom bar — must be outside StatefulShellRoute |
| More menu content | Shell feature (MoreMenuScreen) | GoRouter (push targets) | Content is shell concern; targets are existing routes |
| Appearance persistence | AppearanceNotifier (settings/data) | SharedPreferences (env) | Phase 33 established this layer |
| Desktop sidebar More group | Shell (AdaptiveShell._DesktopSidebar) | — | Already renders primaryDestinations inline |

---

## Standard Stack

No new packages. All capabilities use existing dependencies.

| Library | Current Use | Phase 34 Use |
|---------|-------------|--------------|
| `go_router` | StatefulShellRoute, GoRoute | Same; add top-level GoRoute for `/scan` |
| `flutter_riverpod` | All providers | `appearanceNotifierProvider` in AppearanceScreen |
| `flutter/material.dart` | All widgets | `FloatingActionButton`, `FloatingActionButtonLocation.centerDocked` |

---

## Package Legitimacy Audit

No new packages installed in this phase.

---

## Architecture Patterns

### System Architecture Diagram

```
User taps bottom bar tab (index 0-3)
    → AdaptiveShell._goToBranch(index)
    → navigationShell.goBranch(index)
    → StatefulShellRoute renders branch screen

User taps Scan FAB
    → context.go(AppRoutes.scan)      [top-level GoRoute, NO shell wrapper]
    → ScannerScreen (full-screen, no bottom bar)

User taps More tab (index 3)
    → goBranch(3)
    → MoreMenuScreen
    → context.push(AppRoutes.profile / AppRoutes.appearance / ...)
```

### Recommended Project Structure

```
lib/
├── core/routing/
│   ├── adaptive_shell.dart          # MODIFIED: 4 branches, FAB, bgRaised bar, More group in sidebar
│   ├── app_router.dart              # MODIFIED: remove scan branch, add /more branch, /scan top-level, /appearance route
│   └── navigation_destinations.dart # MODIFIED: drop scan, rename dashboard→home, add more
├── features/
│   ├── shell/
│   │   └── ui/
│   │       └── more_menu_screen.dart  # NEW
│   └── settings/
│       └── ui/
│           ├── appearance_screen.dart  # NEW
│           └── widgets/
│               └── accent_swatch_tile.dart  # NEW (or inline in appearance_screen.dart)
└── l10n/
    └── app_en.arb                  # MODIFIED: add home, more, appearance keys
```

### Pattern 1: GoRouter 4-Branch Restructuring

**What:** Remove `StatefulShellBranch` for scan (index 2) and profile (index 4). Add More branch. Move `/scan` to a top-level `GoRoute` outside the `StatefulShellRoute`.

**Critical detail:** `/scan` currently lives in branch index 2. All routes in the `StatefulShellBranch` for scan (`/scan`) must move to a sibling-level `GoRoute` under the root `routes` list. The `ScannerScreen` import remains; only its placement in the route tree changes.

```dart
// Source: direct codebase inspection of app_router.dart
// BEFORE — inside StatefulShellRoute.indexedStack branches:
StatefulShellBranch(routes: [GoRoute(path: AppRoutes.scan, ...)]),  // index 2
StatefulShellBranch(routes: [GoRoute(path: AppRoutes.profile, ...)]), // index 4

// AFTER — branches (4 total):
// index 0: dashboard branch (unchanged except icon/label)
// index 1: items branch (unchanged)
// index 2: analytics branch (was 3)
// index 3: more branch (new, /more → MoreMenuScreen)

// AFTER — top-level sibling GoRoute (no shell):
GoRoute(path: AppRoutes.scan, builder: (_, __) => const ScannerScreen()),
// /more subroutes: appearance pushed from More menu
GoRoute(path: AppRoutes.appearance, builder: (_, __) => const AppearanceScreen()),
```

**`goBranch()` index mapping:** `navigationShell.goBranch(index)` uses the branch position in the `branches` list. After removing scan and profile and adding more:
- Old index 3 (analytics) → new index 2 ✓
- Old index 4 (profile) → replaced by new index 3 (more) ✓

No code in `_goToBranch` hardcodes indices — it passes whatever index the bar/rail/sidebar provides. The only requirement is that `primaryDestinations` list length equals branch count (4 each).

### Pattern 2: FAB Above NavigationBar (NAV-02)

**What:** 56dp centered FAB rendered above the NavigationBar using `floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked`.

**Flutter behavior:** When a Scaffold has both `bottomNavigationBar` and `floatingActionButton` with `centerDocked`, the FAB sits in a notch at the center top edge of the bottom bar. `NavigationBar` (M3) does NOT cut a notch automatically — it renders the FAB overlapping on top of the bar.

**Recommended approach:** Use `floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat` instead of `centerDocked`. `centerFloat` positions the FAB above the bottom bar with a standard margin — no notch needed, FAB visually floats above the bar. This is the correct pattern for M3 NavigationBar (not BottomNavigationBar which supported notching).

**Alternative:** Wrap the Scaffold body + NavigationBar in a Stack and position FAB manually. This is more code and harder to maintain.

```dart
// Source: direct codebase inspection — adaptive_shell.dart compact Scaffold
// Inside LayoutBreakpoint.compact Scaffold:
floatingActionButton: FloatingActionButton(
  heroTag: 'scan-fab',
  backgroundColor: hoomiColors.accent,
  foregroundColor: hoomiColors.accentInk,
  elevation: 4,
  onPressed: () => context.go(AppRoutes.scan),
  child: const Icon(Icons.qr_code_scanner_outlined),
),
floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
```

**Desktop/tablet:** FAB only rendered on compact breakpoint (condition: `breakpoint == LayoutBreakpoint.compact`). The medium (NavigationRail) and expanded (sidebar) layouts do not show the FAB — per D-24.

**`heroTag` requirement:** Other screens (`QuickCreateFab`, item FABs) use their own `heroTag` values. The scan FAB must set `heroTag: 'scan-fab'` to prevent hero animation conflicts when navigating between screens.

### Pattern 3: bgRaised Bottom Bar Styling (NAV-04)

**What:** Wrap the `NavigationBar` in a `ColoredBox`/`Container` with `HoomiColors.bgRaised` and add a `hairlineSoft` top border.

```dart
// Source: direct codebase inspection — adaptive_shell.dart + hoomi_colors.dart
final hoomiColors = Theme.of(context).extension<HoomiColors>()!;

// bottomNavigationBar value:
DecoratedBox(
  decoration: BoxDecoration(
    color: hoomiColors.bgRaised,
    border: Border(
      top: BorderSide(color: hoomiColors.hairlineSoft, width: 0.5),
    ),
  ),
  child: NavigationBar(
    backgroundColor: Colors.transparent,   // let DecoratedBox provide color
    selectedIndex: widget.navigationShell.currentIndex,
    destinations: _primaryNavigationDestinations(l10n),
    onDestinationSelected: (index) => _goToBranch(index),
  ),
)
```

**Note:** `NavigationBar.backgroundColor` defaults to `colorScheme.surface`. Setting it to `Colors.transparent` lets the parent `DecoratedBox` own the color. The FAB is not inside this widget tree — it's on the Scaffold directly.

### Pattern 4: MoreMenuScreen

**What:** A standard `ConsumerWidget` Scaffold screen listing 7 navigation items via `ListTile`. Lives in `lib/features/shell/ui/more_menu_screen.dart` — the `shell/ui/` subdirectory is new (currently only `shell/widgets/` exists).

```dart
// Source: settings_screen.dart pattern (direct codebase inspection)
class MoreMenuScreen extends ConsumerWidget {
  const MoreMenuScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.more)),
      body: ListView(children: [
        ListTile(leading: Icon(Icons.person_outline), title: Text(l10n.profile),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push(AppRoutes.profile)),
        ListTile(leading: Icon(Icons.palette_outlined), title: Text(l10n.appearance),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push(AppRoutes.appearance)),
        // ... home settings, people & roles (stubs pushing to /settings/collection, /settings/members)
        ListTile(leading: Icon(Icons.shield_outlined), title: Text(l10n.security),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push(AppRoutes.profileSecurity)),
        ListTile(leading: Icon(Icons.info_outline), title: Text(l10n.aboutTitle),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push(AppRoutes.settingsAbout)),
        ListTile(leading: Icon(Icons.logout), title: Text(l10n.signOut),
          onTap: () => ref.read(authControllerProvider.notifier).logout()),
      ]),
    );
  }
}
```

**Routes for D-07 items:**
| More item | Route | Exists? |
|-----------|-------|---------|
| Profile | `AppRoutes.profile` = `/profile` | Yes — branch 4 currently |
| Appearance | `AppRoutes.appearance` = `/appearance` (NEW) | No — needs adding |
| Home Settings | `AppRoutes.settingsCollection` = `/settings/collection` | Yes |
| People & Roles | `AppRoutes.settingsMembers` = `/settings/members` | Yes |
| Security | `AppRoutes.profileSecurity` = `/profile/security` | Yes |
| About | `AppRoutes.settingsAbout` = `/settings/about` | Yes |
| Sign Out | `authControllerProvider.notifier.logout()` | Yes |

**Critical:** `/profile` and its sub-routes (`/profile/security`) currently live inside the profile `StatefulShellBranch`. After removing that branch, these routes must move to a top-level location accessible via `context.push`. They can move to branch 0 (dashboard branch already contains many top-level routes like `/settings`, `/notifications`, etc.) — the pattern is established.

### Pattern 5: AppearanceScreen Composition (SCR-07)

**What:** A `ConsumerWidget` Scaffold screen with a `ListView` of sections.

**Reusable widgets (embed directly):**
- `ThemeSelectorTile` — watches `themeModeNotifierProvider`, writes via `appearanceNotifierProvider.notifier.setThemeMode()`
- `LanguageSelectorTile` — watches `localeNotifierProvider`

**New widgets needed:**
1. `_AccentSwatchTile` (private to `appearance_screen.dart` or own file) — one tile per `HoomiAccentPalette` value (5 tiles: terracotta, forest, indigo, graphite, tan)
2. `_CardStyleSelector` — 3-option segmented/radio row for `HoomiCardStyle` (flat, outlined, elevated)
3. `_DensitySelector` — 3-option segmented/radio row for `HoomiDensity` (compact, comfortable, cozy)

**`AppearanceNotifier` setter names (verified from source):**
- `setAccentPalette(HoomiAccentPalette p)` ✓
- `setDensity(HoomiDensity d)` ✓
- `setCardStyle(HoomiCardStyle s)` ✓
- `setThemeMode(ThemeMode m)` ✓

**Accent swatch tile pattern:**
```dart
// Source: appearance_notifier.dart + hoomi_colors.dart inspection
// HoomiAccentPalette: terracotta, forest, indigo, graphite, tan (5 values)
// HoomiColors.forAccent(palette, brightness) generates the accent color

class _AccentSwatchTile extends ConsumerWidget {
  const _AccentSwatchTile({required this.palette});
  final HoomiAccentPalette palette;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(appearanceNotifierProvider).accentPalette == palette;
    final brightness = Theme.of(context).brightness;
    final accentColor = HoomiColors.forAccent(palette, brightness).accent;
    return ListTile(
      leading: CircleAvatar(backgroundColor: accentColor, radius: 16),
      title: Text(palette.name),  // "terracotta" etc — can be mapped to display names
      trailing: selected ? const Icon(Icons.check) : null,
      onTap: () => ref.read(appearanceNotifierProvider.notifier).setAccentPalette(palette),
    );
  }
}
```

**Card style / density selectors:** Follow `ThemeSelectorTile` pattern — `ListTile` with `SegmentedButton<EnumType>` as subtitle. All three enum values fit in one row.

```dart
// HoomiCardStyle.values: flat, outlined, elevated
// HoomiDensity.values: compact, comfortable, cozy
SegmentedButton<HoomiCardStyle>(
  segments: [
    ButtonSegment(value: HoomiCardStyle.flat, label: Text('Flat')),
    ButtonSegment(value: HoomiCardStyle.outlined, label: Text('Outlined')),
    ButtonSegment(value: HoomiCardStyle.elevated, label: Text('Elevated')),
  ],
  selected: {ref.watch(appearanceNotifierProvider).cardStyle},
  onSelectionChanged: (s) => ref.read(appearanceNotifierProvider.notifier).setCardStyle(s.first),
)
```

### Pattern 6: Desktop Sidebar Restructuring (D-22)

**What:** Replace `primaryDestinations.last` (profile) with More group. Current `_DesktopSidebar` uses `List.generate(primaryDestinations.length, ...)` to render primary tabs as `ListTile`s. After Phase 34, the More `ListTile` navigates to `goBranch(3)` as before.

**Sidebar More group:** The 7 More items can be rendered as a secondary `Column` below the primary destinations, similar to how `ModuleNavigationSections` renders footer items. For Phase 34 (D-22), the simplest approach is to let More tab in the sidebar call `onPrimarySelected(3)` and show `MoreMenuScreen` in the main content area — exactly like how other tabs work. This requires no additional sidebar change beyond the `primaryDestinations` list update.

**Desktop "inline More group" (if desired):** Only needed if the sidebar should expand the More items without navigating. Not required by D-22 — D-22 says "More group replacing Profile direct link", which is satisfied by the More `ListTile` navigating to the More branch.

### Anti-Patterns to Avoid

- **Hardcoding branch indices in `_goToBranch` calls:** The method signature takes `int index` from `onDestinationSelected`. The safety comes from keeping `primaryDestinations.length == branches.length`. Don't add a separate switch statement mapping destination IDs to indices.
- **Putting `/profile` routes inside MoreMenuScreen:** Routes must stay in GoRouter config, not inside screen widgets. MoreMenuScreen only calls `context.push(route)`.
- **`centerDocked` with M3 NavigationBar:** M3 `NavigationBar` does not cut a FAB notch — use `centerFloat` instead.
- **`Colors.transparent` without setting parent background:** Always set the parent `DecoratedBox`/`Container` color to `hoomiColors.bgRaised` before setting `NavigationBar.backgroundColor` to transparent.

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| FAB above bottom bar | Custom Stack/Positioned | `FloatingActionButtonLocation.centerFloat` | Standard Flutter API; handles safe area, RTL, keyboard avoiding |
| Appearance persistence | Manual SharedPreferences calls | `AppearanceNotifier.setX()` from Phase 33 | Already implemented, tested, safe-defaults |
| Accent color computation | Manual color math | `HoomiColors.forAccent(palette, brightness).accent` | OKLCH math already in `HoomiColors.oklchToColor()` |
| Sign out from More menu | Custom auth logic | `authControllerProvider.notifier.logout()` | Existing pattern used in settings + module drawer |

---

## L10n Gaps

**Keys that EXIST (no addition needed):**
- `dashboard` → "Dashboard" (currently used for tab label and screen title)
- `scan` → "Scan"
- `analytics` → "Analytics"
- `profile` → "Profile"
- `settings` → "Settings"
- `signOut` → "Sign Out"
- `aboutTitle` → "About"
- `settingsSectionAppearance` → "Appearance" (section header, can reuse)

**Keys that are MISSING and must be added to `app_en.arb`:**

| Key | Value | Used By |
|-----|-------|---------|
| `home` | `"Home"` | Dashboard tab label (D-10, NAV-03) |
| `more` | `"More"` | More tab label + MoreMenuScreen AppBar title |
| `appearance` | `"Appearance"` | AppearanceScreen AppBar title + More menu tile |
| `appearanceAccentPalette` | `"Accent Color"` | Appearance screen section header |
| `appearanceCardStyle` | `"Card Style"` | Appearance screen section header |
| `appearanceDensity` | `"Density"` | Appearance screen section header |
| `appearancePaletteTermcotta` | `"Terracotta"` | Accent swatch label |
| `appearancePaletteForest` | `"Forest"` | Accent swatch label |
| `appearancePaletteIndigo` | `"Indigo"` | Accent swatch label |
| `appearancePaletteGraphite` | `"Graphite"` | Accent swatch label |
| `appearancePaletteTan` | `"Tan"` | Accent swatch label |
| `appearanceCardFlat` | `"Flat"` | Card style button segment label |
| `appearanceCardOutlined` | `"Outlined"` | Card style button segment label |
| `appearanceCardElevated` | `"Elevated"` | Card style button segment label |
| `appearanceDensityCompact` | `"Compact"` | Density button segment label |
| `appearanceDensityComfortable` | `"Comfortable"` | Density button segment label |
| `appearanceDensityCozy` | `"Cozy"` | Density button segment label |

**Note on `dashboard` key:** The existing value is `"Dashboard"`. D-10 requires the tab label to read "Home". Options:
1. Add new `home` key → use `l10n.home` for the tab label only; keep `l10n.dashboard` for screen AppBar title
2. Update the `dashboard` key value to "Home" → breaks the AppBar title of DashboardScreen

**Recommended:** Option 1 — add `home` key, use it only in `navigation_destinations.dart` for the tab label. `DashboardScreen` AppBar keeps `l10n.dashboard` / `l10n.dashboardTitle`. This matches the prototype contract (tab = "Home", screen title = "Dashboard").

---

## Breaking Changes & Migration Notes

### Index Shift (CRITICAL)

**Before:** scan=2, analytics=3, profile=4
**After:** analytics=2, more=3

Impact locations in `adaptive_shell.dart`:
- `NavigationBar.selectedIndex: widget.navigationShell.currentIndex` — no change needed; GoRouter tracks current branch automatically
- `NavigationRail.selectedIndex: widget.navigationShell.currentIndex` — same
- `_DesktopSidebar(selectedIndex: widget.navigationShell.currentIndex)` — same
- `_goToBranch(index)` calls `goBranch(index)` — no change
- `List.generate(primaryDestinations.length, ...)` in sidebar — automatically correct once `primaryDestinations` is updated

**The only thing that breaks if indices are wrong:** if any code does `goBranch(hardcoded_number)`. Search result confirms none exists — `_goToBranch` is the single entry point.

### Profile Routes Moving Out of StatefulShellBranch

`/profile` and `/profile/security` currently live inside `StatefulShellBranch` index 4. After removing that branch, they must be placed elsewhere in the route tree to remain accessible via `context.push`.

**Correct target:** Add them as `GoRoute` entries inside the dashboard branch (index 0), consistent with `/settings`, `/notifications`, `/api-keys`, etc. which already live there. This is how `context.push(AppRoutes.profile)` will resolve after the branch is removed.

```dart
// In dashboard StatefulShellBranch, add:
GoRoute(
  path: AppRoutes.profile,
  builder: (context, state) => const ProfileScreen(),
  routes: [
    GoRoute(
      path: 'security',
      builder: (context, state) => const SecurityScreen(),
    ),
  ],
),
```

**`_protectedPaths` set:** `AppRoutes.profile` and `AppRoutes.profileSecurity` are currently in `_protectedPaths`. No change needed — they stay there.

### `/scan` in `_protectedPaths`

`AppRoutes.scan` is in `_protectedPaths`. This is still correct — it just moves from a branch to a top-level route. No change to `_protectedPaths`.

### `AppRoutes.appearance` is New

`/appearance` does not exist today. Must be added to `AppRoutes` constants and `_protectedPaths`. Not needed in `_isProtectedPath` prefix checks (no sub-routes).

### `navigation_destinations.dart` — `destinationByRoute()`

`destinationByRoute('/scan')` is called from `_buildPlaceholderScreen`. After removing scan from `primaryDestinations`, this function returns `null` for `/scan`. That's fine — `/scan` is no longer a placeholder; it's a real screen. But verify no other call site uses `destinationByRoute('/profile')` — that will also return null after profile is removed from primaryDestinations (check: `_buildPlaceholderScreen` only calls it for placeholder routes, and profile has a real screen, so this is safe).

---

## Common Pitfalls

### Pitfall 1: FAB Hero Tag Conflict
**What goes wrong:** Multiple screens in the app (`items_list_screen.dart`, `dashboard_screen.dart`) mount `QuickCreateFab` which uses a default `heroTag`. Adding a scan FAB to the shell without an explicit `heroTag` causes a "Multiple heroes" assertion during navigation.
**Why it happens:** Flutter requires unique `heroTag` per `FloatingActionButton` in the widget tree.
**How to avoid:** Set `heroTag: 'scan-fab'` explicitly on the scan FAB.
**Warning signs:** Flutter assertion error mentioning "there are multiple heroes that share the same tag."

### Pitfall 2: NavigationBar backgroundColor vs. parent color
**What goes wrong:** Setting `NavigationBar(backgroundColor: hoomiColors.bgRaised)` but not adding the `hairlineSoft` border — the border requirement is missed.
**Why it happens:** Two separate visual requirements conflated into one change.
**How to avoid:** Always wrap with `DecoratedBox` first (adds border), then set `backgroundColor: Colors.transparent` on the `NavigationBar` to let the box color show through.
**Warning signs:** Bottom bar color correct but no top border visible.

### Pitfall 3: `context.push` vs `context.go` for More Menu Items
**What goes wrong:** Using `context.go(AppRoutes.profile)` from `MoreMenuScreen` replaces the current shell location, popping back to the root shell stack. Then pressing back returns to `/more` correctly but the branch stack is lost.
**Why it happens:** `go()` replaces; `push()` stacks on top.
**How to avoid:** All More menu item navigation uses `context.push(route)`. Only FAB scan uses `context.go(AppRoutes.scan)` (replacing is correct there — no back needed from scanner).
**Warning signs:** Navigating from More menu and pressing back takes user to unexpected screen.

### Pitfall 4: `HoomiColors.forAccent()` is Expensive (Color Math)
**What goes wrong:** Calling `HoomiColors.forAccent(palette, brightness)` inside `build()` on every frame for all 5 swatch tiles — triggers OKLCH math 5x per build.
**Why it happens:** `forAccent` calls `oklchToColor()` ~15 times per palette.
**How to avoid:** Cache the `accent` color in a local variable or compute once outside the build method: `final accentColor = HoomiColors.forAccent(palette, brightness).accent;` is fine inside `build()` since it's called once per tile, not in a loop. For the full palette grid (5 tiles), this is ~75 trig calls total — negligible on rebuild. No optimization needed.
**Warning signs:** Only matters if swatch tiles are inside an `AnimatedBuilder` or similar.

### Pitfall 5: `/more` Route Conflict with `ModuleDrawer`
**What goes wrong:** `ModuleDrawer` and `module_drawer.dart` reference `destinationByRoute` and the footer destinations. Adding `/more` does not conflict with existing drawer routes, but if `/more` is accidentally added to `allNavigationDestinations` (which feeds the drawer), it appears as a drawer item.
**Why it happens:** `allNavigationDestinations` concatenates all sections.
**How to avoid:** Do not add More to `allNavigationDestinations`. The More destination is only in `primaryDestinations` (for the bottom bar/rail/sidebar). The `moduleDestinations` and `footerDestinations` lists are unchanged.

---

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | Flutter test (built-in) |
| Config file | none (standard flutter test) |
| Quick run | `flutter test test/core/routing/` |
| Full suite | `flutter test` |

### Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command | Notes |
|--------|----------|-----------|-------------------|-------|
| NAV-01 | More tab (index 3) renders MoreMenuScreen | Widget | `flutter test test/features/shell/` | Wave 0 gap |
| NAV-01 | More menu lists 7 items | Widget | same | Wave 0 gap |
| NAV-02 | Scan FAB present in compact layout | Widget | `flutter test test/core/routing/adaptive_shell_test.dart` | Wave 0 gap |
| NAV-02 | Scan FAB absent in expanded/medium layout | Widget | same | Wave 0 gap |
| NAV-03 | Dashboard tab label = "Home" | Widget | same | Wave 0 gap |
| NAV-04 | NavigationBar uses bgRaised background | Widget | same | Visual — may be manual |
| SCR-07 | AppearanceScreen renders 5 accent swatches | Widget | `flutter test test/features/settings/` | Wave 0 gap |
| SCR-07 | Tapping swatch updates appearanceNotifier | Widget + Provider | same | Wave 0 gap |

### Wave 0 Gaps
- [ ] `test/core/routing/adaptive_shell_test.dart` — compact/medium/expanded layout, FAB presence, branch count
- [ ] `test/features/shell/more_menu_screen_test.dart` — 7 items present, sign-out calls logout
- [ ] `test/features/settings/appearance_screen_test.dart` — 5 swatches, each calls setAccentPalette

---

## Security Domain

No authentication, authorization, or data-sensitive changes in this phase. All navigation targets are existing protected routes. No ASVS categories apply beyond the existing session guard already in GoRouter's `redirect` function (unchanged).

---

## Open Questions

1. **`l10n.dashboard` in DashboardScreen AppBar:** The `DashboardScreen` uses `l10n.dashboardTitle` ("Dashboard") for its AppBar — not `l10n.dashboard`. So changing `l10n.dashboard` to "Home" would only affect the navigation destination label. This is safe — but confirm `dashboardTitle` key value ("Dashboard") vs `dashboard` key ("Dashboard") are both kept as-is, with new `home` key = "Home".
   - Recommendation: Add `home` key; use it only in `navigation_destinations.dart` dashboard entry.

2. **`/profile` route placement after branch removal:** Confirmed that dashboard branch already hosts many non-dashboard routes (`/settings`, `/notifications`, etc.). Moving `/profile` there is consistent. No conflict detected.
   - What's unclear: Whether `context.go('/dashboard')` still works as the fallback in redirect — yes, because `/dashboard` stays in branch 0.

3. **More menu "Home Settings" and "People & Roles" target routes:** D-07 lists these as More menu items. "Home Settings" likely maps to `/settings/collection`; "People & Roles" to `/settings/members`. Both routes exist. L10n keys for the tile labels are not in `app_en.arb` — need `homeSettings` and `peopleAndRoles` keys, OR reuse `collectionSettingsTile` and `membersTile`.
   - Recommendation: Reuse existing keys (`l10n.collectionSettingsTile` and `l10n.membersTile`) for More menu tiles to avoid new keys.

---

## Sources

### Primary (HIGH confidence — direct codebase inspection)
- `lib/core/routing/adaptive_shell.dart` — shell structure, `_goToBranch`, `_DesktopSidebar`
- `lib/core/routing/app_router.dart` — branch definitions, `AppRoutes`, `_protectedPaths`
- `lib/core/routing/navigation_destinations.dart` — `primaryDestinations` list (5 items confirmed)
- `lib/features/settings/data/appearance_notifier.dart` — setter names, provider name, enum values
- `lib/core/theme/hoomi_colors.dart` — `bgRaised`, `hairlineSoft`, `HoomiColors.forAccent()`
- `lib/core/theme/hoomi_spacing.dart` — `HoomiDensity`, `HoomiCardStyle` enum values
- `lib/l10n/app_en.arb` — all existing l10n keys checked
- `lib/features/settings/ui/settings_screen.dart` — ListTile/section patterns
- `lib/features/settings/ui/widgets/theme_selector_tile.dart` — SegmentedButton widget pattern
- `lib/features/settings/ui/widgets/language_selector_tile.dart` — same pattern

### Secondary (MEDIUM confidence)
- Flutter documentation: `FloatingActionButtonLocation.centerFloat` vs `centerDocked` behavior with M3 NavigationBar — [ASSUMED] based on M3 spec knowledge; verify with `flutter test` render output

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `FloatingActionButtonLocation.centerFloat` is correct for M3 NavigationBar (not centerDocked) | FAB Pattern | If wrong: FAB appears in notch or below bar — visual defect, easy to fix |
| A2 | `HoomiColors.forAccent(palette, brightness)` call inside `build()` is not a perf issue for 5 tiles | AppearanceScreen | If wrong: minor jank on appearance screen rebuild — fixable by caching |

---

## Metadata

**Confidence breakdown:**
- Branch restructuring approach: HIGH — direct code inspection of all affected files
- FAB centerFloat recommendation: MEDIUM — A1 assumed
- AppearanceScreen composition: HIGH — all APIs confirmed from source
- L10n gaps: HIGH — full arb file scanned

**Research date:** 2026-05-18
**Valid until:** 2026-06-18 (stable Flutter/GoRouter — 30 days)

---

## RESEARCH COMPLETE
