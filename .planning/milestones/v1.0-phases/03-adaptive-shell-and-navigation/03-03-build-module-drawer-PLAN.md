---
phase: 3
plan: 03-03-build-module-drawer
type: execute
wave: 1
depends_on:
  - 03-04-add-placeholder-screens-for-all-tab-targets
files_modified:
  - lib/core/routing/navigation_destinations.dart
  - lib/core/routing/module_drawer.dart
  - test/core/routing/module_drawer_test.dart
autonomous: true
requirements:
  - NAV-05
  - NAV-06
---

<objective>
Create the static Phase 3 navigation destination registry and module drawer/sidebar content with pinned modules, all modules, settings, and sign out.
</objective>

<requirements_addressed>
NAV-05, NAV-06
</requirements_addressed>

<must_haves>
<truths>
- D-09: Show pinned modules plus the broader planned All Modules list.
- D-10: Not-yet-implemented modules navigate to placeholder routes; do not disable them and do not show subscription upgrade prompts.
- D-11: Hardcoded module definitions include label, icon, route, section, and status; avoid subscription tiers, dynamic counts, badges, and product metadata.
- D-12: Settings and Sign out belong in drawer/sidebar footer.
- UI-SPEC: Footer actions are ordered Settings then Sign Out.
</truths>
</must_haves>

<threat_model>
<assets>
- module navigation surface
- sign-out action
- static route registry
</assets>
<threats>
- HIGH: Sign out row clears UI state without calling `AuthController.logout`.
- MEDIUM: Module rows show subscription/paywall copy before Phase 9.
- MEDIUM: Drawer and router use divergent route definitions.
</threats>
<mitigations>
- `ModuleDrawer` sign out receives or reads a callback that calls `authControllerProvider.notifier.logout`.
- Static destination registry excludes subscription tiers, badges, and counts.
- Drawer/sidebar/router all import `navigation_destinations.dart`.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Add static navigation destination registry</title>
<read_first>
- `.planning/phases/03-adaptive-shell-and-navigation/03-CONTEXT.md`
- `.planning/phases/03-adaptive-shell-and-navigation/03-UI-SPEC.md`
- `lib/l10n/app_localizations.dart`
</read_first>
<action>
Create `lib/core/routing/navigation_destinations.dart` with:
- `enum HoomiDestinationSection { primary, pinnedModules, allModules, footer }`.
- `class HoomiNavigationDestination` with fields `String id`, `String route`, `IconData icon`, `HoomiDestinationSection section`, `String Function(AppLocalizations l10n) labelBuilder`, `String Function(AppLocalizations l10n)? placeholderTitleBuilder`, `String Function(AppLocalizations l10n)? placeholderBodyBuilder`.
- primary destinations in this exact order and route:
  1. dashboard -> `/dashboard`
  2. items -> `/items`
  3. scan -> `/scan`
  4. analytics -> `/analytics`
  5. profile -> `/profile`
- pinned modules:
  - inventory -> `/items`
  - pantry -> `/pantry`
  - shopping -> `/shopping`
  - recipes -> `/recipes`
- all modules:
  - threeDPrinting -> `/3d-printing`
  - subscriptions -> `/subscriptions`
  - chores -> `/chores`
  - equipment -> `/equipment`
  - backups -> `/backups`
  - notifications -> `/notifications`
  - collections -> `/collections`
- footer destinations:
  - settings -> `/settings`
  - signOut with no route or route value `sign-out` only if the class requires a string.

Use Material icons that match the UI-SPEC labels.
</action>
<acceptance_criteria>
- `test -f lib/core/routing/navigation_destinations.dart` exits 0.
- `grep -q "class HoomiNavigationDestination" lib/core/routing/navigation_destinations.dart` exits 0.
- `grep -q "primaryDestinations" lib/core/routing/navigation_destinations.dart` exits 0.
- `grep -q "/dashboard" lib/core/routing/navigation_destinations.dart` exits 0.
- `grep -q "/3d-printing" lib/core/routing/navigation_destinations.dart` exits 0.
- `! grep -q "tier\\|subscriptionTier\\|badge\\|count" lib/core/routing/navigation_destinations.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Build module drawer and reusable sidebar sections</title>
<read_first>
- `lib/core/routing/navigation_destinations.dart`
- `lib/features/auth/auth_controller.dart`
- `lib/core/theme/hoomi_spacing.dart`
- `lib/core/theme/hoomi_colors.dart`
- `lib/l10n/app_localizations.dart`
</read_first>
<action>
Create `lib/core/routing/module_drawer.dart` with:
- `class ModuleDrawer extends ConsumerWidget`.
- optional constructor fields `String? selectedRoute` and `void Function(String route)? onNavigate`.
- pinned modules section title `l10n.pinnedModules`.
- all modules section title `l10n.allModules`.
- footer entries in this exact order: settings then sign out.
- settings calls `onNavigate?.call(AppRoutes.settings)` or `context.go('/settings')` after app router constants exist.
- sign out calls `ref.read(authControllerProvider.notifier).logout()`.
- selected route visual state based on exact `destination.route == selectedRoute`.
- no counts, badges, subscription tiers, upgrade prompts, or disabled module rows.

If direct `context.go` import would create a cycle before `app_router.dart` exists, keep drawer navigation callback-based in this plan and let the shell/router pass the callback in later plans.
</action>
<acceptance_criteria>
- `test -f lib/core/routing/module_drawer.dart` exits 0.
- `grep -q "class ModuleDrawer" lib/core/routing/module_drawer.dart` exits 0.
- `grep -q "pinnedModules" lib/core/routing/module_drawer.dart` exits 0.
- `grep -q "allModules" lib/core/routing/module_drawer.dart` exits 0.
- `grep -q "logout" lib/core/routing/module_drawer.dart` exits 0.
- `! grep -q "Upgrade\\|subscription\\|badge\\|count" lib/core/routing/module_drawer.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Add module drawer tests</title>
<read_first>
- `test/features/auth/auth_app_flow_test.dart`
- `lib/core/routing/module_drawer.dart`
- `lib/core/routing/navigation_destinations.dart`
- `lib/features/auth/auth_controller.dart`
</read_first>
<action>
Create `test/core/routing/module_drawer_test.dart` verifying:
- pinned modules render Inventory, Pantry, Shopping, and Recipes.
- all modules render 3D Printing, Subscriptions, Chores, Equipment, Backups, Notifications, and Collections.
- footer renders Settings before Sign Out.
- tapping Sign Out calls a test auth controller `logout`.
- no text matching `Upgrade`, `Subscription required`, or `badge` appears.

Run:

```bash
flutter test test/core/routing/module_drawer_test.dart
```
</action>
<acceptance_criteria>
- `test -f test/core/routing/module_drawer_test.dart` exits 0.
- `grep -q "Pantry" test/core/routing/module_drawer_test.dart` exits 0.
- `grep -q "Sign Out" test/core/routing/module_drawer_test.dart` exits 0.
- `grep -q "logout" test/core/routing/module_drawer_test.dart` exits 0.
- `flutter test test/core/routing/module_drawer_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/core/routing/module_drawer_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- Drawer/sidebar content has one static source of truth.
- All Phase 3 modules are visible and navigable by route metadata.
- Sign out is wired through the auth controller and no subscription gating appears.
</success_criteria>
