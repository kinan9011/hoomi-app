---
phase: 6
plan: 06-03-build-location-tree-management
type: execute
wave: 3
depends_on:
  - 06-02-add-taxonomy-repositories-and-controller
files_modified:
  - lib/features/locations/ui/locations_screen.dart
  - lib/features/locations/ui/widgets/location_tree_section.dart
  - lib/features/locations/ui/widgets/location_tree_row.dart
  - lib/features/locations/ui/widgets/location_form_sheet.dart
  - lib/features/locations/ui/widgets/location_parent_picker.dart
  - lib/features/locations/ui/widgets/location_delete_dialog.dart
  - test/features/locations/locations_screen_test.dart
autonomous: true
requirements:
  - LOCT-03
must_haves:
  truths:
    - "LOCT-03: Location tree UI supports expansion, item counts, edit/delete actions, and creation."
    - "Initial location tree opens collapsed to top-level locations only."
    - "Expanded state is session-only and preserved across refresh for matching IDs."
    - "Location delete always requires confirmation with child and item impact."
    - "D-01: The location tree opens collapsed to top-level locations only; users tap to expand children."
    - "D-02: Parent locations show recursive item totals that include all child locations."
    - "D-03: Expanded/collapsed state is remembered within the current app session only."
    - "D-04: When there are no locations, show an empty-state card with a `Create first location` action."
    - "D-05: Create and edit location flows use bottom sheets or equivalent constrained modal surfaces."
    - "D-06: Create/edit location includes a parent picker with `No parent` and searchable tree/list options."
    - "D-07: Location delete always requires confirmation and explains child/item impact using available counts."
    - "D-08: Successful location mutations refresh the backend tree and preserve expansion where possible."
  artifacts:
    - path: "lib/features/locations/ui/locations_screen.dart"
      provides: "Main location management surface"
---

<objective>
Build the location tree management UI, including tree rows, responsive layout, create/edit sheet, parent picker, empty/loading/error states, and guarded delete.
</objective>

<requirements_addressed>
LOCT-03
</requirements_addressed>

<threat_model>
<assets>
- location hierarchy
- item count impact copy
- destructive delete action
</assets>
<threats>
- T-06-07: MEDIUM UX risk if deep location trees expand by default and overwhelm phone layouts.
- T-06-08: HIGH integrity risk if delete runs without count-aware confirmation.
- T-06-09: LOW accessibility risk if expand/edit/delete controls lack labels or stable tap targets.
</threats>
<mitigations>
- Render roots collapsed unless their IDs are in `expandedLocationIds`.
- Route delete through `LocationDeleteDialog` before calling the controller.
- Add localized tooltips/semantics and widget tests for expansion and delete confirmation.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Create responsive locations screen and section shell</title>
<files>lib/features/locations/ui/locations_screen.dart, lib/features/locations/ui/widgets/location_tree_section.dart</files>
<read_first>
- `.planning/phases/06-locations-and-tags/06-UI-SPEC.md`
- `lib/features/items/ui/items_list_screen.dart`
- `lib/features/dashboard/ui/dashboard_screen.dart`
- `lib/core/widgets/loading_view.dart`
- `lib/core/widgets/error_view.dart`
- `lib/core/widgets/empty_state_view.dart`
- `lib/core/theme/breakpoints.dart`
</read_first>
<action>
Create `LocationsScreen` as a `ConsumerStatefulWidget` that watches `taxonomyControllerProvider`, triggers load through the controller, wraps content in `SafeArea`, and uses responsive horizontal padding from `HoomiSpacing`.

Create `LocationTreeSection` with header title, subtitle, refresh action, create action, loading state, total error state, empty state with `Create First Location`, refreshing indicator that preserves loaded rows, and a place for mutation notes. Keep phone layout single-column; leave side-by-side tag board composition for the tag plan.
</action>
<verify>
<automated>flutter test test/features/locations/locations_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "class LocationsScreen" lib/features/locations/ui/locations_screen.dart` exits 0.
- `grep -q "taxonomyControllerProvider" lib/features/locations/ui/locations_screen.dart` exits 0.
- `grep -q "SafeArea" lib/features/locations/ui/locations_screen.dart` exits 0.
- `grep -q "class LocationTreeSection" lib/features/locations/ui/widgets/location_tree_section.dart` exits 0.
- `grep -q "EmptyStateView" lib/features/locations/ui/widgets/location_tree_section.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Build tree rows with expansion and counts</title>
<files>lib/features/locations/ui/widgets/location_tree_row.dart, lib/features/locations/ui/widgets/location_tree_section.dart</files>
<read_first>
- `lib/features/locations/models/location_models.dart`
- `lib/features/locations/data/taxonomy_controller.dart`
- `lib/core/widgets/hoomi_card.dart`
- `.planning/phases/06-locations-and-tags/06-UI-SPEC.md`
</read_first>
<action>
Create `LocationTreeRow` for location-only `LocationTreeNode` values. It must show name, recursive item count, child count when known, expand/collapse affordance for parents, edit action, and delete action. It must use indentation of 8px per level, cap visual indentation after level 3, and avoid nested `HoomiCard` stacks.

Rows must render children only when the row ID is expanded. Leaf rows must reserve stable action space and not shift layout when no expand action is available.
</action>
<verify>
<automated>flutter test test/features/locations/locations_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "class LocationTreeRow" lib/features/locations/ui/widgets/location_tree_row.dart` exits 0.
- `grep -q "recursiveItemCount" lib/features/locations/ui/widgets/location_tree_row.dart` exits 0.
- `grep -q "expanded" lib/features/locations/ui/widgets/location_tree_row.dart` exits 0.
- `grep -q "IconButton" lib/features/locations/ui/widgets/location_tree_row.dart` exits 0.
- `grep -q "level" lib/features/locations/ui/widgets/location_tree_row.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Add create/edit location sheet and parent picker</title>
<files>lib/features/locations/ui/widgets/location_form_sheet.dart, lib/features/locations/ui/widgets/location_parent_picker.dart</files>
<read_first>
- `lib/features/items/ui/widgets/items_filter_sheet.dart`
- `lib/features/locations/models/location_models.dart`
- `lib/features/locations/data/taxonomy_controller.dart`
- `.planning/phases/06-locations-and-tags/06-CONTEXT.md`
</read_first>
<action>
Create `LocationFormSheet` for create and edit modes. It must include a location name field, optional description field if already modeled, parent picker field, submit state, validation error, backend error, and action labels `Create Location` or `Update Location`.

Create `LocationParentPicker` that includes `No Parent`, searchable tree/list options, currently selected state, and disables choosing the location being edited or its descendants to avoid cycles.
</action>
<verify>
<automated>flutter test test/features/locations/locations_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "class LocationFormSheet" lib/features/locations/ui/widgets/location_form_sheet.dart` exits 0.
- `grep -q "LocationParentPicker" lib/features/locations/ui/widgets/location_form_sheet.dart` exits 0.
- `grep -q "No Parent" lib/features/locations/ui/widgets/location_parent_picker.dart` exits 0 or `grep -q "locationsNoParent" lib/features/locations/ui/widgets/location_parent_picker.dart` exits 0.
- `grep -q "TextEditingController" lib/features/locations/ui/widgets/location_form_sheet.dart` exits 0.
- `grep -q "descendant" lib/features/locations/ui/widgets/location_parent_picker.dart` exits 0.
</acceptance_criteria>
</task>

<task id="04" type="execute">
<title>Add count-aware location delete dialog and widget tests</title>
<files>lib/features/locations/ui/widgets/location_delete_dialog.dart, test/features/locations/locations_screen_test.dart</files>
<read_first>
- `lib/features/items/ui/items_list_screen.dart`
- `test/features/items/items_list_screen_test.dart`
- `lib/features/locations/ui/widgets/location_tree_row.dart`
- `.planning/phases/06-locations-and-tags/06-UI-SPEC.md`
</read_first>
<action>
Create `LocationDeleteDialog` with title, count-aware confirmation text, cancel action, destructive `Delete Location` action, submitting state, and failure state. Use recursive item count and child count when available; otherwise use localized fallback copy.

Add widget tests that verify loaded roots are collapsed initially, tapping expand reveals child rows, empty state shows `Create First Location`, create action opens the form sheet, delete action opens confirmation before controller delete, and refresh keeps rows visible.
</action>
<verify>
<automated>flutter test test/features/locations/locations_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "class LocationDeleteDialog" lib/features/locations/ui/widgets/location_delete_dialog.dart` exits 0.
- `grep -q "Delete Location" lib/features/locations/ui/widgets/location_delete_dialog.dart` exits 0 or `grep -q "locationsDeleteAction" lib/features/locations/ui/widgets/location_delete_dialog.dart` exits 0.
- `grep -q "Create First Location" test/features/locations/locations_screen_test.dart` exits 0.
- `grep -q "collapsed" test/features/locations/locations_screen_test.dart` exits 0.
- `grep -q "Delete Location" test/features/locations/locations_screen_test.dart` exits 0.
- `flutter test test/features/locations/locations_screen_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/features/locations/locations_screen_test.dart`
- `flutter test test/features/locations`
</verification>

<success_criteria>
- Location tree screen renders loaded, empty, loading, error, refreshing, and RTL-safe states.
- Tree starts collapsed, expands by user action, and displays recursive item totals.
- Location create/edit/delete flows are guarded, retryable, and localized.
</success_criteria>

<output>
After completion, create `.planning/phases/06-locations-and-tags/06-03-SUMMARY.md`.
</output>
