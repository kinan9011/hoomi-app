# Queue task 01 — Maintenance module audit (lib/features/maintenance)

Date: 2026-10-12 · Branch: master (uncommitted, alongside earlier audits' WIP)

## Bugs found and fixed

| # | Bug | Fix |
|---|-----|-----|
| B1 | **Data loss on "Mark complete" / "Snooze".** `PUT /maintenance/{id}` replaces every field; the app sent only `{name, date}`, wiping cost, notes, the other date and `recurringIntervalDays`. Completing a recurring task therefore never scheduled the next one (server only creates a follow-up when the interval is > 0). | Repository now exposes `updateEntry(id, MaintenanceEntryUpdate)`; `MaintenanceEntryRequests.completeRequest/snoozeRequest` echo the whole entry. Outbox rows carry the full body (`kind: put`, `request`); `SyncEngine` replays it (legacy name-only rows still drain). |
| B2 | **List never refreshed.** `CachedMaintenanceRepository` was cache-first with no background refresh, so after the first load the screen kept showing that snapshot forever: no server-created recurring follow-ups, no edits from the item sheet or other devices; a completed task stayed in "Scheduled" after reload. | Network-first read with write-through; falls back to cache only on `NetworkException`/`ServerException` (auth/permission errors surface). Group switch mid-flight doesn't file the page under the wrong group. Cache rows keyed by the list key (was `String.hashCode`, not stable across runs). |
| B3 | Offline mutations didn't show up: optimistic update touched only the entry row, not cached list pages. | `_patchCachedLists` updates/removes the entry in every cached page (complete moves it out of Scheduled, delete removes it, snooze updates in place, totals adjusted). |
| B4 | **Live event froze the screen.** `maintenance.mutation` (sent after every own mutation too) called `ref.invalidateSelf()` → controller reset to `initial`/Scheduled, nobody reloaded → endless spinner, and the Completed tab went blank. | Event now reloads in place (`reloadIfStarted`), keeping tab and list. |
| B5 | Collection switch kept the old collection's list. | Controller watches `activeGroupIdProvider`; screen reloads whenever it sees `initial`. |
| B6 | Race: a slow Scheduled response arriving after switching to Completed rendered under the wrong tab. | Generation counter drops superseded `load`/`loadMore` responses. |
| B7 | One error showed **one snackbar per visible card** (each card registered its own listener); wrong text (snooze/delete failures said "Could not mark complete"); no success feedback for complete/snooze. | Single screen-level listener on a typed `MaintenanceNotice` (action + error + date): correct success/failure/"saved offline" message per action. |
| B8 | `isSubmitting` was global: completing one task turned every card's button into a spinner. | Per-entry `busyIds`; double taps ignored. |
| B9 | Snooze maths: an overdue task snoozed "1 week" from its old date stayed overdue; "1 month" overflowed (Jan 31 → Mar 3). | `maintenanceSnoozeTarget`: counts from today when overdue/undated; month clamps to month end. Added "Pick a date". Sheet shows each target date. |
| B10 | Overdue check marked tasks due today as overdue (compared with `now`). | Reuses `isMaintenanceOverdue` (calendar-day compare). |
| B11 | Date filters: "This week" was ±7 days around now; filtered lists could hide remaining pages (no scroll → no loadMore, spinner hidden). | Calendar week honouring locale first day, calendar month, new "Overdue" (Scheduled only); explicit "Load more" button; filtered-empty state with "Show all". |
| B12 | `loadMore` could duplicate cards when entries shifted between pages; `hasMore` off on dedupe. | Skips ids already shown; `hasMore` from page offset. |
| B13 | Item picker only searched the first 100 items locally, swallowed load errors (looked like "No items found"). | Server-side search (`q`, debounced, name-sorted, 50 results), error state with retry, location subtitle. |
| B14 | Pull-to-refresh blanked the list (flash to spinner). | Refresh reloads in place. |
| B15 | Revisiting the screen showed stale data (load only on first creation was lost with the new logic) — guarded: every visit reloads in place. | `_ensureLoaded(refresh: true)` on init. |
| B16 (calendar, 1 line) | Calendar expanded **completed** recurring entries, duplicating the server-created follow-up (exposed once the cache started refreshing). | `recurrence_expander.dart`: completed entries are a single occurrence. |

## UI/UX and user journey

- Plain `AppBar` + `TabBar` (was a pinned `SliverAppBar` inside `SliverFillRemaining` with a hard-coded 28sp title); title ellipsizes.
- Card redesign (matches items' `MaintenanceEntryTile`): title up to 2 lines with full width, overflow menu (Snooze / Edit / Delete) instead of a row of 3 icon buttons that squeezed the title; wrapping status pill (Scheduled / **Overdue** / Completed), "Due {date}" / "Completed {date}" / "No date", locale currency cost, "Every N days", notes preview, item link button (opens item), tonal "Mark as Completed" primary action. Tap card = edit (was: open item).
- Locale-aware dates (`DateFormat.yMMMd(locale)`; was hard-coded `MMM d, y` English).
- Filter chips are `ChoiceChip`s in a `Wrap` (no RTL `right:` padding, no horizontal scroll); list width capped at 760dp and centred on tablet/desktop; 88dp bottom padding so the FAB never hides the last card's button.
- Empty states pull-to-refresh; empty Scheduled copy now points to the + button (old copy said "add from an item's detail screen" while a FAB existed).
- Item picker: proper `Dialog` (max 480×560, keyboard-safe), localized title/hint/cancel.
- Bottom sheets with drag handles.

## Localization / RTL / themes / a11y

- 25 new keys in EN/DE/AR (filters, snooze, statuses, load more, picker, dates). All hard-coded strings removed ("All", "This week", "This month", "Snooze", "Snooze until...", "1 week"…, "Overdue", "Select Item", "Search items...", "Cancel").
- 15 maintenance keys missing in DE added (tabs, empty states, delete dialog, snackbars).
- RTL: directional paddings/alignments throughout; verified by a widget test at 320dp in `ar` and `de` at 2× text scale (no exceptions, title keeps > 150dp width) plus the existing a11y matrix test.
- Colors from `HoomiColors` / color scheme only (works light/dark); 48dp tap targets on item link and primary button; item link has a semantic label "Open item {name}".

## Tests and results

Commands (all run, `-j 2`):

- `flutter test -j 2 test/features/maintenance/` → **48 passed, 0 failed** (controller 18, cached repo 14, screen 16).
- `flutter test -j 2 test/features/maintenance test/a11y/maintenance_screen_root_matrix_test.dart test/core/offline test/integration/tier2_recurring_sync_test.dart test/core/websocket test/features/calendar test/features/search/global_search_overlay_test.dart test/smoke test/features/items/maintenance_tab_controller_test.dart test/features/items/item_detail_layout_test.dart test/l10n` → **375 passed, 0 failed**.
- `flutter analyze` (whole project) → 0 errors, 0 warnings; 225 infos, none in files touched here (pre-existing `avoid_print`, `withOpacity` etc.).
- `dart run build_runner build --delete-conflicting-outputs` → exit 0; `manifest.dart` unchanged. `flutter gen-l10n` regenerated localizations.

New coverage: full-body PUT for complete/snooze (incl. interval/cost/notes kept), queued-offline success, per-entry busy + double tap, stale-response drop, loadMore dedupe/failure, live-event reload keeps tab, snooze date maths (overdue base, month clamp), network-first/cached fallback/auth rethrow, optimistic list patching, sync-engine `put` replay + legacy rows, single snackbar on failure, snooze/delete flows via menu, filters (locale week start, month, overdue), Load more, collection switch reload, 320dp ar/de @2×.

Not verified: real-device run, live backend round trip, dark theme screenshot review (colors come from theme tokens only), tablet layout by eye.

## Remaining issues / limitations

- Date filters still apply to loaded pages only (25 per page); "Load more" makes the rest reachable. Server-side range filter requested (MT4).
- Completed tab order follows the server (scheduled date asc); MT3.
- No text search on the maintenance list itself (backend supports `q`; not added to keep scope — easy follow-up in controller + cached key).
- Editing via `MaintenanceFormSheet` (items module) is online-only (items repo, not outbox) — unchanged.
- Re-saving a completed recurring entry creates a duplicate follow-up on the server (MT1) — app cannot prevent it, since PUT must resend `completedDate`.
- Undo after "mark complete" not offered: the server creates the follow-up entry immediately, so undo would leave it behind.

## Shared files touched (minimal)

- `lib/core/offline/sync_engine.dart` — maintenance dispatch branch only (`put` body + legacy rows).
- `lib/features/calendar/data/recurrence_expander.dart` — one guard (B16).
- `lib/l10n/app_{en,de,ar}.arb` (+ generated `app_localizations*.dart`) — additive keys, DE fills, new copy for `maintenanceEmptyScheduledBody`.
- Tests outside module updated for the new repository API: `test/a11y/maintenance_screen_root_matrix_test.dart`, `test/core/offline/sync_engine_tier2_test.dart`, `test/integration/tier2_recurring_sync_test.dart`.

## Backend handoff

New section "Maintenance module gaps" in `.planning/BACKEND-HANDOFF-realtime.md`:
MT1 duplicate recurring follow-up on re-save (high) · MT2 replace-all PUT / partial complete+snooze route · MT3 completed list order · MT4 date-range/overdue filters · MT5 no single-entry GET · MT6 delete of missing entry → 500 · MT7 `cost` is a JSON string (docs).
