---
phase: 6
plan: 06-05-add-reusable-taxonomy-pickers
type: execute
wave: 5
depends_on:
  - 06-02-add-taxonomy-repositories-and-controller
files_modified:
  - lib/features/locations/ui/widgets/taxonomy_picker.dart
  - lib/features/locations/ui/widgets/taxonomy_picker_field.dart
  - test/features/locations/taxonomy_picker_test.dart
autonomous: true
requirements:
  - LOCT-04
  - INTG-02
must_haves:
  truths:
    - "Reusable picker widgets are owned by the locations/tags feature and consumed by items UI."
    - "Location picker supports single selection for set-location bulk action and multi-selection for filters."
    - "Tag picker supports multi-selection for filters and bulk add/remove actions."
    - "Picker selections preserve backend ID semantics while showing names first."
    - "D-06: The parent picker includes `No parent` plus searchable tree/list options."
    - "D-13: Phase 5 manual location/tag ID fields are replaced with searchable multi-select pickers."
    - "D-14: Reusable picker widgets are owned by the locations/tags feature and consumed by the items UI."
    - "D-15: The same pickers replace manual values for supported Phase 5 bulk actions."
  artifacts:
    - path: "lib/features/locations/ui/widgets/taxonomy_picker.dart"
      provides: "Reusable taxonomy picker modal content"
---

<objective>
Build reusable searchable location and tag picker widgets that can replace Phase 5 manual ID entry without changing backend query or bulk-edit contracts.
</objective>

<requirements_addressed>
LOCT-04, INTG-02
</requirements_addressed>

<threat_model>
<assets>
- selected taxonomy IDs
- displayed taxonomy names
- item filter and bulk action inputs
</assets>
<threats>
- T-06-13: MEDIUM integrity risk if pickers display names but return wrong IDs.
- T-06-14: LOW support risk if raw IDs are impossible to search when diagnosing data issues.
- T-06-15: LOW accessibility risk if selected state is color-only.
</threats>
<mitigations>
- Picker tests assert selected IDs returned from name taps.
- Search matches names and IDs.
- Selected state uses icon/text/semantics, not color alone.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Create taxonomy picker modal widgets</title>
<files>lib/features/locations/ui/widgets/taxonomy_picker.dart, test/features/locations/taxonomy_picker_test.dart</files>
<read_first>
- `.planning/phases/06-locations-and-tags/06-UI-SPEC.md`
- `lib/features/locations/models/location_models.dart`
- `lib/features/tags/models/tag_models.dart`
- `lib/features/locations/data/taxonomy_controller.dart`
- `lib/features/items/ui/widgets/items_filter_sheet.dart`
</read_first>
<action>
Create reusable picker widgets for locations and tags. Include `LocationMultiSelectPicker`, `LocationSingleSelectPicker`, and `TagMultiSelectPicker`, or equivalent constructors over a shared taxonomy picker component.

The picker must load options from `taxonomyControllerProvider`, include a search field, filter by visible name and ID, render selected states with icon/text/semantics, support empty/error/loading states, and return selected IDs through callbacks.
</action>
<verify>
<automated>flutter test test/features/locations/taxonomy_picker_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "LocationMultiSelectPicker" lib/features/locations/ui/widgets/taxonomy_picker.dart` exits 0.
- `grep -q "LocationSingleSelectPicker" lib/features/locations/ui/widgets/taxonomy_picker.dart` exits 0.
- `grep -q "TagMultiSelectPicker" lib/features/locations/ui/widgets/taxonomy_picker.dart` exits 0.
- `grep -q "Search" lib/features/locations/ui/widgets/taxonomy_picker.dart` exits 0 or `grep -q "search" lib/features/locations/ui/widgets/taxonomy_picker.dart` exits 0.
- `grep -q "selected" test/features/locations/taxonomy_picker_test.dart` exits 0.
- `flutter test test/features/locations/taxonomy_picker_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Create reusable picker field summaries</title>
<files>lib/features/locations/ui/widgets/taxonomy_picker_field.dart, test/features/locations/taxonomy_picker_test.dart</files>
<read_first>
- `lib/features/items/ui/widgets/tokenized_id_input.dart`
- `lib/features/items/ui/widgets/active_filter_chips.dart`
- `lib/features/locations/ui/widgets/taxonomy_picker.dart`
- `.planning/phases/06-locations-and-tags/06-UI-SPEC.md`
</read_first>
<action>
Create picker field widgets that item filters and bulk action sheets can embed. They must show a localized label, current selected names as removable chips, a picker-open action, and fallback labels for stale selected IDs not found in current taxonomy options.

Fields must not expose raw UUID input as the primary UI. They may show raw ID fallback only for stale/debug selected values.
</action>
<verify>
<automated>flutter test test/features/locations/taxonomy_picker_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "class TaxonomyPickerField" lib/features/locations/ui/widgets/taxonomy_picker_field.dart` exits 0.
- `grep -q "InputChip" lib/features/locations/ui/widgets/taxonomy_picker_field.dart` exits 0.
- `grep -q "stale" lib/features/locations/ui/widgets/taxonomy_picker_field.dart` exits 0 or `grep -q "fallback" lib/features/locations/ui/widgets/taxonomy_picker_field.dart` exits 0.
- `grep -q "TokenizedIdInput" lib/features/locations/ui/widgets/taxonomy_picker_field.dart` exits 1.
- `flutter test test/features/locations/taxonomy_picker_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/features/locations/taxonomy_picker_test.dart`
- `flutter test test/features/locations`
</verification>

<success_criteria>
- Reusable taxonomy pickers support single and multi-selection.
- Pickers show names first, preserve selected IDs, and search by name/ID.
- Embedded field summaries are ready for Items filters and bulk actions.
</success_criteria>

<output>
After completion, create `.planning/phases/06-locations-and-tags/06-05-SUMMARY.md`.
</output>
