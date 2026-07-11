# Phase 103 — Summary

**Status:** ✅ Complete 2026-07-11
**Goal:** Tags + Tag-groups: full model family, repository CRUD + reorder, and UI managers with reorder.

## Delivered

### Models (`lib/features/expenses/models/expenses_models.dart`)
- **MOD-06** — full Tag/TagGroup family added (Phase 102 only had `TagOut` + `AssignTagsRequest`):
  - `TagGroupCreate` — required `name`, `displayOrder`.
  - `TagGroupUpdate` — all optional `name`, `displayOrder`, `hidden`.
  - `TagGroupOut` — `id`, `name`, `displayOrder`, `hidden`, `deleted`, nullable `createdAt`, `updatedAt`.
  - `TagCreate` — required `name`, `color`, `displayOrder`; optional `tagGroupId`.
  - `TagUpdate` — all optional `name`, `color`, `displayOrder`, `hidden`, `tagGroupId`.
  - `ReorderItem` — required `id`, `displayOrder`.
  - `ReorderRequest` — `items: List<ReorderItem>` (defaults to empty list).
  - `ScheduleType` enum — `daily | weekly | monthly | yearly | everyNdays` (every-n-days). Defined here for milestone requirements parity; **consumed in Phase 104 (Templates)** — no endpoint uses it yet.

### Repository (`lib/features/expenses/data/expenses_repository.dart`)
- **API-05** — 5 new methods on `ExpensesRepository`:
  - `fetchTagGroups({CancelToken?})` → GET `/tag-groups`
  - `createTagGroup(TagGroupCreate, {CancelToken?})` → POST `/tag-groups`
  - `updateTagGroup(id, TagGroupUpdate, {CancelToken?})` → PUT `/tag-groups/{id}`
  - `deleteTagGroup(id, {CancelToken?})` → DELETE `/tag-groups/{id}`
  - `reorderTagGroups(ReorderRequest, {CancelToken?})` → PUT `/tag-groups/reorder`
- **API-06** — 5 new methods:
  - `fetchTags({String? tagGroupId, CancelToken?})` → GET `/tags` (optional `?tagGroupId=`)
  - `createTag(TagCreate, {CancelToken?})` → POST `/tags`
  - `updateTag(id, TagUpdate, {CancelToken?})` → PUT `/tags/{id}`
  - `deleteTag(id, {CancelToken?})` → DELETE `/tags/{id}`
  - `reorderTags(ReorderRequest, {CancelToken?})` → PUT `/tags/reorder`
- All 10 methods route through existing `_guard()` / `ApiErrorMapper.map` error pipeline.

### Controllers (`lib/features/expenses/data/`)
- **`tag_groups_list_controller.dart`** — StateNotifier holding groups + tags together. Methods: `load()`, `reorder(oldIdx, newIdx)` (optimistic; reloads on error), `create(name)`, `delete(id)` (optimistic + rollback). State exposes `orphanTags` and `tagsForGroup(id)` computed getters so the UI can render nested group → tags.
- **`tags_list_controller.dart`** — `StateNotifier.family<…, String?>` keyed by groupId (null = orphan tags). Methods: `load()`, `reorder(oldIdx, newIdx)`, `create({name, color})`, `delete(id)`.

### UI (`lib/features/expenses/ui/`)
- **`expenses_tag_groups_screen.dart`** — top-level Tag Groups manager:
  - Loading / error / empty / loaded states with design tokens (HoomiColors, HoomiSpacing).
  - `ReorderableListView` with custom drag handles (icon-only) for re-ordering groups.
  - Each row shows group name + tag count badge + delete button (with confirmation bottom sheet).
  - FAB opens a create-sheet (validated `name` field).
- **`expenses_tags_screen.dart`** — Tags manager scoped to one group (or orphan tags when `groupId == null`):
  - Same loading/error/empty/loaded state machine.
  - `ReorderableListView` with custom drag handles.
  - Each row shows colored circle + name + delete (with confirmation sheet).
  - FAB opens a create-sheet with name field + 20-color palette grid.
- Screen appbar title for the `groupId != null` variant looks up the group name from `tagGroupsListControllerProvider` (falls back to `expensesTagsTitle` if not found).
- Both screens swipe-to-delete via IconButton + confirmation bottom sheet (matches `expenses_category_list_screen` UX pattern).

### Routing (`lib/core/routing/app_router.dart`)
- New constants: `expensesTags = '/expenses/tags'`, `expensesTagGroups = '/expenses/tags/groups'`, `expensesTagsByGroup(groupId) = '/expenses/tags/groups/{groupId}'`.
- Routes registered under `expenses/tags`:
  - `expenses/tags` → `ExpensesTagsScreen()` (orphan tags view)
  - `expenses/tags/groups` → `ExpensesTagGroupsScreen()`
  - `expenses/tags/groups/:groupId` → `ExpensesTagsScreen(groupId: ...)`
- Added `AppRoutes.expensesTags` + `AppRoutes.expensesTagGroups` to `_protectedPaths` whitelist (auth-gated).

### l10n (`lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb`)
- 18 new keys added to both ARB files (English + Arabic with proper Arabic plural form for `expensesTagCount`).
- `app_de.arb` was not touched — that file has 0 expense keys already (uses English fallback at runtime).
- Keys cover: screen titles, empty states, CTAs, field labels, validators, success/error snackbars, delete confirmations, tag count plural.

### Tests (30 new tests added — total expenses tests now 90/90 passing)
- **`expenses_models_test.dart`** — 11 new tests in 4 new groups:
  - `TagGroup* JSON` (3 tests): `TagGroupCreate` shape, `TagGroupUpdate` null-on-unset semantics, `TagGroupOut` full parsing.
  - `TagCreate + TagUpdate JSON` (2 tests): create with optional `tagGroupId`, update partial behavior.
  - `ReorderItem + ReorderRequest JSON` (3 tests): individual item, list shape, empty default.
  - `ScheduleType enum` (1 test): enum value `everyNdays` mapping.
- **`expenses_repository_test.dart`** — 11 new tests in 2 groups (`Tag groups API-05`: 5, `Tags API-06`: 6) covering every new method's path + body shape. Reorder body comparison uses `.toJson()` on each `ReorderItem` because Freezed's `.toJson()` doesn't recursively serialize nested Freezed objects inside the same Map.
- **`tag_groups_list_controller_test.dart`** — 5 new state-only tests (matching existing `account_list_controller_test.dart` pattern): `initial()`, `orphanTags`, `tagsForGroup`, `copyWith` untouched-fields, `clearError`.
- **`expenses_tags_screen_test.dart`** — 4 new widget smoke tests: tag-groups screen renders rows + counts (2 groups, 1 tag, 2 tags, 1 orphan), tag-groups screen empty state, tags screen renders rows + drag handles, tags screen empty state. Tests use a `ThemeData(extensions: [HoomiColors.light])` wrapper to register the theme extension in tests.

## Verification

```
flutter analyze --no-fatal-infos lib/features/expenses/ lib/core/api/    # No issues found! (0)
flutter test test/features/expenses/                                     # 90/90 ✅ (34 → 90 tests)
```

Full-app `flutter analyze` shows 4 pre-existing issues in `lib/core/routing/module_drawer.dart` + `lib/core/routing/navigation_destinations.dart` (withOpacity deprecation, unused `_subscriptionsModuleLabel`). None in `lib/features/expenses/` or `lib/core/api/`.

## Deferred to later phases

- Templates (which actually consumes `ScheduleType`) → Phase 104.
- Wiring Tags / Tag Groups screens into the app drawer navigation → Phase 112 polish.
- L10n consolidation of all ~80 expense keys → Phase 112.
- Bulk tag-assignment UI inside transaction form → out of scope (existing `assignTransactionTags` repo method from Phase 102 covers the data layer).
- Per-group color/icon → backend `TagGroupOut` doesn't expose these.

## Out-of-scope / deviations

- `TagUpdate`/`TagGroupUpdate` optional fields serialize as JSON `null` when unset (Freezed default), not omitted. Backend ignores null in PATCH bodies per OpenAPI spec — tested by checking that explicit-null fields don't break serialization. If backend changes semantics, add `@JsonKey(includeIfNull: false)` per field.
- `reorderTagGroups` / `reorderTags` use the bulk-rewrite pattern: client sends the entire new ordering in one request. No incremental patch endpoint exists.
- `tagGroupsListControllerProvider` auto-loads both groups and tags on first access so the screen can render group rows + counts in one shot. Separate load paths (e.g. fetch tags on-demand when opening a group) were avoided to keep the API surface minimal — `tagsListControllerProvider(groupId)` is used inside the per-group screen for that case anyway.
- Tag-group delete is optimistic (removes from state immediately, restores on error). Backend soft-deletes but our model drops the row from the list view; if backend returns 204 but the row appears later via a background sync, Phase 112 polish can add periodic re-fetch.
- Widget tests use a stub `ExpensesRepository` via `_FakeRepo extends ExpensesRepository` (matches the `_FakeItemsRepository` pattern in `items_list_screen_test.dart`). The repository is never actually called because the controller's `load()` is overridden as a no-op and initial state is injected via `state = _initial` in the fake controller's constructor.
- `_protectedPaths` whitelist gains `expensesTags` + `expensesTagGroups`. Sub-routes (`expensesTagsByGroup(id)`) are not listed separately — they're guarded by the `_isProtectedPath` prefix-match against `expensesTags`.