# Wave 9 — Money (Expenses, Subscriptions, Utilities, Reports) Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking. Read `00-overview.md` first.

**Goal:** Rebuild the Money group in the design: a Money hub with spend hero, wallets, budgets and recent transactions, a fast expense sheet, transaction and budget details; subscriptions with monthly total and detail; utilities meters with 6-month bars, reading sheet (photo OCR kept) and meter detail; reports as summary cards — while all 28 expenses screens and every utilities/subscription/report capability stays reachable.

**Architecture:** UI rewrite of `lib/features/{expenses,subscription_tracker,utilities,reports}/ui/**`. The Money hub replaces `expenses_account_list_screen` as the `/expenses` root content; wallets list stays at `/expenses/wallets`. A "Money tools" section on the hub links every other expenses screen (they are also in the drawer tree from Wave 4).

**Tech Stack:** Wave 2 primitives (`HRing`, `HBar`, `MiniBars`), `fl_chart` for statistics, existing ML Kit OCR for readings, `HiddenAmountText` privacy mode.

**Spec:** `hoomi-screens2.jsx:113-193` (ExpensesScreen, ExpenseSheet), `hoomi-details2.jsx:188-252` (TxDetail, BudgetDetail), `hoomi-screens3.jsx:113-230` (Subscriptions, Utilities, ReadingSheet, Reports), `hoomi-details2.jsx:51-125` (MeterDetail, SubDetail), `DESIGN_HANDOFF.md:955-1217` (expenses keep-list), `:1986-2082` (utilities, subscriptions), `:936-953` (reports).

## Global Constraints

See `00-overview.md` (incl. keep-list rule). Wave-specific:
- Money formatting: existing expenses formatter + collection currency + privacy mask; never the prototype's hard-coded `€`. Negative sign `−` (U+2212) and `+` for income as in `eur(n, sign)` (`hoomi-core.jsx:119`).
- Design-only — verify before building (D8): transaction **Split** (only if the API supports split/shares), wallet "Manage" (→ existing wallets list), subscription "I cancelled this" (→ existing status/cancel field, else Delete), "Paid so far" (only if payment history exists), budget "Past months" (only if budget history endpoint exists), meter "Your contract" facts (→ existing contracts).

## Review Focus

1. Multi-currency wallets: hero "Spent this month" uses the existing statistics endpoint in the collection's base currency — don't sum mixed currencies client-side.
2. No budget configured → hero shows spent only, no bar, CTA "Set a monthly budget" → budget form.
3. Expense sheet amount input with Arabic-Indic digits and comma decimal ("١٢,٥") parses (existing parser).
4. Utilities OCR photo on a device without ML Kit (desktop/web) → hide "Take a photo of the meter".
5. Privacy mode on: every amount in the new hero/cards/widgets is masked.

---

### Task 9.1: Money hub + expense quick sheet

**Files:**
- Create: `lib/features/expenses/ui/money_hub_screen.dart`, `lib/features/expenses/ui/widgets/expense_quick_sheet.dart`
- Modify: `lib/core/routing/screen_factories.dart` (`expensesRoot` → `MoneyHubScreen`; wallets list stays at its own route — check manifest for `/expenses/wallets`, add `expensesWallets` child route if `/expenses` and `/expenses/wallets` currently share one factory)
- Modify: `lib/features/shell/widgets/quick_add_sheet.dart` (expenses entry → `showExpenseQuickSheet`)
- Test: `test/features/expenses/money_hub_test.dart`, `test/features/expenses/expense_quick_sheet_test.dart`

Hub (`hoomi-screens2.jsx:113-163`): `BigTitle("Money", "{Month yyyy}", module: expenses)` → hero card: "Spent this month" 14.5/700, amount 40/800, `HBar(spent/budget, hue 155, 12)`, "€x left"/"€x over budget" + "Budget €y · N days to go" → "Wallets" `SecTitle(action: Manage)` + 150 px wallet cards (balance danger when negative) → "Budgets" `GlassList` (icon, name, "spent of limit" or danger pill "Over by", `HBar`) → "Recent" (6 latest, `See all` → all transactions) → **"Money tools"** `GlassList` rows: Transactions, Categories, Budgets, Envelopes, Tags, Templates, Statistics, Map, Merchant clusters, Explorers, Exchange rates, Import, Format, AI assistants (MCP), Settings → existing routes → `HFab("Add expense")`.
Quick sheet (`:165-193`): "How much?" 52/800 centred amount field (`inputMode decimal`), currency symbol 40/800, "What for?" category chips (top 6 by usage from existing categories provider + "More…" → full category picker), "Paid from" `HSeg` of wallets (scrollable chips if > 3), primary "Save expense" → existing create-transaction call; "More options" ghost → full transaction form prefilled.

- [ ] **Step 0:** keep-list `DESIGN_HANDOFF.md:957-1217` (assert each listed screen is reachable from hub "Money tools" or drawer).
- [ ] **Step 1: Tests:** `hero shows spent and left from provider`; `no budget hides bar and shows CTA`; `wallet with negative balance uses danger colour`; `Money tools rows navigate to each route`; `quick sheet saves transaction with chosen category and wallet`; `privacy mode masks hero amount`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 9.2: Transaction detail, budget detail, remaining expenses screens

**Files:**
- Modify: `expenses_transaction_detail_screen.dart`, `expenses_budget_detail_screen.dart`, and (pattern restyle) the other expenses screens in `lib/features/expenses/ui/` (account list/detail/form, category list/form/reorder, transactions all, transaction form, map + picker, budget list/form, envelopes, tags, tag groups, settings, templates + form, exchange rates, statistics, format, clusters, MCP info, explorers + form + results, import)
- Test: `test/features/expenses/expenses_details_redesign_test.dart`

- **Transaction detail** (`hoomi-details2.jsx:188-216`): hero card thumb 64, payee 19/800, amount 40/800 (ok colour for income), date → `HFacts` (Category, Paid from, Added by, Budget) → Receipt (existing attachments/photo; `HPlaceholder("drop or photograph a receipt")` when none) → Note field (existing note, autosave or Save) → location map preview if geotagged (existing) → buttons Split (verify) / Delete (danger, glass confirm). Top bar Edit.
- **Budget detail** (`:218-252`): `HRing(spent/limit, 190)` with icon, spent, "of limit", name → over/left `HBanner` ("About €x a day for N days") → "Monthly limit" stepper card (±50 → existing budget update; only with edit permission) → "Spent on {name}" transactions → "Past months" (verify).
- Other screens: List/Detail/Form/Charts patterns; statistics charts use module hue 155 palette; map view keeps map widget inside `GlassCard` with glass controls.

- [ ] **Step 0:** keep-list per screen from `DESIGN_HANDOFF.md:984-1217`.
- [ ] **Step 1: Tests:** `income amount uses ok colour with plus sign`; `delete asks confirmation then pops`; `budget ring over limit uses danger`; `limit stepper updates budget`; `all expenses routes build without exceptions` (pump each factory with mocked providers — table test over route ids starting with `expenses`).
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 9.3: Subscriptions

**Files:**
- Modify: `lib/features/subscription_tracker/ui/subscription_tracker_list_screen.dart` (root content; dashboard screen content merged as hero), `subscription_tracker_detail_screen.dart`, `_create_screen.dart`, `_budgets_screen.dart`, `_calendar_screen.dart`, `_expenses_screen.dart`, `_import_screen.dart`, `_dashboard_screen.dart`
- Test: `test/features/subscription_tracker/subscriptions_redesign_test.dart`

List (`hoomi-screens3.jsx:123-146`): `BigTitle("Subscriptions","{n} regular payments")` → hero "You pay about €x a month" (yearly ÷ 12 normalisation as design) + "That's about €y a year." → "Renewing soon" (next payment ≤ 7 days, warn pill with date) → "All subscriptions" rows (thumb hue 285, name, "Next: date", trailing price + "a month/year") → `HFab("Add subscription")`; top bar: calendar, budgets, import, expenses links.
Detail (`hoomi-details2.jsx:92-125`): hero (thumb 72, name, price 36/800, "every {cycle}") → next payment `HBanner` → `HFacts` (A year that is, Paid from, Started, Paid so far *verify*) → Reminder `HToggle` "Remind me N days before" (existing reminder setting) → Payments history (existing linked expenses) → danger "I cancelled this" (verify) / Delete.

- [ ] **Step 0:** keep-list `DESIGN_HANDOFF.md:2037-2082`.
- [ ] **Step 1: Tests:** `monthly total normalises yearly prices`; `renewing soon section lists ≤ 7 days`; `reminder toggle persists`; `calendar link opens subscription calendar`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 9.4: Utilities

**Files:**
- Modify: `lib/features/utilities/ui/utilities_dashboard_screen.dart`, `utilities_meter_detail_screen.dart`, `utilities_reading_history_screen.dart`, `utilities_stats_screen.dart`, `utilities_meter_form_screen.dart`, `utilities_contract_form_screen.dart`, `utilities_contract_list_screen.dart`, `utilities_device_list_screen.dart`; reading entry sheet (find via `graphify query "meter reading form sheet OCR"`)
- Test: `test/features/utilities/utilities_redesign_test.dart`

Dashboard (`hoomi-screens3.jsx:154-186`): 1/3-col meter cards (thumb in meter hue: electricity 88, water 220, gas 30, other = module hue; name; tonal "+ Reading" → reading sheet) → usage this period 28/800 + unit, "About €x so far · N% less/more than {prev month}" (ok/warn) → `MiniBars` last 6 months. Top bar: stats, contracts, devices, add meter.
Reading sheet (`:188-201`): meter `HSeg` (≤ 4 meters, else chips), glass "Take a photo of the meter" (existing OCR flow, fills field + toast "Found {n} in the photo"), "Or type the number" `HField(number, speed)`, date (existing), primary "Save reading".
Meter detail (`hoomi-details2.jsx:51-90`): hero card (used this period 36/800, cost, change pill) + "Add a reading" → "Last 6 months" `MiniBars(showValues, 180 h)` → Readings `HHistory` (value, date · source "photo by"/"typed by", Photo pill) → "Your contract" `HFacts` from existing contract → link to stats.

- [ ] **Step 0:** keep-list `DESIGN_HANDOFF.md:1986-2036`.
- [ ] **Step 1: Tests:** `meter card shows change vs previous month`; `reading sheet OCR button hidden when OCR unavailable`; `saving reading calls repository`; `meter detail lists readings newest first`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 9.5: Reports

**Files:**
- Modify: `lib/features/reports/ui/reports_screen.dart` + report card widgets
- Test: `test/features/reports/reports_redesign_test.dart`

Layout (`hoomi-screens3.jsx:203-230`) with `HSeg(Summary | Export)` to fix the handoff's "stacked unrelated tasks": **Summary** = 1/2-col cards: "What your things are worth" (value by location as horizontal bars in room hues, from existing value-by-location analytics), "Spending this month" (budgets, only when expenses usable), "Warranties ending soon" (existing upcoming warranties → item rows), "Total value over time" line chart, "Value by category" donut, "Most expensive items", "Lent items", "Maintenance costs" (all existing insight cards restyled). **Export** = "Print or share" cards: Bill of materials (CSV), Insurance report (PDF + filters), Label sheet (PDF + page setup) — existing forms restyled, primary buttons, cached-copy notice as `HBanner(info)`.

- [ ] **Step 0:** keep-list `DESIGN_HANDOFF.md:938-953`.
- [ ] **Step 1: Tests:** `summary shows worth by room bars`; `spending card hidden without expenses module`; `export tab generates CSV via repository`; `label sheet validation messages kept`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 9.6: Wave exit

- [ ] Wave exit checklist. Commit `feat(redesign): wave 9 — money`.

**Smoke script:** Money hub hero matches statistics screen total; quick add expense from Home `+` → appears in Recent; open budget → raise limit; Money tools → Envelopes, Explorers open; Subscriptions monthly total; Utilities → Reading → photo OCR (phone) → saved → bars update; Reports → Export → label sheet PDF shares.
