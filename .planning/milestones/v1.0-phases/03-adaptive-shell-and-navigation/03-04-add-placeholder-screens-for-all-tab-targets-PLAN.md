---
phase: 3
plan: 03-04-add-placeholder-screens-for-all-tab-targets
type: execute
wave: 1
depends_on: []
files_modified:
  - lib/core/widgets/feature_placeholder_view.dart
  - lib/features/dashboard/ui/dashboard_screen.dart
  - lib/features/items/ui/items_list_screen.dart
  - lib/features/scanner/ui/scanner_screen.dart
  - lib/features/analytics/ui/analytics_screen.dart
  - lib/features/profile/ui/profile_screen.dart
  - lib/l10n/app_en.arb
  - lib/l10n/app_ar.arb
  - lib/l10n/app_localizations.dart
  - lib/l10n/app_localizations_en.dart
  - lib/l10n/app_localizations_ar.dart
  - test/core/widgets/feature_placeholder_view_test.dart
autonomous: true
requirements:
  - NAV-04
  - NAV-06
---

<objective>
Add the shared placeholder view, localized Phase 3 navigation copy, and route-ready placeholder screens for the five primary tab targets before router wiring consumes them.
</objective>

<requirements_addressed>
NAV-04, NAV-06
</requirements_addressed>

<must_haves>
<truths>
- D-13: The five primary tab placeholders are lightweight coming-next pages with title, localized description, relevant icon, and disabled action where useful.
- D-14: Use one reusable feature placeholder component configured per tab/module.
- D-16: Placeholder actions may be visible but must be disabled with localized coming-soon copy.
- UI-SPEC: Placeholder pages must not require feature data providers.
- UI-SPEC: All visible copy is localized in English and Arabic.
</truths>
</must_haves>

<threat_model>
<assets>
- route placeholder surface
- localized navigation copy
- future feature ownership boundaries
</assets>
<threats>
- MEDIUM: Placeholders accidentally import future feature controllers or repositories.
- MEDIUM: English-only labels break Arabic/RTL route readiness.
- LOW: Disabled actions are wired to fake snackbar behavior.
</threats>
<mitigations>
- Keep `FeaturePlaceholderView` dependency-free except Flutter, Hoomi widgets/tokens, and localized strings passed by callers.
- Add English and Arabic ARB keys in the same task and run `flutter gen-l10n`.
- Render disabled action with `onPressed: null`; do not attach callbacks.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Add reusable feature placeholder view</title>
<read_first>
- `lib/core/widgets/empty_state_view.dart`
- `lib/core/widgets/hoomi_card.dart`
- `lib/core/theme/hoomi_spacing.dart`
- `lib/core/theme/hoomi_colors.dart`
- `.planning/phases/03-adaptive-shell-and-navigation/03-UI-SPEC.md`
</read_first>
<action>
Create `lib/core/widgets/feature_placeholder_view.dart` with:
- `class FeaturePlaceholderView extends StatelessWidget`.
- constructor fields: `IconData icon`, `String title`, `String body`, `String? actionLabel`.
- centered content under `SafeArea`.
- one optional `HoomiCard` or neutral surface constrained to `BoxConstraints(maxWidth: 560)`.
- icon size `64`.
- title from `Theme.of(context).textTheme.headlineSmall` or equivalent theme role.
- body from `Theme.of(context).textTheme.bodyMedium`.
- disabled action rendered as `FilledButton(onPressed: null, child: Text(actionLabel))` only when `actionLabel != null`.
- no Riverpod imports, no feature controller imports, no `ScaffoldMessenger`, and no fake callbacks.
</action>
<acceptance_criteria>
- `test -f lib/core/widgets/feature_placeholder_view.dart` exits 0.
- `grep -q "class FeaturePlaceholderView" lib/core/widgets/feature_placeholder_view.dart` exits 0.
- `grep -q "BoxConstraints(maxWidth: 560" lib/core/widgets/feature_placeholder_view.dart` exits 0.
- `grep -q "onPressed: null" lib/core/widgets/feature_placeholder_view.dart` exits 0.
- `! grep -q "flutter_riverpod" lib/core/widgets/feature_placeholder_view.dart` exits 0.
- `! grep -q "ScaffoldMessenger" lib/core/widgets/feature_placeholder_view.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Add localized placeholder and module copy</title>
<read_first>
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`
- `.planning/phases/03-adaptive-shell-and-navigation/03-UI-SPEC.md`
</read_first>
<action>
Add matching English and Arabic ARB keys:

`openModuleDrawer`, `pinnedModules`, `allModules`, `comingSoon`, `returnToDashboard`, `routeOpenError`, `featureComingNext`, `dashboardPlaceholderTitle`, `dashboardPlaceholderBody`, `itemsPlaceholderTitle`, `itemsPlaceholderBody`, `scannerPlaceholderTitle`, `scannerPlaceholderBody`, `analyticsPlaceholderTitle`, `analyticsPlaceholderBody`, `profilePlaceholderTitle`, `profilePlaceholderBody`, `settingsPlaceholderTitle`, `settingsPlaceholderBody`, `modulePlaceholderTitle`, `modulePlaceholderBody`, `inventoryModule`, `pantryModule`, `shoppingModule`, `recipesModule`, `threeDPrintingModule`, `subscriptionsModule`, `choresModule`, `equipmentModule`, `backupsModule`, `notificationsModule`, `collectionsModule`.

Use the UI-SPEC English copy exactly for the five primary placeholder titles and bodies:
- `Dashboard Coming Next`
- `Your home inventory overview will appear here after the dashboard phase.`
- `Items Coming Next`
- `Search, filters, and inventory lists will appear here after the items phase.`
- `Scanner Coming Next`
- `Barcode and QR scanning will appear here after the scanner phase.`
- `Analytics Coming Next`
- `Charts and inventory insights will appear here after the analytics work is ready.`
- `Profile Coming Next`
- `Profile details and account controls will appear here after the profile phase.`

Run `flutter gen-l10n` after editing ARB files.
</action>
<acceptance_criteria>
- `grep -q "\"openModuleDrawer\"" lib/l10n/app_en.arb` exits 0.
- `grep -q "\"openModuleDrawer\"" lib/l10n/app_ar.arb` exits 0.
- `grep -q "\"dashboardPlaceholderTitle\": \"Dashboard Coming Next\"" lib/l10n/app_en.arb` exits 0.
- `grep -q "\"modulePlaceholderBody\"" lib/l10n/app_ar.arb` exits 0.
- `flutter gen-l10n` exits 0.
- `grep -q "String get openModuleDrawer" lib/l10n/app_localizations.dart` exits 0.
- `grep -q "String get dashboardPlaceholderTitle" lib/l10n/app_localizations_en.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Add five primary placeholder screens</title>
<read_first>
- `lib/core/widgets/feature_placeholder_view.dart`
- `lib/l10n/app_localizations.dart`
- `lib/features/auth/ui/authenticated_placeholder_screen.dart`
- `.planning/phases/03-adaptive-shell-and-navigation/03-UI-SPEC.md`
</read_first>
<action>
Create these files:
- `lib/features/dashboard/ui/dashboard_screen.dart`
- `lib/features/items/ui/items_list_screen.dart`
- `lib/features/scanner/ui/scanner_screen.dart`
- `lib/features/analytics/ui/analytics_screen.dart`
- `lib/features/profile/ui/profile_screen.dart`

Each file must define one public stateless widget:
- `DashboardScreen`
- `ItemsListScreen`
- `ScannerScreen`
- `AnalyticsScreen`
- `ProfileScreen`

Each widget must return `FeaturePlaceholderView` with the matching localized title/body and icon:
- Dashboard: `Icons.dashboard_outlined`, `dashboardPlaceholderTitle`, `dashboardPlaceholderBody`
- Items: `Icons.inventory_2_outlined`, `itemsPlaceholderTitle`, `itemsPlaceholderBody`
- Scanner: `Icons.qr_code_scanner_outlined`, `scannerPlaceholderTitle`, `scannerPlaceholderBody`
- Analytics: `Icons.analytics_outlined`, `analyticsPlaceholderTitle`, `analyticsPlaceholderBody`
- Profile: `Icons.person_outline`, `profilePlaceholderTitle`, `profilePlaceholderBody`

Pass `actionLabel: l10n.comingSoon` for each placeholder.
</action>
<acceptance_criteria>
- `test -f lib/features/dashboard/ui/dashboard_screen.dart` exits 0.
- `grep -q "class DashboardScreen" lib/features/dashboard/ui/dashboard_screen.dart` exits 0.
- `grep -q "FeaturePlaceholderView" lib/features/items/ui/items_list_screen.dart` exits 0.
- `grep -q "scannerPlaceholderTitle" lib/features/scanner/ui/scanner_screen.dart` exits 0.
- `grep -q "analyticsPlaceholderBody" lib/features/analytics/ui/analytics_screen.dart` exits 0.
- `grep -q "profilePlaceholderTitle" lib/features/profile/ui/profile_screen.dart` exits 0.
- `! grep -R "Repository\\|ControllerProvider" lib/features/dashboard/ui lib/features/items/ui lib/features/scanner/ui lib/features/analytics/ui lib/features/profile/ui` exits 0.
</acceptance_criteria>
</task>

<task id="04" type="execute">
<title>Add focused placeholder widget tests</title>
<read_first>
- `test/features/auth/auth_app_flow_test.dart`
- `lib/core/widgets/feature_placeholder_view.dart`
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`
</read_first>
<action>
Create `test/core/widgets/feature_placeholder_view_test.dart` verifying:
- `FeaturePlaceholderView` renders title and body.
- optional action label renders a disabled `FilledButton`.
- widget pumps under `MaterialApp` without Riverpod providers.

Run:

```bash
flutter test test/core/widgets/feature_placeholder_view_test.dart
```
</action>
<acceptance_criteria>
- `test -f test/core/widgets/feature_placeholder_view_test.dart` exits 0.
- `grep -q "FeaturePlaceholderView" test/core/widgets/feature_placeholder_view_test.dart` exits 0.
- `grep -q "onPressed" test/core/widgets/feature_placeholder_view_test.dart` exits 0 OR `grep -q "isNull" test/core/widgets/feature_placeholder_view_test.dart` exits 0.
- `flutter test test/core/widgets/feature_placeholder_view_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter gen-l10n`
- `flutter test test/core/widgets/feature_placeholder_view_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- Five primary placeholder screens exist and use one shared placeholder component.
- Placeholder copy is localized in English and Arabic.
- Placeholders are route-ready and do not import future feature data providers.
</success_criteria>
