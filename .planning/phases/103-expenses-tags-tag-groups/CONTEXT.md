# Phase 103 — Context

**Goal:** Tags + Tag-groups: full model family, repository CRUD + reorder, and UI managers with reorder.

**Source of truth:** `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/expenses/docs/api/openapi.yaml` lines 2187-2270 + 736-892.

**Backend DTOs (verbatim shapes):**

- `TagGroupCreate` (line 2190) — required: `name, displayOrder`; both simple types (string + int).
- `TagGroupUpdate` (line 2196) — all optional: `name, displayOrder, hidden`.
- `TagGroupOut` (line 2202) — required: `id, name, displayOrder, hidden, deleted, createdAt, updatedAt`. NO `tagGroupId` field (it's a parent of tags, not child).
- `TagCreate` (line 2213) — required: `name, color, displayOrder`; optional: `tagGroupId` (UUID | null).
- `TagUpdate` (line 2224) — all optional: `name, color, displayOrder, hidden, tagGroupId`.
- `TagOut` (line 2235) — required: `id, name, color, displayOrder, hidden, deleted, createdAt, updatedAt`; optional: `tagGroupId`. (Already in `expenses_models.dart` from Phase 102 — reused.)
- `AssignTagsRequest` (line 2251) — required: `tagIds`. (Already present.)
- `ReorderRequest` (line 2258) — required: `items: List<ReorderItem>`.
- `ReorderItem` (line 2265) — required: `id, displayOrder`.
- `ScheduleType` (line 2275) — enum: `daily | weekly | monthly | yearly | every-n-days`. NOT used by tag/tag-group endpoints — only templates. Listed here because Phase 103 requirements mention it; deferred to Phase 104 (Templates) where it actually applies.

**Backend routes (mounted in `routes_expenses.go`):**

| Method | Path | Returns |
|---|---|---|
| GET | `/expenses/tag-groups` | `List<TagGroupOut>` |
| POST | `/expenses/tag-groups` | 201 `TagGroupOut` |
| PUT | `/expenses/tag-groups/{id}` | 200 `TagGroupOut` (body `TagGroupUpdate`) |
| DELETE | `/expenses/tag-groups/{id}` | 204 (soft-delete) |
| PUT | `/expenses/tag-groups/reorder` | 204 (body `ReorderRequest`) |
| GET | `/expenses/tags?tagGroupId={optional}` | `List<TagOut>` |
| POST | `/expenses/tags` | 201 `TagOut` (body `TagCreate`) |
| PUT | `/expenses/tags/{id}` | 200 `TagOut` (body `TagUpdate`) |
| DELETE | `/expenses/tags/{id}` | 204 (soft-delete) |
| PUT | `/expenses/tags/reorder` | 204 (body `ReorderRequest`) |

Path constants already present in `lib/core/api/expenses_api_paths.dart` from Phase 101:
`tagGroups`, `tagGroup(id)`, `tagGroupsReorder`, `tags`, `tag(id)`, `tagsReorder`.

**Flutter current state (Phase 102 baseline):**
- `TagOut` and `AssignTagsRequest` already defined.
- `ExpensesApiPaths` has all tag/tag-group constants.
- Repository has no tag-group or tag CRUD methods (only `getTransactionTags` / `assignTransactionTags` sub-resource endpoints from Phase 102).
- No tag-group or tag screens.
- No controllers for tag-groups/tags.
- No reorder infrastructure anywhere yet.

**Constraints:**
- No backend changes — consume API as-is.
- All previous 60 expenses tests must still pass after refactor.
- `flutter analyze --no-fatal-infos lib/features/expenses/ lib/core/api/` must remain clean.
- Models use `@JsonSerializable(fieldRename: FieldRename.snake)` (matching backend snake_case JSON keys).
- Monetary fields `Int64String` → Dart `String` (already convention).
- DateTime fields → Dart `DateTime?` via existing `_nullableDateTimeFromJson` helper.
- Reorder endpoint takes the entire new ordering (full rewrite); client builds the list from current state, mutates, then sends.

**Lock decisions:**

1. **New models** (all in `expenses_models.dart`, Freezed):
   - `TagGroupCreate` — `name: String`, `displayOrder: int` (both required, no defaults — matches backend `required`).
   - `TagGroupUpdate` — `name?`, `displayOrder?`, `hidden?` (all optional).
   - `TagGroupOut` — `id, name, displayOrder, hidden, deleted, createdAt, updatedAt` (id/name/displayOrder required; hidden/deleted default false; createdAt/updatedAt nullable DateTime).
   - `TagCreate` — `name: String`, `color: String`, `displayOrder: int`, optional `tagGroupId: String?`.
   - `TagUpdate` — all optional: `name?`, `color?`, `displayOrder?`, `hidden?`, `tagGroupId: String?`.
   - `ReorderItem` — `id: String`, `displayOrder: int` (both required).
   - `ReorderRequest` — `items: List<ReorderItem>` (required, default empty list).
   - `ScheduleType` enum — `daily, weekly, monthly, yearly, everyNdays` (`every-n-days`). NOT used this phase; deferred to Phase 104 — listed here so the milestone requirement "ScheduleType" is at least defined. Per requirement list, only the *type* needs to exist; it does not need to be wired to any endpoint.
2. **Repository methods (API-05 + API-06)** — 10 methods on `ExpensesRepository`:
   - `fetchTagGroups({CancelToken?})` → GET `/tag-groups` → `List<TagGroupOut>`
   - `createTagGroup(TagGroupCreate, {CancelToken?})` → POST `/tag-groups` → `TagGroupOut`
   - `updateTagGroup(id, TagGroupUpdate, {CancelToken?})` → PUT `/tag-groups/{id}` → `TagGroupOut`
   - `deleteTagGroup(id, {CancelToken?})` → DELETE `/tag-groups/{id}` → void
   - `reorderTagGroups(ReorderRequest, {CancelToken?})` → PUT `/tag-groups/reorder` → void
   - `fetchTags({String? tagGroupId, CancelToken?})` → GET `/tags` (optional `?tagGroupId=`) → `List<TagOut>`
   - `createTag(TagCreate, {CancelToken?})` → POST `/tags` → `TagOut`
   - `updateTag(id, TagUpdate, {CancelToken?})` → PUT `/tags/{id}` → `TagOut`
   - `deleteTag(id, {CancelToken?})` → DELETE `/tags/{id}` → void
   - `reorderTags(ReorderRequest, {CancelToken?})` → PUT `/tags/reorder` → void
3. **Controllers**:
   - `TagGroupsListController` (StateNotifier) — `load()`, `reorder(int oldIdx, int newIdx)`, `delete(id)`, `create(name)`, `update(id, ...)`. Loads both tag groups AND tags (so the manager screen can render the nested group → tag relationship).
   - `TagsListController` (StateNotifier) — `load({String? groupId})`, `reorder(int oldIdx, int newIdx, {String? groupId})`, `delete(id)`, `create(name, color, {String? groupId})`, `update(id, ...)`.
4. **UI**:
   - `expenses_tag_groups_screen.dart` — top-level Tag Groups manager with drag-reorder (`ReorderableListView`). Each row shows name + tag count + chevron to drill into the tag list. FAB to create new group. Swipe-to-delete on each row.
   - `expenses_tags_screen.dart` — Tags manager scoped to one group (or all ungrouped tags if no groupId). Drag-reorder. FAB to create new tag with color picker.
   - Both screens are sub-routes of `/expenses/tags`. The drawer navigation will be wired in Phase 112 polish — Phase 103 just registers the routes so they're reachable.
5. **Routing** (`lib/core/routing/app_router.dart`):
   - New constants: `expensesTags = '/expenses/tags'`, `expensesTagGroups = '/expenses/tags/groups'`, `expensesTagsByGroup(groupId) = '/expenses/tags/groups/{groupId}'`.
   - Routes registered as children of `/expenses/wallets` shell.
   - Add to `_protectedPaths` whitelist.
6. **l10n keys** (app_en.arb, app_ar.arb, app_de.arb):
   - `expensesTagsTitle`, `expensesTagGroupsTitle`, `expensesTagsEmpty`, `expensesTagsEmptyBody`, `expensesTagGroupsEmpty`, `expensesTagGroupsEmptyBody`, `expensesAddTagGroupCta`, `expensesAddTagCta`, `expensesTagGroupNameLabel`, `expensesTagGroupNameRequired`, `expensesTagNameLabel`, `expensesTagColorLabel`, `expensesDeleteTagGroupTitle`, `expensesDeleteTagGroupConfirm`, `expensesTagGroupsLoadError`, `expensesTagsLoadError`. Arabic + German translations mirror English (placeholder Arabic + German translations where needed; Phase 112 will consolidate).
7. **Tests**:
   - `expenses_models_test.dart` — 6 new model test groups (TagGroupCreate/Update/Out, TagCreate/Update, ReorderItem/ReorderRequest).
   - `expenses_repository_test.dart` — 10 new tests for the 10 new repository methods.
   - `tag_groups_list_controller_test.dart` — 3 new controller tests (initial state, load, reorder).
   - `expenses_tags_screen_test.dart` — 2 widget smoke tests (renders with data, renders empty state).

**Out-of-scope (deferred):**
- Templates (which is where `ScheduleType` is actually consumed) → Phase 104.
- Wiring the Tags / Tag Groups screens into the app drawer → Phase 112 polish.
- L10n string consolidation (we add English + Arabic + German placeholders to keep parity) → Phase 112.
- Bulk-tag-assignment UI inside transaction form → out of scope (existing `assignTransactionTags` repo method from Phase 102 is enough for now).
- Per-group color/icon support → backend doesn't expose these on TagGroupOut.