# Queue task 07 — Item templates module audit (`lib/features/templates`)

Date: 2026-10-13. Working tree only (nothing committed). Backend checked against `Hoomi-Test/hoomi/backend` (read-only): `v1_ctrl_item_templates.go`, `repo_item_templates.go`, `repo_items.go#CreateFromTemplate`, `routes.go:368-374`.

## Bugs found and fixed

1. **Create item from template never worked.** Backend `ItemTemplateCreateItemRequest` requires `name` and `locationId`; the app sent `{}` or `{locationId}`, so every request failed validation. A "Skip, no location" button offered a path the backend does not allow. The new create-item sheet sends `name`, `description`, `locationId`, `tagIds` and `quantity`, prefilled from the template's defaults, and requires a location.
2. **The create-item sheet closed itself before creating.** The embedded `LocationSingleSelectPicker` pops its navigator on Apply, which closed the template sheet. The `context.mounted` check then returned early, so the app never navigated to the new item or showed the confirmation. The picker now opens in its own sheet from a form field.
3. **Editing a template wiped its data.** `PUT /templates/{id}` replaces every column, but the app sent only `name` and `description`. That cleared the default location, tags, custom fields, flags and quantity. Edit now loads the full template and sends it all back (`TemplateCreateBody.fromTemplate`), keeping field ids so the backend updates fields in place.
4. **Most of the model was missing.** `ItemTemplateOut` had only id, name, description and dates, so defaults, location, tags and custom fields were never shown. It now matches backend `repo.ItemTemplateOut`. The fake `itemCount` (the backend never sends it) and the always-0 "Items created" row are gone.
5. **The list never refreshed (cache-first).** `CachedTemplatesRepository.fetchTemplates` returned the Drift row forever once written. Templates created on another device, by WebSocket or by sync never appeared, and a new local template only showed by luck. Reads are now network-first, with the cache used only on `NetworkException`/`ServerException`. A 404 removes the cached detail. The stale-while-revalidate detail is gone too, because the UI never saw the background refresh.
6. **Stale data after a collection switch, and no realtime updates.** `templatesControllerProvider` was a keep-alive StateNotifier that ignored `activeGroupIdProvider` and WebSocket events. The new `templatesListProvider` and `templateDetailProvider` refetch on a group switch and on `item.mutation` (the topic the backend uses for template changes).
7. **The detail screen did not update the list.** Editing or deleting from the detail left the list stale, and deleting popped without confirmation feedback. All writes now call `refreshTemplateViews` (the list, plus the detail when it was edited).
8. **Duplicate:** the success snackbar used to show before the request finished. The UI now reports the real result. The copy is built from the typed model (`fromTemplate(keepFieldIds: false)`), replacing the hand-built map.
9. **Errors were reported badly.** Failures in the form showed a generic "Could not create template" snackbar (even for updates), and only while the list screen was mounted. The form and create-item sheets now show the right error inline and stay open for a retry.
10. **No permission gating.** Create, edit, duplicate, create-item and delete showed for everyone, although the backend gates them with `items:create|edit|delete`. They are now hidden without the permission (`templatePermissionsProvider`).
11. **Hard-coded English on the detail screen** ("Delete template?", "Edit template", "Create item", "Template not found", "Go back", "Retry", "Items created", "Created"), and dates in the fixed `d/m/y` format. Both are now localized: `DateFormat.yMMMd(locale)`.
12. **A deep link to a deleted template had no way out.** "Go back" used `context.pop()` with nothing to pop. The screen now falls back to `go(templatesRoot)`.
13. **Dead pagination removed.** `GET /templates` returns everything, so `loadMore`/`hasMore`/the pagination footer did nothing.

## UI/UX and user journey

- **List:** one card per row (ListTile) instead of a fixed 2-column grid with `childAspectRatio 0.85`. The grid squeezed names on phones, overflowed at large text sizes (it hid this with a `NeverScrollable` `SingleChildScrollView`) and stretched oddly on desktop. Content is capped at 720 px and centred on wide screens. Each card shows the name (2 lines) and description (2 lines). The per-card menu has a localized tooltip ("More actions for {name}").
- **Search:** a search field filters by name and description, with a clear button and a "No templates match" state.
- **Loading, error and empty states:** the AppBar (with shell leading) is always present. Pull-to-refresh works in the empty and list states, and a failed refresh shows a snackbar. The empty state offers "Create template" only when the user may create.
- **Template form:** a scrollable, keyboard-safe sheet with sections. It covers name, description, and **Item defaults**: item name (with a "leave empty to use the template name" hint), quantity (≥ 1, digits only), location picker, tags picker, item description, manufacturer, model number, insured and lifetime-warranty switches, warranty details, and notes. Length limits match the backend `validate` tags (255/1000).
- **Detail:** shows the name, description and created/updated dates. An **Item defaults** card lists only the values that are set, using a label-above-value layout so long values wrap. Below it are a custom fields card, a notes card, an edit icon and an overflow menu (duplicate, delete). The FAB "Create item" opens the prefilled sheet. On success the new item opens and a snackbar confirms.
- **Delete** asks for confirmation (dialog), reports the result, and leaves the detail screen.
- Picker fields keep the template's location and tag names (`knownNames`) so they never flash a raw id before the taxonomy loads.

## Localization, RTL, themes, accessibility

- 32 new `itemTemplates*` keys in EN/DE/AR. EN placeholders have metadata.
- DE was missing 20 existing `templates*` keys used here (create, edit, duplicate, save, field labels, snackbars, errors), so German fell back to English. All are now translated.
- 5 dead keys removed (`templatesLocationPicker{Title,Body,Skip}`, `semanticsOpenTemplate`, `couldNotLoadTemplate`). `templatesItemCount` was kept because Shopping uses it.
- Directional padding (`EdgeInsetsDirectional`), and no fixed-width rows. Both sheets and the detail screen are tested in Arabic RTL at 2× text and 320 px width.
- Colours come only from `HoomiColors`/`ColorScheme`. The hard-coded `Colors.white` spinner in the form is gone, so dark mode works.
- Section titles are semantic headers. Each info row uses `MergeSemantics`, so a screen reader reads label and value together. Icon buttons and menus have tooltips.

## Tests performed and results

| Command | Result |
|---|---|
| `flutter test -j 2 test/features/templates/` | **29 passed, 0 failed** (15 screen/journey incl. detail width/RTL/text-scale matrix and RTL 2× sheet check, 10 cache, 4 repository contract) |
| `flutter test -j 2 test/features/templates/ test/a11y/templates_screen_root_matrix_test.dart test/routing/templates_route_test.dart test/features/admin/admin_backend_contract_test.dart test/core/offline/sync_engine_tier2_test.dart test/smoke/cached_repository_self_reference_test.dart` | **58 passed, 0 failed** |
| `flutter test -j 2 test/features/items test/features/shopping test/routing test/core/offline test/smoke` | **712 passed, 8 skipped, 0 failed** |
| `flutter analyze` (whole project) | **0 errors, 0 warnings**; 182 infos, none in templates, `item_models.dart` or the touched tests (all pre-existing elsewhere, e.g. `lib/main.dart` deprecations, `tool/audit`) |

The tests cover:
- list, search, no-match, empty state with and without permission, read-only users, and load error → retry
- create: validation, then the body sent
- duplicate copy name
- detail shows defaults, tags, fields and notes
- 404 state
- **edit sends location, tag ids, field ids and flags back** (regression test for bug 3)
- **create-item request body and navigation to `/items/{id}`** (bug 1)
- create-item requires a location
- delete confirm/cancel and navigation after delete
- read-only detail
- network-first cache with offline fallback, non-network errors rethrown, and the 404 cache eviction
- request JSON for create-item and the PUT round-trip

Codegen: `dart run build_runner build --delete-conflicting-outputs` (full build) and `flutter gen-l10n`. `dart format lib/core/routing/generated/manifest.dart` made no changes.

Not verified: behaviour on a real device or against the live backend, and the offline outbox replay of a full template body. Only the unit and widget paths ran.

## Remaining issues and limitations

- **Custom fields** are shown and preserved but can't be edited in the app (add, rename or remove). The `include*Fields` flags are also preserved but not exposed. Editing them needs a field-list editor.
- Create-item is online-only (as before): it does not go through the outbox.
- Every `item.mutation` WebSocket event refetches the template list (the backend has no template topic, TPL6). This is cheap, but chatty during bulk item edits.
- Outbox `update` rows queued by an older app version hold only `{name, description}`. On replay, the full-replace PUT would clear that template's defaults. This only matters for writes queued offline before upgrading.
- Some keys were already shared with Expenses (`templatesSearchHint`, `templatesCreateAction`, …). Their new German translations also show in Expenses; the meanings are the same.
- `lib/l10n/.arb.lock` (untracked, empty, dated 2026-10-12) is not from this task and was left alone.

## Backend handoff (`.planning/BACKEND-HANDOFF-realtime.md` → "Item templates module gaps")

- **TPL1 (security):** `PUT /templates/{id}` doesn't check that `defaultLocationId` belongs to the collection. It links, and then reveals, another collection's location.
- **TPL2 (security):** `create-item` doesn't scope `locationId`/`tagIds` to the collection. `quantity` isn't validated either.
- **TPL3:** `defaultTagIds` are stored unchecked. Stale ids silently drop out of reads.
- **TPL4:** Bad location or field type returns 500 instead of 422.
- **TPL5:** There's no atomic duplicate endpoint.
- **TPL6:** Template changes are announced only as `item.mutation`.
- **TPL7:** No usage count, and items keep no `templateId`.
- Contract notes: PUT is a full replace, `null` keeps the `default*` strings, and create-item ignores the template's default name and description.

## Files changed

- `lib/features/items/models/item_models.dart`: template models (`ItemTemplateOut` full, new `TemplateRef` and `TemplateField`, `TemplateCreateBody` full body plus `fromTemplate`, `TemplateUpdateBody` is now a typedef). The generated `item_models.freezed.dart` and `item_models.g.dart` were regenerated.
- `lib/features/templates/data/`:
  - `templates_repository.dart`: create-item contract, typed duplicate
  - `cached_templates_repository.dart`: network-first reads, new signatures
  - new `templates_providers.dart`
  - deleted `templates_controller.dart` and `template_detail_controller.dart`
- `lib/features/templates/ui/`:
  - rewritten: `templates_screen.dart`, `template_detail_screen.dart`, `widgets/template_card.dart`, `widgets/template_form_sheet.dart`
  - new: `widgets/template_create_item_sheet.dart`, `widgets/template_actions.dart`, `widgets/template_picker_fields.dart`
  - deleted: `widgets/template_location_picker_sheet.dart`
- `lib/l10n/app_{en,de,ar}.arb` and the generated `app_localizations*.dart`.
- Tests:
  - `test/features/templates/templates_screen_test.dart` (rewritten)
  - `test/features/templates/cached_templates_repository_test.dart` (network-first)
  - new `test/features/templates/templates_repository_test.dart`
  - `test/a11y/templates_screen_root_matrix_test.dart`
  - `test/features/admin/admin_backend_contract_test.dart`: only its two template tests, adapted to the typed copy body
- `.planning/BACKEND-HANDOFF-realtime.md`: new "Item templates module gaps" section.
