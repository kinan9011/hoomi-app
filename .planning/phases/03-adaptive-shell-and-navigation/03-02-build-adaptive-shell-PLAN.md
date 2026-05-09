---
phase: 3
plan: 03-02-build-adaptive-shell
type: execute
wave: 3
depends_on:
  - 03-01-configure-gorouter
  - 03-03-build-module-drawer
files_modified:
  - lib/core/routing/adaptive_shell.dart
  - lib/core/routing/app_router.dart
  - test/core/routing/adaptive_shell_test.dart
autonomous: true
requirements:
  - NAV-03
  - NAV-04
  - NAV-05
---

<objective>
Build the authenticated adaptive shell that switches between phone bottom navigation, tablet navigation rail, and desktop permanent sidebar while preserving StatefulShellRoute branch state.
</objective>

<requirements_addressed>
NAV-03, NAV-04, NAV-05
</requirements_addressed>

<must_haves>
<truths>
- D-05: Desktop layouts `>=900dp` use a permanent sidebar combining primary destinations, module sections, and footer actions.
- D-06: Tablet layouts `600-899dp` use compact `NavigationRail` plus hamburger-triggered temporary module drawer.
- D-07: Phone layouts `<600dp` use bottom `NavigationBar` plus app-bar hamburger.
- D-08: Each primary tab preserves its own navigation stack via `StatefulShellRoute` branches.
- UI-SPEC: Desktop does not show a hamburger button.
</truths>
</must_haves>

<threat_model>
<assets>
- authenticated shell surface
- primary navigation state
- module drawer access
</assets>
<threats>
- MEDIUM: Resizing rebuilds the shell and loses branch state.
- MEDIUM: Phone/tablet/desktop expose the wrong navigation control.
- MEDIUM: Sidebar duplicates drawer content from a separate source.
</threats>
<mitigations>
- Accept `StatefulNavigationShell navigationShell` from GoRouter and use `navigationShell.goBranch`.
- Use `LayoutBreakpoint` helpers from `breakpoints.dart`.
- Render drawer/sidebar from `navigation_destinations.dart` and `ModuleDrawer`-compatible section builders.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Create AdaptiveShell widget</title>
<read_first>
- `lib/core/routing/app_router.dart`
- `lib/core/routing/module_drawer.dart`
- `lib/core/routing/navigation_destinations.dart`
- `lib/core/theme/breakpoints.dart`
- `lib/core/theme/hoomi_spacing.dart`
- `lib/l10n/app_localizations.dart`
- `.planning/phases/03-adaptive-shell-and-navigation/03-UI-SPEC.md`
</read_first>
<action>
Create `lib/core/routing/adaptive_shell.dart` with:
- `class AdaptiveShell extends ConsumerWidget`.
- required constructor field `StatefulNavigationShell navigationShell`.
- compact branch: `Scaffold(appBar: AppBar(title: Text(l10n.appTitle), leading: IconButton(tooltip: l10n.openModuleDrawer, icon: Icon(Icons.menu), ...)), body: navigationShell, bottomNavigationBar: NavigationBar(...))`.
- medium branch: `Scaffold(appBar: same hamburger app bar, body: Row(children: [NavigationRail(...), Expanded(child: navigationShell)]))`.
- expanded branch: `Scaffold(body: Row(children: [HoomiSidebar or desktop sidebar widget width between 280 and 320, VerticalDivider(width: 1), Expanded(child: navigationShell)]))`.
- primary destination order: Dashboard, Items, Scan, Analytics, Profile.
- `navigationShell.goBranch(index, initialLocation: index == navigationShell.currentIndex)` on destination selection.
- no hamburger/menu button in expanded layout.
- every icon-only button has tooltip `l10n.openModuleDrawer`.
</action>
<acceptance_criteria>
- `test -f lib/core/routing/adaptive_shell.dart` exits 0.
- `grep -q "class AdaptiveShell" lib/core/routing/adaptive_shell.dart` exits 0.
- `grep -q "StatefulNavigationShell" lib/core/routing/adaptive_shell.dart` exits 0.
- `grep -q "NavigationBar" lib/core/routing/adaptive_shell.dart` exits 0.
- `grep -q "NavigationRail" lib/core/routing/adaptive_shell.dart` exits 0.
- `grep -q "goBranch" lib/core/routing/adaptive_shell.dart` exits 0.
- `grep -q "openModuleDrawer" lib/core/routing/adaptive_shell.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Connect AdaptiveShell to StatefulShellRoute</title>
<read_first>
- `lib/core/routing/app_router.dart`
- `lib/core/routing/adaptive_shell.dart`
- `lib/core/routing/navigation_destinations.dart`
</read_first>
<action>
Update `lib/core/routing/app_router.dart` so the `StatefulShellRoute.indexedStack` builder returns:

```dart
AdaptiveShell(navigationShell: navigationShell)
```

Make sure `AdaptiveShell` receives the real `StatefulNavigationShell`, not a manually built child widget. Keep all branch routes unchanged.
</action>
<acceptance_criteria>
- `grep -q "AdaptiveShell" lib/core/routing/app_router.dart` exits 0.
- `grep -q "navigationShell: navigationShell" lib/core/routing/app_router.dart` exits 0.
- `grep -q "StatefulShellRoute.indexedStack" lib/core/routing/app_router.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Add adaptive shell tests</title>
<read_first>
- `test/core/routing/app_router_test.dart`
- `lib/core/routing/adaptive_shell.dart`
- `lib/core/routing/module_drawer.dart`
- `lib/core/theme/breakpoints.dart`
</read_first>
<action>
Create `test/core/routing/adaptive_shell_test.dart` verifying with authenticated auth state:
- width `390` renders a `NavigationBar` and an `Open Module Drawer` tooltip/button.
- width `700` renders a `NavigationRail` and an `Open Module Drawer` tooltip/button.
- width `1200` renders sidebar text including Dashboard, Items, Pantry, Settings, and Sign Out, and does not render an `Open Module Drawer` button.
- tapping primary destinations changes route content for Items and Profile.

Use `tester.view.physicalSize` and `tester.view.devicePixelRatio = 1` as existing auth tests do.

Run:

```bash
flutter test test/core/routing/adaptive_shell_test.dart
```
</action>
<acceptance_criteria>
- `test -f test/core/routing/adaptive_shell_test.dart` exits 0.
- `grep -q "NavigationBar" test/core/routing/adaptive_shell_test.dart` exits 0.
- `grep -q "NavigationRail" test/core/routing/adaptive_shell_test.dart` exits 0.
- `grep -q "Open Module Drawer" test/core/routing/adaptive_shell_test.dart` exits 0.
- `grep -q "1200" test/core/routing/adaptive_shell_test.dart` exits 0.
- `flutter test test/core/routing/adaptive_shell_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/core/routing/adaptive_shell_test.dart`
- `flutter test test/core/routing/app_router_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- Authenticated shell adapts at the Hoomi breakpoints.
- Primary tabs remain exactly Dashboard, Items, Scan, Analytics, Profile.
- Desktop sidebar includes module sections and footer actions without a hamburger.
</success_criteria>
