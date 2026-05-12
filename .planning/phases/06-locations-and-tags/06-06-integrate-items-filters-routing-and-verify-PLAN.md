---
phase: 6
plan: 06-06-integrate-items-filters-routing-and-verify
type: execute
wave: 6
depends_on:
  - 06-03-build-location-tree-management
  - 06-04-build-tag-board-management
  - 06-05-add-reusable-taxonomy-pickers
files_modified:
  - lib/features/items/ui/widgets/items_filter_sheet.dart
  - lib/features/items/ui/widgets/bulk_action_sheet.dart
  - lib/features/items/ui/widgets/active_filter_chips.dart
  - lib/features/items/data/items_controller.dart
  - lib/core/routing/app_router.dart
  - lib/core/routing/navigation_destinations.dart
  - lib/l10n/app_en.arb
  - lib/l10n/app_ar.arb
  - lib/l10n/app_localizations.dart
  - lib/l10n/app_localizations_en.dart
  - lib/l10n/app_localizations_ar.dart
  - test/features/items/items_controller_test.dart
  - test/features/items/items_list_screen_test.dart
  - test/core/routing/app_router_test.dart
autonomous: true
requirements:
  - LOCT-01
  - LOCT-02
  - LOCT-03
  - LOCT-04
  - INTG-02
  - INTG-03
  - INTG-05
must_haves:
  truths:
    - "Phase 5 manual location/tag ID fields are replaced with searchable taxonomy pickers."
    - "ItemsQuery still serializes selected IDs to `locations` and `tags`."
    - "Bulk actions still submit `set_location`, `add_tags`, and `remove_tags` with expected value formats."
    - "Locations screen is reachable through authenticated routing without changing primary tab order."
    - "All Phase 6 visible copy is localized in English and Arabic."
    - "D-13: Replace Phase 5 manual location/tag ID filter fields with searchable multi-select pickers."
    - "D-14: Picker widgets are owned by the locations/tags feature and consumed by the items UI."
    - "D-15: Pickers replace manual values for Phase 5 bulk actions: set location, add tags, and remove tags."
    - "D-16: Deleted taxonomy IDs are pruned from active item filters with a visible localized note."
    - "D-17: Phase 6 tag integration uses tags and `/api/v1/tags`, not labels."
  artifacts:
    - path: "lib/features/items/ui/widgets/items_filter_sheet.dart"
      provides: "Picker-backed item filters"
    - path: "lib/features/items/ui/widgets/bulk_action_sheet.dart"
      provides: "Picker-backed taxonomy bulk action values"
    - path: "lib/core/routing/app_router.dart"
      provides: "Authenticated locations route"
---

<objective>
Wire taxonomy pickers into item filters and bulk actions, expose the Locations screen through routing, add localization, regenerate code, and run final Phase 6 verification.
</objective>

<requirements_addressed>
LOCT-01, LOCT-02, LOCT-03, LOCT-04, INTG-02, INTG-03, INTG-05
</requirements_addressed>

<threat_model>
<assets>
- item filter query semantics
- bulk edit request values
- authenticated routing
- localized user-facing copy
</assets>
<threats>
- T-06-16: HIGH regression risk if picker integration changes `ItemsQuery` backend parameters.
- T-06-17: HIGH data integrity risk if bulk add/remove tag submits names instead of IDs.
- T-06-18: MEDIUM navigation risk if the new route is reachable without auth protection.
- T-06-19: MEDIUM localization risk if Phase 6 strings are hardcoded or generated files are stale.
</threats>
<mitigations>
- Keep `ItemsQuery` untouched except for stale ID pruning support and test query serialization.
- Widget/unit tests assert bulk actions submit IDs in existing string formats.
- Add locations route to `_protectedPaths` and router tests.
- Add ARB keys, run `flutter gen-l10n`, build runner, analysis, focused tests, and full tests.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Replace Items filter manual ID inputs with taxonomy pickers</title>
<files>lib/features/items/ui/widgets/items_filter_sheet.dart, lib/features/items/ui/widgets/active_filter_chips.dart, test/features/items/items_list_screen_test.dart</files>
<read_first>
- `lib/features/items/ui/widgets/items_filter_sheet.dart`
- `lib/features/items/ui/widgets/active_filter_chips.dart`
- `lib/features/items/models/item_models.dart`
- `lib/features/locations/ui/widgets/taxonomy_picker.dart`
- `lib/features/locations/ui/widgets/taxonomy_picker_field.dart`
- `.planning/phases/06-locations-and-tags/06-UI-SPEC.md`
</read_first>
<action>
Replace `TokenizedIdInput` usage for location and tag filters with taxonomy picker field widgets. Selected location IDs must still be passed to `onApply(locationIds: ...)`; selected tag IDs must still be passed to `onApply(tagIds: ...)`.

Update active filter chips to display taxonomy names when available from the taxonomy controller and fall back to localized ID labels for stale selections. Keep includeArchived, photo filter, sort, page size, clear-all, and remove-one behavior unchanged.
</action>
<verify>
<automated>flutter test test/features/items/items_list_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "TokenizedIdInput" lib/features/items/ui/widgets/items_filter_sheet.dart` exits 1.
- `grep -q "TaxonomyPickerField" lib/features/items/ui/widgets/items_filter_sheet.dart` exits 0.
- `grep -q "locationIds" lib/features/items/ui/widgets/items_filter_sheet.dart` exits 0.
- `grep -q "tagIds" lib/features/items/ui/widgets/items_filter_sheet.dart` exits 0.
- `flutter test test/features/items/items_list_screen_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Replace bulk taxonomy values with pickers and prune stale filters</title>
<files>lib/features/items/ui/widgets/bulk_action_sheet.dart, lib/features/items/data/items_controller.dart, test/features/items/items_controller_test.dart, test/features/items/items_list_screen_test.dart</files>
<read_first>
- `lib/features/items/ui/widgets/bulk_action_sheet.dart`
- `lib/features/items/data/items_controller.dart`
- `lib/features/items/models/item_models.dart`
- `lib/features/locations/data/taxonomy_controller.dart`
- `lib/features/locations/ui/widgets/taxonomy_picker_field.dart`
- `.planning/phases/06-locations-and-tags/06-CONTEXT.md`
</read_first>
<action>
Replace bulk action `TokenizedIdInput` usage for `set_location`, `add_tags`, and `remove_tags` with taxonomy picker fields. Preserve `set_field` quantity text input exactly.

For submit values, keep existing backend formats: `set_location` sends the selected location ID, `add_tags` sends comma-separated selected tag IDs, and `remove_tags` sends comma-separated selected tag IDs.

Add an `ItemsController` method that prunes stale location and tag IDs from the active query and reloads page 1 when pruning changes the query. It must expose a way for UI to show the localized stale taxonomy note after pruning.
</action>
<verify>
<automated>flutter test test/features/items/items_controller_test.dart test/features/items/items_list_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "TokenizedIdInput" lib/features/items/ui/widgets/bulk_action_sheet.dart` exits 1.
- `grep -q "BulkEditAction.setField" lib/features/items/ui/widgets/bulk_action_sheet.dart` exits 0.
- `grep -q "join(',')" lib/features/items/ui/widgets/bulk_action_sheet.dart` exits 0.
- `grep -q "prune" lib/features/items/data/items_controller.dart` exits 0.
- `grep -q "stale" lib/features/items/data/items_controller.dart` exits 0.
- `flutter test test/features/items/items_controller_test.dart test/features/items/items_list_screen_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Add authenticated Locations route and navigation metadata</title>
<files>lib/core/routing/app_router.dart, lib/core/routing/navigation_destinations.dart, test/core/routing/app_router_test.dart</files>
<read_first>
- `lib/core/routing/app_router.dart`
- `lib/core/routing/navigation_destinations.dart`
- `lib/core/routing/module_drawer.dart`
- `test/core/routing/app_router_test.dart`
- `lib/features/locations/ui/locations_screen.dart`
</read_first>
<action>
Add `AppRoutes.locations = '/locations'`, protect it in `_protectedPaths`, import `LocationsScreen`, and add a GoRoute that builds `LocationsScreen`.

Add destination metadata so authenticated users can open Locations from the module drawer without changing the five primary tab branches. Use Material icon `Icons.account_tree_outlined` or another locations-appropriate Material icon. Router tests must override taxonomy providers and assert authenticated `/locations` renders the Locations screen while unauthenticated `/locations` redirects to login with a `from` query.
</action>
<verify>
<automated>flutter test test/core/routing/app_router_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "static const locations = '/locations'" lib/core/routing/app_router.dart` exits 0.
- `grep -q "LocationsScreen" lib/core/routing/app_router.dart` exits 0.
- `grep -q "AppRoutes.locations" lib/core/routing/app_router.dart` exits 0.
- `grep -q "locations" lib/core/routing/navigation_destinations.dart` exits 0.
- `grep -q "/locations" test/core/routing/app_router_test.dart` exits 0.
- `flutter test test/core/routing/app_router_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="04" type="execute">
<title>Add localization, regenerate code, and run final verification</title>
<files>lib/l10n/app_en.arb, lib/l10n/app_ar.arb, lib/l10n/app_localizations.dart, lib/l10n/app_localizations_en.dart, lib/l10n/app_localizations_ar.dart</files>
<read_first>
- `.planning/phases/06-locations-and-tags/06-UI-SPEC.md`
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`
- `lib/features/locations/ui/locations_screen.dart`
- `lib/features/tags/ui/widgets/tag_board_section.dart`
- `lib/features/items/ui/widgets/items_filter_sheet.dart`
- `lib/features/items/ui/widgets/bulk_action_sheet.dart`
</read_first>
<action>
Add English and Arabic ARB keys for every visible Phase 6 label, tooltip, status, empty state, inline error, retry action, picker label, mutation note, delete warning, and confirmation action listed in the UI-SPEC copywriting contract.

Run `flutter gen-l10n`, `dart run build_runner build --delete-conflicting-outputs`, `flutter analyze --no-fatal-infos`, `flutter test test/features/locations test/features/tags test/features/items test/core/routing/app_router_test.dart`, and `flutter test`.

If Linux desktop smoke testing is available, run `flutter run -d linux` and record the result in the summary. If it is not available, record why it was skipped.
</action>
<verify>
<automated>flutter gen-l10n && dart run build_runner build --delete-conflicting-outputs && flutter analyze --no-fatal-infos && flutter test test/features/locations test/features/tags test/features/items test/core/routing/app_router_test.dart && flutter test</automated>
</verify>
<acceptance_criteria>
- `grep -q "locationsTitle" lib/l10n/app_localizations.dart` exits 0.
- `grep -q "tagsTitle" lib/l10n/app_localizations.dart` exits 0.
- `grep -q "taxonomyStaleFilterNote" lib/l10n/app_localizations.dart` exits 0.
- `flutter analyze --no-fatal-infos` exits 0.
- `flutter test test/features/locations test/features/tags test/features/items test/core/routing/app_router_test.dart` exits 0.
- `flutter test` exits 0.
- `test -f .planning/phases/06-locations-and-tags/06-06-SUMMARY.md` exits 0 after execution summary is written.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter gen-l10n`
- `dart run build_runner build --delete-conflicting-outputs`
- `flutter analyze --no-fatal-infos`
- `flutter test test/features/locations test/features/tags test/features/items test/core/routing/app_router_test.dart`
- `flutter test`
- `flutter run -d linux` when feasible
</verification>

<success_criteria>
- Item filter and bulk action taxonomy inputs use searchable pickers.
- Query and bulk edit backend semantics remain unchanged.
- Locations screen is authenticated-route reachable.
- English and Arabic localization is generated and current.
- Full focused and app-wide verification passes.
</success_criteria>

<output>
After completion, create `.planning/phases/06-locations-and-tags/06-06-SUMMARY.md`.
</output>
