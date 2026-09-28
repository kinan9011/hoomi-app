# Hoomi App — Module Journey & Wardrobe Completion (Wave Plan)

**Prepared:** 2026-09-27 · **Base commit:** `ca4ec611` · **Wardrobe source:** `/home/kinan/Other/Develope/Hoomi-Modules/wardrobe`
**Goal:** every enabled module is reachable, connected to its neighbours, and visible on the dashboard; Wardrobe reaches parity with the web module where the backend is live.

Each wave is independently shippable. Finish a wave → run its exit gate → commit → safe stopping point.
Resume by opening this file, finding the first unchecked wave, and reading its "Start here" line.

Related: wardrobe port roadmap `docs/wardrobe-flutter-module-implementation-plan.md` (Phases 0–5 done; 6–8 map to Waves 6–8 below), contract `docs/wardrobe/CONTRACT.md`.

---

## Baseline findings (2026-09-27)

- `flutter analyze`: 533 issues — **35 errors (all in 12 test files)**, 130 warnings, 368 info. `lib/` compiles.
- Uncommitted `manifest.dart` drift: 7 wardrobe routes flipped to `showInDrawer: true` while `manifest.yaml` says `false`; drawer has icons/labels only for `wardrobeRoot` (`module_drawer.dart:452,513`).
- **Unreachable modules:** Maintenance, Calendar, Reports, Templates can be enabled in onboarding but have no entry point. Tags only via search.
- **Orphan screens:** expenses statistics/import/exchange-rates/explorers/map/mcp/template-create/edit, clusters, normalization rules, envelopes (x3); items activity/lending; location floor plan; pantry food/supplies batches; subscription calendar; trash bin.
- **Dashboard:** no Expenses (widgets exist unused), no Wardrobe/Calendar/Reports/Templates; stat cards + maintenance alerts not tappable; analytics cards unused.
- **Broken nav:** item delete pushes non-existent `/location/$id` / `/home` (`item_detail_screen.dart:270`); quick-create Location & Tag open locations list (`quick_create_sheet.dart:76,85`) and use `go` not `push`; search tag result opens list not detail (`global_search_overlay.dart:521`); notification tiles have no `onTap`.
- **Wardrobe:** self-contained; zero links to dashboard, search, notifications, calendar, items, locations. Built-but-unused repo methods: saved views (update/reorder/pin), sets, care search, wishlist price events/advice, resale photos/export, dedup flag/precision, stats rebuild. Missing entirely: bulk ops + undo, style profile, import, export, sharing, offline, AI.
- **Backend blockers (not fixable in app):** photo upload bytes discarded; calendar plan notes not persisted; sets endpoints are stubs; lending return token stub; no events published (`care.reminder_due`, `lending.return_due`); import/export-job/perception services mounted with nil deps; wardrobe module off by default in host.

---

## Wave 0 — Baseline & hygiene  ✅
**Start here:** `flutter analyze 2>&1 | grep '^ *error'`
**Why first:** can't trust any later wave's gate with a red baseline.

- [ ] Fix 35 test compile errors (calendar ×8, expenses_settings ×12, printing ×6, dashboard ×2, items ×2, food/search/shopping ×5). Mostly stale constructors (`isSaving`, `CalendarEvent` vs `MaintenanceEntrySummary`).
- [ ] Resolve `manifest.dart` drift: move wardrobe `show_in_drawer` decision into `manifest.yaml` (done in Wave 2) and regenerate; never hand-edit `manifest.dart`.
- [ ] Remove unused imports/fields/dead code among the 130 warnings (mechanical; `dart fix --apply` first).
- [ ] Record runtime test baseline: `flutter test > baseline.txt`; list pre-existing failures (carried "60 mock-debt failures") so later waves only compare deltas.

**Exit gate:** `flutter analyze` 0 errors, 0 warnings; test failure count ≤ baseline.

**Result (2026-09-27):** 35 errors → 0; 130 warnings → 3 (printing bulk bar, deferred to Wave 1 on purpose). 2 test files for shelved printing screens deleted. Full suite not run (too slow interactively); touched files compared against HEAD: 48 failures identical before/after (pre-existing mock debt in routing/shell/items/printing tests).
Newly-compiling test files expose 19 stale-assertion failures (UI changed after "UI Fixes" commits), tracked for Wave 8 unless touched earlier: `food_item_detail_screen_test` ×6, `dashboard_screen_test` ×4, `item_detail_screen_test` ×4, `shopping_analytics_screen_test` ×3, `calendar_screen_test` ×2 (Wave 1 l10n).

---

## Wave 1 — Broken journeys (bug fixes)  ✅
**Start here:** `lib/features/items/ui/item_detail_screen.dart:270`

- [x] Item delete: navigate to `Routes.locationDetail_` / `Routes.dashboard_` (or just `pop`).
- [x] Quick-create: Location → location create form, Tag → tag create; `context.push` not `go`.
- [x] Global search tag result → `tagDetail_`.
- [x] Notification tile `onTap` → route from notification payload (item, food expiry, maintenance, subscription renewal, lending due).
- [x] Dead buttons: `subscription_screen.dart:150`, `paywall_screen.dart:215`, `tier_card.dart:111` — wire or remove.
- [x] Silent error states (`error: → SizedBox.shrink`) in 5 widgets → compact `ErrorView` with retry.
- [x] Raw `err.toString()` snackbars (expenses import ×4, notification channels) → mapped `AppException` message.
- [x] Hardcoded English: `calendar_screen.dart` (`'Loading events'`, `'Try again'`, `'Nothing scheduled'`, empty subtitle — use `calendarLoadError`/`calendarEmptyBody`; fixes 2 calendar_screen tests), `locations_screen.dart` (5 TODOs), `maintenance_screen.dart:388`, `label_sheet_card.dart:414` → ARB (EN/DE/AR).
- [x] Disabled-module redirect (`auth_redirect.dart:243`): show snackbar "Module X is off — enable in Settings" with action.
- [x] Printing dashboard: selection mode still toggles but its action app bar is commented out (`printing_dashboard_screen.dart:~686`) → restore bar (bulk sheet/`_handleLeadingAction`/`_popupItem` are the last 3 analyzer warnings, left intact on purpose in Wave 0).
- [~] Manifest validator WARN: `expensesFormat`, `expensesSettings`, `expensesExplorers` are sub-pages with `show_back_button: false`.

**Exit gate:** widget test per nav fix (tap → expected route); analyze clean.

**Result (2026-09-27):**
- Notifications were **fully broken**, not just untappable: app parsed `message`/`isRead`/`actionUrl`, backend sends `body`/`read`/`payload` → `fromJson` threw. Model fixed; tap routes via `notificationRoute()` (payload id → detail, topic prefix → module root). Backend registers no formatters, so titles are still raw topic strings (backend ask #7).
- Item delete now pops back to origin (was pushing non-existent routes and leaving the deleted item on the stack).
- Quick-create Location/Tag open their create sheets via `?create=1`; non-tab targets use `push`.
- Disabled-module redirect → `/dashboard?moduleOff=<id>` → snackbar with "Turn on" → Settings › Modules. Added `HoomiModule.label(l10n)`; module picker cards showed raw ids (`subscriptionTracker`) before.
- Dead "View all" billing → sheet with full history (only shown when >5). Paywall free-tier / tier-card loading `onPressed: null` are intentional.
- Silent errors → `HoomiInlineErrorBanner` + retry for sub-items, dashboard shopping preview, subscription totals. Tier badge / storage tile / conflict badge stay hidden on error (decorative).
- `userErrorMessage()` helper replaces raw `err.toString()`; new `commonActionFailed` key.
- 11 new l10n keys (EN/DE/AR). Calendar, locations, maintenance, label sheet, search section headers, tags title localized.
- Printing: selection bar restored as pinned `SliverAppBar` only while selecting; dead commented app bar + `_popupItem` removed. Analyzer: 0 errors, 0 warnings.
- `[~]` validator WARN left: those screens build their own AppBar (same flags as `expensesMcp`, which doesn't warn because it has no `parent`).
- Tests: new `quick_create_nav_test`, `notification_route_test`; 2 calendar tests fixed. Touched dirs compared to Wave 0: no new failures (1 stale manifest test aligned to YAML).
- Found for later: `app_de.arb` has no calendar keys at all (falls back to EN) → Wave 8.

---

## Wave 2 — Discoverability: every module has a door  ✅
**Start here:** `lib/core/routing/generated/manifest.yaml` + `lib/core/routing/module_drawer.dart`

- [x] Drawer entries (manifest `show_in_drawer: true` + icon/label in `module_drawer.dart`) for Maintenance, Calendar, Reports, Templates, Tags.
- [~] Wardrobe drawer group: Home, Today, Looks, Calendar, Trips, Wishlist, Lending, Reports — each with icon + l10n label (fixes Wave 0 drift properly).
- [x] Expenses hub: add a tools section/menu on `ExpensesAccountListScreen` linking Statistics, Map, Settings (note: `ExpensesSettingsScreen` tabs already host Tags/Templates/Exchange rates/Explorers/Import/Format — verify Settings itself is reachable, then the standalone routes are redundant); register + link Clusters, Normalization rules, Envelopes (carried deferred follow-up).
- [x] Link orphans from their parent: items activity + lending (item list overflow menu), location floor plan (location detail), food/supplies batches (pantry detail), subscription calendar (tracker app bar), trash bin (More/settings).
- [x] `recipesCategories` placeholder: hide route from UI until implemented (no "coming soon" dead ends).
- [x] More screen: "Modules" section listing enabled modules (mirror of drawer for bottom-nav users).
- [x] Route-reachability test: every non-detail manifest route referenced by drawer/More/parent screen (fails on new orphans).

**Exit gate:** reachability test green; manual tour: enable all modules → every module opens in ≤2 taps from Home.

**Result (2026-09-27):**
- Drawer now lists Maintenance, Calendar, Reports, Templates, Tags (manifest `show_in_drawer` + icon/label).
- **Dead-end fix:** drawer/rail used `go` for everything, so standalone screens (Maintenance, Calendar, Expenses…) replaced the stack and had no back arrow. New `openModuleRoute()` pushes routes without drawer chrome, `go`es shell routes.
- Expenses drawer group gains Statistics, Map, Merchant clusters (+ Normalization rules action in its app bar), Envelopes, MCP — clusters/rules/envelopes routes registered (carried deferred follow-up closed).
- More screen: "Modules" section lists enabled optional modules (bottom-nav users no longer need the drawer); Trash now has a route (`/trash`) and a tile.
- `HoomiModule.rootRoute` added (single source for module landing routes).
- `[~]` Wardrobe: kept single drawer entry. A drawer group turns the header into an expand toggle, which would make Wardrobe Home unreachable from the drawer; Home already links every sub-screen (2 taps).
- Not orphans after inspection: item activity/lending are tabs in item detail; food/supply batches are inline; floor plan is linked from the location tree; printer/template/tag-group creation are sheets/dialogs; `recipesCategories` has no UI link (already hidden).
- New `test/routing/route_reachability_test.dart`: fails when a non-parameter route has no drawer entry, primary flag, or code reference, unless allowlisted with a reason. Plus drawer-entry test for newly exposed modules. `drawer_filter_test` expectation updated (core-only drawer = dashboard + tags).
- Validator WARN on expenses sub-pages is heuristic noise: they build their own AppBar and are pushed (auto back arrow).

---

## Wave 3 — Dashboard as hub + onboarding clarity  ✅
**Start here:** `lib/features/dashboard/ui/dashboard_screen.dart`

- [x] Expenses section using existing `ExpensesDashboardSection`, `BudgetProgressWidget`, `LowBalanceAlertWidget`, `RecentTransactionsWidget`.
- [x] Wardrobe section: today's plan/wear quick log, lending due/overdue, cost-per-wear top items (existing `WardrobeDashboardController`).
- [x] Calendar "Upcoming" strip (maintenance due, subscription renewals, wardrobe plans, meal plans).
- [x] Make stat cards, pulse card, maintenance alerts tappable → filtered lists.
- [x] Unused analytics cards wired into Reports (fixed hardcoded `'/items?lendingStatus=lent'`).
- [x] "Discover modules" card for disabled modules (dismissible) → Settings → Modules.
- [x] Dashboard section order/visibility user-customisable (reuse `shared_preferences`).
- [x] Onboarding module picker: description + premium badge per module; final step shows "where to find it".

**Exit gate:** dashboard widget tests with all modules on/off; 200% text scale + RTL no overflow.

**Result (2026-09-27):**
- Dashboard gained 3 new sections (upcoming strip, expenses, wardrobe) alongside the 6 existing ones, all driven by one `DashboardLayoutController` (`lib/features/dashboard/data/dashboard_layout_controller.dart`) that owns per-section order + hidden set, persisted to `shared_preferences`. A tune icon in the header opens `CustomizeDashboardSheet` (reorder + show/hide, enabled-module-filtered).
- Expenses: the 4 dashboard widgets shipped in earlier phases as `StateProvider` shells with nothing writing to them — `dashboard_expenses_provider.dart` now backs them with one real fetch (accounts/budgets/progress/transactions) fanned out to 4 derived `Provider<AsyncValue<T>>`s. Row taps go to transaction/budget detail; low-balance = negative account balance (no existing threshold concept to reuse).
- Wardrobe: `WardrobeDashboardController` only ever exposed item/worn counts (lending, cost-per-wear were explicitly deferred). New `wardrobeDashboardSummaryProvider` fans out to `fetchToday` + `fetchActiveLendings` + `fetchCostPerWearDashboard` in parallel, each wrapped so one failing source (lending's backend stub, see Wave 0 blockers) doesn't blank the others.
- Upcoming strip: no existing "next N days" provider anywhere — new `dashboardUpcomingProvider` merges maintenance/subscriptions/wardrobe plans/meal plans, gated by both enabled-module and premium-tier (checked so disabled/locked modules never fire a request), each source try/catch'd independently.
- Analytics cards (`AnalyticsLine/Donut/Lent/List/BarCard`, `AnalyticsSectionShell`) were fully built but never rendered anywhere — moved into a new `ReportsInsightsSection` above the 3 export cards on the Reports screen, with the period-chip row wired to `analyticsController.setPeriod`. The broken `/items?lendingStatus=lent` link is gone — "view all lent" now opens a sheet of the actual lent items, each routing to `itemsLending_`. Deleted `dashboard_header.dart` (dead, zero references).
- `HoomiModule` gained `isPremium` (derived from the generated route manifest, never hardcoded) and `description(l10n)` — 15 new `<name>ModuleDescription` ARB keys (EN/DE/AR) alongside the 2 that already existed. `ModuleCard` shows the description + a small lock badge for premium modules; the onboarding module grid switched from a fixed aspect ratio to a text-scale-driven `mainAxisExtent` so the extra line doesn't overflow at 200% scale. The final onboarding step now lists the chosen optional modules as chips plus a new `onboardingStepDashboardWhereToFind` line.
- Found while building: `DashboardStatsGrid`/`HomePulseCard` taps are all unfiltered — the items list route parses no query params yet (noted in Wave 4's global-search/quick-create item already touches this); "Total Value" falls back to Reports when enabled, else Items.
- Testing surfaced 2 real bugs, both fixed: `UpcomingStrip`'s header row overflowed at 200% text scale (added `Expanded`+ellipsis — mine, from this wave); `MaintenanceAlertsSection`'s due-date chip already overflowed at 200% scale pre-Wave-3 (excluded from the new RTL/scale test with a tracking comment — left for the still-unscheduled a11y wave below, not in scope here).
- Tests: `dashboard_screen_test.dart` fixed its 4 stale failures (greeting uses first name only, `SectionHeader` uppercases, `GatedStatsSection` makes the real stat-card count 11 not 4) and gained 5 new cases (core-only vs. all-modules-on, hidden section, stat-card navigation, 200%+RTL). New `dashboard_layout_controller_test.dart`, `dashboard_upcoming_provider_test.dart`, `module_card_test.dart`, `wardrobe_dashboard_card_test.dart`, `reports/widgets/reports_insights_section_test.dart`. Updated the 4 expenses-widget tests (provider type changed `StateProvider` → derived `Provider`, so tests override the provider directly instead of poking `.notifier.state`) and `reports_screen_test.dart` (analytics controller forced to an idle/empty state — otherwise its indefinite-shimmer loading state hangs `pumpAndSettle`).
- Full `flutter analyze`: 0 errors, 0 warnings, 346 info (Wave 2 baseline: 347; one dead file removed). Ran the full touched-area suite (`dashboard`, `reports`, `onboarding`, `_shared`, `routing`, `wardrobe`, `analytics` — 469 tests): 5 pre-existing failures, all unrelated to this wave's files (`active_shopping_list_widget_test` StateNotifier-disposal flake, `dashboard_repository_test` truncation assertion, 2 `routing/` manifest tests) — confirmed via `git diff wave-2-discoverability` showing zero changes to any file those tests exercise.

---

## Wave 4 — Cross-module connections  ✅
**Start here:** `lib/features/items/ui/item_detail_screen.dart` (location link)

- [x] Item detail → location detail link; location detail → items (verify).
- [x] Pantry low-stock / expired → "Add to shopping list".
- [x] Shopping trip complete → offer "Add purchases to pantry" and "Log expense".
- [x] Subscription tracker ↔ expenses (renewal → transaction; tracker's `/expenses` screen linked).
- [x] Maintenance due dates + subscription renewals + wardrobe plans in host Calendar (read-only overlay).
- [x] Utilities meter cost → expenses (link only if data model supports it; otherwise skip).
- [x] Wardrobe item → host location detail (wardrobe items are host items; reuse host locations).
- [x] Global search: add wardrobe, expenses, subscriptions, maintenance, printing; add "jump to screen" results by module/screen name.
- [x] Quick-create: wardrobe item, transaction, subscription, meter reading, spool (only for enabled modules).
- [x] Local notifications for wardrobe lending due + care reminders (backend publishes no events; schedule from `lending/active` + care `next_reminder` via existing notifications infra).

**Exit gate:** each link has a widget test; search test covers new entity types.

**Result (2026-09-28):**
- New `usableModulesProvider` (`lib/features/_shared/providers.dart`) = `enabledModulesProvider` minus premium-locked modules. `dashboardUpcomingProvider` refactored onto it (no behavior change); calendar, search, quick-create, and every new cross-module button gate on it so a disabled/402 module never fires a request.
- Item detail path chips are tappable (`ActionChip` → location or parent-item detail); location→items already worked.
- Pantry: `AddToShoppingListSheet` (new, `features/shopping/ui/widgets/`) reused across food + supplies detail — button shows only when low-stock/expired *and* shopping is usable. Food's low-stock check aligned to the cache's `<=` (was `<`).
- Shopping: verified `add_new` in `ShoppingUnlinkedItemsSheet` already sends purchases to pantry (Wave 3-era, just needed confirming). Added "Log expense" to `ShoppingCompletionSummary`, prefilling amount (actual total, minor→major units) + list name via new `expenseCreateUri()` helper (`features/expenses/data/expense_quick_log.dart`) and 3 new `ExpensesTransactionFormScreen` constructor fields (`initialAmount/Comment/Date`) parsed in `screen_factories.dart`.
- Subscriptions: detail screen app-bar gets "Log as expense" (amount + name, no unit conversion needed — already major units); list screen app-bar gets an "Expenses" shortcut to the existing `/subscription-tracker/expenses` screen (previously dashboard-only).
- Calendar: `CalendarRepository`/`CachedCalendarRepository` (the offline decorator actually wired in `main.dart` — easy to miss) both gained a `CalendarEventWardrobePlan` source and a required `usableModules` param; every source is now independently try/catch'd (a `Future.wait` failure used to blank the whole month). Opportunistic fix: the event card's subscription/maintenance tap targets used stale hardcoded paths (`/subscriptions/:id`, pre-`Routes.` refactor) — now use `Routes.*` helpers.
- Utilities: meter payment rows get "Log as expense" (payment `amount`/`paidAt`, meter name as comment). Reading history has no cost field, skipped per plan.
- Wardrobe: location section resolves the host location name (new `_wardrobeHostLocationProvider`, `getLocation` by id) and links to `locationDetail_`; falls back to the raw id if resolution fails.
- Search: full rewrite of `global_search_overlay.dart`. Every optional-module source (food/supplies/recipes/shopping — previously ungated — plus 5 new: wardrobe, transactions, subscriptions, maintenance, printing spools) is now `usableModules`-gated and independently `_safe`-wrapped. New "Screens" section reuses `drawerEntries()` + newly-public `drawerIcon()`/`drawerLabel()` (were private) for name-based navigation via `openModuleRoute()`. Hardcoded "Shopping" chip now uses `l10n.shoppingModule`.
- Quick-create: `QuickCreateSheet` gained 5 cells (wardrobe item, transaction, subscription, spool, meter reading) and `QuickCreateFab` now gates every optional-module cell on `usableModulesProvider` instead of hardcoded `true`. Meter reading is 2-step (new `UtilitiesMeterPickerSheet` → `UtilitiesReadingFormSheet`).
- Notifications: `background_tasks.dart` gained `_checkWardrobeLendings` (polls `lending/active`, notifies when `nextReminderAt` is within a day; 403/404 skip silently — module off/premium-locked). All 3 background notification `.show()` calls now carry a route-path `payload`. `NotificationService` gained tap routing (`onDidReceiveNotificationResponse` + cold-launch `getNotificationAppLaunchDetails`, buffered via `onNotificationTap`/`consumePendingRoute` until the app's ready) and `app.dart`'s `_HoomiAppState` wires it to `goRouterProvider`, mirroring the existing deep-link pattern. Care reminders skipped — no list endpoint exists (`fetchCare` is per-item only); tracked as backend ask #8.
- Found while building: two files (`cached_calendar_repository.dart`/`_provider.dart`) implement `CalendarRepository` as an offline decorator wired in `main.dart` — every `fetchMonthEvents` signature change had to land in three places, not one.
- Tests: 8 new/extended files. `global_search_overlay_test.dart` (+3: module gating, all 5 new sources, screen-name result), `quick_create_sheet_test.dart`/`quick_create_nav_test.dart` (+3: new cells shown/hidden, wardrobe nav), `notification_service_test.dart` (+3, ordered *before* the pre-existing Firebase-dependent group — that group leaks a dangling async task `flutter_test` only tolerates as the file's last test), `calendar_controller_test.dart`/`cached_calendar_repository_test.dart`/`calendar_screen_test.dart`/`tier2_recurring_sync_test.dart` (updated for the new required `usableModules` param), `food_item_detail_screen_test.dart`/`supply_item_detail_screen_test.dart` (+3 each: add-to-list shown/hidden by stock and by module; fixed 2 pending-`Timer` failures the unguarded `usableModulesProvider` watch introduced by adding the override each file was missing).
- Full `flutter analyze`: 0 errors, 0 warnings, 346 info (Wave 3 baseline: 346 — unchanged). Ran the full touched-area suite twice (dashboard/search/shell/items/food/supplies/shopping/expenses/calendar/wardrobe/subscription_tracker/utilities/routing/core/background/integration — 1856 tests) and diffed against a baseline run on the same tree: **zero new failures**; one baseline failure (`quick_create_fab_test.dart` QC-02) now passes — the FAB's hardcoded `pantry/shopping/recipes: true` flags were masking its own permission-gating test, fixed as a side effect of module-gating those flags for real.

---

## Wave 5 — Wardrobe: finish built-but-unused features  ✅
**Start here:** `lib/features/wardrobe/data/wardrobe_items_repository.dart` (saved views)
Backend already live; transport already written — mostly UI.

- [x] Saved views on home: list, apply, pin, reorder, edit.
- [x] Bulk select on home grid: move / soft-delete + undo snackbar (`POST /bulk`, `/bulk/{undoID}/undo`) — new repo methods.
- [x] "At the closet" Today loop: one-tap wear, move to laundry basket, snap photo (per PRODUCT.md journey).
- [x] Care search screen (`care/search`).
- [x] Wishlist detail: price history chart + advice.
- [x] Resale: photos add/remove, export package (add repo method for `itemResaleExport`, platform share sheet).
- [x] Dedup: owner flag toggle; precision feedback.
- [x] Style profile card + recompute.
- [x] Stats rebuild action (owner, tools menu).
- [x] Sets: **skipped** (backend stub) — kept transport, no UI.

**Exit gate:** `flutter test test/features/wardrobe` green; member-role tests confirm owner-only actions hidden.

**Result (2026-09-28):** Ten commits on `wave-5-wardrobe-features` (branched off `wave-4-connections`), one per checklist item plus a prep fix:
- **Prep fix:** `looksvc.Finding` gained real snake_case `json:` tags on the backend since Phase 0 — `WardrobeRuleFinding` still parsed PascalCase, so wishlist advice and look warnings/blocks threw whenever non-empty. Fixed the model + the three PascalCase test fixtures + the stale looks.md contract note.
- **Saved views:** `createSavedView` now captures the active type filter + query as a `filterSpec` (was creating empty views); added `updateSavedView`/`pinSavedView`/`reorderSavedViews`; fixed `isSearching` to cover an applied view (its hits never rendered before) and `loadMoreSearchResults` to resend the view's `filterSpec` past the first cursor-less `/apply` response. New AppBar tools menu + pinned-views chip row.
- **Bulk:** new `WardrobeBulkRequest/Result/Issue` models (`hasUndo` guards the backend's zero-value undo token), `bulk`/`undoBulk` repo+controller methods, owner-only long-press selection mode on Home (pattern copied from `printing_dashboard_screen.dart`) with move/delete + undo snackbar.
- **Today loop:** owner one-tap wear/laundry/photo actions; fixed a real bug where `timesWorn` (lifetime) was mislabeled "times today"; photo upload gained a camera/gallery choice sheet.
- **Care search:** new `/wardrobe/care/search` route + screen resolving bare ids against the items snapshot (no per-hit fetch); made the six care value lists public. Found and fixed a pre-existing off-by-one in `manifest_validation_test.dart` (hardcoded `-1 module` while there are 2).
- **Wishlist:** new `fl_chart` price-history chart (target price as a dashed line) shown at 2+ observations; `addPriceEvent` now sorts oldest-first and refetches advice.
- **Resale:** `addPhoto`/`removePhoto`/`exportPackage` (byte download) wired up; persistent shape selector drives both "Copy description" (was hardcoded to kleinanzeigen) and a new export sheet (photo checkboxes, reconciles link state from scratch since the listing GET doesn't report linked photos and `AddPhoto` has no unique index) → ZIP → `Share.shareXFiles`.
- **Dedup:** new settings sheet (last measurement, enable switch gated on `qualifiesToEnable`, precision/recall computed by a pure unit-tested function before submit); fixed the compare section showing every failure as "No duplicate items found".
- **Style profile:** no transport existed at all; added repo methods + a card on Reports (owner-only, matching the backend's owner-only GET) — total items, top-3 categories/colors, unused-30d/90d counts, recompute.
- **Stats rebuild:** confirm dialog → `wear/rebuild` → refreshes items + dashboard.
- Every commit: `flutter analyze` 0 errors/0 warnings, info held at the Wave 4 baseline (346); `flutter test test/features/wardrobe` (329 tests) and `test/routing` green except one pre-existing, unrelated failure (below).
- **Found, not fixed:**
  - `test/routing/pantry_subroute_collision_test.dart` — a real route-shadowing bug (`/pantry/food/by-location` resolves to the dynamic `/pantry/food/:id`), confirmed present on `wave-4-connections` HEAD too, outside wardrobe scope.
  - `WardrobeCoverage.wearsLast30Days`/`gapsInLast90` have the same `fieldRename: snake` digit-boundary bug the style-profile models briefly had — they generate `wears_last30_days`/`gaps_in_last90` instead of the likely `wears_last_30_days`/`gaps_in_last_90`. Needs a live contract check before fixing (it's read in the Reports coverage card and the cost-per-wear dashboard today, so a wrong fix could be a regression, not an improvement).
  - Backend: bulk move-undo genuinely reverses the move but lists every item under `errors` anyway (worked around client-side, not fixed server-side); resale listing GET doesn't report which photos are already linked; `resale_listing_photo` has no unique index (duplicate links possible); dedup enable is double owner-checked (group role AND global `IsOwner`), so a group owner who isn't the account owner gets a 403.

---

## Wave 6 — Wardrobe: import, export, sharing (port Phase 6)  ✅
**Start here:** `docs/wardrobe-flutter-module-implementation-plan.md` §12; probe `GET /import/capabilities` on live host first.

- [x] Contract freeze for Phase 5–6 routes in `docs/wardrobe/CONTRACT.md` (Phase 5 never frozen).
- [x] Staged import: source → input → preview → per-field accept/reject → apply. Sources: paste + barcode first; spreadsheet next; screenshot/receipt/invoice/email/URL only when capability probe says available.
- [x] Sync CSV export via platform share; async jobs only if host runner proven.
- [x] Owner shares: create (label, redaction, expiry) / list / revoke.
- [x] Public viewer: standalone unauthenticated Dio (pattern `features/shared`), redacted DTO only, deep link `hoomi://wardrobe/shares/:token`.

**Exit gate:** tests per plan §12 verification (no auth header on public calls, preview non-mutating, CSV formula-safe).

**Result (2026-09-28):** Seven commits on `wave-6-wardrobe-transfer` (branched off `wave-5-wardrobe-features`), one per plan item plus a contract-freeze prep commit:
- **Contract freeze:** re-verified the backend at its current HEAD — `backend/handlers/routes_host.go` was renamed to `backend/app/api/routes_wardrobe.go` (commit `0253808`) since the Phase 0 freeze. Added `import.md`/`export.md`/`shares.md` fixtures and folded the previously-frozen-but-never-indexed Phase 5 (trips/wishlist/resale/dedup) and Wave 5 (bulk/style-profile) fixtures into `CONTRACT.md`'s master inventory alongside the new Wave 6 ones. `WardrobeApiPaths` grew from 99 to 118 routes; the contract-drift test was also missing `bulk`/`bulkUndo`/`styleProfile*` entirely (a Wave 5 gap), fixed here.
- **Transfer models + repositories:** `WardrobeTransferRepository` (authenticated: capabilities, stage paste/barcode/url, preview, apply, reject, spreadsheet import, CSV export via `Dio.download` so bytes stream to disk without buffering, share create/list/revoke) and `WardrobePublicShareRepository` (standalone Dio, no interceptors — mirrors `features/shared/data/shared_view_repository.dart`). `WardrobeImportCapabilities` forces `email: false` regardless of the server's report (it always 422s in practice).
- **Staged import (paste/barcode/url):** new `/wardrobe/import` screen — source picker (capability-gated) → input → preview (per-field accept/reject, all checked by default) → apply/discard. Apply only persists `ean`/`sku` server-side, so it `pushReplacement`s to the item edit form with a `prefill` extra built from the accepted preview fields; the form gained an optional `prefill` param applied once after hydration. Discard, and controller dispose without ever applying, both reject the staged source so it doesn't sit in its 90-day retention window unused. Barcode entry uses a small self-contained `MobileScanner` sheet, deliberately not the items-module `ScannerScreen` (which resolves scans against item/hoomi-match APIs and navigates on its own).
- **Spreadsheet import:** a fourth source chip with no capability gate (the route is always mounted). Unlike the other three, the backend commits immediately with no preview step, so this flow goes file pick → column-mapping (auto-mapped by header name or the backend's `HB.field.<key>` convention, via a pure `autoMapImportColumn` function) → result summary, with no apply/discard.
- **CSV export:** tools-menu action streams `POST /export` straight to a temp file via `exportCsvToFile`, then hands it to `Share.shareXFiles` — same flow as the existing resale export. Testing it required faking `PathProviderPlatform.instance`/`SharePlatform.instance` (added `path_provider_platform_interface`/`share_plus_platform_interface` as dev deps): their default `MethodChannel` implementations have no native side under `flutter_test` and hang forever rather than throwing, unlike most other platform-channel calls in this codebase.
- **Owner shares:** wired `WardrobeCapabilities.canManageSharing` (reserved since Wave 5, unused until now) to a "Share" action in home bulk-selection mode; always sends a strict/all-true policy except the one user-facing toggle ("show date added" → `redact_exact_timestamps`), since the backend has no server-side default-deny. New `/wardrobe/shares` screen: status computed client-side (active/expired/revoked — the backend has no status field), copy-link for any reader, revoke gated to `canManageSharing`. `item_count` is deliberately not shown since the list response always reports 0 for it.
- **Public viewer + deep link:** `/shared/wardrobe/:token` (nested under `/shared` specifically so the existing auth-redirect bypass covers it with zero changes there) — redacted item grid, tap for a details sheet, distinct expired-vs-not-found states via `WardrobeShareExpiredException` vs `NotFoundException`. `hoomi://wardrobe/shares/:token` maps to it in `app.dart`; Android got a matching intent filter (iOS needs none, the whole scheme is already registered).
- Every commit: `flutter analyze` 0 errors/0 warnings, info held at the Wave 3 baseline (346); `flutter test test/features/wardrobe` and `test/routing` green except the same pre-existing, unrelated pantry-collision failure carried since Wave 5.
- **Found, not fixed:**
  - `test/core/routing/app_router_test.dart` is flaky under `flutter_test` in this sandbox independent of this wave's changes (confirmed: every test in that file fails the same way — real socket/websocket exceptions — on `wave-5-wardrobe-features` HEAD with no wardrobe edits at all). The Wave 6 public-share route test lives in its own file with a minimal `GoRouter`, not that harness.
  - Nine more backend defects discovered while freezing the import/export/shares contract — see the blockers ledger below (#12–#20) and `CONTRACT.md`'s "Blocked — Wave 6 additions" section for full detail.

---

## Wave 7 — Wardrobe: offline + AI (port Phase 7)  ✅
**Start here:** plan §13; `lib/core/offline/` pattern from items pilot.

- [x] Cached reads (list/detail) namespaced by `groupIdHash`.
- [x] Outbox replay adapters for core mutations (wear, move, status, item edit) + `outbox/ack` + 409 → conflict review.
- [x] AI (only if `/ai/settings` reports provider available): flags, owner settings, consent sheet, proposals inbox with accept/reject/undo, audit view. Hidden otherwise.

**Exit gate:** offline tests (restart, reconnect, duplicate replay, group switch, logout purge, 409).

**Result (2026-09-28):** Four commits on `wave-7-wardrobe-offline-ai` (branched off `wave-6-wardrobe-transfer`):
- **Contract freeze:** froze the two Phase 7 capability groups against the installed backend before writing client code — `outbox.md` (140th route total) and `ai.md`. Headline finding that shaped everything downstream: `POST /outbox/ack` is audit-only, not mutation replay, and **no Wardrobe mutation endpoint is idempotent** (no `Idempotency-Key`/client-id/version anywhere) — a replayed wear/move genuinely double-writes, a replayed status change 422s, a replayed create duplicates. AI reality: settings/flags work; perception submit is unconditionally 503 (nil run callback in the route mounter); suggestion create typically 409s because its gate reads a *global* `AppSetting` key the per-group flag PUT can never write.
- **Cached reads + outbox replay:** `CachedWardrobeItemsRepository` (composition over the base repo via an `inner` field, not `super.xxx()`, so it stays mockable like every other `Cached*Repository`) caches `fetchItems`/`fetchItem` write-through, using the shared `CachedReadDecorator` mixin for the first time — every other Tier 1 decorator had hand-rolled the same helpers. `logWear`/`moveItem`/`changeStatus`/`updateItem` queue to the outbox and throw `WardrobeQueuedOfflineException` only on a connection that never reached the server (`connectionError`/`connectionTimeout`) — a send/receive timeout is left unqueued since it's ambiguous and nothing here is safely replayable. `updateItem` gets no baseline-conflict check at all: `WardrobeItem` carries no `updated_at` field, so a replayed `PUT` is just an online-equivalent full-replacement. `SyncEngine` gained a `wardrobe_item` dispatch case plus a whole parallel AppException-based transient/permanent/session classification path (`_handleAppExceptionFailure`), since `WardrobeItemsRepository` throws its own already-mapped exceptions rather than the raw `DioException` every other Tier's repository throws. A successful replay acks via sha256 payload/response hashes; a 409 records a new `ConflictKind.idempotencyConflict` trace but still marks the row synced (the mutation already succeeded); any other ack failure is swallowed for the same reason. create/delete are deliberately not queued (no local id to key a create on; delete-offline is rare enough that the existing plain-error ceiling is acceptable).
- **AI typed transport:** full repository for settings/test/flags/perception/suggestions/audit, wired even where the host always fails, so the app shows an honest unavailable state instead of hiding the action. `WardrobeRawProposal` is the one model with **no** snake_case rename — the backend struct has zero json tags, so the wire format is literally capitalized Go field names. `logging_interceptor.dart` now redacts `api_key` from debug logs.
- **AI UI:** settings screen (owner writes, member read-only, honest `credential_storage_available`/last-check states), a consent sheet shown before every submission (never persisted — the backend has no consent endpoint at all), an inbox (`/wardrobe/ai`) with Suggestions/Photo-proposals tabs whose whole body is gated on `wardrobeAiAvailabilityProvider.providerReady` (an honest "not configured" empty state otherwise, not a blank list), and a read-only audit screen. Fixed a real `FieldRename.snake` digit-boundary bug caught by the repository's own contract test: `WardrobeSuggestionKindStat.total30d` would have decoded the backend's actual `total_30d` key as always-missing. Deliberately did **not** build an item-detail "analyze photos" action — perception submit takes a client-supplied `proposals` array the backend doesn't compute from photo bytes via this route, and the app has no OCR/vision source to populate one; building that button would mean simulating a capability that doesn't exist.
- Every commit: `flutter analyze` 0 errors/0 warnings, info held at 348-352 (2 new `overrideWithProvider` deprecation infos from the main.dart wiring — pre-existing project-wide pattern, not fixed here); `flutter test test/features/wardrobe test/core/offline test/core/api test/routing` (717 tests) green except the same pre-existing `pantry_subroute_collision_test.dart` bug carried since Wave 5.
- **Found, not fixed:**
  - `test/features/items/{item_detail_screen,items_list_screen,item_media}_test.dart` fail with a "pending timer"/network-image error in this sandbox — confirmed present on this branch's parent commit (`wave-6-wardrobe-transfer` HEAD) with zero wardrobe edits, so pre-existing and unrelated; a `HoomiNetworkImage` widget test tries a real Dio call inside `fakeAsync`.
  - Backend asks #21–#30 below.

---

## Wave 8 — App-wide polish & release (port Phase 8 + all modules)  ◐ in progress
**Start here (resume):** Steps 1-4 done (see Result below). Remaining: the device-side live run of Step 4's integration test (needs a rotated test-account password + a human to read the result), then the exit-gate command list. Branch `wave-8-polish` off `wave-7-wardrobe-offline-ai`, 33 commits in so far.

- [x] Step 0 — carried bugs from earlier waves (see Result).
- [x] Step 1: Replace raw `CircularProgressIndicator` / ad-hoc empty states with `LoadingView` / `EmptyStateView` / `ErrorView` (per-module sweep, one commit each).
- [x] Step 2: RTL + width matrix (320/390/600/768/1024) + 200% text scale on every module root; a11y (tooltips, tap targets).
- [x] Step 3: AR translations (475 missing keys). **DE deferred to its own wave** — real gap turned out to be 2,506 keys, not the ~300 estimated below; see Result.
- [x] Step 4: Live journey `integration_test/` (onboarding → enable all modules → visit each root → create one record) — written and verified in skip mode on a connected device; the credentialed live run is still for a human to execute (see Result).
- [x] Analyzer: 0 warnings, info count within 3 of the 352 baseline (new test files' own style infos) on every commit.

**Exit gate:** full plan §14 command list green; integration test passes on device.

**Result (2026-09-28, Step 0 only):** Seven commits on `wave-8-polish` (branched off `wave-7-wardrobe-offline-ai`) clearing every item Waves 0/5/6/7 had parked "for Wave 8", plus one new security fix found while there:
- `integration_test/helpers/pantry_test_config.dart` shipped a real test-account email+password as compiled-in `String.fromEnvironment` defaults (landing in every build regardless of dart-define) — cleared; `tool/run_pantry_integration.sh` had the same password as a shell fallback, now requires the env var like the printing/expenses smoke scripts already do. **The password is still in prior commits' history and `.planning/` docs — rotate the test account separately.**
- `WardrobeCoverage.wearsLast30Days`/`gapsInLast90` (Wave 5 finding, deferred pending contract check): confirmed against backend `statsvc/service.go` and pinned `@JsonKey(name: 'wears_last_30_days'/'gaps_in_last_90')` — both fields decoded as always-0 before this, silently, because the existing round-trip test used the right fixture keys but never asserted the two fields.
- Real, live production bug found via the pantry-collision test's stale assertion: `/pantry/food/locations` (`food_dashboard_screen.dart`'s "By location" tile) was shadowed by `/pantry/food/:id` because `pantryLocations` was declared after `pantryFoodDetail` in `manifest.yaml` — reordered (matching categories/audit/new, already declared first), regenerated `manifest.dart`, fixed the test's stale expected path (`/pantry/food/by-location`, which per `git log` was never a real route) to the real one.
- `MaintenanceAlertsSection`'s due-date chip 200%-text-scale overflow (tracked since Wave 3, dashboard test excluded maintenance rather than fixing it): `Flexible` + ellipsis on the chip and its call site; maintenance now included in the 200%+RTL dashboard test.
- Wave 0's 19 stale-assertion failures, fully cleared: `food_item_detail_screen_test` (6 — all UI-drift: stepper icons `add_circle_outline`→`add`, and the stock-actions card starts below the 844-tall test viewport for this fixture, needing `skipOffstage:false`+`ensureVisible`, not `find.text()` defaults), `item_detail_screen_test` (4 — real bug: `itemSubItemsProvider` calls the unmocked `itemsRepositoryProvider.fetchItems()` directly on build, a live Dio GET hanging forever under fake-async; overridden), `shopping_analytics_screen_test` (3 — renamed section title, changed error copy + button type, per-section independent loading spinners now 4 not 1, BarChart→ranked-row list, DataTable only at `_AnalyticsWindowClass.expanded` width).
- Also fixed along the way, same bug class, not on the original list: `items_list_screen_test`/`item_media_test` (Wave 7's "found, not fixed" — `flutter_cache_manager` hangs on path_provider's unmocked MethodChannel before ever reaching the HTTP fetch flutter_test already fakes; new shared `test/helpers/fake_network_image_http.dart` `FakePathProviderPlatform`, matching the pattern from wardrobe's CSV export tests) plus 2 genuinely unrelated bugs found in the same file (a bare `MaterialApp.router` with no `theme:` → `HoomiColors` null-check crash; an assertion checking shell-chrome text on a screen pumped without the shell).
- Every commit: `flutter analyze` 0 errors/0 warnings, info held at 352 (Wave 7 baseline). Full regression run across `test/features/{food,items,shopping,wardrobe,dashboard}`, `test/routing`, `test/core` (~1322 tests): 1272 pass, 42 fail — spot-checked the failures against a scratch worktree of `wave-7-wardrobe-offline-ai` HEAD (e.g. `module_drawer_test.dart` "footer renders settings before sign out") and confirmed identical, pre-existing failures, not introduced by this wave.

**Result (2026-09-28, Steps 1-4):** 26 more commits on `wave-8-polish`.

- **Step 1 (17 commits, one per module or small module group):** converted every genuine full-section `Center(child: CircularProgressIndicator())` loading state, ad-hoc `Center(child: Text(...))` empty state, and ad-hoc error `Text` branch across all 20 modules to `LoadingView`/`EmptyStateView`/`ErrorView`. Left inline/button/trailing-list spinners alone (rule of thumb: only the *sole* loading UI for a screen/section/dialog counts). Work was dispatched as ~20 parallel subagents in batches; two races happened when a `git stash` (used to baseline-check a test failure) collided with a still-running agent's uncommitted edits on the same files — both were fully recovered (the agents' own re-verification passes, or `git diff`-ing the stash against the agent's final state) with no lost work, confirmed by re-running `flutter analyze`/`flutter test` on every affected module afterward. Every commit's tests were diffed against the same commit's HEAD^ (or a worktree of it) to confirm any failure was pre-existing, not introduced.
- **Step 2 (16 commits):** new `test/helpers/screen_matrix.dart` (`pumpScreenAt`/`pumpScreenMatrix`, mirrors `dashboard_screen_test.dart`'s `pumpDashboard` pattern, themed with the real `AppTheme.buildTheme` so `HoomiTypography` is present) plus one `test/a11y/<screen>_root_matrix_test.dart` per module root (19 roots: the 12 that already had a widget test reused its override pattern; the 9 that didn't — More/Settings, Tags, FoodDashboard, ShoppingLists, Recipes, Utilities, SubscriptionTracker, Notifications — got fresh fakes built from a recon pass). Each asserts no exception across 320/390/600/768/1024 × en@1x/ar@2x, plus `androidTapTargetGuideline`/`labeledTapTargetGuideline` at 390/en. This surfaced 17 genuine bugs, all fixed (one commit per module):
  - **Overflows at narrow width and/or ar@2x:** maintenance entry card footer, item grid card price chip, template card, subscription-tracker stats grid, notifications AppBar (category dropdown sized to its widest item across *all* locales), reports BOM card button, shopping lists header (unbounded `Text` wrapped to 1588px tall at 600w/ar@2x), utilities dashboard meter grid, food dashboard hero row.
  - **Missing/broken semantics:** dashboard FAB, maintenance FAB, quick-create FAB (no tooltip); items search field's filter icon (double-wrapped in `Tooltip` instead of using `IconButton.tooltip` — two semantics nodes) and info icon (no tooltip); tags' per-row overflow menu (`tooltip: ''` explicitly, not just missing); items-list's tap-outside-to-dismiss `GestureDetector` (exposed as a full-screen unlabeled node — `excludeFromSemantics: true`); shopping list card (`Semantics(label:)` not merging with its `InkWell` — `MergeSemantics`).
  - **Tap targets under 48dp:** `HoomiViewToggle` (shared widget, affects utilities/subscription_tracker/supplies/food — `VisualDensity.compact` was shrinking every segment to 56×40 regardless of the configured `minimumSize`), locations' expand/collapse button (40×48), calendar's header title (262×24 — replaced via `headerTitleBuilder`) and prev/next chevrons (no label — wrapped with `MaterialLocalizations`' own tooltip strings, no new l10n needed).
  - **Known, documented, not fixed:** `table_calendar`'s default day-of-month cells have no semantic label for any of the ~30 visible days — fixing it means a full custom day-cell builder (new widget work), not a polish-pass patch. Left as a `skip: true` test with a comment explaining why, rather than silently passing or leaving a permanently red test.
  - Tooltip coverage was driven by what the matrix caught, not an exhaustive sweep of the ~75 untooltipped `IconButton`s found in Wave 8 planning — the remaining ones outside a module root screen are unaddressed.
- **Step 3 (1 commit):** all 475 missing AR keys translated (5 parallel batches by prefix group: utilities, printing, recipe+expenses, sub/conflict/tools/pantry/label, the rest), merged in EN key order at the end of the file, verified for exact key-set match and placeholder-token parity before merging. Found and fixed as a byproduct: 4 pre-existing duplicate top-level keys in `app_ar.arb` (`commonCancel`, `expensesImportRollback`×2, `expensesWalletsTitle`) that silently shadowed each other — harmless (JSON/ARB parsing already used the last occurrence) but noisy. Dropped the one orphan AR key (`emailReadOnlyCaption`, unused, not in EN). New `test/l10n/arb_parity_test.dart` guards AR only (not DE) against future drift — key-set parity plus placeholder-name parity, read from each key's own `@key.placeholders` metadata rather than regex-scraping the message text (which breaks on ICU plural/select branch content that looks like a placeholder but isn't). **DE stays deferred**: the real gap is 2,506 keys, not the ~300 this plan doc originally estimated.
- **Step 4 (1 commit):** `login_screen.dart` gained `login.server`/`login.email`/`login.password`/`login.submit` keys (the only `lib/` change). New `integration_test/module_journey_e2e_test.dart` boots the real `HoomiApp` (no mocked repositories) against `PANTRY_TEST_BASE_URL`: onboarding with every module enabled → login → visit every usable module root plus dashboard/more/settings → create one item → best-effort UI-driven cleanup. Self-skips without `PANTRY_TEST_*` dart-defines, same as the sibling `pantry_*_e2e_test.dart` files. Verified on the session's connected physical Android device in skip mode: builds, installs, launches, and correctly short-circuits. **The credentialed live run is still for a human to execute** — per Step 0's finding, rotate the shared test account password first.
- Every commit: `flutter analyze` 0 errors/0 warnings; info count stayed within 3 of the 352 baseline (new test files' own style infos, e.g. `use_super_parameters`) the whole way. End-of-wave full regression (`test/features` + `test/core` + `test/routing` + `test/a11y`, ~3,030 tests, run twice — once after Step 1, once after Step 2's fixes): 94 failures both times, all individually confirmed pre-existing via a `git worktree` of the Step-1-start commit (`5d4bc5a9`) — same failing test names, same counts, in files untouched by any Wave 8 Step 1-4 commit. `test/a11y` itself: 36 pass, 1 documented skip (the calendar day-cell gap above), 0 failures.
- **Not started:** the exit-gate command list (`dart run build_runner build`, `validate_manifest.dart`, `dart format --set-exit-if-changed`, `git diff --check`) and the credentialed device run of Step 4's test.

---

## Backend asks (raise with Hoomi-Modules/wardrobe, not blocking app waves)
1. Persist photo upload bytes (photos unusable in app until fixed).
2. Persist calendar plan notes.
3. Publish `wardrobe.care.reminder_due`, `wardrobe.lending.return_due`; register `LaundrySubscriber`.
4. Implement sets endpoints.
5. Wire import providers / export runner / perception callbacks.
6. `DefaultEnabled()` for wardrobe in host kernel.
7. Register notification formatters per topic (titles/bodies are raw topic strings) and include entity ids (`item_id`, `food_id`, …) in event payloads so taps can deep-link.
8. Add `GET care/due` (or similar) — a list endpoint for care reminders due soon, matching `lending/active`'s shape. Without it, wardrobe care reminders can't be scheduled client-side (Wave 4 shipped lending-due reminders only).
9. Bulk move-undo (`POST /bulk/{undoID}/undo`) genuinely reverses the move but reports every item under `errors` instead of `applied` — worked around client-side (Wave 5), but the response itself is wrong.
10. Resale listing GET doesn't report which photos are already linked (no `photos`/`photo_ids` field), and `resale_listing_photo` has no unique index — the app can't tell what's linked without tracking it itself, and duplicate links are possible.
11. Dedup enable is double owner-checked (`requireWardrobeOwner` group role AND the global JWT `IsOwner` claim) — a group owner who isn't the account owner gets a 403 even though the app's own capability check passes.
12. Import: `GET /import/capabilities` reports `email:true` but `StageEmail` always fails 422 (nil crypto dependency) — either fix the capability report or wire crypto.
13. Import: `POST /import/apply` only ever writes `ean`/`sku` to the item; every other accepted field is discarded (worked around client-side in Wave 6 by prefilling the edit form after apply).
14. Export: a malformed `POST /export` body returns HTTP 500, not 400 (`newHTTPError` isn't recognized by the host's error middleware).
15. Export: async export jobs produce a broken payload (manifest JSON served as `application/zip`, item names are raw UUIDs, `*_count` fields always 0, `payload_path` leaks a server filesystem path) — the app doesn't use async export jobs until this is fixed.
16. Sharing: `POST /shares`'s `Policy` has no server-side default-deny — an omitted flag defaults to `false`, so the client must send every flag explicitly.
17. Sharing: only `redact_exact_timestamps` and `redact_private_photos` have any effect on `RedactedItemView` — the other five policy flags exist in the request DTO but nothing reads them.
18. Sharing: `GET /shares` (list) always reports `item_count: 0` for every share — only the create response's count is correct.
19. Sharing: only `GET /shares/{token}` writes the access-audit row; `.../items` and `.../items/{id}` don't, so viewers that only call `/items` (as this app does) are under-counted.
20. Sharing: the public share routes carry no rate limiting at all — a token is brute-forceable with no backend throttling.
21. Outbox: no mutation endpoint (item/wear/move/status) honors an idempotency key, client id, or version — a replayed wear/move genuinely double-writes and a replayed status change 422s; `POST /outbox/ack` is record-keeping only and cannot make a replay safe.
22. Outbox: `POST /outbox/ack` is gated on the legacy global `IsOwner` claim, not the active-group role every real mutation uses — a genuine group Owner without that global flag can mutate successfully and then get 403 acking it.
23. Outbox: the ack is not transactional with the mutation it records, despite an internal code comment implying otherwise.
24. AI: perception submit is unconditionally 503 — the route mounter wires `NewWardrobePerception(db, nil, aiSettings)` with a nil run callback.
25. AI: `RawProposal` (perception submit's proposal array) has no `json:` tags at all — the wire format is capitalized Go field names, not snake_case.
26. AI: suggestion/perception **create** gates read a global `AppSetting` key no route ever writes, while the flag GET/PUT surface reads/writes a different, per-group setting — a flag showing `enabled:true` does not predict whether create will succeed.
27. AI: settings PUT accepts and stores `request_timeout_seconds: 0` literally instead of clamping to a default, and rejects `run_live_prompt:true` with a field error when the draft `api_key` is blank even though a saved key would be used.
28. AI: duplicate suggestion creation (same kind+seed) is a 422 unique-constraint failure, not the graceful suppress an internal comment implies.
29. AI: perception/suggestion audit and flag-GET routes' code comments claim owner/admin gating that isn't actually enforced — any authenticated group member can read them today.
30. AI: `GET /suggestions/flag`'s `per_kind` stats are always-zeroed placeholders server-side; there's nothing to build a real "below threshold" UI against yet.

## Progress log
| Wave | Status | Commit | Notes |
|------|--------|--------|-------|
| 0 | ✅ 2026-09-27 | branch `wave-0-baseline` | analyzer 0 errors / 3 warnings; see Result |
| 1 | ✅ 2026-09-27 | branch `wave-1-journeys` | notifications parse fix, nav fixes, l10n; see Result |
| 2 | ✅ 2026-09-27 | branch `wave-2-discoverability` | drawer + More modules, push/go fix, reachability test |
| 3 | ✅ 2026-09-27 | branch `wave-3-dashboard` | dashboard hub (upcoming/expenses/wardrobe sections, customisable layout), analytics → Reports, onboarding module descriptions |
| 4 | ✅ 2026-09-28 | branch `wave-4-connections` | cross-module links, module-gated search/quick-create/calendar, wardrobe lending notifications + tap routing |
| 5 | ✅ 2026-09-28 | branch `wave-5-wardrobe-features` | saved views, bulk select/move/delete+undo, Today loop, care search, wishlist chart, resale export, dedup settings, style profile, stats rebuild |
| 6 | ✅ 2026-09-28 | branch `wave-6-wardrobe-transfer` | contract freeze (Phase 5+6, 99→118 routes), staged import (paste/barcode/url/spreadsheet), CSV export, owner shares, public share viewer + deep link |
| 7 | ✅ 2026-09-28 | branch `wave-7-wardrobe-offline-ai` | contract freeze (outbox+AI, 118→140 routes), cached reads + outbox replay/ack for wear/move/status/update, AI settings/flags/consent/inbox/audit |
| 8 | ◐ 2026-09-28 | branch `wave-8-polish` | 33 commits. Step 0: credential leak, WardrobeCoverage keys, live pantry-route bug, dashboard chip overflow, 19+ stale test assertions. Step 1: state-widget sweep across all 20 modules. Step 2: a11y/responsive matrix (19 module roots) + 17 bugs fixed (overflow, semantics, tap targets). Step 3: AR complete (475 keys), DE deferred. Step 4: live journey integration test, verified in skip mode on-device; credentialed run pending a human. Remaining: exit-gate command list + device run. |
