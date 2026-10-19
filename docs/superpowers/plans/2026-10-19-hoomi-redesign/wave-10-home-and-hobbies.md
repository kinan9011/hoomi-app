# Wave 10 — Maintenance, Calendar, Wardrobe, 3D Printing Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking. Read `00-overview.md` first.

**Goal:** Rebuild maintenance (grouped by urgency, task detail with steps), calendar (module-coloured month grid + day list), wardrobe (Clothes/Outfits, today's outfit, clothing and outfit details) and 3D printing (spool rings, printers, spool detail with weighing) in the design, keeping all 24 wardrobe and 13 printing screens and every maintenance/calendar function.

**Architecture:** UI rewrite of `lib/features/{maintenance,calendar,wardrobe,printing}/ui/**`. Data layers unchanged (`CalendarRepository` unified, maintenance PATCH complete/snooze, wardrobe WS reload helper, printing spool event listener).

**Tech Stack:** Wave 2 primitives, `table_calendar` replaced by a custom 7-column grid only if simpler than theming it (decide in Task 10.2 Step 3 — prefer theming `table_calendar` via `calendarBuilders`).

**Spec:** `hoomi-screens3.jsx:1-84` (Maintenance, Calendar), `:232-268` (Wardrobe), `:286-317` (Printing), `hoomi-details1.jsx:17-24, 275-302` (task shape, TaskDetail), `hoomi-details2.jsx:10-49, 127-186` (SpoolDetail, ClothDetail, OutfitDetail), `DESIGN_HANDOFF.md:894-932` (maintenance, calendar), `:1783-1985` (wardrobe, printing).

## Global Constraints

See `00-overview.md` (incl. keep-list rule). Wave-specific:
- Due wording (`hoomi-screens3.jsx:9`): "N days late" / "Today" / "Tomorrow" / "In N days"; groups Late (danger, error), This week ≤ 7 (warn, schedule), Later (ok, event).
- Calendar dot colour = source module hue `oklch(0.65 0.16 hue)` (maintenance 45, subscriptions 285, wardrobe 335, food 135, utilities 88, expenses 155, recipes 60) — fixes the handoff's "dots without legend" by adding a legend row of module chips that also act as filters.
- Design-only — verify (D8): task "How to do it" steps (only if maintenance entries have a steps/description field — render description as `HSteps` when it's a numbered/multiline list, else plain text), "Takes about", spool "Dry it"/"Load into printer" (only if API has these), clothing "Wash"/"Give away"/cost per wear, outfit "Pack for a trip" (→ existing trips), "Plan it for a day" (→ existing wardrobe calendar plan).

## Review Focus

1. Maintenance "Done" on a recurring task: next occurrence appears in the right group immediately (existing PATCH response), Undo toast kept.
2. Calendar month with 30+ events on one day: cell shows 3 dots + "+N", day list scrolls.
3. Wardrobe with 500 items and photos: grid uses `BackdropGroup`, thumbnails via cached images, no jank.
4. Spool weigh input below empty spool weight → validation, no negative remaining.
5. Wardrobe public share (`/shared/wardrobe/:token`) unauthenticated → still renders without shell chrome.

---

### Task 10.1: Maintenance + task detail

**Files:**
- Modify: `lib/features/maintenance/ui/maintenance_screen.dart` + widgets (entry card, form sheet, snooze sheet, item picker)
- Create: `lib/features/maintenance/ui/maintenance_task_detail_screen.dart` + manifest route `maintenanceDetail` `/maintenance/:id` (parent `maintenance`, own chrome)
- Test: `test/features/maintenance/maintenance_redesign_test.dart`

List (`hoomi-screens3.jsx:5-34`): `BigTitle("Maintenance","{n} things to do this week")` → `HSeg(Scheduled | Completed)` (existing tabs) + search + filter chips (All/Overdue/This week/This month, existing server filters) → Scheduled grouped Late / This week / Later; rows: thumb (item photo or hue 45 icon), task name, pill + "{item} · Every N days", trailing tonal "Done" (→ complete + Undo toast "Done. Next one in …") → tap → task detail (instead of edit sheet) → `HFab("Add reminder")` → existing item-picker → form sheet. Completed tab: rows with ok pill "Completed {date}".
Detail (`hoomi-details1.jsx:275-302`): `HeroBox(45, icon / item photo)`, `HeroTitle(name, "{item} · Every N days")`, due `HBanner` ("Last done …"), glass "Next week" (snooze 1 week; long-press/overflow → full snooze sheet) + primary "Mark as done"; "How to do it" (verify), Details `HFacts` (Repeats, Cost, For item → opens item, Reminder), "Done before" history (completed entries of same series if available). Overflow: Edit (form sheet), Delete.

- [ ] **Step 0:** keep-list `DESIGN_HANDOFF.md:894-910`.
- [ ] **Step 1: Tests:** `groups tasks into Late, This week, Later`; `Done completes and shows undo`; `tap opens detail`; `Next week snoozes 7 days`; `Completed tab lists completed entries`.
- [ ] **Step 2–4:** FAIL → implement (manifest + build steps per Global Constraints) → PASS.

### Task 10.2: Calendar

**Files:**
- Modify: `lib/features/calendar/ui/calendar_screen.dart` + widgets (`CalendarMonthGrid`, `CalendarEventCard`, filter bar)
- Test: `test/features/calendar/calendar_redesign_test.dart`

Layout (`hoomi-screens3.jsx:43-84`): `BigTitle("Calendar","Everything that's due, from every app")` → legend/filter chips (All + one `HChip` per usable source with a hue dot) → `GlassCard` month: prev/next `HIconButton(40)` + "October 2026" 17/800, weekday header 12.5/700 inkMuted, day buttons 46 h (desk 64), selected = accent fill, today = accent ring, ≤ 3 hue dots + "+N" → day list `SecTitle("Today"/"Tomorrow"/date)` + `GlassList` rows (`ModIcon.module(42)`, title, "Late" danger or module short name, chevron → existing targets). Desktop: 1.5fr/1fr two columns. Keep: list (agenda) view toggle in top bar, "Go to today" (always present, disabled when on today), swipe months, ±10-year range, month error banner.

- [ ] **Step 0:** keep-list `DESIGN_HANDOFF.md:914-932`.
- [ ] **Step 1: Tests:** `day cell shows dots in module hues`; `+N shown beyond 3 events`; `filter chip hides other sources`; `tapping maintenance event opens item`; `agenda toggle shows grouped list`; `desktop two columns`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 10.3: Wardrobe home, clothing detail, outfit detail

**Files:**
- Modify: `lib/features/wardrobe/ui/wardrobe_home_screen.dart`, `ui/items/wardrobe_item_detail_screen.dart`, `ui/looks/wardrobe_look_detail_screen.dart`, `wardrobe_today_screen.dart`
- Test: `test/features/wardrobe/wardrobe_redesign_test.dart`

Home (`hoomi-screens3.jsx:232-268`): `BigTitle("Wardrobe","{n} pieces · {m} outfits")` → `HSeg(Clothes | Outfits)` → Clothes: "Today's outfit" card (3 tiles from existing today suggestion, glass "Another idea" (re-suggest), primary "Wear this" (log wear)) → category chips (existing categories) → 3/6-col tiles (photo or colour swatch gradient from item colour, name, "Worn N×") → `HFab("Add clothing")`. Outfits: rows with 3 mini tiles, name, last worn. Top-bar overflow: Today, Lending, Trips, Wishlist, AI stylist, Import from URL, Shares, Rules, Reports, Calendar, Care search (all existing routes).
Clothing detail (`hoomi-details2.jsx:132-157`): tall photo hero (260) with Add photo, `HeroTitle(name, "{brand} · Size {s}", chips category + clean state)`, primary "I'm wearing this today", `HActions` (Outfit, Lend, Wash, Give away — verify each), `HFacts` (Worn, Last worn, Bought, Cost per wear — verify), "In these outfits" list. Outfit detail (`:159-186`): 3 big tiles → `HeroTitle` → "Wear this today" → "Plan it for a day" next-7-day chips (existing calendar plan) → Worn history → glass "Pack for a trip" (existing trips).

- [ ] **Step 0:** keep-list `DESIGN_HANDOFF.md:1783-1905`.
- [ ] **Step 1: Tests:** `Wear this logs wear and toasts`; `category chip filters grid`; `Outfits segment lists looks`; `overflow reaches all wardrobe sub-screens`; `plan chip schedules outfit`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 10.4: Remaining wardrobe screens

**Files:** the other 20 screens under `lib/features/wardrobe/ui/**` (`wardrobe_import`, `wardrobe_public_share`, `wardrobe_shares`, `ai/*` (3), `wardrobe_reports`, `wishlist/*` (3), `wardrobe_lending`, `items/wardrobe_item_form`, `wardrobe_care_search`, `looks/*` (form, list), `wardrobe_rules`, `trips/*` (3), `calendar/wardrobe_calendar`)
**Test:** `test/features/wardrobe/wardrobe_screens_smoke_test.dart`

- [ ] **Step 0:** keep-list per screen from handoff wardrobe section.
- [ ] **Step 1:** Smoke test pumping every wardrobe route factory with mocked providers (table over manifest ids with module `wardrobe`) → no exceptions, top bar present, back works.
- [ ] **Step 2:** Restyle with List/Detail/Form/Hub patterns; public share uses `GlassBackground` without shell.
- [ ] **Step 3:** PASS.

### Task 10.5: 3D printing

**Files:**
- Modify: `lib/features/printing/ui/printing_dashboard_screen.dart` (root), `printing_spool_detail_screen.dart`, `printing_inventory_screen.dart`, `printing_printers_list_screen.dart`, `printing_printer_detail_screen.dart`, `printing_spool_create_screen.dart`, `printing_weight_history_screen.dart`, `printing_catalog_screen.dart`, `printing_materials_screen.dart`, `printing_manufacturers_screen.dart`, `printing_label_presets_screen.dart`, `printing_settings_screen.dart`, `printing_locations_screen.dart`
- Test: `test/features/printing/printing_redesign_test.dart` (fix or keep the pre-existing failing printing tests listed in `BASELINE.md`; never delete)

Root (`hoomi-screens3.jsx:286-317`): `BigTitle("3D printing","{n} spools · {low} running low")` → 2/4-col spool cards: 76 px conic ring (remaining %, danger < 20 %) around a 58 px filament-colour disc, name, "{brand} · {g} g left", low/ok pill → "Printers" `GlassList` (status pill, current job + `HBar` progress when printing, else "Loaded: spool") → glass "Scan a spool label" → `/scan/printing` → `HFab("Add spool")`; top bar: catalog, materials, manufacturers, label presets, locations, settings.
Spool detail (`hoomi-details2.jsx:10-49`): `HRing` with colour disc + "{left} g / of {total} g left", `HeroTitle(name, "{brand} · {material} · {diameter}")`, low `HBanner` + Buy more (→ shopping when usable), `HActions` (Print label, Load (verify), Dry it (verify), Empty/archive), "Weigh the spool" card (existing weight entry; empty spool weight from spool/manufacturer data), "Print settings" `HFacts` from material, "Used for" = weight history.

- [ ] **Step 0:** keep-list `DESIGN_HANDOFF.md:1906-1985`.
- [ ] **Step 1: Tests:** `ring shows remaining fraction and danger when low`; `weigh saves remaining = input − empty weight`; `weight below empty weight shows error`; `printing job shows progress bar`; `all printing routes build` (table test).
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 10.6: Wave exit

- [ ] Wave exit checklist. Commit `feat(redesign): wave 10 — maintenance, calendar, wardrobe, 3D printing`.

**Smoke script:** Maintenance → Done on a late task → moves to Later + Undo; task detail → Next week; Calendar dots coloured per module, filter Subscriptions; Wardrobe → Wear this; outfit → plan Friday → shows in Calendar; Printing → spool → weigh 1070 g → remaining updates; scan spool label.
