# Queue task 08 — Wardrobe module audit (`lib/features/wardrobe`)

Date: 2026-10-13. Working tree only (nothing committed). Backend checked read-only against `Hoomi-Test/hoomi/modules/wardrobe/backend` (handlers, `routes_wardrobe.go`) and `backend/internal/core/modules/wardrobe/service/`.

The module is large (96 hand-written files, ~29k lines), so the audit was split into five areas that ran in parallel in this checkout:

- **A:** home, item list, Today, care search, dashboard card
- **B:** item detail, item form, photos, dedup, resale
- **C:** looks, outfit rules, calendar/plans, lending
- **D:** trips/packing, wishlist, reports
- **E:** AI, import/export, sharing

ARB keys were added through one locked script, and codegen went through one locked full `build_runner` run. Backend gaps are in `.planning/BACKEND-HANDOFF-realtime.md` → "Wardrobe module gaps", tasks **WR1–WR59**.

## Verification (run after all areas were integrated)

| Check | Command | Result |
|---|---|---|
| Analyze (whole project) | `flutter analyze` | **0 errors, 0 warnings.** In wardrobe, only the 4 pre-existing `use_null_aware_elements` infos in generated `wardrobe_ai_models.g.dart` (baseline). The other 178 infos are in other modules' tests and tools and existed before. |
| Wardrobe + routing tests | `flutter test -j 2 test/features/wardrobe test/a11y/wardrobe_home_root_matrix_test.dart test/routing/wardrobe_deep_link_test.dart test/core/routing test/routing test/core/offline/sync_engine_wardrobe_dispatch_test.dart` | **759 passed, 0 failed** |
| Other tests that import wardrobe | `flutter test -j 2 test/integration/tier2_recurring_sync_test.dart test/features/calendar/cached_calendar_repository_test.dart test/features/search/global_search_overlay_test.dart test/core/offline test/features/dashboard` | **422 passed, 0 failed** |
| Baseline before the audit | same wardrobe set without `test/core/routing`/`test/routing` | 450 passed |

The wardrobe test count grew from 450 to about 630 (≈180 new tests). New UI tests include 320 px width, Arabic RTL, 2× text scale and dark mode for the screens they cover. **Not verified:** photo upload, cutout and photo viewer (no widget test: `CachedNetworkImage`), CSV export on a real device or desktop, and no run against a live backend.

## Bugs found and fixed

### A — Home, list, Today, care search, dashboard card
1. **"Worn today" showed the total item count.** `GET /wear/today` returns every active item (it is the daily check-off list). The count is now derived from `last_worn` falling on the local day.
2. **The dashboard fetched `GET /items` only to count it,** then `/wear/today`, one after the other. It now makes one call, and the home card uses the live list count.
3. **Dashboard card:**
   - Lending rows showed raw item UUIDs.
   - Cost-per-wear rows opened the host Items detail instead of the Wardrobe detail.
   - The error state was unreachable; it now shows Retry when every source fails.
4. **The list order changed on every load** (the backend has no `ORDER BY`). The list is now sorted client-side, with a sort menu: Name A–Z, Name Z–A, Type.
5. **The type filter was ignored during text search.** It is now sent as a filter and also applied client-side, which covers saved views.
6. **Search state:**
   - "No matches" flashed before the debounced request had even fired.
   - The loading spinner showed the error text.
   - Retry on a failed saved view cleared the view instead of re-applying it.
   - A failed "Load more" was silent.
7. **The pinned saved-views bar vanished** after any `ref.invalidate` from another screen.
8. **Stale data after a collection switch, WebSocket events or returning to home:**
   - The items, dashboard, unknown-location and summary providers now watch `activeGroupIdProvider`.
   - Item events trigger a quiet, debounced reload.
9. **Unknown-location queue:**
   - It fired one request per item, all at once; it now runs 8 at a time and stops early.
   - It said "nothing to place" before items had loaded.
   - The copy was wrong and had no plural.
   - The banner count did not refresh after placing an item.
10. **Today screen:**
    - A refresh replaced the list with a full-screen spinner.
    - Pull-to-refresh was missing in the loading, error and empty states.
    - "Worn today" was session-only.
    - "Snap photo" crashed without a camera.
    - Logging a wear did not update home.
11. **Care search:**
    - The six dropdowns over a fixed results area overflowed at large text.
    - "No matches" showed while items were still loading.
    - `Colors.white` was hardcoded.
    - Care values were raw codes.
12. **Saved-views sheet and item card:**
    - Pin, rename and reorder failures were silent; the 4-pin limit arrives as a 500.
    - Members saw drag handles that did nothing.
    - The unselected selection icon was nearly invisible.
    - The grid card overflowed its cell.
    - The delete tap target was under 48 px.
    - A failed bulk delete lost the selection.

### B — Item detail, form, photos, dedup, resale
13. **Editing an item wiped data.** `PUT /wardrobe/items/{id}` overwrites the purchase payment method, return status, store, order number and currency. The form now sends all of them back, plus discount, tax, shipping and refund.
14. **The edit form opened empty and saveable when the item failed to load,** so saving could overwrite the item with blanks. It now shows a not-found, forbidden or retry state.
15. **Enum attributes were free text, which the backend rejects with 422.** Category, pattern, size system, fit and usage are now localized dropdowns. The required "Other" companion fields are now sent.
16. **Wrong wire key:** the model sent `usage_frequency_other`; the backend expects `usage_other`.
17. **Field errors:** backend validation errors never reached their fields, and the snackbar showed the raw JSON array.
18. **Prices were off by 100×** when typed with the other decimal mark ("42.50" in German or "42,50" in English). Both marks now parse, and amounts display with the currency symbol.
19. **Delete:**
    - It could crash the screen (`state.item!`).
    - From a deep link it had nowhere to pop to; it now lands on wardrobe home.
    - Status, move, wear, lend, delete and edit now refresh the home list, dashboard and unknown-location count.
20. **Photos:**
    - Photos were never shown; they now load through the host attachment route.
    - The photo-type list did not match the backend (`tag`/`other` were rejected).
    - Cutout save and discard had no UI.
21. **Move sheet:** it sent an invalid request when no location was picked, and a failed location load had no retry.
22. **"Log wear" was shown to members,** but the route is owner-only.
23. **The duplicate check could never find anything.** It sent empty keys and could not parse the backend's PascalCase response. The dedup settings sheet was dead code; owners can now open it.
24. **Resale:**
    - The below-floor confirmation never appeared (it read a stale snapshot).
    - Prices broke in German.
    - The platform was free text that the backend rejected.
    - A double tap on create could make a second listing, which breaks that item's resale endpoints for good.
    - Delist and reverse-sale had no confirmation.

### C — Looks, rules, calendar, lending
25. **Look detail showed no items and no meta.** The live backend sends `look`/`items` in snake_case, but the model read only the PascalCase keys from the frozen contract. It now accepts both.
26. **Editing a look's name or notes deleted all its items** (a PUT without `items` wipes them). Every save now resends the current items.
27. **Disabled rules showed as enabled.** The backend omits `enabled` when it is false, and the model defaulted it to true.
28. **Plan note edits never saved** (`PUT /plans` ignores `note`). An edit now re-creates the plan and deletes the old one, rolling back if the delete fails.
29. **The calendar day sheet showed a stale snapshot** after changes.
30. **Lending "Due on" was 3 days early.** The backend stores only the reminder date (due date minus reminder days), so the app now rebuilds the real date with `WardrobeLendingDetail.dueBack`. The item-detail lending section was fixed the same way during integration.
31. **Borrowing dates were off by a day** for UTC+ users, and items due today showed as overdue.
32. **Returning a lent item erased the note written when it was lent.**
33. **Stale lists and dead ends:**
    - Looks, rules, lending and calendar now reload on a collection switch.
    - Lending and returns now refresh across screens.
    - Deleting the last look did not show the empty state.
    - A deleted look (404) had no way out, and delete from a deep link had nowhere to pop to.
    - A rule-blocked save had no "Save anyway".
    - Members saw plan actions that fail with 403.
    - Unknown enum values crashed the dropdowns.

### D — Trips, wishlist, reports
34. **Editing a trip was impossible;** edit mode always created a new trip.
35. **Trip and wishlist updates sent partial bodies to full-replace PUTs,** so null dates got a 400 and the price was zeroed. Both now send the full body, and the dead `*UpdateRequest` models were removed.
36. **Trip dates shifted by a day** (local time converted to UTC).
37. **The pack-state dropdown offered moves the backend rejects** (silent 422). The pack list also showed raw item UUIDs and a hardcoded "Source:".
38. **Item, look and fulfil pickers were usually empty,** because they read controllers only filled by other screens. A new searchable picker sheet loads its own data.
39. **Packing warnings were stale and duplicated** (the backend appends a row on every run). "Check packing" said "Packing looks good" even when the check failed. Trip counters went stale after pack changes.
40. **Logging a price always sent EUR and parsed "49,90" as 0.**
41. **Wishlist detail had no edit or delete.** The fulfil flow was unclear.
42. **Buy-report "gap" candidates opened a 404 item page** (they carry a nil item id).
43. **List refresh:**
    - The lists ignored collection switches and flashed on edits.
    - A failed pull-to-refresh replaced loaded content with an error page.
    - Spinners showed the error text.
44. **Wishlist form:** it had no URL or price validation, a fixed EUR/USD/GBP list, no deadline field, and edit did nothing.
45. **Price chart and style profile:** the chart crashed on an empty log, and its date labels overlapped. Style-profile recompute errors were swallowed, and the card squeezed the report list.

### E — AI, import/export, sharing
46. **One suggestion broke the whole AI inbox.** The backend sends `payload: null` for pending-runner suggestions, and the model required a map.
47. **Failed accept/reject/undo was silent.** Accepting a photo proposal left the item stale.
48. **Raw backend values were shown to users:** audit `kind · status` lines, `fieldKey: value` lines, confidence/status lines, error codes such as `invalid_api_key`, and JSON dumps. Times were shown in UTC.
49. **AI settings:**
    - Clearing the API key had no confirmation.
    - The "Provider enabled" switch ignored the server.
    - Failures were silent: flag toggles, test requests, 503 and 422 field errors.
    - Nothing was validated (timeout, model, base URL).
    - The availability gate went stale after writes.
50. **Collection switch:** the inbox, settings, availability, audit and shares showed the previous group's data.
51. **Import:**
    - Discarding a staged import on screen close never reached the server (the cancel token was cancelled first).
    - A spreadsheet without a header row sent cell values where column letters were expected.
    - A spreadsheet upload commits on the server with no preview; it is now blocked until a column maps to Name and the file has 1–5000 rows.
    - "Apply" with every field unchecked created an empty draft item.
    - URLs and barcodes were not validated.
52. **Sharing:**
    - Picking "today" as the expiry created an already-expired link (midnight at the start of the day).
    - A failed revoke was silent.
    - The public viewer said "Shared by {label}", but the label is the recipient.
    - The viewer showed raw dates and values, a hardcoded `Colors.black12` and double-slash photo URLs.
53. **CSV export did not work on desktop** (`share_plus` cannot share files on Linux). Desktop now gets a Save dialog; double taps are ignored.

## UI/UX and user journey

- **Home:**
  - Split into `ui/widgets/wardrobe_home_sections.dart` (1370 → ~820 lines).
  - The duplicated "Browse Wardrobe" list is removed; quick actions reach every destination exactly once (Today, Looks, Calendar, Lending, Trips, Wishlist, Reports, AI).
  - The tools menu has icons and an owner-only section.
  - Sort menu, list/grid toggle and a responsive grid.
  - An applied saved view shows a clearable chip.
  - The search hint matches what the backend actually searches.
- **Item detail:**
  - Two columns at 900 px and wider.
  - Label/value rows stack on narrow screens and at large text.
  - Rows with buttons next to text are now `Wrap`.
  - Every backend enum has a localized label.
- **Looks and rules:**
  - Real item names, an "Optional" badge and undo on remove.
  - Rule items are picked from the wardrobe instead of typing IDs.
  - Rules have on/off switches with rollback, and empty states have calls to action.
- **Calendar:** a "Today" button, "Upcoming" for future plans, tapping a plan opens its look, and month navigation stays visible on error.
- **Lending:** cards show name, due/overdue, condition, deposit and notes, with the return button on its own row; returns are confirmed.
- **Trips:**
  - Upcoming trips first, then past ones.
  - Timing chips and a packing progress card.
  - The pack-list buttons wrap below the heading.
- **Wishlist:** locale-aware money, deadline chips, "Open product page", and an "at or below your target" hint.
- **Reports:** a localized description per verb, and facts built from numbers instead of English server text.
- **AI inbox:** cards with labelled Accept/Reject buttons and "Waiting for the AI provider".
- **Import:** source cards, a sample value per column, and per-row results.
- **Sharing:**
  - Share sheet with a "Link ready" step (Copy, Share, Done).
  - Share list with a status pill, copy, and revoke with confirmation.
  - The public viewer shows "Available until", a photo pager and labelled attributes.
- **Narrow layouts (one letter per line):** fixed in these places:
  - the rating label beside the stars (lending return);
  - the trip pack-list heading squeezed by buttons;
  - item-detail rows with buttons;
  - the saved-views bar's fixed 40 px height;
  - the grid card at 2× text.
  Widget tests at 320 px, Arabic and 2× text cover these screens.
- **Every state keeps its AppBar:**
  - Content is capped at 720 px on wide screens.
  - Padding and alignment are directional (RTL).
  - Icon buttons have tooltips, and tap targets are at least 48 px.
  - Hardcoded colours are replaced with theme colours.
- **Localization:** about 490 new wardrobe keys in EN, DE and AR (real translations, including Arabic plurals). Every hardcoded string found is gone. Known English backend warning and advice texts are mapped to localized text. 11 keys that ended up unused were removed.

## Remaining issues / limitations

- **"Worn today" is approximate** until the backend adds a per-item flag (WR3). `last_worn` can also move backwards (WR4).
- **No live updates for wardrobe-only, trip or wishlist changes from other members:** the backend publishes no events (WR2, WR47).
- **Packing, purchases, wishlist and lending:**
  - Old packing warnings return when a trip is reopened after a clean check (WR36).
  - A purchase amount or date and a wishlist deadline can't be cleared once saved (WR14, WR40).
  - There is no "remove purchase" action (WR15).
  - The lend-to contact isn't stored (WR27).
- **Backend-limited features the UI now reports honestly:**
  - AI suggestion accept always fails, the suggestion audit is always empty, and perception submit always fails (WR48–WR51).
  - Colour-clash rules never fire, and requires-category rules always fire (WR25).
  - Dedup can't use keys stored on the item (WR11, WR12).
  - A resale listing can't be relisted (WR19).
- **Members can read and copy the owner's share links,** because the backend sends tokens to every member (WR52).
- **English server text that can't be localized:** spreadsheet row errors and report reasons (WR37).
- **Offline cache:** a delete is not removed from the cached list, so going offline right after deleting can briefly show the item.
- **Not built:**
  - an edit route for trips and wishlist (edit opens with a plain push);
  - a wear-date picker and an unsaved-changes guard on the item form;
  - look and calendar thumbnails;
  - paging beyond the backend's 100/200 caps.
- **Swiping the share sheet closed at "Link ready"** leaves home selection mode on (the share is still created).

## Backend handoff

`.planning/BACKEND-HANDOFF-realtime.md`, section "Wardrobe module gaps (from the app's wardrobe audit, 2026-10-13)": **WR1–WR59**, each with file:line evidence.

**Security and tenant scoping first:**
- **WR35:** "mark fulfilled" on a wishlist item works across collections.
- **WR29:** `ReturnLent` is not group-scoped and accepts an already-returned lending.
- **WR52:** any member sees live share tokens.
- **WR21:** private photos can be read by any member.
- **WR13:** dedup writes check the global `IsOwner` instead of the group role.

**Contract breakers the app now works around:**
- **WR23:** a look PUT without `items` wipes the items.
- **WR24:** a plan's note can't be updated.
- **WR34:** the look detail switched to snake_case.
- **WR10:** dedup returns untagged PascalCase.
- **WR18:** a duplicate resale listing breaks the item's resale.
- **WR15:** an item PUT zeroes purchase strings.

## Notes

- **Shared files touched outside the module:** only `lib/l10n/app_{en,de,ar}.arb` and the generated `app_localizations*.dart`, plus the handoff doc. The routing manifest is unchanged (every wardrobe route was already reachable).
- **Pre-existing uncommitted change kept:** `wardrobe_public_share_repository.dart` (from the shared-viewer audit) is preserved.
- **New shared wardrobe helpers:**
  - `controllers/wardrobe_picker_providers.dart` and `ui/widgets/wardrobe_picker_sheet.dart`
  - `ui/looks/wardrobe_planning_labels.dart`
  - `ui/ai/wardrobe_ai_labels.dart` and `ui/transfer/wardrobe_field_labels.dart`
  - `ui/transfer/wardrobe_export_action.dart` and `ui/sharing/wardrobe_share_link.dart`
  - `ui/trips/wardrobe_trip_format.dart` and `ui/wishlist/wardrobe_wishlist_format.dart`
- **Formatting:** `dart format` was run over all of `lib/features/wardrobe/ui` and `test/features/wardrobe/ui`, so some diffs are whitespace only.
