---
phase: quick-260802-oej
plan: 01
type: tdd
wave: 1
depends_on: []
files_modified:
  - lib/features/items/models/item_models.dart
  - test/features/items/item_models_test.dart
autonomous: true
requirements:
  - F-001
must_haves:
  truths:
    - "Opening an item's sub-items section sends the backend-supported parentIds filter instead of the ignored parentId parameter"
    - "A single selected parent is encoded as a one-element list so Dio uses the same multi-value query convention already used for locations and tags"
    - "Queries without a parent omit both parentIds and parentId"
  artifacts:
    - path: "lib/features/items/models/item_models.dart"
      provides: "ItemsQuery HTTP parameter serialization aligned with the backend parentIds contract"
      contains: "query['parentIds'] = [parentId!]"
    - path: "test/features/items/item_models_test.dart"
      provides: "Regression coverage for present and absent parent filters"
      contains: "parentIds"
  key_links:
    - from: "lib/features/items/ui/widgets/item_detail_sections.dart"
      to: "lib/features/items/models/item_models.dart"
      via: "itemSubItemsProvider constructs ItemsQuery(parentId: itemId)"
      pattern: "copyWith\\(parentId: itemId"
    - from: "lib/features/items/models/item_models.dart"
      to: "lib/features/items/data/items_repository.dart"
      via: "toQueryParameters() is passed unchanged to Dio.get"
      pattern: "queryParameters: query\\.toQueryParameters\\(\\)"
---

<objective>
Correct the confirmed F-001/C-001/D-002 item-child filter contract mismatch.

Purpose: The item detail screen currently asks for `parentId=<id>`, while the backend reads the plural multi-value `parentIds` parameter. The server therefore ignores the filter and can return unrelated same-collection items.

Output: One serializer correction and its focused regression test; no Freezed regeneration or unrelated item-query changes.
</objective>

<execution_context>
@/home/kinan/.config/opencode/get-shit-done/workflows/execute-plan.md
@/home/kinan/.config/opencode/get-shit-done/templates/summary.md
</execution_context>

<context>
@.planning/AUDIT-REPORT.md
@.planning/STATE.md
@lib/features/items/models/item_models.dart
@test/features/items/item_models_test.dart
@lib/features/items/data/items_repository.dart
@lib/features/items/ui/widgets/item_detail_sections.dart

<interfaces>
Existing contracts to preserve:

```dart
// lib/features/items/models/item_models.dart
const factory ItemsQuery({
  // ...existing fields...
  @JsonKey(includeIfNull: false) String? parentId,
}) = _ItemsQuery;

Map<String, dynamic> toQueryParameters();

// lib/features/items/data/items_repository.dart
Future<ItemsPage> fetchItems(
  ItemsQuery query, {
  CancelToken? cancelToken,
});

// lib/features/items/ui/widgets/item_detail_sections.dart
const ItemsQuery().copyWith(parentId: itemId, pageSize: 25)
```

`ItemsRepository.fetchItems` already forwards `query.toQueryParameters()` directly to Dio. `locationIds` and `tagIds` already establish the project's backend-compatible list-valued query convention.
</interfaces>
</context>

<scope_boundary>
## Included

- Audit F-001 / contract C-001 / data-integrity risk D-002.
- The corresponding Items test-gap assertion that `ItemsQuery(parentId: X)` emits the backend-supported direct-child filter.

## Explicitly deferred from this quick plan

| Disposition | Audit items | Reason |
|---|---|---|
| Separate focused fix plans | F-002, F-004, F-006, F-018, F-019, F-022, F-023, F-024, F-034, F-035, F-040; S-001, S-002, S-004 | These cross Auth, Offline, Expenses, Notifications, Update, Error Mapping, and Logging boundaries; combining them with F-001 would not be atomic. |
| Backend/product decision, live verification, or broader feature planning required | F-003, F-005, F-007-F-010, F-012-F-013, F-015-F-017, F-020-F-021, F-026-F-029, F-031, F-033, F-036, F-038-F-045, F-051-F-054, F-056; S-003, S-005, S-007; C-002-C-005, C-009 | The report itself presents alternative contracts, unverified behavior, external endpoint assumptions, or missing UI/product scope. |
| Already-correct, informational, or no source fix supported by the report | F-011, F-014, F-025, F-030, F-032, F-037, F-046-F-050, F-055, F-057-F-058; C-006-C-008, C-010; S-006, S-008 | Preserve current behavior; these entries are confirmations, cautions, or deliberate decisions rather than actionable defects. |

D-001 and D-003-D-011, every remaining test-gap bullet, module-orphan work, the inherited runtime-test debt, and the v8.1 live verification gate remain outside this atomic fix and retain their audit status. This plan does not classify them as resolved.
</scope_boundary>

<tasks>

<task type="auto" tdd="true">
  <name>Task 1: Serialize the item parent filter using the backend parentIds contract</name>
  <files>lib/features/items/models/item_models.dart, test/features/items/item_models_test.dart</files>
  <behavior>
    - `const ItemsQuery(parentId: 'parent-1').toQueryParameters()` contains `'parentIds': ['parent-1']`.
    - The same map does not contain the unsupported singular key `parentId`.
    - `const ItemsQuery().toQueryParameters()` omits both `parentIds` and `parentId` while retaining the existing page, pageSize, and orderBy defaults.
  </behavior>
  <action>
Follow RED → GREEN for F-001/C-001:

1. In the existing `ItemsQuery serializes defaults and backend parameter names` test, append this focused parent-filter assertion:

```dart
final parentParams = const ItemsQuery(
  parentId: 'parent-1',
).toQueryParameters();
expect(parentParams, {
  'page': 1,
  'pageSize': 25,
  'orderBy': 'createdAt',
  'parentIds': ['parent-1'],
});
expect(parentParams.containsKey('parentId'), isFalse);
```

Run:

```bash
flutter test --no-pub test/features/items/item_models_test.dart --plain-name 'ItemsQuery serializes defaults and backend parameter names'
```

Confirm RED: the map comparison fails because current code emits `'parentId': 'parent-1'` instead of `'parentIds': ['parent-1']`.
2. In `ItemsQuery.toQueryParameters()`, replace only `query['parentId'] = parentId!` with:

```dart
if (parentId != null) query['parentIds'] = [parentId!];
```

Reuse the existing list-valued query convention; do not add a serializer helper or dependency.
3. Keep the Dart property named `parentId`. The current UI selects exactly one parent, and retaining the property avoids generated Freezed churn while still sending the backend's plural wire contract. Do not modify `item_models.freezed.dart` or `item_models.g.dart`.
4. Do not change `CachedItemsRepository`'s `raw['parentId']` lookup: that key belongs to cached item JSON, not the HTTP query contract. Do not alter sorting, auth, offline writes, or any other audit finding in this task.
5. Format the two touched files, rerun the focused model suite, then run targeted static analysis.
  </action>
  <verify>
    <automated>dart format --output=none --set-exit-if-changed lib/features/items/models/item_models.dart test/features/items/item_models_test.dart && flutter test --no-pub test/features/items/item_models_test.dart && flutter analyze --no-pub lib/features/items/models/item_models.dart test/features/items/item_models_test.dart</automated>
  </verify>
  <done>
The parent-filter regression test passes, `ItemsQuery(parentId: ...)` emits only `parentIds: [id]`, a parentless query remains unchanged, targeted analysis reports no issues, and the diff contains only the two declared files.
  </done>
</task>

</tasks>

<threat_model>
## Trust Boundaries

| Boundary | Description |
|---|---|
| Item detail UI → Items REST API | The selected parent UUID crosses from client state into `GET /items` query parameters; the backend remains authoritative for UUID validation, tenant scoping, and item visibility. |

## STRIDE Threat Register

| Threat ID | Category | Component | Disposition | Mitigation Plan |
|---|---|---|---|---|
| T-Q260802-01 | I (Information Disclosure) | `ItemsQuery.toQueryParameters` | mitigate | Emit the exact `parentIds` list key and lock it with a regression test so the API no longer widens the same-tenant result set by silently ignoring `parentId`. |
| T-Q260802-02 | T (Tampering) | Client-supplied parent UUID | accept | No authorization moves to the client; the existing backend `queryUUIDList` parser and tenant-scoped handler continue to validate and authorize the untrusted value. |
</threat_model>

<verification>
1. RED evidence: the new parent-filter assertion fails against the current singular `parentId` serialization.
2. GREEN evidence: `flutter test --no-pub test/features/items/item_models_test.dart` passes.
3. Static evidence: targeted `flutter analyze --no-pub` reports no issues for the source and test files.
4. Scope evidence: `git diff --name-only -- lib/features/items/models/item_models.dart test/features/items/item_models_test.dart` lists exactly those two files; generated model files remain untouched.
</verification>

<success_criteria>
- The child-items request path from `itemSubItemsProvider` reaches Dio with `parentIds=[selectedItemId]`.
- No request generated by `ItemsQuery` uses the unsupported `parentId` query key.
- Existing default and multi-filter serialization tests remain green.
- No other audit finding is modified or represented as resolved.
</success_criteria>

<source_coverage_audit>
| Source | Coverage |
|---|---|
| GOAL — plan fixes from the authoritative audit | F-001 is the smallest confirmed contract defect safely addressable as one quick task; all other findings are explicitly classified in `<scope_boundary>`. |
| REQ — report finding IDs | F-001/C-001/D-002 covered by Task 1; no ROADMAP phase requirement was supplied for this quick plan. |
| RESEARCH — audit evidence and live source | Report evidence is confirmed in live `ItemsQuery.toQueryParameters`, its real item-detail caller, repository forwarding path, and existing model-test convention. |
| CONTEXT — quick-mode constraints | Single autonomous plan, one focused TDD task, two files, existing list serialization reused, no research/discussion phase, and no source implementation performed during planning. |
</source_coverage_audit>

<output>
After completion, create `.planning/quick/260802-oej-i-want-you-to-plan-a-fixes-for-the-issue/260802-oej-SUMMARY.md` with the RED/GREEN command results, final diff paths, and confirmation that only F-001/C-001/D-002 was closed.
</output>
