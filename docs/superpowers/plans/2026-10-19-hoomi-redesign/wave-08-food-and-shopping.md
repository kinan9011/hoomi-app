# Wave 8 — Food & Shopping (Pantry, Supplies, Shopping, Recipes, Cook Mode) Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking. Read `00-overview.md` first.

**Goal:** Rebuild the Food & shopping group in the design (Pantry with Food/Supplies tabs, food detail, shopping lists + list + trip, recipes, recipe detail, new cook mode) keeping batches, categories, audits, barcode, stores, analytics, templates, meal plans and recipe editing.

**Architecture:** UI rewrite of `lib/features/{food,supplies,shopping,recipes}/ui/**`. One new route: cook mode (`/recipes/:id/cook`, child of `recipesRoot`, `show_drawer: false`, `show_back_button: false`). Data layers unchanged. Quantities follow the existing int/cents contracts (memory: food uses int quantities and cents prices).

**Tech Stack:** Wave 2 primitives, existing food/supplies/shopping/recipes providers, `wakelock_plus` (already installed) for cook mode.

**Spec:** `hoomi-screens2.jsx:1-111` (PantryScreen, ShoppingScreen), `hoomi-details1.jsx:1-37` (list/recipe data shapes), `:134-273` (FoodDetail, ShoppingHome, RecipeDetail, CookMode), `hoomi-screens3.jsx:86-111` (RecipesScreen), `hoomi-home.jsx:308-338` (QuickFormSheet food/shop), `DESIGN_HANDOFF.md:1218-1780` (keep-list).

## Global Constraints

See `00-overview.md` (incl. the keep-list rule). Wave-specific:
- Expiry wording (`hoomi-screens2.jsx:5`, `hoomi-details1.jsx:132`): Expired / Today / Tomorrow / N days (≤ 14) / N weeks (< 60) / N months; tone danger < 0, warn ≤ 3, ok otherwise. Implement once: `String expiryLabel(int days, AppLocalizations l10n)` + `HTone expiryTone(int days)` in `lib/features/food/ui/expiry_format.dart`.
- "Used up → added to shopping" (design `step` at `hoomi-screens2.jsx:7-14`): only if the existing app already offers auto-add-to-shopping on depletion; otherwise decrement to 0 and show toast with an "Add to shopping" action (no silent cross-module write).

## Review Focus

1. Food with multiple batches: "How much is left" stepper decrements the oldest-expiring batch (existing semantics) — verify against `food_batches` behaviour, don't invent.
2. Shopping list shared editing over WebSocket: checking an item while another device adds one must not drop either (existing sync).
3. Recipe servings scaling with non-numeric quantities ("1 handful") — show "×1.5" suffix like design, never NaN.
4. Cook mode: screen stays awake; leaving and returning keeps the step; timers from step text ("10 minutes") parse in EN/DE/AR digits.
5. Supplies stock bar when `full` (target) is 0 or missing → no division by zero, show count only.

---

### Task 8.1: Pantry (Food tab) + supplies tab

**Files:**
- Modify: `lib/features/food/ui/food_dashboard_screen.dart` (becomes `PantryScreen` with `HSeg(Food | Supplies)`), `food_items_list_screen.dart`, `food_by_location_screen.dart`, `food_categories_screen.dart`, `food_audit_screen.dart`, `food_batches_screen.dart`; `lib/features/supplies/ui/supplies_list_screen.dart`, `supplies_categories_screen.dart`
- Create: `lib/features/food/ui/expiry_format.dart`
- Test: `test/features/food/pantry_redesign_test.dart`, `test/features/food/expiry_format_test.dart`

Food tab (`hoomi-screens2.jsx:21-52`): `BigTitle("Pantry", "{n} foods at home", module: food)` → seg → "Use these soon" horizontal 138 px cards (thumb, name, expiry pill) for days ≤ 6 → sections per storage location (existing grouping: fridge/freezer/cupboard or user locations) with rows: thumb, name, coloured "Good for …"/"Expired" sub, trailing −/qty+unit/+ `HIconButton(38)` (semantic "Use one {name}" / "Add one {name}") → `HFab("Add food")` → `/pantry/food/new`. Toolbar `HIconButton`s: search, filter (categories), audit, by-location view, barcode scan → existing screens.
Supplies tab (`:53-62`): rows with `HBar` (have/target; danger < 30 %), "Running low · N left", tonal "Buy" → existing add-to-shopping; `HFab("Add supply")`.
`/pantry/supplies` route opens the same screen with the Supplies segment selected (design `supplies: () => <PantryScreen tab0="sup" />`).

- [ ] **Step 0:** keep-list from `DESIGN_HANDOFF.md:1220-1507`.
- [ ] **Step 1: Tests:** `expiryLabel` table (−1 Expired, 0 Today, 1 Tomorrow, 6 "6 days", 40 "6 weeks", 120 "4 months"); `use-soon carousel lists ≤ 6 days sorted`; `minus button decrements quantity`; `supplies route opens supplies segment`; `low supply shows Buy`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 8.2: Food & supply detail, create forms

**Files:**
- Modify: `food_item_detail_screen.dart`, `food_item_create_screen.dart`, `lib/features/supplies/ui/supply_item_detail_screen.dart`, `supply_item_create_screen.dart`, `food_barcode_scan_screen.dart` (overlay already from Wave 6)
- Test: `test/features/food/food_detail_redesign_test.dart`

Food detail (`hoomi-details1.jsx:134-173`): hero `HeroBox(135, photo)` + `HeroTitle(name, "{storage} · {qty unit}")` + expiry `HBanner` when ≤ 3 days (Freeze it → move to freezer location if one exists, else hidden; Throw away) + `HActions` Used it / Buy more / Move / Throw away → "How much is left" stepper card → Details `HFacts` (Best before, Kept in, Bought, Running low at) → **Packs** = existing batches list → **Cook it** = recipes using this food (existing recipe-ingredient match; section hidden if none). Overflow: Edit, Audit history, Delete. Supply detail: same pattern with stock bar hero. Create forms: Form pattern (name, storage chips, expiry date, qty stepper, unit, category, barcode, price in cents, notes…).

- [ ] **Step 0:** keep-list (food detail + create sections of handoff).
- [ ] **Step 1: Tests:** `expired food shows danger banner with Throw away`; `Buy more adds to shopping and toasts`; `packs list shows batches`; `Cook it hidden when no recipe uses the food`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 8.3: Shopping home, list, trip, stores, analytics, templates

**Files:**
- Modify: `lib/features/shopping/ui/shopping_lists_screen.dart` (ShoppingHome), `shopping_list_detail_screen.dart`, `shopping_trip_screen.dart`, `shopping_stores_screen.dart`, `shopping_store_detail_screen.dart`, `shopping_analytics_screen.dart`, `shopping_templates_screen.dart`
- Test: `test/features/shopping/shopping_redesign_test.dart`

- **Home** (`hoomi-details1.jsx:175-210`): `BigTitle("Shopping","Your lists")` → 1/3-col list cards (thumb hue 25, name, "{sharing} · {schedule}", "{n} to buy", "{done} of {total} in the cart", `HBar`) → "You often buy" chips (only if `shopping_analytics` exposes frequent items; else omit) → "Running out at home" rows from pantry low/expiring + tonal Add (only when food module usable) → `HFab("New list")`; top-bar icons: Stores, Analytics, Templates.
- **List** (`hoomi-screens2.jsx:69-111`): back + share (`person_add` → existing share/members flow); `BigTitle(list name, "who · when")`; progress card; add row `HField("Add to the list")` + Add; groups by aisle/category (existing grouping field); `Check` rows (30 px rounded check, strike-through when done, qty); "In the cart (n)" with Hide/Show; glass "Finish shopping trip" → existing trip completion. Keep: item edit sheet, quantities/units enum, store assignment, prices, reorder, trip mode entry (`shopping_trip_screen` restyled with the same Check rows).
- Stores / store detail / analytics / templates: List / Detail / Charts patterns.

- [ ] **Step 0:** keep-list `DESIGN_HANDOFF.md:1508-1660`.
- [ ] **Step 1: Tests:** `list card shows progress`; `adding item via field appends to todo`; `checking moves item to In the cart`; `Finish shopping trip calls trip completion`; `Running out section hidden when food module off`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 8.4: Recipes, recipe detail, cook mode

**Files:**
- Modify: `lib/features/recipes/ui/recipes_screen.dart`, `recipe_detail_screen.dart`, `recipe_create_screen.dart`, `recipe_tags_screen.dart`, `meal_plan_calendar_screen.dart`
- Create: `lib/features/recipes/ui/cook_mode_screen.dart`
- Modify: `lib/core/routing/generated/manifest.yaml` (route `recipesCook`, path `/recipes/:id/cook`, parent `recipesRoot`, module recipes, screen `CookModeScreen`, `show_drawer: false`, `show_back_button: false`, `show_in_drawer: false`), `lib/core/routing/screen_factories.dart`
- Test: `test/features/recipes/recipes_redesign_test.dart`, `test/features/recipes/cook_mode_test.dart`

- **Recipes** (`hoomi-screens3.jsx:86-111`): chips All / Ready to cook / Missing a few things (pantry availability from the existing ingredient-match provider; chips hidden if no pantry module) → 2/4-col cards (photo or `HPlaceholder("food photo",104)`, name, time, "Missing N" pill + tonal "Add to list" / "Ready to cook" pill) → `HFab("New recipe")`; top bar: tags, meal plan.
- **Detail** (`hoomi-details1.jsx:212-246`): photo, `HeroTitle` + time/servings pills, missing/have-all `HBanner` (+ Add to list), primary "Start cooking" → cook route; top bar `calendar_add_on` "Plan for a day" → existing meal-plan add (keep); "Cooking for" stepper scaling (`q ×factor` when unparseable); ingredients rows with in-pantry check / "Not at home"; `HSteps`; rich-text notes (Quill viewer) section kept.
- **Cook mode** (`hoomi-details1.jsx:248-273`): Stop glass button, name, "i / n"; segmented progress; step label + 30/800 text; timer button when step text contains a duration (`RegExp(r'(\d+)\s*(min|minute|minutes|Minute|Minuten|دقيقة|دقائق)')`) → local countdown with notification sound via existing local notifications; Back / Next step (Finished → back + toast "Enjoy your meal"). `WakelockPlus.enable()` while open.

- [ ] **Step 0:** keep-list `DESIGN_HANDOFF.md:1661-1780`.
- [ ] **Step 1: Tests:** `ready filter shows recipes with no missing ingredients`; `Add to list adds missing ingredients`; `servings stepper scales numeric quantities`; `cook mode Next advances and Finished pops`; `timer button appears for "Cook for 10 minutes"`; `route /recipes/:id/cook resolves`.
- [ ] **Step 2–4:** FAIL → implement (`flutter pub get` after manifest edit, full build_runner, `dart format lib/core/routing/generated/manifest.dart`) → PASS. (The route guard checks a superset, so the new id needs no baseline change.)

### Task 8.5: Wave exit

- [ ] Wave exit checklist. Commit `feat(redesign): wave 8 — food & shopping`.

**Smoke script:** Pantry → use one milk → qty drops; expired spinach → Throw away; Supplies tab → Buy batteries; Shopping → Weekly list → add, check, Finish trip; Recipes → Ready to cook → Start cooking → timer → Finished; meal plan still opens; barcode add food still works.
