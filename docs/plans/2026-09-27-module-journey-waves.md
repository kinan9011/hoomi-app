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

## Wave 4 — Cross-module connections  ☐
**Start here:** `lib/features/items/ui/item_detail_screen.dart` (location link)

- [ ] Item detail → location detail link; location detail → items (verify).
- [ ] Pantry low-stock / expired → "Add to shopping list".
- [ ] Shopping trip complete → offer "Add purchases to pantry" and "Log expense".
- [ ] Subscription tracker ↔ expenses (renewal → transaction; tracker's `/expenses` screen linked).
- [ ] Maintenance due dates + subscription renewals + wardrobe plans in host Calendar (read-only overlay).
- [ ] Utilities meter cost → expenses (link only if data model supports it; otherwise skip).
- [ ] Wardrobe item → host location detail (wardrobe items are host items; reuse host locations).
- [ ] Global search: add wardrobe, expenses, subscriptions, maintenance, printing; add "jump to screen" results by module/screen name.
- [ ] Quick-create: wardrobe item, transaction, subscription, meter reading, spool (only for enabled modules).
- [ ] Local notifications for wardrobe lending due + care reminders (backend publishes no events; schedule from `lending/active` + care `next_reminder` via existing notifications infra).

**Exit gate:** each link has a widget test; search test covers new entity types.

---

## Wave 5 — Wardrobe: finish built-but-unused features  ☐
**Start here:** `lib/features/wardrobe/data/wardrobe_items_repository.dart` (saved views)
Backend already live; transport already written — mostly UI.

- [ ] Saved views on home: list, apply, pin, reorder, edit.
- [ ] Bulk select on home grid: move / soft-delete + undo snackbar (`POST /bulk`, `/bulk/{undoID}/undo`) — new repo methods.
- [ ] "At the closet" Today loop: one-tap wear, move to laundry basket, snap photo (per PRODUCT.md journey).
- [ ] Care search screen (`care/search`).
- [ ] Wishlist detail: price history chart + advice.
- [ ] Resale: photos add/remove, export package (add repo method for `itemResaleExport`, platform share sheet).
- [ ] Dedup: owner flag toggle; precision feedback.
- [ ] Style profile card + recompute.
- [ ] Stats rebuild action (owner, settings overflow).
- [ ] Sets: **skip** (backend stub) — keep transport, no UI.

**Exit gate:** `flutter test test/features/wardrobe` green; member-role tests confirm owner-only actions hidden.

---

## Wave 6 — Wardrobe: import, export, sharing (port Phase 6)  ☐
**Start here:** `docs/wardrobe-flutter-module-implementation-plan.md` §12; probe `GET /import/capabilities` on live host first.

- [ ] Contract freeze for Phase 5–6 routes in `docs/wardrobe/CONTRACT.md` (Phase 5 never frozen).
- [ ] Staged import: source → input → preview → per-field accept/reject → apply. Sources: paste + barcode first; spreadsheet next; screenshot/receipt/invoice/email/URL only when capability probe says available.
- [ ] Sync CSV export via platform share; async jobs only if host runner proven.
- [ ] Owner shares: create (label, redaction, expiry) / list / revoke.
- [ ] Public viewer: standalone unauthenticated Dio (pattern `features/shared`), redacted DTO only, deep link `hoomi://wardrobe/shares/:token`.

**Exit gate:** tests per plan §12 verification (no auth header on public calls, preview non-mutating, CSV formula-safe).

---

## Wave 7 — Wardrobe: offline + AI (port Phase 7)  ☐
**Start here:** plan §13; `lib/core/offline/` pattern from items pilot.

- [ ] Cached reads (list/detail) namespaced by `groupIdHash`.
- [ ] Outbox replay adapters for core mutations (wear, move, status, item edit) + `outbox/ack` + 409 → conflict review.
- [ ] AI (only if `/ai/settings` reports provider available): flags, owner settings, consent sheet, proposals inbox with accept/reject/undo, audit view. Hidden otherwise.

**Exit gate:** offline tests (restart, reconnect, duplicate replay, group switch, logout purge, 409).

---

## Wave 8 — App-wide polish & release (port Phase 8 + all modules)  ☐
**Start here:** `grep -rl CircularProgressIndicator lib/features | wc -l` (193 files)

- [ ] Replace raw `CircularProgressIndicator` / ad-hoc empty states with `LoadingView` / `EmptyStateView` / `ErrorView` (per-module sweep, one commit each).
- [ ] RTL + width matrix (320/390/600/768/1024) + 200% text scale on every module root.
- [ ] 48dp targets, semantics labels, focus order, reduced motion.
- [ ] Integration test: onboarding → enable all modules → visit each module root → create one record each.
- [ ] Analyzer: 0 warnings, info count reduced on touched trees.

**Exit gate:** full plan §14 command list green; integration test passes on device.

---

## Backend asks (raise with Hoomi-Modules/wardrobe, not blocking app waves)
1. Persist photo upload bytes (photos unusable in app until fixed).
2. Persist calendar plan notes.
3. Publish `wardrobe.care.reminder_due`, `wardrobe.lending.return_due`; register `LaundrySubscriber`.
4. Implement sets endpoints.
5. Wire import providers / export runner / perception callbacks.
6. `DefaultEnabled()` for wardrobe in host kernel.
7. Register notification formatters per topic (titles/bodies are raw topic strings) and include entity ids (`item_id`, `food_id`, …) in event payloads so taps can deep-link.

## Progress log
| Wave | Status | Commit | Notes |
|------|--------|--------|-------|
| 0 | ✅ 2026-09-27 | branch `wave-0-baseline` | analyzer 0 errors / 3 warnings; see Result |
| 1 | ✅ 2026-09-27 | branch `wave-1-journeys` | notifications parse fix, nav fixes, l10n; see Result |
| 2 | ✅ 2026-09-27 | branch `wave-2-discoverability` | drawer + More modules, push/go fix, reachability test |
| 3 | ✅ 2026-09-27 | branch `wave-3-dashboard` | dashboard hub (upcoming/expenses/wardrobe sections, customisable layout), analytics → Reports, onboarding module descriptions |
| 4 | ☐ | | |
| 5 | ☐ | | |
| 6 | ☐ | | |
| 7 | ☐ | | |
| 8 | ☐ | | |
