---
phase: 34-shell-and-navigation
verified: 2026-05-18T00:00:00Z
status: human_needed
score: 5/5 must-haves verified
overrides_applied: 0
human_verification:
  - test: "Tap rightmost (More) tab in compact layout"
    expected: "MoreMenuScreen opens with 7 tiles: Profile, Appearance, Home Settings, People & Roles, Security, About, Sign Out — no flat Profile tab in nav bar"
    why_human: "StatefulShellBranch index 3 / MoreMenuScreen verified in code; tab label and navigation behavior requires runtime rendering"
  - test: "Tap the Scan FAB on a physical/emulated phone (compact layout)"
    expected: "Centered raised 56dp accent-colored FAB appears above bottom bar; tapping navigates to ScannerScreen"
    why_human: "FAB code verified (heroTag scan-fab, centerFloat, accent color); visual size/raise and press behavior requires runtime"
  - test: "Observe first tab in compact bottom nav"
    expected: "Tab labeled 'Home' with Icons.home_outlined — not 'Dashboard'"
    why_human: "navigation_destinations.dart labelBuilder returns l10n.home and icon is Icons.home_outlined — visual rendering requires runtime"
  - test: "Observe bottom NavigationBar styling"
    expected: "Bar background is bgRaised color token, with 0.5dp hairlineSoft top border, visually distinct from page content"
    why_human: "DecoratedBox with bgRaised + hairlineSoft wired in adaptive_shell.dart — token-to-color rendering requires runtime/visual inspection"
  - test: "Tap Appearance tile in More menu"
    expected: "AppearanceScreen opens with: theme mode toggle, 5 accent swatch tiles (Terracotta/Forest/Indigo/Graphite/Tan), card style SegmentedButton, density SegmentedButton, language selector — each with live preview"
    why_human: "All widgets wired in code; live-preview repaint behavior requires runtime"
  - test: "Tap each accent swatch in AppearanceScreen"
    expected: "Selected palette shows checkmark; app repaints with new accent color immediately"
    why_human: "setAccentPalette() wired to appearanceNotifierProvider; theme rebuild propagation requires runtime"
---

# Phase 34: Shell & Navigation Verification Report

**Phase Goal:** The app shell matches the prototype navigation contract — More menu replaces the Profile tab, Scan renders as a raised FAB, Dashboard is labeled Home, the bottom bar uses bgRaised, and Appearance is a reachable standalone screen.
**Verified:** 2026-05-18
**Status:** human_needed
**Re-verification:** No — initial verification

## Goal Achievement

### Observable Truths

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | Tapping rightmost tab opens MoreMenuScreen listing 7 tiles — no flat Profile tab | VERIFIED | `navigation_destinations.dart` line 59-66: id='more', route='/more'; `app_router.dart` line 369-376: StatefulShellBranch[3] → MoreMenuScreen; `more_menu_screen.dart`: 6 `_tile()` calls + 1 inline ListTile = 7 tiles in order |
| 2 | Scan renders as raised 56dp accent FAB (centerFloat) above bottom bar, not a flat tab | VERIFIED | `adaptive_shell.dart` lines 91-100: `FloatingActionButton(heroTag: 'scan-fab', backgroundColor: hoomiColors.accent, elevation: 4, ...)` + line 100: `floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat`; scan removed from primaryDestinations |
| 3 | First tab labeled "Home" with home icon | VERIFIED | `navigation_destinations.dart` line 35: `icon: Icons.home_outlined`; line 254: `_dashboardLabel` returns `l10n.home`; `app_en.arb` line 71: `"home": "Home"` |
| 4 | Bottom bar uses bgRaised token + hairlineSoft 0.5dp top border | VERIFIED | `adaptive_shell.dart` lines 101-114: `DecoratedBox(decoration: BoxDecoration(color: hoomiColors.bgRaised, border: Border(top: BorderSide(color: hoomiColors.hairlineSoft, width: 0.5))))` wrapping `NavigationBar(backgroundColor: Colors.transparent, ...)` |
| 5 | AppearanceScreen reachable from More menu with theme mode, 5-accent picker, card style, density, language | VERIFIED | `more_menu_screen.dart` line 37: `context.push(AppRoutes.appearance)`; `app_router.dart` line 384: top-level GoRoute for `/appearance` → AppearanceScreen; `appearance_screen.dart`: ThemeSelectorTile + 5 _AccentSwatchTile (HoomiAccentPalette.values.map) + SegmentedButton<HoomiCardStyle> + SegmentedButton<HoomiDensity> + LanguageSelectorTile |

**Score:** 5/5 truths verified

### Required Artifacts

| Artifact | Expected | Status | Details |
|----------|----------|--------|---------|
| `lib/core/routing/navigation_destinations.dart` | 4-entry primaryDestinations: dashboard/items/analytics/more | VERIFIED | 4 entries confirmed; id='more' at index 3; Icons.home_outlined; no scan/profile |
| `lib/core/routing/app_router.dart` | 4 StatefulShellBranches; /scan and /appearance as top-level GoRoutes | VERIFIED | 4 StatefulShellBranch blocks; AppRoutes.more='/more'; AppRoutes.appearance='/appearance'; both in _protectedPaths (lines 557-558) |
| `lib/l10n/app_en.arb` | All new l10n keys for Phase 34 | VERIFIED | Keys home, more, appearance, homeSettings, peopleAndRoles, appearanceDensityCozy and others present (grep confirmed 9/9 sampled keys) |
| `lib/features/shell/ui/more_menu_screen.dart` | MoreMenuScreen with 7 ListTiles | VERIFIED | File exists; class MoreMenuScreen extends ConsumerWidget; 7 tile calls (6 via _tile helper + 1 inline); uses context.push() not context.go(); hoomiColors.danger on Sign Out |
| `lib/features/settings/ui/appearance_screen.dart` | AppearanceScreen with 5 sections | VERIFIED | File exists; class AppearanceScreen extends ConsumerWidget; ThemeSelectorTile, 5 _AccentSwatchTile, SegmentedButton<HoomiCardStyle>, SegmentedButton<HoomiDensity>, LanguageSelectorTile; HoomiColors.forAccent used |
| `lib/core/routing/adaptive_shell.dart` | FAB + styled nav bar in compact Scaffold | VERIFIED | heroTag: 'scan-fab'; centerFloat; DecoratedBox with bgRaised; Colors.transparent NavigationBar; FAB absent from medium and expanded breakpoints |

### Key Link Verification

| From | To | Via | Status | Details |
|------|----|-----|--------|---------|
| navigation_destinations.dart primaryDestinations | app_router.dart StatefulShellBranches | list index alignment — length 4 in both | VERIFIED | primaryDestinations.length=4; 4 StatefulShellBranch blocks |
| app_router.dart AppRoutes.appearance | _protectedPaths set | constant added to both | VERIFIED | Lines 458 + 558 |
| app_router.dart AppRoutes.more | _protectedPaths set | constant added to both | VERIFIED | Lines 457 + 557 |
| adaptive_shell.dart compact Scaffold | FloatingActionButton | floatingActionButton + centerFloat | VERIFIED | Lines 91-100 |
| adaptive_shell.dart compact Scaffold | NavigationBar | DecoratedBox wrapping; backgroundColor: Colors.transparent | VERIFIED | Lines 101-114 |
| MoreMenuScreen Appearance tile | AppRoutes.appearance | context.push(AppRoutes.appearance) | VERIFIED | more_menu_screen.dart line 37 |
| MoreMenuScreen | authControllerProvider.notifier.logout() | ref.read(authControllerProvider.notifier).logout() | VERIFIED | more_menu_screen.dart line 71 |
| AppearanceScreen _AccentSwatchTile | appearanceNotifierProvider | ref.watch + ref.read.notifier.setAccentPalette | VERIFIED | appearance_screen.dart lines 129, 148-150 |

### Behavioral Spot-Checks

| Behavior | Command | Result | Status |
|----------|---------|--------|--------|
| Flutter analyze — routing + screens | `flutter analyze lib/core/routing/ lib/features/shell/ui/more_menu_screen.dart lib/features/settings/ui/appearance_screen.dart` | No issues found | PASS |
| 4 StatefulShellBranches | `grep "StatefulShellBranch" app_router.dart \| wc -l` | 4 | PASS |
| No context.go() in MoreMenuScreen | `grep "context.go(" more_menu_screen.dart` | 0 matches | PASS |
| 7 tiles in MoreMenuScreen | 6 `_tile()` calls + 1 inline ListTile | 7 | PASS |
| AppRoutes.more and .appearance in _protectedPaths | `grep "AppRoutes.more\|AppRoutes.appearance" app_router.dart` | Lines 557-558 in _protectedPaths | PASS |

### Requirements Coverage

| Requirement | Source Plan | Description | Status | Evidence |
|-------------|------------|-------------|--------|---------|
| NAV-01 | 34-01, 34-03 | More menu replaces Profile tab; 7-tile list | SATISFIED | MoreMenuScreen created; profile branch removed; more branch at index 3 |
| NAV-02 | 34-01, 34-02 | Scan as raised FAB (centerFloat) | SATISFIED | FAB with centerFloat in compact Scaffold; scan removed from primaryDestinations |
| NAV-03 | 34-01 | First tab labeled "Home" | SATISFIED | labelBuilder returns l10n.home; icon: Icons.home_outlined |
| NAV-04 | 34-02 | Bottom bar bgRaised + hairlineSoft border | SATISFIED | DecoratedBox wrapping NavigationBar with bgRaised + hairlineSoft tokens |
| SCR-07 | 34-01, 34-04 | Appearance screen with all controls | SATISFIED | AppearanceScreen at /appearance with all 5 sections wired to appearanceNotifierProvider |

### Anti-Patterns Found

None detected. No TBD/FIXME/XXX markers. No stub returns. No empty handlers. All navigation uses context.push() (not go()) in MoreMenuScreen as required.

### Human Verification Required

#### 1. More Tab Navigation

**Test:** Tap rightmost tab in compact layout (phone/narrow window)
**Expected:** MoreMenuScreen opens; exactly 7 tiles visible in order: Profile, Appearance, Home Settings, People & Roles, Security, About, Sign Out
**Why human:** Shell branch navigation behavior requires runtime rendering

#### 2. Scan FAB Visual

**Test:** Observe compact layout bottom area on phone screen
**Expected:** Centered raised accent-colored FAB (56dp) floats above bottom bar at centerFloat position; tapping navigates to scanner
**Why human:** Visual elevation, size, and tap behavior requires runtime

#### 3. Home Tab Label

**Test:** Observe bottom NavigationBar first tab
**Expected:** Label "Home" with home icon — not "Dashboard"
**Why human:** l10n rendering requires runtime

#### 4. Bottom Bar Visual Styling

**Test:** Observe NavigationBar background and top edge
**Expected:** Bar uses bgRaised token (distinct from page bg), hairlineSoft 0.5dp top border visible
**Why human:** Token-to-color mapping and visual separation requires runtime/design review

#### 5. Appearance Screen Controls

**Test:** Open More > Appearance; interact with each control
**Expected:** Theme toggle, 5 named accent swatches with circular previews, card style 3-segment button, density 3-segment button, language selector — all functional
**Why human:** SegmentedButton state and live repaint behavior requires runtime

#### 6. Accent Live Preview

**Test:** Tap each accent swatch in Appearance screen
**Expected:** Checkmark appears on selected; FAB, active tab, and buttons immediately repaint with new accent color
**Why human:** Theme rebuild propagation through AppearanceNotifier requires runtime verification

---

_Verified: 2026-05-18_
_Verifier: Claude (gsd-verifier)_
