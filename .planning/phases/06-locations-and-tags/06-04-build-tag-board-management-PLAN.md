---
phase: 6
plan: 06-04-build-tag-board-management
type: execute
wave: 4
depends_on:
  - 06-02-add-taxonomy-repositories-and-controller
  - 06-03-build-location-tree-management
files_modified:
  - lib/features/locations/ui/locations_screen.dart
  - lib/features/tags/ui/widgets/tag_board_section.dart
  - lib/features/tags/ui/widgets/tag_chip.dart
  - lib/features/tags/ui/widgets/tag_inline_editor.dart
  - lib/features/tags/ui/widgets/tag_delete_dialog.dart
  - test/features/tags/tag_board_test.dart
  - test/features/locations/locations_screen_test.dart
autonomous: true
requirements:
  - LOCT-04
must_haves:
  truths:
    - "LOCT-04: Tag management UI supports color chips, create/edit, delete confirmation, and item filtering integration."
    - "Tag create/edit happens inline in the chip board, not a full-screen form or bottom sheet."
    - "Curated palette is primary; optional `#RRGGBB` hex entry is an escape hatch."
    - "Tag delete always requires confirmation with usage count when available."
    - "D-09: Tags are presented as a responsive chip board with color chips, item counts, and quick actions."
    - "D-10: Tag create/edit uses inline affordances inside the chip board."
    - "D-11: Tag colors use a curated app-safe palette with optional hex entry as an escape hatch."
    - "D-12: Tag delete requires a confirmation dialog showing item usage count where available."
    - "D-16: Successful tag mutations refresh taxonomy options and can produce stale-filter pruning notes."
  artifacts:
    - path: "lib/features/tags/ui/widgets/tag_board_section.dart"
      provides: "Tag management board"
---

<objective>
Build responsive tag management UI and integrate it into the Locations screen beside or below the location tree.
</objective>

<requirements_addressed>
LOCT-04
</requirements_addressed>

<threat_model>
<assets>
- tag taxonomy data
- tag color inputs
- destructive tag delete action
</assets>
<threats>
- T-06-10: MEDIUM UX risk if tag editing uses an out-of-contract full-screen workflow.
- T-06-11: MEDIUM integrity risk if invalid hex colors are silently accepted.
- T-06-12: HIGH integrity risk if delete executes without confirmation.
</threats>
<mitigations>
- Keep create/edit inside `TagBoardSection`.
- Validate `#RRGGBB` values before submitting.
- Route delete through `TagDeleteDialog` before calling controller delete.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Create tag board section and chips</title>
<files>lib/features/tags/ui/widgets/tag_board_section.dart, lib/features/tags/ui/widgets/tag_chip.dart</files>
<read_first>
- `.planning/phases/06-locations-and-tags/06-UI-SPEC.md`
- `lib/features/tags/models/tag_models.dart`
- `lib/features/locations/data/taxonomy_controller.dart`
- `lib/features/items/ui/widgets/active_filter_chips.dart`
- `lib/core/widgets/empty_state_view.dart`
</read_first>
<action>
Create `TagBoardSection` with header, tag count, `Create Tag` affordance, loading/error/empty states, and a responsive wrap of `TagChip` widgets. Create `TagChip` with color swatch, name, item count or unavailable fallback, edit action, and delete action.

Chips must keep stable action targets, readable contrast, and localized tooltip/semantic labels. Empty state must show `Create First Tag`.
</action>
<verify>
<automated>flutter test test/features/tags/tag_board_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "class TagBoardSection" lib/features/tags/ui/widgets/tag_board_section.dart` exits 0.
- `grep -q "class TagChip" lib/features/tags/ui/widgets/tag_chip.dart` exits 0.
- `grep -q "itemCount" lib/features/tags/ui/widgets/tag_chip.dart` exits 0.
- `grep -q "Wrap" lib/features/tags/ui/widgets/tag_board_section.dart` exits 0.
- `grep -q "Create First Tag" test/features/tags/tag_board_test.dart` exits 0 or `grep -q "tagsCreateFirst" test/features/tags/tag_board_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Add inline tag editor with curated palette and hex validation</title>
<files>lib/features/tags/ui/widgets/tag_inline_editor.dart, lib/features/tags/ui/widgets/tag_board_section.dart, test/features/tags/tag_board_test.dart</files>
<read_first>
- `lib/features/tags/models/tag_models.dart`
- `.planning/phases/06-locations-and-tags/06-UI-SPEC.md`
- `lib/features/locations/data/taxonomy_controller.dart`
</read_first>
<action>
Create `TagInlineEditor` for create and edit modes. It must include tag name, curated palette choices from `curatedTagColors`, optional custom hex field, invalid hex inline error, submitting state, backend error, and action label `Create Tag` or `Update Tag`.

Wire `TagBoardSection` so create opens an inline editor in the board and edit opens the editor for the selected tag without changing routes or opening a bottom sheet.
</action>
<verify>
<automated>flutter test test/features/tags/tag_board_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "class TagInlineEditor" lib/features/tags/ui/widgets/tag_inline_editor.dart` exits 0.
- `grep -q "curatedTagColors" lib/features/tags/ui/widgets/tag_inline_editor.dart` exits 0.
- `grep -q "isValidTagHexColor" lib/features/tags/ui/widgets/tag_inline_editor.dart` exits 0.
- `grep -q "Invalid hex" test/features/tags/tag_board_test.dart` exits 0 or `grep -q "tagsInvalidHex" test/features/tags/tag_board_test.dart` exits 0.
- `flutter test test/features/tags/tag_board_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Add tag delete dialog and integrate board into Locations screen</title>
<files>lib/features/tags/ui/widgets/tag_delete_dialog.dart, lib/features/locations/ui/locations_screen.dart, test/features/tags/tag_board_test.dart, test/features/locations/locations_screen_test.dart</files>
<read_first>
- `lib/features/locations/ui/locations_screen.dart`
- `lib/features/locations/ui/widgets/location_delete_dialog.dart`
- `lib/features/tags/ui/widgets/tag_board_section.dart`
- `.planning/phases/06-locations-and-tags/06-UI-SPEC.md`
</read_first>
<action>
Create `TagDeleteDialog` with title, count-aware confirmation copy, cancel action, destructive `Delete Tag` action, submitting state, and failure state.

Integrate `TagBoardSection` into `LocationsScreen`. Use stacked single-column layout on compact/medium widths. On expanded widths, use side-by-side panels only when each panel can remain at least 320px wide; otherwise stack.
</action>
<verify>
<automated>flutter test test/features/tags/tag_board_test.dart test/features/locations/locations_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "class TagDeleteDialog" lib/features/tags/ui/widgets/tag_delete_dialog.dart` exits 0.
- `grep -q "Delete Tag" lib/features/tags/ui/widgets/tag_delete_dialog.dart` exits 0 or `grep -q "tagsDeleteAction" lib/features/tags/ui/widgets/tag_delete_dialog.dart` exits 0.
- `grep -q "TagBoardSection" lib/features/locations/ui/locations_screen.dart` exits 0.
- `grep -q "320" lib/features/locations/ui/locations_screen.dart` exits 0.
- `flutter test test/features/tags/tag_board_test.dart test/features/locations/locations_screen_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/features/tags/tag_board_test.dart`
- `flutter test test/features/locations/locations_screen_test.dart`
- `flutter test test/features/tags test/features/locations`
</verification>

<success_criteria>
- Tags render as a responsive chip board with stable chip controls.
- Create/edit is inline and validates colors.
- Delete is confirmation-gated and count-aware.
- Locations screen contains both location and tag management surfaces responsively.
</success_criteria>

<output>
After completion, create `.planning/phases/06-locations-and-tags/06-04-SUMMARY.md`.
</output>
