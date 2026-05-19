---
phase: 6
plan: 06-01-add-location-and-tag-models
type: execute
wave: 1
depends_on: []
files_modified:
  - lib/features/locations/models/location_models.dart
  - lib/features/locations/models/location_models.freezed.dart
  - lib/features/locations/models/location_models.g.dart
  - lib/features/tags/models/tag_models.dart
  - lib/features/tags/models/tag_models.freezed.dart
  - lib/features/tags/models/tag_models.g.dart
  - test/features/locations/location_models_test.dart
  - test/features/tags/tag_models_test.dart
autonomous: true
requirements:
  - LOCT-01
must_haves:
  truths:
    - "LOCT-01: Location and tag models represent backend location tree and tag data."
    - "Backend `TreeItem` nodes expose `id`, `name`, `type`, and `children`, but not item count fields."
    - "Recursive location counts must be computed from descendant `type == item` nodes when `withItems=true` is used."
    - "Tag item counts are optional because `/api/v1/tags` does not expose usage counts today."
    - "D-02: Parent location item totals must include child locations; model normalization must expose recursive totals."
    - "D-09: Tag models must support color chips and item-count display metadata."
    - "D-11: Tag colors must use a curated app-safe palette with optional hex entry support."
  artifacts:
    - path: "lib/features/locations/models/location_models.dart"
      provides: "Location summaries, raw tree nodes, normalized tree nodes, and create/update inputs"
    - path: "lib/features/tags/models/tag_models.dart"
      provides: "Tag summaries and create/update inputs"
---

<objective>
Add immutable location and tag model types that match backend taxonomy JSON and normalize location trees into location-only rows with recursive item totals.
</objective>

<requirements_addressed>
LOCT-01
</requirements_addressed>

<threat_model>
<assets>
- backend taxonomy JSON
- recursive count normalization
- generated model serializers
</assets>
<threats>
- T-06-01: MEDIUM integrity risk if tree counts are assumed to exist and parent totals display wrong values.
- T-06-02: MEDIUM compatibility risk if tag usage count is required even though the backend does not send it.
- T-06-03: LOW reliability risk if generated files are stale after adding Freezed models.
</threats>
<mitigations>
- Parse raw tree item nodes and add tests for `withItems=true` item descendants.
- Model tag `itemCount` as optional/defaulted UI metadata.
- Run build runner and focused model tests.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Create location model types and normalization helpers</title>
<files>lib/features/locations/models/location_models.dart</files>
<read_first>
- `.planning/phases/06-locations-and-tags/06-RESEARCH.md`
- `.planning/phases/06-locations-and-tags/06-CONTEXT.md`
- `lib/features/items/models/item_models.dart`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/internal/data/repo/repo_locations.go`
</read_first>
<action>
Create `lib/features/locations/models/location_models.dart` with Freezed/json_serializable parts. Include `LocationSummary`, `LocationTreeApiNode`, `LocationTreeNode`, `LocationCreateInput`, and `LocationUpdateInput`.

`LocationSummary` must include `id`, `name`, `description`, `createdAt`, `updatedAt`, optional `parent`, `children`, `itemCount`, and `totalPrice` where relevant. `LocationTreeApiNode` must parse raw backend `TreeItem` fields `id`, `name`, `type`, and `children`.

Add a normalization API that converts raw `LocationTreeApiNode` values into location-only `LocationTreeNode` values. It must drop item nodes from rendered children, count descendant raw nodes where `type == 'item'`, expose `directItemCount` and `recursiveItemCount`, and preserve nested location children.
</action>
<verify>
<automated>flutter test test/features/locations/location_models_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "class LocationTreeApiNode" lib/features/locations/models/location_models.dart` exits 0.
- `grep -q "class LocationTreeNode" lib/features/locations/models/location_models.dart` exits 0.
- `grep -q "recursiveItemCount" lib/features/locations/models/location_models.dart` exits 0.
- `grep -q "directItemCount" lib/features/locations/models/location_models.dart` exits 0.
- `grep -q "LocationCreateInput" lib/features/locations/models/location_models.dart` exits 0.
- `grep -q "LocationUpdateInput" lib/features/locations/models/location_models.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Create tag model types and color helpers</title>
<files>lib/features/tags/models/tag_models.dart</files>
<read_first>
- `.planning/phases/06-locations-and-tags/06-UI-SPEC.md`
- `.planning/phases/06-locations-and-tags/06-RESEARCH.md`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/internal/data/repo/repo_labels.go`
</read_first>
<action>
Create `lib/features/tags/models/tag_models.dart` with Freezed/json_serializable parts. Include `InventoryTag`, `TagCreateInput`, and `TagUpdateInput`.

`InventoryTag` must parse backend fields `id`, `name`, `description`, `color`, `createdAt`, and `updatedAt`. Add an optional or defaulted `itemCount` field for UI display when usage counts are available later. Add curated palette constants and a hex validation helper that accepts `#RRGGBB` only.
</action>
<verify>
<automated>flutter test test/features/tags/tag_models_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "class InventoryTag" lib/features/tags/models/tag_models.dart` exits 0.
- `grep -q "TagCreateInput" lib/features/tags/models/tag_models.dart` exits 0.
- `grep -q "TagUpdateInput" lib/features/tags/models/tag_models.dart` exits 0.
- `grep -q "curatedTagColors" lib/features/tags/models/tag_models.dart` exits 0.
- `grep -q "isValidTagHexColor" lib/features/tags/models/tag_models.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Add model tests and generated files</title>
<files>test/features/locations/location_models_test.dart, test/features/tags/tag_models_test.dart, lib/features/locations/models/location_models.freezed.dart, lib/features/locations/models/location_models.g.dart, lib/features/tags/models/tag_models.freezed.dart, lib/features/tags/models/tag_models.g.dart</files>
<read_first>
- `test/features/items/item_models_test.dart`
- `lib/features/locations/models/location_models.dart`
- `lib/features/tags/models/tag_models.dart`
</read_first>
<action>
Create model tests for backend JSON parsing and normalization. Location tests must parse a raw tree with a root location, child location, one direct item, and one descendant item; the normalized root must have recursive item count `2` and render only location children. Tag tests must parse `id`, `name`, `description`, `color`, timestamps, default count behavior, curated palette membership, and invalid hex rejection.

Run `dart run build_runner build --delete-conflicting-outputs` and then run focused model tests.
</action>
<verify>
<automated>dart run build_runner build --delete-conflicting-outputs && flutter test test/features/locations/location_models_test.dart test/features/tags/tag_models_test.dart</automated>
</verify>
<acceptance_criteria>
- `test -f lib/features/locations/models/location_models.freezed.dart` exits 0.
- `test -f lib/features/locations/models/location_models.g.dart` exits 0.
- `test -f lib/features/tags/models/tag_models.freezed.dart` exits 0.
- `test -f lib/features/tags/models/tag_models.g.dart` exits 0.
- `grep -q "recursiveItemCount, 2" test/features/locations/location_models_test.dart` exits 0.
- `grep -q "isValidTagHexColor" test/features/tags/tag_models_test.dart` exits 0.
- `flutter test test/features/locations/location_models_test.dart test/features/tags/tag_models_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `dart run build_runner build --delete-conflicting-outputs`
- `flutter test test/features/locations/location_models_test.dart test/features/tags/tag_models_test.dart`
</verification>

<success_criteria>
- Location and tag backend JSON is represented by typed immutable models.
- Location tree normalization supports recursive item totals without backend changes.
- Generated serializers are current and covered by focused tests.
</success_criteria>

<output>
After completion, create `.planning/phases/06-locations-and-tags/06-01-SUMMARY.md`.
</output>
