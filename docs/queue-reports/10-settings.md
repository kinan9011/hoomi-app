# Queue task 10: Settings module audit (`lib/features/settings`)

Date: 2026-10-13 · Branch: master (uncommitted, mixed with earlier audits' WIP) · Backend (read-only): `Hoomi-Test/hoomi`

Every endpoint the module calls was checked against the Go handlers. Seven endpoint groups were broken at runtime: the client either crashed parsing a field the server doesn't send, or sent a request the server always rejects. On top of that, three permission names the UI checked don't exist on the backend, which made member, role and API-key management unreachable for everyone.

## Bugs found and fixed

| # | Bug | Fix |
|---|-----|-----|
| S1 | **Nobody could manage members, invitations, roles or API keys.** The UI checked `members:manage`, `roles:manage` and `api-keys:write`, which don't exist. The backend uses `users:invite` / `users:remove`, `roles:create|edit|delete` and `api_keys:create`. Notifiers, shares, trash, tools and collection settings had no gating at all, so viewers saw buttons that always failed with 403. | Every action is gated on the real permission. Screens without a permission are read-only (for example, Collection shows "Only members who can manage collection settings can change these"). A 403 now reads "You don't have permission…" instead of "action failed". |
| S2 | **Changing a member's role always failed (400).** The app sent `{role: 'owner'/'editor'/'viewer'}`. The backend wants `{roleId}`, and those role names don't exist (system roles are Owner / Admin / Member / Guest). Every member's role chip also showed "Member", because `/groups/members` never sends a role. | Roles are merged from `GET /groups/members/roles` (scoped to the collection, unlike `/details`, which returns every collection for superusers). The role sheet lists the collection's real roles, including custom ones, and sends `roleId`. System role names are localized. |
| S3 | **Testing a notifier always failed (422).** The app sent `{id}`; the backend tests `{url}`. | The test sends the saved notifier's URL. |
| S4 | **The Shares screen crashed on load and couldn't create links.** `tagIds`/`itemIds` arrive as JSON-encoded strings (`"[]"`), and parsing them as a list threw. Creating a link without `scope: "all"` got 400 `share_scope_required`. The local expiry had no timezone. `shareToken.substring(0, 8)` also crashed on short tokens. | A tolerant id-list decoder. `scope: "all"` is sent when there is no filter. Expiry is sent in UTC and set to the end of the picked day. The link is shown once after creation with Copy / Share, and tapping a row copies it. |
| S5 | **The API keys screen crashed and created broken keys.** The server sends snake_case (`created_at`, `raw_key`, `key_prefix`), so the required `createdAt` threw. The secret was read from `value`, so the "copy it now" dialog never appeared. Creating a key without `permissions` stores an invalid value on the backend, after which **every** key list in that collection returns 500 (handoff SET2). `deleteKey` rethrew inside the confirm sheet. | The model matches the wire format. Creation always sends module access: inventory read or read & write, optional notifications access, and expiry (never / 30 / 90 / 365 days), with only the levels the user holds offered. The key prefix and expired state are shown. Delete no longer throws. |
| S6 | **The Trash screen crashed on load.** Items carry `itemType`, not `type`, and the location arrives as an object. | The model reads `itemType`, `location.name` and `expiresAt`. A **Delete forever** action was added (`DELETE /trash/items/{id}/permanent`, with confirmation). Rows show location, deletion date and "Removed for good on …". Each row has its own spinner instead of one that blocked every row. Dates are localized. |
| S7 | **The Subscription screen crashed.** The models expected `tier`, `isActive`, `itemsUsed` and payments with an amount. The backend sends `SubscriptionContext` (`tierSlug`, `status`, limits, period end), `UserUsageSummary` (`collectionCount`, `storageUsedMb`, AI calls) and raw Stripe events. A 404 (no subscription) showed an error. | Models rewritten. A 404 means the Free plan. The plan and usage load independently, so a usage failure still shows the plan. The screen shows status (trial / cancelled / suspended), a payment-overdue warning, and limit meters (≤0 means unlimited). Billing history was removed (the endpoint leaks raw webhook payloads, handoff SET6). Dates are localized. This screen is still behind `Env.paymentsEnabled`. |
| S8 | **Backup export saved a JSON job id as `hoomi-backup.zip`.** Export is an async job (`{job_id}`). Import sent `replace` / `skip`, which are rejected (valid values: `clean_restore` / `merge`). Tools also had a "CSV export" that called backup export and saved it as `.csv`, duplicating the working Imports screen. | The broken backup and CSV code was removed from Tools and the repository. Tools now links to **Imports / Exports** (the working CSV flow) and, for superusers only (the backend allows nothing else, SET1), to the job-based **admin backup** screen. |
| S9 | **The Collection screen hit an assertion and was unusable.** The server returns the currency lowercased (`"eur"`), and the dropdown only had `'EUR'`. Only 10 hard-coded currencies existed. Any warranty value outside 1–365 couldn't be saved, although 0 is valid. Saving reloaded the form through a spinner and didn't update the app bar or currency elsewhere. | Uses the shared searchable `CurrencyPickerField` (all server currencies, case-insensitive). The warranty range is 0–365, with help text. Saving re-reads without flashing and syncs `activeGroupNotifierProvider`. `currency` is optional in `GroupInfo`, because the server omits it when unset. |
| S10 | **Invitations:** a role dropdown that the backend ignores, and a Copy button on every row that silently did nothing, because the list never contains the token. | The role picker was removed; a sheet chooses uses (1/5/10/25) and validity (1/7/30 days). The token link is shown once, right after creation, with Copy / Share. Rows show expiry, expired state and "N uses left". |
| S11 | **Every list showed the previous collection after a collection switch** (members, invites, roles, notifiers, shares, trash, API keys, notification log). | Each provider now watches `activeAuthTokenProvider` and `activeGroupIdProvider`. Subscription watches only the token, because it is user-scoped. |
| S12 | **Notification log.** Selecting "All topics" or "All statuses" never cleared the filter (`copyWith` ignored null). The hard-coded topics (`item-created`, …) never matched real topics (`inventory.item.created`, `food.expiring`). A failed clear replaced the list with an error. Rows showed the notifier UUID. The app bar title used `displayLarge`. Out-of-order loads could overwrite a newer filter. | Nullable-setter `copyWith`. Topics are derived from the loaded entries. A failed clear keeps the entries and shows a snackbar. Rows show the notifier's name ("Deleted notifier" when it's gone). Normal title style, and the actions moved into an overflow menu (clear/retry gated on `notifications:manage`). A generation guard drops stale results. |
| S13 | **The "Push Notifications" switch did nothing.** It saved a preference nothing read. | `NotificationService` skips the in-app banner while the switch is off. Renamed "In-app alerts" with accurate copy, because background pushes are shown by the OS. |
| S14 | **Appearance:** picking a palette while a custom accent was set changed nothing (the custom colour wins), and two checkmarks showed. The colour picker offered opacity, which the theme drops. | Picking a palette clears the custom accent. Only one selection mark shows. Opacity is off. |
| S15 | **Language selector:** the device language always displayed as "English", and there was no way back to the device default. | Added a "System" choice (`clearLocale`). The selection reflects the stored override. |
| S16 | **About:** "Privacy Policy" and "Terms of Service" did nothing (stub `onTap`). | Privacy opens `Env.privacyPolicyUrl` (an error snackbar shows if it can't open). The Terms tile was removed (no URL exists). The version includes the build number. |
| S17 | **Tools utilities:** ran without confirmation, all five tiles showed a spinner at once, and the result count was discarded. Wipe had no options and its body claimed it also deleted locations. | Each utility asks first, shows its own spinner and reports "Done. N items updated." Wipe offers "also delete tags / locations / maintenance", requires DELETE typed, and reports the count. Utilities need `items:edit` and wipe needs `items:delete`. |
| S18 | **Errors:** controllers stored `error.toString()` and screens showed one generic line. Several error states (Members, Invites, Roles, Notifiers, Shares, Log, Collection) were banners with **no retry**. | Controllers keep the error object. `settingsErrorText` maps 403 to "no permission", offline to the connection message, 4xx to the server message, and 5xx to a localized fallback. Every failed load is an `ErrorView` with Retry. The load clears stale action errors. |
| S19 | **Roles:** the delete of a role still in use always returned 409. Permission checkboxes showed raw `items:view` strings in English. The dialog was a cramped `AlertDialog`. | Delete is blocked with "N members still have this role…". Categories and actions are localized. The editor is a scrollable bottom sheet with a per-category "x of y" count. Tapping a custom role opens it. |
| S20 | **`test/features/settings/sync_diagnostics_screen_test.dart` failed 2 tests at baseline.** They used the real engine with an unstubbed repository, so the retry's immediate re-flush failed the row again. | They now use the file's existing `_CountingSyncEngine` and also assert that the retry triggers one flush. |

## UI/UX and user journey

- **No more one-letter-per-line rows.** The notifier row had a switch and two icon buttons in `trailing`, which squeezed the name on a phone. It now has a switch and an overflow menu (Test / Edit / Delete with confirmation), and tapping the row edits. Member rows moved role and actions into the subtitle and an overflow menu. Roles and trash have at most one or two trailing actions, with titles ellipsized.
- **Segmented buttons became wrapping chips** (`SettingsChoiceChips`) for Theme, Language, Card style, Density and Bottom bar style. German "Flüssiges Glas" / "Großzügig" stay on one line at 320dp (tested).
- Extended FABs with labels ("Create invitation", "Create link", "Create role", "Add") instead of bare `+`. Empty states only promise actions the user can take.
- Created links (invites and shares) open a sheet with the link (LTR even in Arabic), **Copy** and **Share**.
- Notifier rows never display the URL, which can contain a bot token. Only the service name is shown.
- The Members search shows "No members match your search", which differs from "no members". The current user is marked "(you)".
- Imports: section titles wrap instead of overflowing, and the action button is RTL-aligned.
- Removed the dead `showAppBar` comment scaffolding and the duplicated page header in Trash.
- Accessibility: headers on sheet titles, tooltips on every icon and overflow button, a merged semantic row plus a status icon label in the log, and a usage meter announced as "label: value".

## Localization

- German was missing **165** of the strings the settings UI uses, and 19 more were `[de] …` placeholders. All of them are now translated. The 105 new keys exist in EN/DE/AR (Arabic plurals use zero/one/two/few/many/other).
- Copy changed in all three languages: warranty range 0–365, the in-app alerts switch, wipe body and button, the share/notifier/role empty hints (no more "Tap +"), a pluralized "retried N notifications", and "Save" instead of "Save Collection" in the app bar.
- A new contract test fails if any `l10n.*` key used under `lib/features/settings` is missing in DE or AR, or still a `[de]` placeholder.

## Tests and results

Commands (run 2026-10-13):

```
flutter test -j 2 test/features/settings/ test/features/group/ test/a11y/settings_root_matrix_test.dart \
  test/a11y/more_menu_root_matrix_test.dart test/core/routing/settings_roles_route_test.dart \
  test/core/routing/settings_collection_route_test.dart test/features/shell/ test/core/notifications/ \
  test/features/dashboard/no_collections_screen_test.dart test/app_smoke_test.dart
→ 00:32 +218 ~16: All tests passed!   (16 skipped = pre-existing "Wave 0 stub" placeholders)

flutter test -j 2 test/core/routing/ test/routing/ test/features/dashboard/ test/features/profile/ test/a11y/
→ 01:24 +434: All tests passed!

flutter analyze (whole project) → 0 errors, 0 warnings (160 infos, none new in settings; 3 pre-existing infos remain in settings_repository / generated code)
```

Baseline before changes: `test/features/settings` + settings routing/a11y gave `+67 ~16 -2` (the two sync-diagnostics retry tests, S20).

New or updated tests:
- `test/features/settings/settings_screens_test.dart` (new, 40 tests):
  - 13 screens × (German light, Arabic RTL dark) at 320dp render without exceptions.
  - German chip labels stay on one line.
  - A long notifier name keeps the row, and the URL/token isn't shown.
  - Notifier test sends the URL, and delete asks first.
  - Invitation flow sends uses/validity and shows `…/invite/TOKEN123`; without `users:invite` there are no actions.
  - A member role change sends the picked role id; no actions without permissions.
  - Share flow shows `…/shared/newtok`.
  - Trash delete-forever confirms first.
  - Tools gating, confirm and result count.
  - The log shows the notifier name, not its id.
  - Collection accepts the lowercase `eur` and is read-only without `settings:edit`.
- `test/features/settings/settings_repository_contract_test.dart` (new, 13 tests): every fixed wire mismatch against backend-shaped JSON, including members+roles merge, `{roleId}`, notifier `{url}`, share scope/UTC/JSON-string ids, trash `itemType`/`location`, permanent delete path, action counts, wipe flags, API key permissions/`raw_key`, subscription 404 → null, subscription/usage shapes, missing currency.
- `test/features/settings/notification_log_controller_test.dart` (new, 3 tests): topics from entries, "All" clears the filter, a failed clear keeps the entries.
- Updated: `api_keys_controller_test` (+3: empty permissions refused, delete failure doesn't throw, snake_case parse), `invites_controller_test`, `tools_controller_test` (+2), `subscription_controller_test` (+2: partial failure, no subscription), `settings_ui_contract_test` (+1: full DE/AR coverage), `sync_diagnostics_screen_test` (S20), `test/features/group/group_compliance_test` (members now also reads `/members/roles`).

Not verified on a device or emulator, and not against a live backend. The contracts were checked by reading the Go handlers, and every claim above is covered by unit and widget tests only.

## Remaining issues and limitations

- **Backups work only for instance superusers** and wipe-inventory 403s for real collection owners, until the backend fixes SET1. Tools hides backup for others and shows the wipe tile to `items:delete` holders, who get the "no permission" message.
- The More menu (owned by `lib/features/shell`) still lists every settings entry to every user. The screens themselves are now read-only or empty-handed without permission, but hiding the tiles is a shell change.
- Trash restore and wipe don't explicitly refresh the items list. It relies on the backend's `item.mutation` WebSocket event or the items screen's own refresh.
- The notification log loads the latest 100 entries with no paging (backend has no offset, SET9). Topic filter options come from what is loaded.
- `SettingsRepository.updateGroupStorage` and `addMember` are unused. They were left in place: `addMember` is covered by `test/features/group` and should not be surfaced (SET7).
- Push notifications that arrive while the app is in the background are shown by the OS and cannot be muted by the in-app switch.
- `lib/features/settings/models/mcp_models*.dart` were already deleted in the working tree before this audit (admin audit). The untracked `lib/l10n/.arb.lock` also predates it and was not touched.
- Codegen: a full `dart run build_runner build --delete-conflicting-outputs` ran (2753 outputs, no generated files deleted). `manifest.dart` was re-formatted with no change. Localizations were regenerated with `flutter gen-l10n`.

## Backend handoff

A new section was added to `.planning/BACKEND-HANDOFF-realtime.md`: **"Settings module gaps (from the app's settings audit, 2026-10-13)"**, tasks SET1–SET10.

- **SET1:** `isOwner` is the superuser flag, so backups and wipe are superuser-only and the `backups:*` permissions go unused.
- **SET2:** A key created without permissions breaks `GET /api-keys` for the whole collection (500).
- **SET3:** Notifier update/delete has no ownership check.
- **SET4:** System roles can be renamed or deleted, which breaks invites and joins.
- **SET5:** Seven 500s that should be 4xx (wrong current password, duplicate role, empty name/currency, …).
- **SET6:** The payments endpoint leaks raw Stripe payloads.
- **SET7:** Adding a member by UUID needs no consent.
- **SET8:** Missing permission middleware on roles and API keys; admins can raise their own storage quota.
- **SET9:** The notification log has no paging and no topics endpoint.
- **SET10:** Async backup contract (informational).
