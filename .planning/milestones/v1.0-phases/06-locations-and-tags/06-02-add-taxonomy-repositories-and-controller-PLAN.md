---
phase: 6
plan: 06-02-add-taxonomy-repositories-and-controller
type: execute
wave: 2
depends_on:
  - 06-01-add-location-and-tag-models
files_modified:
  - lib/features/locations/data/locations_repository.dart
  - lib/features/tags/data/tags_repository.dart
  - lib/features/locations/data/taxonomy_controller.dart
  - test/features/locations/locations_repository_test.dart
  - test/features/tags/tags_repository_test.dart
  - test/features/locations/taxonomy_controller_test.dart
autonomous: true
requirements:
  - LOCT-02
must_haves:
  truths:
    - "LOCT-02: Repositories support location tree CRUD and tag CRUD endpoints."
    - "Locations tree display must use `/api/v1/locations/tree` with `withItems=true` so recursive counts can be computed client-side."
    - "Tags use `/api/v1/tags`, not stale label endpoints."
    - "Mutation success refreshes taxonomy data and preserves matching expanded IDs."
    - "D-03: Expanded/collapsed state is remembered within the current app session only."
    - "D-08: After location create, edit, or delete succeeds, refresh the tree and preserve current expansion state where possible."
    - "D-16: After location/tag CRUD mutations, refresh taxonomy options and prune deleted IDs from active item filters with a visible note."
    - "D-17: Use `/api/v1/tags`, not stale label endpoints."
    - "D-18: Floor-plan and labelmaker routes are out of Phase 6."
  artifacts:
    - path: "lib/features/locations/data/locations_repository.dart"
      provides: "Location API access"
    - path: "lib/features/tags/data/tags_repository.dart"
      provides: "Tag API access"
    - path: "lib/features/locations/data/taxonomy_controller.dart"
      provides: "Shared taxonomy state for screen and pickers"
---

<objective>
Add taxonomy repositories and controller state for loading, refreshing, CRUD, expansion memory, mutation notes, and stale taxonomy ID detection.
</objective>

<requirements_addressed>
LOCT-02
</requirements_addressed>

<threat_model>
<assets>
- authenticated taxonomy endpoints
- item filter IDs
- mutation state and error recovery
</assets>
<threats>
- T-06-04: HIGH integrity risk if repositories call stale `/labels` routes or omit `withItems=true`.
- T-06-05: MEDIUM UX risk if failed refresh clears usable taxonomy data.
- T-06-06: MEDIUM data consistency risk if deletes do not expose stale IDs for item filter pruning.
</threats>
<mitigations>
- Repository tests assert exact paths, query parameters, request bodies, and mapped errors.
- Controller preserves previous data during refresh and mutation failures.
- Controller exposes deleted/missing taxonomy IDs and localized mutation-note state for UI integration.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Add locations repository</title>
<files>lib/features/locations/data/locations_repository.dart, test/features/locations/locations_repository_test.dart</files>
<read_first>
- `lib/features/items/data/items_repository.dart`
- `lib/features/locations/models/location_models.dart`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/routes.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_locations.go`
</read_first>
<action>
Create `locationsRepositoryProvider` and `LocationsRepository` using shared `dioProvider`. Add methods `fetchLocationTree()`, `fetchLocations({bool filterChildren = false})`, `createLocation(LocationCreateInput input)`, `updateLocation(String id, LocationUpdateInput input)`, and `deleteLocation(String id)`.

`fetchLocationTree()` must call `/api/v1/locations/tree` with query parameter `withItems: true` and return normalized `List<LocationTreeNode>`. `fetchLocations()` must call `/api/v1/locations` and include `filterChildren` only when needed. CRUD methods must use `/api/v1/locations` and `/api/v1/locations/{id}` with backend JSON keys `name`, `description`, and `parentId`.
</action>
<verify>
<automated>flutter test test/features/locations/locations_repository_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "locationsRepositoryProvider" lib/features/locations/data/locations_repository.dart` exits 0.
- `grep -q "'/api/v1/locations/tree'" lib/features/locations/data/locations_repository.dart` exits 0.
- `grep -q "withItems" lib/features/locations/data/locations_repository.dart` exits 0.
- `grep -q "'/api/v1/locations'" lib/features/locations/data/locations_repository.dart` exits 0.
- `flutter test test/features/locations/locations_repository_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Add tags repository</title>
<files>lib/features/tags/data/tags_repository.dart, test/features/tags/tags_repository_test.dart</files>
<read_first>
- `lib/features/dashboard/data/dashboard_repository.dart`
- `lib/features/tags/models/tag_models.dart`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/routes.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_tags.go`
</read_first>
<action>
Create `tagsRepositoryProvider` and `TagsRepository` using shared `dioProvider`. Add methods `fetchTags()`, `createTag(TagCreateInput input)`, `updateTag(String id, TagUpdateInput input)`, and `deleteTag(String id)`.

All methods must use `/api/v1/tags` or `/api/v1/tags/{id}`. Request bodies must use backend JSON keys `name`, `description`, and `color`. Do not add or reference `/labels`.
</action>
<verify>
<automated>flutter test test/features/tags/tags_repository_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "tagsRepositoryProvider" lib/features/tags/data/tags_repository.dart` exits 0.
- `grep -q "'/api/v1/tags'" lib/features/tags/data/tags_repository.dart` exits 0.
- `! grep -R "api/v1/labels" lib/features/tags lib/features/locations` exits 0.
- `flutter test test/features/tags/tags_repository_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Add taxonomy controller state</title>
<files>lib/features/locations/data/taxonomy_controller.dart, test/features/locations/taxonomy_controller_test.dart</files>
<read_first>
- `lib/features/items/data/items_controller.dart`
- `lib/features/dashboard/data/dashboard_controller.dart`
- `lib/features/locations/data/locations_repository.dart`
- `lib/features/tags/data/tags_repository.dart`
- `.planning/phases/06-locations-and-tags/06-UI-SPEC.md`
</read_first>
<action>
Create a `taxonomyControllerProvider` with a `TaxonomyController` and immutable `TaxonomyState`. State must include location tree, tags, status fields for locations and tags, `isRefreshing`, mutation status/error, session-only `expandedLocationIds`, and an optional mutation note type for success, stale filters pruned, and refresh failure.

Controller methods must include `load()`, `refresh()`, `toggleExpanded(String id)`, `createLocation`, `updateLocation`, `deleteLocation`, `createTag`, `updateTag`, `deleteTag`, `clearMutationNote`, and a helper that returns stale location/tag IDs when compared with active item filter IDs.

After successful create/edit/delete, refresh taxonomy from the backend and preserve expansion IDs that still exist in the refreshed tree.
</action>
<verify>
<automated>flutter test test/features/locations/taxonomy_controller_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "taxonomyControllerProvider" lib/features/locations/data/taxonomy_controller.dart` exits 0.
- `grep -q "expandedLocationIds" lib/features/locations/data/taxonomy_controller.dart` exits 0.
- `grep -q "toggleExpanded" lib/features/locations/data/taxonomy_controller.dart` exits 0.
- `grep -q "deleteLocation" lib/features/locations/data/taxonomy_controller.dart` exits 0.
- `grep -q "deleteTag" lib/features/locations/data/taxonomy_controller.dart` exits 0.
- `grep -q "stale" lib/features/locations/data/taxonomy_controller.dart` exits 0.
- `flutter test test/features/locations/taxonomy_controller_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/features/locations/locations_repository_test.dart`
- `flutter test test/features/tags/tags_repository_test.dart`
- `flutter test test/features/locations/taxonomy_controller_test.dart`
</verification>

<success_criteria>
- Repositories call exact backend taxonomy routes and map Dio errors consistently.
- Controller owns taxonomy loading, CRUD, expansion state, mutation notes, and stale ID detection.
- Refresh and mutation failures preserve usable loaded data.
</success_criteria>

<output>
After completion, create `.planning/phases/06-locations-and-tags/06-02-SUMMARY.md`.
</output>
