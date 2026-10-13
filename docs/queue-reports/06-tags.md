# Queue task 06 — Tags module audit (`lib/features/tags`)

Date: 2026-10-13. Nothing is committed. The changes sit in the working tree next to earlier audits' uncommitted work.

## Bugs found and fixed

| # | Bug | Fix |
|---|-----|-----|
| 1 | **The Tags list never refreshed.** `CachedTagsRepository.fetchTags` was cache-first, and the screen calls it without a cancel token, so the list key was always `list:0`. After the first visit, every refetch (pull, create, delete) returned the first cached list. New, renamed and deleted tags never showed up. | The cache is now network-first: it writes through on success and serves the cached copy only on `NetworkException`/`ServerException`. A 404 drops the cached detail, and 403/422 are never hidden by the cache. |
| 2 | **The tag cache grew without bound.** `TaxonomyController` passes a fresh `CancelToken`, so `cancelToken.hashCode` became part of the list key. Every rebuild added a cache row that was never read again. | One stable list row per collection (`tag_list:all`). The unused `_trackedKeys`/`refreshTrackedKeys`/`invalidate*` code and the reconnect listener were removed. |
| 3 | **The detail screen showed stale data after an edit.** `getTag` served the cached row first and refreshed it in the background, so `reload()` after saving still showed the old name or colour. | Fixed by the network-first read. |
| 4 | **The editor sometimes stayed open after a successful save.** It read `taxonomyControllerProvider.mutationStatus` after the await, but the controller's own comment says a WebSocket echo can rebuild the provider (back to an idle state) first. | The editor calls the repository directly and closes on success. It then refreshes the tags list and, if it is alive, the taxonomy controller (`refreshTagViews`). |
| 5 | Tag **description could not be edited**. There was a controller but no field, so editing a tag silently kept or blanked it. A hex text controller and an "Invalid hex" error path could never be reached. | The new `TagEditorSheet` has name and description fields plus curated swatches and a custom colour picker. Dead controllers were removed. |
| 6 | Empty names were sent to the backend, which rejects them with 422. Nothing showed the error, and the sheet stayed open with no feedback. | The form validates the name (required, trimmed, ≤255) and the description (≤1000), matching `repo.TagCreate`. Save errors show inside the sheet: forbidden, offline or generic. |
| 7 | **Cancel reloaded the detail screen.** `onDone` ran on Cancel too, and `reload()` reset the state to a full-screen spinner. | Cancel only pops. Saving reloads in place (`load()` keeps current content and swaps it when the response arrives). |
| 8 | Delete errors were swallowed on the list (`catch (_) {}`). On the detail screen they replaced the whole page with "Couldn't load tag items". | Both screens show a snackbar for success or failure. On success the detail screen pops, or goes to `/tags` when there is nothing to pop. |
| 9 | Deleting on the detail screen never refreshed the Tags list. It was a private, non-auto-dispose `FutureProvider` that didn't listen to the socket. | New `tagsListProvider` (`data/tags_providers.dart`). It refetches on collection switch and on `tag.mutation`/`item.mutation`, and it is invalidated after every local mutation. |
| 10 | The detail screen ignored WebSocket events, so renames and items (un)tagged on other devices never appeared. | The detail provider listens to `tagMutated`/`itemUpdated` and reloads in place. |
| 11 | A deleted tag (404) showed "Couldn't load tag items" with a Retry that could never work. | It now says "This tag no longer exists." without Retry. The AppBar is kept in every state, so Back always works. |
| 12 | `loadMore` could append a stale page after a reload, which caused duplicates. `load` fetched the tag and the items one after the other. | A sequence guard drops stale pages, items are de-duplicated by id, and the two requests run in parallel. |
| 13 | Tag and item **tiles opened nothing**: tapping an item in the tag detail did nothing, and the image placeholder showed even when a photo existed. | Tagged items render with the shared `ItemCard` (real thumbnail, localized currency, overflow-safe) and open `/items/:id`. |
| 14 | The delete sheet's `itemCount` was accepted but never shown. | "Delete “Kitchen”? It will be removed from 3 items. The items themselves are kept." I checked the backend: deleting a tag only removes the join rows. |
| 15 | Create, edit and delete were offered regardless of permissions. The server answers 403. | `tagPermissionsProvider` (`tags:create`/`tags:edit`/`tags:delete`) hides the FAB, the empty-state CTA, the menu items and the AppBar actions. |
| 16 | **Dead code:** `TagBoardSection` and `TagChip` were only used by their own test, and that test was failing at HEAD on "invalid hex". | Deleted, together with `tag_board_test.dart`. |

## UI/UX and user journey

- **Tags list:**
  - Extended "New tag" FAB.
  - Local search with a clear button and a "No tags match “…”" state.
  - Pull-to-refresh, including in the error and empty states. The error copy already said "Pull to refresh", but the gesture didn't exist.
  - Real empty state with a "Create first tag" CTA.
  - Pluralized item counts plus the description in the subtitle.
  - Names wrap to 2 lines with an ellipsis.
  - Bottom padding so the FAB never covers the last row.
  - Content capped at 720 px and centred on tablet and desktop.
- **Tag detail:**
  - Header card with colour, name, description and a pluralized count.
  - "Tagged items" section header marked as a semantics header.
  - Item cards.
  - Pull-to-refresh.
  - Spinner and "Load more items" footer.
  - Edit and delete in the AppBar, hidden when the user lacks permission.
  - 720 px cap.
- **Editor (bottom sheet):**
  - Drag handle and keyboard inset padding (fields were hidden behind the keyboard before).
  - Autofocus on create.
  - Ten curated swatches, each a 48 px tap target with a check mark in a readable colour, plus a custom picker.
  - New tags start with a colour.
  - Cancel and Create/Save are equal-width buttons, so neither label is squeezed into one letter per line.
  - Spinner while saving; fields are disabled while saving.
  - 640 px max width.
- **Colour rendering:** `TagColorDot` gives one parser for the whole module; it replaced three duplicates. A tag without a colour shows an outlined neutral dot instead of an invisible or grey circle.
- **Widths:** every label in the Rows of the list, detail and sheet is either `Expanded`/`Flexible` or limited with ellipsis. The detail screen passes the width (320–1280) × en/ar × text-scale matrix, and the list passes the existing a11y matrix.

## Localization, RTL, themes, accessibility

- **ARB keys:**
  - 27 new `tags*`/`tagDetail*` keys in EN, DE and AR, with ICU plurals. Arabic uses the full zero/one/two/few/many/other forms.
  - 5 pre-existing tag keys had no German translation (`couldNotLoadTags`, `tagsMenuDelete`, `tagsMenuEdit`, `tagsMoreActions`, `tagsNewTag`). German users saw English; these are now translated.
  - All hard-coded English strings in the module are gone: "Edit tag", "Couldn't load tag items.", "ITEMS", "{n} items", "Create Tag", "Invalid hex", "Delete tag?", and others.
- **RTL:** only symmetric or `start`-relative paddings; checked under `ar` in the matrix tests.
- **Themes:** only `HoomiColors` tokens and `ColorScheme`. The FAB uses the theme defaults instead of `bg`-on-`accent`. Check marks use `HoomiColors.readableOn`.
- **Accessibility:**
  - Colour dots are excluded from semantics.
  - Swatches expose a label, the button role and the selected state.
  - The save error is a live region.
  - Tooltips are on every icon button.
  - The tap-target and labelled-tap-target guidelines pass on the list.

## Tests performed and results

All commands were run in this checkout.

- `flutter test -j 2 test/features/tags test/a11y/tags_list_root_matrix_test.dart test/integration/phase162_tier1_cache_rollout_test.dart` → **36 passed, 0 failed.**
  - New file `test/features/tags/tags_screens_test.dart` (12 tests):
    - search, plural counts and the description subtitle
    - empty-state CTA
    - read-only user has no affordances
    - create validates the name and sends the trimmed name, description and chosen swatch colour, then the list refetches
    - forbidden save keeps the sheet open with a message
    - delete sheet shows the count, deletes, shows the snackbar and refreshes the list
    - controller: parallel load and `tagIds` query
    - controller: a failed refresh keeps the data
    - controller: `deleteTag` returns the error
    - detail: 404 shows "no longer exists" without Retry and with an AppBar
    - detail: header and items
    - detail: width/RTL/text-scale matrix
  - Rewritten `cached_tags_repository_test.dart` (12 tests):
    - network wins over the cache
    - offline serves the cache
    - offline with no cache rethrows
    - 404 drops the row
    - 403 is not masked
    - list refetches and keeps one stable row
    - 5xx serves the last list
    - delete drops the detail row
  - `tags_list_root_matrix_test.dart`: overrides added for the permission and WebSocket providers.
- Dependent suites: `flutter test -j 2 test/features/shell/collection_switch_refresh_test.dart test/core/routing test/features/locations/taxonomy_controller_test.dart test/features/locations/taxonomy_picker_test.dart test/features/locations/taxonomy_widgets_layout_test.dart test/core/websocket/websocket_provider_test.dart test/features/search/global_search_overlay_test.dart` → **124 passed.**
- `flutter test -j 2 test/features/items/items_list_screen_test.dart test/features/items/item_form_screen_test.dart test/features/reports/reports_screen_test.dart test/a11y/items_list_root_matrix_test.dart test/a11y/locations_root_matrix_test.dart` → **22 passed.**
- `flutter analyze lib test`: 175 issues, all `info`, none in tags files (pre-existing lints elsewhere, for example `main.dart` `overrideWithProvider`). **0 errors, 0 warnings.**
- `flutter gen-l10n` regenerated the localizations. It reported 1357 untranslated DE messages; that number predates this audit; this audit lowered it by 5, since all new keys are translated.
- `build_runner` was not run: no `@freezed`/`@riverpod` sources or `manifest.yaml` changed.
- **Not verified:**
  - On-device behaviour: keyboard insets on a real device, the colour picker dialog and the live WebSocket reload were not exercised in a running app.
  - The full test suite (about 45 min) was not run.

## Remaining issues and limitations

- The **Tags list item count** still comes from the backend `itemCount`, which includes trashed and archived items (TG3). The detail header uses the item-query total instead, so the two can disagree until TG3 is fixed.
- Writes are online only. Tags are not routed through the offline outbox, so an offline save shows "You're offline…" and keeps the sheet open.
- There is no duplicate-name check on the device. The backend allows duplicates (TG4); a client-side check would be guesswork across devices.
- The detail page has no "show in Items list" shortcut, because the items list has no route parameter for a tag filter.
- `TagEditorSheet` refreshes `taxonomyControllerProvider` (owned by locations) via `ref.exists` + `refresh()`. That cross-module call is the only one and is kept small on purpose.

## Backend handoff (`.planning/BACKEND-HANDOFF-realtime.md` → "Tags module gaps")

- **TG1 (security):** `PUT /tags/{id}` returns another collection's tag. The update is group-scoped, but the read-back `GetOne` is not, and the 0-row result is ignored.
- **TG2:** `DELETE /tags/{id}` returns 204 and publishes an event for unknown or foreign ids.
- **TG3:** `itemCount` counts trashed and archived items; `GET /items?tags=` doesn't.
- **TG4:** there is no unique constraint on tag names per collection.
- **TG5:** `color` is not validated as a hex colour.
- **TG6 (low):** `GET /tags` has no paging.

## Files changed

- **Modified:**
  - `lib/features/tags/data/cached_tags_repository.dart`
  - `lib/features/tags/data/cached_tags_repository_provider.dart`
  - `lib/features/tags/data/tag_detail_controller.dart`
  - `lib/features/tags/ui/tags_list_screen.dart`
  - `lib/features/tags/ui/tag_detail_screen.dart`
  - `lib/features/tags/ui/widgets/tag_delete_dialog.dart`
  - `lib/l10n/app_en.arb`, `app_de.arb`, `app_ar.arb` and the generated `app_localizations*.dart`
  - `test/a11y/tags_list_root_matrix_test.dart`
  - `test/features/tags/cached_tags_repository_test.dart`
  - `.planning/BACKEND-HANDOFF-realtime.md` (new section only)
- **Added:**
  - `lib/features/tags/data/tags_providers.dart`
  - `lib/features/tags/ui/widgets/tag_editor_sheet.dart`
  - `lib/features/tags/ui/widgets/tag_color_dot.dart`
  - `test/features/tags/tags_screens_test.dart`
  - this report
- **Deleted:**
  - `lib/features/tags/ui/widgets/tag_board_section.dart`
  - `lib/features/tags/ui/widgets/tag_chip.dart`
  - `lib/features/tags/ui/widgets/tag_inline_editor.dart`
  - `test/features/tags/tag_board_test.dart`
