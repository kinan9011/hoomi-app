# Plan 06-05 Summary

**Plan:** `06-05-add-reusable-taxonomy-pickers`
**Completed:** 2026-05-12T16:05:00+02:00
**Status:** complete

## Outcome

Reusable taxonomy picker widgets now exist for location and tag selection. They support single-select and multi-select flows, search by name and ID, and picker field summaries that present selected names as removable chips with stale-ID fallback handling.

## Verification

- `flutter test test/features/locations/taxonomy_picker_test.dart`

## Result

- Added `LocationMultiSelectPicker`, `LocationSingleSelectPicker`, and `TagMultiSelectPicker`.
- Added `TaxonomyPickerField` and `TaxonomyPickerSelection` for embeddable picker summary rows.
- Added focused widget tests for search, selected IDs, apply callbacks, removable chips, and stale fallback display.
