---
phase: 5
plan: 05-04-build-items-list-shell-and-filters
type: execute
wave: 4
depends_on:
  - 05-03-add-items-controller
files_modified:
  - lib/features/items/ui/items_list_screen.dart
  - lib/features/items/ui/widgets/items_query_header.dart
  - lib/features/items/ui/widgets/items_search_field.dart
  - lib/features/items/ui/widgets/active_filter_chips.dart
  - lib/features/items/ui/widgets/items_filter_sheet.dart
  - lib/features/items/ui/widgets/tokenized_id_input.dart
  - lib/l10n/app_en.arb
  - lib/l10n/app_ar.arb
  - lib/l10n/app_localizations.dart
  - lib/l10n/app_localizations_en.dart
  - lib/l10n/app_localizations_ar.dart
  - test/features/items/items_list_screen_test.dart
autonomous: true
requirements:
  - ITEM-03
  - ITEM-04
must_haves:
  truths:
    - "ITEM-04: Items screen exposes searchable, filterable, sortable inventory controls."
    - "D-04: Empty states distinguish no inventory from no query results."
    - "D-06: Filter panel exposes backend-ready filters."
    - "D-07: Location and tag filters use tokenized manual ID inputs."
    - "D-08: Active filters appear as removable chips with clear-all."
    - "D-09: Sort UI uses product labels instead of raw backend fields."
  artifacts:
    - path: "lib/features/items/ui/items_list_screen.dart"
      provides: "Items screen shell"
    - path: "lib/features/items/ui/widgets/items_filter_sheet.dart"
      provides: "Filter panel"
    - path: "lib/features/items/ui/widgets/tokenized_id_input.dart"
      provides: "Manual ID chip input"
  key_links:
    - from: "lib/features/items/ui/items_list_screen.dart"
      to: "itemsControllerProvider"
      via: "ref.watch/ref.read"
      pattern: "itemsControllerProvider"
---

<objective>
Replace the `/items` placeholder with the top-level items screen shell, search field, active filter chips, sort control, and filter sheet wired to `ItemsController`.
</objective>

<requirements_addressed>
ITEM-03, ITEM-04
</requirements_addressed>

<threat_model>
<assets>
- user-entered search text
- user-entered UUID filter values
- visible inventory query controls
</assets>
<threats>
- T-05-09: LOW input validation risk from malformed manual IDs.
- T-05-10: LOW accessibility risk if icon-only filter/sort controls lack labels.
</threats>
<mitigations>
- Validate tokenized IDs before accepting chips.
- Add localized tooltips/semantic labels for icon actions.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute" tdd="true">
<title>Build screen shell, search, sort, and active chips</title>
<files>lib/features/items/ui/items_list_screen.dart, lib/features/items/ui/widgets/items_query_header.dart, lib/features/items/ui/widgets/items_search_field.dart, lib/features/items/ui/widgets/active_filter_chips.dart, lib/l10n/app_en.arb, lib/l10n/app_ar.arb, test/features/items/items_list_screen_test.dart</files>
<read_first>
- `lib/features/dashboard/ui/dashboard_screen.dart`
- `lib/features/items/ui/items_list_screen.dart`
- `lib/features/items/data/items_controller.dart`
- `.planning/phases/05-items-list-and-search/05-UI-SPEC.md`
- `/home/kinan/Other/Develope/Design/hoomi app/project/screens-modules.jsx`
</read_first>
<behavior>
- Screen renders localized title `Inventory`.
- Search hint is `Search items, tags, locations`.
- Active filters render as removable chips.
- Sort menu shows product labels: Newest Items, Recently Updated, Name, Value: High to Low, Value: Low to High.
- UI never shows raw backend labels such as `orderBy`, `q`, `locations`, `tags`, or `pageSize`.
</behavior>
<action>
Replace `ItemsListScreen` placeholder with a `ConsumerWidget` using `itemsControllerProvider`.

Implement:
- `SafeArea` + `RefreshIndicator` + `SingleChildScrollView` structure like dashboard.
- Responsive horizontal padding: compact `HoomiSpacing.md`, medium `HoomiSpacing.lg`, expanded `HoomiSpacing.xl`.
- Expanded max content width of 1120.
- `ItemsQueryHeader` showing `Inventory`, `{shownCount} of {totalCount} items shown` when total is available, filter action, and sort action.
- `ItemsSearchField` wired to `controller.updateSearch`.
- `ActiveFilterChips` wired to remove individual filters and `controller.clearFilters`.

Add ARB keys from the UI-SPEC copywriting contract for title, result count, search hint, clear search, filter, sort, clear filters, no inventory, no query results, reload inventory, and query retry. Add English and Arabic values.

Per D-08 and D-09, chips and sort labels must be user-facing product labels, not backend field names.
</action>
<verify>
<automated>flutter gen-l10n && flutter test test/features/items/items_list_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "class ItemsListScreen extends ConsumerWidget" lib/features/items/ui/items_list_screen.dart` exits 0.
- `grep -q "ItemsSearchField" lib/features/items/ui/items_list_screen.dart` exits 0.
- `grep -q "ActiveFilterChips" lib/features/items/ui/items_list_screen.dart` exits 0.
- `grep -q "itemsInventoryTitle" lib/l10n/app_en.arb` exits 0.
- `grep -q "Search items, tags, locations" lib/l10n/app_en.arb` exits 0.
- `flutter test test/features/items/items_list_screen_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute" tdd="true">
<title>Build filter sheet and tokenized ID inputs</title>
<files>lib/features/items/ui/widgets/items_filter_sheet.dart, lib/features/items/ui/widgets/tokenized_id_input.dart, lib/l10n/app_en.arb, lib/l10n/app_ar.arb, test/features/items/items_list_screen_test.dart</files>
<read_first>
- `lib/features/items/ui/widgets/items_search_field.dart`
- `lib/features/items/data/items_controller.dart`
- `lib/features/items/models/item_models.dart`
- `.planning/phases/05-items-list-and-search/05-UI-SPEC.md`
</read_first>
<behavior>
- Filter sheet exposes Location IDs, Tag IDs, Include Archived Items, Has Photos, Items Per Page, and Apply Item Filters.
- Location and tag entries become removable chips only after valid UUID input.
- Invalid ID input shows `Enter a valid ID before adding this filter.`
- Closing without applying does not call controller query methods.
- Applying filters calls controller with accepted IDs and resets query through controller.
</behavior>
<action>
Create `ItemsFilterSheet` and `TokenizedIdInput`.

Filter sheet controls:
- location IDs via `TokenizedIdInput`;
- tag IDs via `TokenizedIdInput`;
- `SwitchListTile` or checkbox for `includeArchived`;
- segmented/radio control for photo filter: any, has photos, without photos;
- page-size control for 25, 50, and 100;
- primary action `Apply Item Filters`;
- secondary action `Clear Item Filters`.

`TokenizedIdInput` must validate UUID-like strings before accepting chips. Use a local `RegExp` for UUID format and keep invalid input visible with localized error copy.

Per D-06 and D-07, do not add real location/tag picker UI; that belongs to Phase 6.
</action>
<verify>
<automated>flutter gen-l10n && flutter test test/features/items/items_list_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `test -f lib/features/items/ui/widgets/items_filter_sheet.dart` exits 0.
- `test -f lib/features/items/ui/widgets/tokenized_id_input.dart` exits 0.
- `grep -q "Location IDs" lib/l10n/app_en.arb` exits 0.
- `grep -q "Tag IDs" lib/l10n/app_en.arb` exits 0.
- `grep -q "Enter a valid ID before adding this filter." lib/l10n/app_en.arb` exits 0.
- `grep -q "RegExp" lib/features/items/ui/widgets/tokenized_id_input.dart` exits 0.
- `flutter test test/features/items/items_list_screen_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter gen-l10n`
- `flutter test test/features/items/items_list_screen_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- `/items` no longer renders the placeholder.
- Search/filter/sort controls are visible, localized, and controller-wired.
- Manual ID filters are explicit and temporary per Phase 5 context.
</success_criteria>

<output>
After completion, create `.planning/phases/05-items-list-and-search/05-04-SUMMARY.md`.
</output>
