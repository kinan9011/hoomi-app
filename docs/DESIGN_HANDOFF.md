# Hoomi — App & Design Handoff for UI/UX Designers

> **Superseded by the redesign: see `docs/superpowers/plans/2026-10-19-hoomi-redesign/`.** This document describes the app as it was before the glass redesign (generated 2026-10-19) and is kept as historical input. The current design is in `docs/design/` and the plans above.

> Purpose: give a designer everything needed to understand **what Hoomi is, what every screen contains, how it looks today, and where the design is weak**, so they can propose a better design without reading code.
> Source of truth: the Flutter codebase (`lib/`), generated 2026-10-19. Where a statement is a judgment rather than a fact, it is labelled **Observation**.

---

## 1. What Hoomi is

**Hoomi** is a cross-platform (Flutter) app for **managing everything in a home**. It started as a home-inventory app ("what do I own and where is it?") and has grown into a household suite of **17 modules**, all sharing one account, one "collection" (household) and one visual language.

- **Core (always on):** Items (inventory), Locations (rooms / shelves / floor plans), Tags, Scanner (barcode / QR).
- **Optional modules (user can enable/disable per collection):** Maintenance, Calendar, Reports, Utilities (meters & bills), Expenses (wallets/budgets), 3D Printing (filament spools), Recipes, Food (pantry), Supplies, Shopping, Subscription Tracker, Templates, Wardrobe.
- **Platform stuff:** accounts + 2FA/biometrics, multi-user collections with roles & permissions, invites, public share links, notifications (push + in-app), offline cache with sync, admin panel, in-app-purchase subscription (currently **switched off** by a build flag — premium gating code exists but `paymentsEnabled = false`, so every user gets everything).

**Typical users (inferred):** households and families tracking belongings, groceries/pantry, home maintenance, bills and budgets; hobbyists (3D printing, wardrobe, recipes); admins who self-host the backend (there is a self-host purchase screen and an admin panel).

**Surfaces:** Android & iOS phones (primary), tablets/foldables, plus desktop (macOS/Linux/Windows) and web builds. The UI is **responsive** with three breakpoints (see §4).

**Languages:** English, Arabic (**RTL**), German. All strings are localized (≈18k-line English ARB file). Any redesign must work in RTL and with long German strings.

**Brand:** name "Hoomi"; logo is a house glyph (`home_rounded`) on a soft accent-tinted rounded square (`HoomiMark`, corner radius = 28% of size). App icon: `assets/icons/app_icon.png`. A design bundle of HTML prototypes from an earlier design pass exists in `docs/design/project/` (Hoomi Mobile App.html, Hoomi Web App.html) — useful as reference for the intended look.

---

## 2. Technical constraints a designer should know

| Topic | Fact |
|---|---|
| Framework | Flutter 3.41 / Dart 3.11, **Material 3** (`useMaterial3: true`) as the base; custom tokens layered on top via `ThemeExtension`s (`HoomiColors`, `HoomiTypography`). |
| Design contract in repo | `docs/design.md` is a **Samsung One UI** design contract (24 dp side margins, large collapsing titles, 26 dp "focus block" radius, Roboto type scale, bottom-aligned dialogs…). It is only **partially** applied — see §8 "inconsistency". |
| Charts | `fl_chart` (line/bar/pie). |
| Calendar | `table_calendar`. |
| Rich text | `flutter_quill` editor (recipe/notes). |
| Maps | location picker for expenses; floor-plan editor with drag-able markers for locations. |
| Scanning | `mobile_scanner` (barcodes/QR), ML Kit text recognition (meter photo → reading). |
| Icons | **Material Icons (outlined)** everywhere. Small custom set in `assets/icons` (brands, loyalty, payment, tabs) is mostly legacy / unused. |
| Fonts | **Plus Jakarta Sans** (Google Fonts) for the main text theme; **Roboto** is hard-coded in the One UI helper styles (used on a minority of screens). |
| Images | network images via `cached_network_image`, full-screen viewer with pinch-zoom (`photo_view`), cropping. |
| Real-time | WebSocket live updates; a "reconnecting" banner appears under the app bar. |
| Offline | Network-first cache with fallback; an offline/pending-sync banner wraps the whole app and links to a "Sync diagnostics" screen. |
| Motion | No bespoke motion system; mostly Material defaults + shimmer skeletons. One UI helpers respect "reduce motion". |

---

## 3. Information architecture & navigation

### 3.1 Top-level structure

```
Auth flow (standalone, no shell)
  /loading → /login → /register → /verify-2fa → /forgot-password → /blocked → /onboarding

Main shell  (4 primary tabs + module drawer)
  Home (/dashboard)
  Items (/items)            ← core inventory, with detail/edit/activity/lending
  Locations (/locations)    ← tree, detail, floor plan editor
  More (/more)              ← settings hub + admin entries
  + Scan button (center FAB)  → /scan (fullscreen camera)

Module roots (reached from the drawer / Home / More, each has its own branch)
  Pantry /pantry (Food + Supplies)   Shopping /shopping   Recipes /recipes
  3D Printing /3d-printing           Utilities /utilities  Subscription Tracker /subscription-tracker
  Expenses /expenses                 Wardrobe /wardrobe    Maintenance /maintenance
  Calendar /calendar                 Reports /reports      Templates /templates   Tags /tags   Trash /trash

Global
  Search overlay (Ctrl/⌘+K, search icon)    Notifications /notifications
  Quick-create sheet (FAB / Ctrl/⌘+N)       Profile /profile, Security, Appearance /appearance
  Settings /settings and ~15 sub-screens    Paywall /billing    API keys    Sync diagnostics

Admin (role-gated) /admin/*  — users, unblock requests, subscriptions, collections, branding,
  landing page, auth providers, AI, backup, modules, support links, settings, MCP config
Public  /shared  — read-only public share viewer (no login)
```

There are ~230 routes. A single YAML manifest (`manifest.yaml`) defines route → screen + chrome flags (does the shell draw an app bar? a menu button? a back button? is it in the drawer? is it premium?). The designer does **not** need the route list — it is summarised per screen in Part B — but should understand the **navigation model**:

### 3.2 Navigation chrome by breakpoint

| Breakpoint | Width | Chrome |
|---|---|---|
| **Compact** (phones) | < 600 dp | `AppBar` (menu button, title, search, notification bell) · **left slide-out Drawer** listing all enabled modules and their sub-pages as an expandable tree · **bottom bar** with 4 tabs (Home, Items, Locations, More) shown **only on the 4 primary destinations** (hidden on deeper pages) · center **scanner FAB** · edge-swipe opens drawer only at module roots. |
| **Medium** (large phones landscape, small tablets, foldables) | 600–900 dp | Same AppBar + Drawer, but a **NavigationRail** (4 destinations with labels, scan button trailing) replaces the bottom bar. |
| **Expanded** (tablet, desktop, web) | ≥ 900 dp | **Permanent 304 dp sidebar**: collection switcher title, search + scan + bell row, the 4 primary destinations, then the full module tree. No AppBar from the shell. Keyboard shortcuts on desktop: Ctrl/⌘+N quick-create, Ctrl/⌘+F or K search, Ctrl/⌘+/ shortcut help. |

Other chrome rules:
- **Android back at a module root returns Home** instead of exiting.
- A screen either lets the **shell** draw its app bar (simple screens) or draws **its own** (complex screens). Mixing produced double app bars in the past; the rule is documented in `.claude/CLAUDE.md`.
- **Collection (household) switcher:** the title in the sidebar/drawer opens a group-switcher sheet when the user belongs to several collections. Switching collection reloads all module data.
- **Quick-create sheet:** a bottom sheet of "create…" shortcuts (item, location, tag, food, supply, shopping list, recipe, wardrobe item, expense, subscription, spool, meter reading), **filtered by the user's permissions and enabled modules**.
- **Module gating:** modules can be switched off in Settings → Modules (and during onboarding); disabled modules vanish from drawer, More, Home and quick-create, and their routes redirect.

### 3.3 Bottom bar styles (user-selectable in Appearance)
1. **Notched** (default) – custom-painted bar with a circular arch cut-out; round scanner button (accent→accentDeep vertical gradient, 3 px ring in bg colour, accent glow) sits in the notch.
2. **Flat** – flat-topped `bgRaised` bar with the same scanner button inline/overlapping the top edge.
3. **Liquid glass** – notched shape wrapped in a translucent glass lens.

Tabs: Home (`home_outlined`), Items (`inventory_2_outlined`), Locations (`account_tree_outlined`), More (`more_horiz_outlined`). Bar height ≈ 64 dp + safe-area; scanner button ≈ 56 dp.

---

## 4. Responsive & adaptive behaviour

- Breakpoints: **compact < 600**, **medium 600–900**, **expanded ≥ 900** (`HoomiBreakpoints`).
- `HoomiOneUiResponsiveContent` centers page content: on compact uses **24 dp side margins**; on larger widths constrains to 90 % (portrait) / 75 % (landscape) of width, capped at **1320** (lists/default), **1180** (detail), **1120** (forms/settings) dp.
- `HoomiFoldAwarePane` keeps content in the largest pane beside a fold/hinge (foldables).
- Many list screens offer a **list ⇄ grid view toggle** (`HoomiViewToggle`) and a **filter button with active-count badge** (`HoomiFilterButton`, tonal button with `tune` icon).
- Landscape phones land in "medium" with only ~300 dp height; the rail is scrollable for that reason.
- Large-text support exists (`HoomiOneUi.isLargeText`, text-scaler checks in ~78 files) and some screens reflow for it; dense rows should still be reviewed at large text scales.

---

## 5. Current design system

### 5.1 Principle
"Warm, calm, paper-like." Neutrals are warm (hue ≈ 50–60°) instead of cool grey; one **accent colour** carries brand + interactive state; semantic colours are used sparingly. All colours are defined in **OKLCH** and converted to sRGB at runtime, so light/dark and every accent palette are derived from the same recipe.

### 5.2 Neutral & semantic tokens (default terracotta theme) — `HoomiColors`

| token | light | dark | use |
|---|---|---|---|
| bg | #FDF9F6 | #15110E | page background |
| bgRaised | #FFFDFB | #1F1916 | bottom bar, raised page areas |
| surface | #FFFFFF | #241E1A | cards, sheets |
| surfaceAlt | #F8F2EE | #2C2521 | "flat" cards, settings groups, table headers, inputs |
| ink | #15100E | #F8F4F2 | primary text |
| inkSoft | #47413E | #BCB6B1 | secondary text |
| inkMuted | #7E7976 | #7F7974 | captions, section labels, placeholders |
| hairline | #E5E0DC | #37312E | borders, dividers |
| hairlineSoft | #F2EEEA | #2C2825 | subtle borders / row dividers |
| success | #298646 | #5CB572 | in stock, paid, positive |
| warning | #D48E00 | #EBA941 | expiring soon, low stock |
| danger | #CC272E | #EC5B57 | errors, expired, destructive, expense |
| info | #007DAE | #4EA4CA | informational |

Derived "container" colours (`errorContainer`, `successContainer` …) are just the semantic colour at **15 % alpha**.

### 5.3 Accent palettes (user picks one in Appearance; plus a free **custom hex** picker)

| palette | accent (light & dark) | accentSoft light / dark | accentDeep light | accentInk (text on accent) |
|---|---|---|---|---|
| **Terracotta** (default) | #D66D4C | #FFE1D1 / #4D271B | #7A3525 | #FEF7F2 |
| Forest | #31835D | #D8EEE1 / #143525 | #0C4F33 | #F3FBF6 |
| Indigo | #5C69BC | #E2E7FD / #252B4C | #39417D | #F6F8FF |
| Graphite | #362C24 | #F0EAE5 / #2D2824 | #1A1512 | #FBF8F5 |
| Tan | #9F6F3D | #FAE8D7 / #3C2A18 | #613F1A | #FDF7F2 |

Notes: `accent` is **the same colour in light and dark** (only soft/deep/neutrals change). In dark mode `accentDeep = accent`. For a custom hex, soft/deep/ink are recomputed from the seed's hue and luminance (`readableOn`).
**Observation:** Graphite's accent (#362C24) in dark mode is nearly the same lightness as the dark surfaces (#241E1A) — primary buttons/selected states would be almost invisible. Needs designer attention.

Material `ColorScheme` is seeded from the accent (`ColorScheme.fromSeed`) with overrides (primary, onPrimary, primaryContainer, surface, onSurface, outline, error) — so Material widgets that are **not** explicitly restyled (Switch, Chip, SegmentedButton, NavigationRail, Badge, Dialog, DatePicker, etc.) get default M3 tonal colours derived from the seed, not from the Hoomi tokens.

### 5.4 Typography

Font: **Plus Jakarta Sans** (Google Fonts, fetched at runtime). Scale (`HoomiTypography.buildTextTheme`, sizes in sp; weights):

| Role (Material slot) | size / weight / line-height | typical use |
|---|---|---|
| displayLarge/Medium | 28 / 700 / 1.20 | screen hero titles, big numbers |
| headlineLarge/Medium | 20 / 600 / 1.30 | section titles |
| titleLarge | 16 / 700 / 1.30 | card titles |
| titleMedium | 14 / 600 / 1.43 | list titles |
| bodyLarge | 16 / 400 / 1.50 | long text |
| bodyMedium | 13 / 400 / 1.50 | default body |
| bodySmall | 13 / 400 / 1.43, colour = inkSoft | secondary |
| labelLarge / Medium | 14 / 600 | buttons, tabs |
| labelSmall | 11 / 700, colour = inkSoft | badges, captions |
Custom semantic styles: `displayTitle` 28/700, `valueFigure` 13/700, `labelStrong` 13/700, `mutedText` 11/400 in inkMuted. Letter-spacing 0 everywhere. **Section headers are UPPERCASE 13 px inkMuted with +0.5 letter-spacing** (`SectionHeader`, optional accent action link on the right).
Body/UI text is **small (13 sp)** by default; density setting shifts body sizes by −1/0/+1.

One UI helper styles (used on a subset of screens, **Roboto**): expanded title 40/300, title 19/400, main-list 18/400, body 16, subheader 14/500, sub-list 13.

### 5.5 Spacing, radius, elevation, density

- **Spacing scale** (`HoomiSpacing`): xs 4 · sm 8 · md 16 · lg 24 · xl 32 · xl2 48 · xl3 64.
- **Radius:** xs 4 · md 8 (cards, settings groups) · lg 12 (data tables, thumbnails) · xl 16 (bottom sheet top corners) · full 999 (chips, pills). One UI adds: 12 compact thumbnail, 20 medium grid tile, 26 focus block. `QuickActionCard` uses 24.
- **Shadows:** `sm` = 1 px blur 2 @4 % warm-brown; `md` = two layers (blur 2 + blur 28, y-offset 12, ≈6 %) light; heavier black in dark (blur 24, y 8, 35 %).
- **Density** (user setting, 3 levels — compact / comfortable (default) / cozy): row padding 10/14/18, card padding 12/16/20, gap 10/14/18, list item height 56/64/72, font shift −1/0/+1.
- **Card style** (user setting, 3 levels): **flat** (surfaceAlt fill, no border), **outlined** (surface + 1 px hairline), **elevated** (default: surface + hairlineSoft border + `md` shadow). Applied through `HoomiCard`; many screens still use raw Material `Card`s.
- **Min touch target** 48 dp (`MinimumTapTarget` wrapper exists).

### 5.6 Reusable components (what already exists)

| Component | Look / behaviour |
|---|---|
| `HoomiCard` | rounded-8 container, style per user setting, density padding, optional tap/long-press. |
| `SettingsCard` + `SettingsTile` | grouped list on `surfaceAlt`, radius 8, 1 px hairlineSoft dividers (iOS-style inset groups). |
| `SectionHeader` | uppercase muted label + optional accent text action. |
| `HoomiMetaChip` | pill (radius 48) with 14 px icon + label; neutral = surfaceContainerLow + outlineVariant border; coloured = 10 % tint + 28 % border. Used for tags, status, due dates. |
| `QuickActionCard` | tinted tile (10 % colour fill, 20 % border, radius 24), 28 px icon over 12 px label — used on Home. |
| `HoomiFilterButton` / `HoomiViewToggle` | tonal "Filter" button with badge; segmented list/grid toggle. |
| `EmptyStateView` | 48 px icon in soft circle + title + subtitle + optional action button, max-width 420. |
| `ErrorView` | 48 px `error_outline` danger + message + filled "Retry" button. |
| `LoadingView` | 24 px circular spinner (+ optional message); many lists use `ShimmerBox` skeletons instead. |
| `ConfirmDeleteSheet` | bottom sheet (radius 16 top) with icon, title, description, destructive + "Keep" buttons. |
| `HoomiDataTable` | Material DataTable inside a bordered radius-12 card; surfaceAlt header row. |
| `InlineErrorBanner`, `NetworkBanner` (global), `_WsReconnectionBanner` | strips under the app bar for connectivity / errors. |
| `ResponsiveScaffold` | page wrapper: safe area, fold-aware pane, centered max-width content. |
| `HoomiOneUiFocusBlock` | large emphasis surface (26 dp radius) meant for overview blocks. |
| `HiddenAmountText` | money text that can be masked (privacy mode). |
| Image viewer | full-screen gallery with pinch zoom; `HoomiNetworkImage` with placeholder/error. |
| `HoomiColorPickerField` | colour swatch field (flex_color_picker). |
| `QuillEditor` | rich-text editor wrapper. |
| `CollectionSwitcher` / `GroupSwitcherSheet` | household switcher. |
| `NotificationBell` | app-bar bell with unread badge. |

### 5.7 Standard UI patterns used across the app
- **List screens:** search field + filter button + sort + list/grid toggle → cards or rows → FAB or app-bar "+" to create → pull-to-refresh → shimmer skeleton → empty state with CTA.
- **Detail screens:** hero image/header → key facts → sections (history, linked items, notes) → app-bar overflow (edit / delete / share) → destructive actions through bottom sheet confirm.
- **Forms:** full-screen forms (create/edit share one screen), grouped fields, bottom sheets for pickers (category, location, unit, date), inline validation. Photos via camera/gallery + crop.
- **Bulk selection:** Items list has multi-select with a bulk-action sheet (see Part B for other lists).
- **Destructive deletes** are soft deletes to a **Trash** with restore.
- **Permissions:** buttons/tiles are hidden (not disabled) when the user lacks a permission such as `items:create` / `items:edit`; an admin role manages roles.
- **Premium gating:** `SubscriptionGuard` wrapper + paywall route exist but are inactive (payments off).
- **Haptics / sound:** not a designed system (haptic feedback is used in only ~3 places).

---

## 6. Appearance settings available to end users (`/appearance`)
Theme mode (system/light/dark) · accent palette (5) + custom accent hex · card style (flat/outlined/elevated) · density (compact/comfortable/cozy) · bottom-bar style (notched/flat/liquid glass) · language (EN/AR/DE, in Settings). A redesign that removes or changes these axes must say so; each multiplies the number of states to design.

---

## 7. Module catalogue (summary; details per screen in Part B)

| Module | Core? | What it does | Root route |
|---|---|---|---|
| Home / Dashboard | – | Overview: stats, quick actions, expiring/maintenance/recent widgets, shortcuts to modules | /dashboard |
| Items (Inventory) | core | Catalogue of everything owned: photos, quantity, value, location, tags, warranty, lending history | /items |
| Locations | core | Hierarchical rooms/containers; floor-plan editor with item markers | /locations |
| Tags | core | Labels + colour; tag detail lists tagged items | /tags |
| Scanner | core | Fullscreen camera for barcodes/QR → find/create item, food barcode lookup, printing QR | /scan |
| Maintenance | opt | Recurring maintenance tasks with due/snooze/complete | /maintenance |
| Calendar | opt | Unified calendar of due dates (maintenance, subscriptions, expiries…) | /calendar |
| Reports | opt | Reports + label-sheet PDFs | /reports |
| Utilities | opt | Meters (electric/water/gas), readings (incl. photo OCR), contracts, devices, stats | /utilities |
| Expenses | opt | Wallets, transactions, categories, budgets, envelopes, tags, templates, exchange rates, statistics, map, saved "explorers" | /expenses |
| 3D Printing | opt | Filament spool inventory, printers, materials, manufacturers, catalog, label printing, weight history | /3d-printing |
| Recipes | opt | Recipe book + rich-text editor + meal-plan calendar | /recipes |
| Food (Pantry) | opt | Food items with batches/expiry, categories, barcode scan, audit | /pantry |
| Supplies | opt | Household consumables with stock levels | /pantry/supplies |
| Shopping | opt | Lists, trip mode, stores, analytics, templates | /shopping |
| Subscription Tracker | opt | Recurring subscriptions, budgets, import, expenses | /subscription-tracker |
| Templates | opt | Reusable item templates | /templates |
| Wardrobe | opt | Clothing items, looks/outfits, today's outfit, calendar, lending, trips/packing, wishlist, AI stylist, URL import | /wardrobe |
| Settings & account | – | Profile, security (2FA, passkeys, biometrics), members, invites, roles, notifiers, shares, imports/tools, trash, notification channels, API keys, subscription, about | /settings |
| Admin | role | Users, unblock requests, subscriptions, collections, branding, landing page, auth providers, AI, backup, modules, support links, settings, MCP | /admin |

---

## 8. Cross-cutting design observations (the brief for improvement)

These are things visible in the code, not opinions about taste:

1. **Two design systems collide.** Warm "Hoomi" tokens (Plus Jakarta Sans, 13 sp body, 8 px radius, hairline cards) vs. a **Samsung One UI contract** (Roboto, 16–19 sp, 24 dp margins, 26 dp focus blocks, 40 sp light collapsing titles). The One UI pieces are only in some screens (`HoomiOneUi*` helpers, `ResponsiveScaffold`); others use the older tokens. Result: inconsistent margins (16 vs 24), title styles and radii between modules. **Decide one direction.**
2. **Body text is small** (13 sp default; labels 11 sp). Dense modules (Expenses, Wardrobe, Utilities) compound this.
3. **Heavy reliance on default Material 3 widgets** (Switch, Chip, SegmentedButton, Dialog, DatePicker, ListTile, NavigationRail) whose colours come from the seeded `ColorScheme`, not Hoomi tokens → subtle mismatch with `HoomiCard`s.
4. **Many ways to draw a card** (`HoomiCard`, `SettingsCard`, raw `Card`, `QuickActionCard`, `HoomiOneUiFocusBlock`, ad-hoc `Container`s) with different radii (8/12/16/20/24/26).
5. **Icon-only identity.** Module identity = one Material outlined icon + the accent; modules have no individual colour/illustration, so 17 modules feel identical. Empty states use a single generic icon-in-circle.
6. **Hierarchy flatness on list rows**: title + 1–2 meta chips; status (expiring, low stock, overdue) is conveyed with small coloured chips/text that rely on colour alone in places.
7. **Navigation depth & discoverability:** 17 modules sit in a long drawer tree; the bottom bar shows only 4 core tabs; modules are reachable from Home, drawer, More, quick-create and search with no single mental model. Sub-pages (e.g. Expenses has ~25 routes) are hidden in the drawer.
8. **Bottom bar hidden on all deeper pages** and the shell sometimes draws a back-button app bar, sometimes the screen does — back/title behaviour varies by module.
9. **Empty/loading/error states** exist but are visually generic and not branded; one screen is still a "Coming soon" placeholder (Recipe categories, `/recipes/categories`; generic `FeaturePlaceholderView`).
10. **Dark mode:** derived algorithmically; Graphite accent contrast problem (§5.3); shadows are nearly invisible in dark so elevated cards rely on hairlines.
11. **RTL / Arabic & German:** supported by Flutter automatically; icons that imply direction (arrows, back) and the notched bottom bar, charts and the floor-plan editor need explicit RTL review. German strings are ~30 % longer — chips and tabs truncate.
12. **Accessibility baseline:** 48 dp targets, semantics labels, live-region loading, reduce-motion in One UI helpers — good intentions but not audited end-to-end; colour-only status in several places; 11 sp labels.
13. **Settings/appearance options multiply states** (5 palettes + custom × light/dark × 3 densities × 3 card styles × 3 bottom bars × 3 languages incl. RTL). A redesign should say which axes remain.

---

## 9. How to read Part B

Part B lists **every feature module and its screens**: route, purpose, layout top-to-bottom, interactions, states (loading / empty / error / offline), responsive notes, and screen-level design observations. Where a screen is a placeholder or only a redirect it is stated.

---

# PART B — Feature & screen reference

## B1. App shell, auth, home, settings, admin

### Part A: Shell, auth, onboarding, dashboard, search, scanner, notifications, shared viewer, profile, preferences, settings, payments, admin

#### Cross-cutting design language (read first)

- **Tokens** (`HoomiColors` theme extension): bg, bgRaised, surface, surfaceAlt, ink / inkSoft / inkMuted, hairline / hairlineSoft, accent / accentSoft / accentInk / accentDeep, plus success / warning / danger / info. Colors are defined in OKLCH. Five user-selectable accent palettes: terracotta (default), forest, indigo, graphite, tan; the user can also enter a custom hex accent. Light + dark + system theme. Font: Plus Jakarta Sans.
- **Spacing/radius scale**: 4 / 8 / 16 / 24 / 32 / 48 / 64; radii 4 / 8 (cards) / 12 / 16 (bottom-sheet top corners) / full. "One UI"-inspired metrics: min side margin 24, section spacing 24, min touch target 48, focus-block radius 26, content max width 1320 (forms 1120, detail 1180).
- **Density** (Appearance setting): compact / comfortable / cozy changes card padding 12/16/20, list item padding 10/14/18 and row height 56/64/72.
- **Breakpoints**: compact < 600, medium 600-899, expanded >= 900.
- **Card styles** (`HoomiCard`): flat (surfaceAlt fill), outlined (hairline border), elevated (soft border + medium shadow, default). Radius 8.
- **Settings list pattern**: `SectionHeader` (UPPERCASE label, optional trailing text action) above a `SettingsCard` (rounded 8 container, hairline dividers) holding `SettingsTile` rows (40x40 rounded icon chip, 15px title, 13px subtitle, chevron or trailing widget, optional destructive red variant).
- **Page header pattern** (`HoomiOneUiViewingHeader`): large collapsing-style title area, bottom-start aligned, height ~26% of screen (176-280px) in compact portrait, title + optional subtitle. Used by More/Settings and many list screens. `HoomiOneUiFocusBlock` = large (radius 26) tonal card with outline used for hero summaries (e.g. profile block). `HoomiOneUiFormSection` = titled form group; `HoomiOneUiSubmitBar` = cancel (tonal) + submit (filled) bar.
- **Shared state widgets**: `LoadingView` (centered 24px spinner + optional label), `ErrorView` (48px error icon, message, filled "Retry" button with refresh icon), `EmptyStateView` (large tinted icon in circle, titleLarge title, body subtitle, optional action button), `HoomiInlineErrorBanner` (errorContainer banner with message + tonal Retry; stacks vertically under 520px or large text), `ShimmerBox` (animated skeleton block), `HoomiMetaChip` (16px icon + label chip) and `HoomiStatusPill` (small coloured pill, optional 15px icon), `QuickActionCard` (28px icon over 12px label), `ConfirmDeleteSheet` (bottom sheet: icon, title, description, destructive button + keep/cancel button).
- **Other shared components** (`lib/core/widgets`): `HoomiMark` (brand logo: accentSoft rounded square with an accent home icon, default 48px), `HoomiNetworkImage` (cached image with shimmer placeholder and error fallback; auth token appended to URL), full-screen `ImageViewerScreen` (black, extends behind a transparent AppBar with Close, "Set as primary photo"/"Primary photo" star, "Crop / rotate", "Save to device", swipe between images, "Image {n} of {total}", error "Image couldn't be loaded"), `HoomiFilterButton` / `HoomiViewToggle` (filter and view-mode controls used by list screens), `HoomiDataTable`, `QuillEditor` (rich-text with Hoomi tokens, used for recipe notes), `HiddenAmountText` (masked amounts, spoken as "amount hidden"), `HoomiFoldAwarePane` (keeps content in the largest pane beside a fold/hinge), `ResponsiveScaffold` (centred readable-width column with safe margins and hinge avoidance; used by almost all settings-style screens).
- **Bottom sheets** are the dominant overlay: top corners radius 16, drag handle, safe-area aware. Confirmation for destructive actions is a sheet (not an AlertDialog) in several places (sign out, delete).
- **Premium gating**: `Env.paymentsEnabled` is a build-time flag. When off, no lock icons, tier badges or Subscription entries appear anywhere (More menu, drawer). When on, premium routes show a lock icon in the drawer and are wrapped by `SubscriptionGuard`.

#### Shell (navigation chrome)

The shell (`AdaptiveShell`) wraps every "primary" module root; bottom bar items are Home (Dashboard), Items, Locations, More. Chrome per route is declared in the route manifest: either a **module bar** (menu button + title + search + bell), a **back-button bar**, or **none** (screen draws its own AppBar).

##### Adaptive shell layouts
- **Compact (<600)**: Scaffold with AppBar (menu icon opens the left Drawer; title; actions: Search icon, Notification bell). Body = optional connection banner above the routed page. Bottom bar visible only when the current route is one of the four primary destinations. Edge-swipe opens the drawer only at branch roots. Android back at a branch root goes to Dashboard first.
- **Medium (600-899)**: same AppBar + drawer, but a `NavigationRail` (all labels shown, 4 destinations) on the start side with a Scan button as its trailing item, 1px divider, content to the right. No bottom bar.
- **Expanded (>=900)**: no AppBar. A permanent `_DesktopSidebar`: collection-switcher row at top (home_work icon + collection name + chevron), a row with Search icon, Scan icon, spacer, bell; then the four primary destinations as list tiles, divider, then the full module navigation tree (same as drawer). Desktop-only keyboard shortcuts: Ctrl/Cmd+N quick create, Ctrl/Cmd+F or K search, Ctrl/Cmd+/ shortcut cheat-sheet dialog ("Keyboard Shortcuts", lists N, S, F/K, /, Esc; Close button).
- **Title in app bar**: on the four primary tabs the title is the **Collection switcher** (collection name, titleMedium, 18px expand_more chevron, tappable, min 48px high); on other module roots it is the module name.
- **Connection banner** (full-width strip above content, animated height): "Reconnecting..." (neutral grey, cloud_off icon) or "Connection lost. Data may be outdated." + "Retry" text button (error-container red). Hidden when the device is offline (a different offline indicator takes over) or connected.

##### Bottom bar (`HoomiBottomBar`, 68px + safe area)
- Three user-selectable styles (Appearance > bottom bar style): **notched** (default: filled bgRaised bar with a 0.5px hairline top border and a smooth 80px-wide, 30px-deep arch cut-out in the centre), **flat** (flat bar, FAB overlaps top edge), **liquidGlass** (translucent refracting glass pill, corner radius 50, active tab wrapped in its own glass lens).
- Four tabs (24px outlined icon + labelSmall label): Home (home_outlined), Items (inventory_2_outlined), Locations (account_tree_outlined), More (more_horiz_outlined). Active = accent colour, inactive = onSurfaceVariant; 200ms animated transition. Two tabs left, two right of the centre arch.
- **Centre Scan button**: 50px circle, vertical gradient accent -> accentDeep, 3px bg-coloured ring, soft accent glow shadow, QR-scanner icon; "Scan" caption sits in the arch gap under it. Tap pushes `/scan`.
- Design note: the Scan action has three different presentations (centre FAB in the bar, rail trailing button, sidebar icon) but no label on the AppBar variants.

##### Quick-create FAB + sheet (`QuickCreateFab`, `QuickCreateSheet`)
- A standard Material FloatingActionButton (+ icon, tooltip "Create New") rendered only on **Dashboard** and **Items list** (placed by those screens, not by the shell). Hidden if the user has no create permission or enabled module.
- Opens a bottom sheet (top radius 16, not full-height): drag handle, title "Create New", then an adaptive grid of cells (icon + label; column count = available width / (160 x text-scale)). Cells appear only when permitted/enabled: New Item, New Location, New Tag, New Pantry Food, New Pantry Supplies, New Shopping List, New Recipe, New Wardrobe Item, New Transaction, New Subscription, New Spool, New Meter Reading. "New Meter Reading" chains two more sheets (meter picker, then reading form). Others close the sheet and push the module's create screen.
- Design observation: up to 12 cells of equal weight with no grouping or recent/frequent ordering; labels are long ("New Pantry Supplies"). Items/Locations/Tags are by far the most common but have no emphasis.

##### Collection (group) switcher sheet
- Tapping the app-bar title opens a bottom sheet: handle, "Switch Collection" title, list of the user's collections (home_work icon, name; active one highlighted with a check icon), then two fixed rows: "Create a home" (add_home icon) and "Join with invite code" (group_add icon), which open further sheets. Selecting shows snackbar "Switched to {name}". States: spinner while loading; "Could not load collections. Try again." + Retry; "No other collections".
- Design observation: the switcher is discoverable only because the title has a small chevron; it doubles as a screen title on only four screens, so many screens never show which collection is active.

##### Notification bell
- IconButton in app bar / sidebar: outlined bell when none unread, filled bell + numeric Badge (caps at "99+") when unread. Tooltip includes count. Pushes `/notifications`.

##### Module drawer (`ModuleDrawer` / `ModuleNavigationTree`)
- Left Drawer (compact/medium) or the sidebar list (expanded). Header text "Hoomi" (titleLarge bold). Then a tree of enabled modules from the manifest: Dashboard, Pantry (children Food, Supplies), Shopping (child Stores), Recipes, 3D Printing (Printers, Printing settings, Spools / Bottles), Utilities, Subscriptions, Expenses (Accounts, Transactions, Categories, Budgets, Tags, Templates, Format, Settings, Statistics, Map view, Merchant clusters, Envelopes, MCP (AI assistants)), Wardrobe, Tags, Maintenance, Calendar, Reports, Templates, Settings. Which appear depends on module enablement/permissions.
- Rows are ListTiles with 8px horizontal padding, outlined icon, label; selected row tinted with primaryContainer at 40% alpha and primary text/icon. Groups are expandable (rotating expand_more chevron, 200ms animated height; auto-expands when a child is selected); tapping the parent label navigates and expands, chevron only toggles. Premium entries show a faint lock_outline icon (only when payments are enabled).
- Design observation: Expenses alone contributes 13 nested links; no search/favourites/reordering; Settings lives in the drawer *and* in the More tab (`/settings` and `/more` render the identical `MoreMenuScreen`; Settings is also a drawer entry).

##### More menu (`/more`, primary tab 4)
- Purpose: the combined settings/profile/admin hub.
- Layout (ResponsiveScaffold, max width 1120, single ListView): `HoomiOneUiViewingHeader` titled "More" with subtitle from `settingsSubtitle`; **profile focus block** (tonal, radius 26: 56px `ProfileAvatar`, name (or email) in title style, email below when a name exists, tier badge if payments on, chevron; tap -> `/profile`). Then SectionHeader + SettingsCard groups:
  1. Modules (optional modules the user may use; each row icon + module name, opens module root)
  2. Admin panel (superusers only): Users, Unblock requests, Subscriptions, Collections, Branding, Modules
  3. Appearance: inline Theme chips (Light / Dark / System), inline Language chips (System / English / German / Arabic), Modules (enable/disable), Appearance
  4. Collection: collection settings, Members, Invites, storage-used tile (text "x MB of y MB" plus 6px rounded accent progress bar; hidden if the request fails)
  5. Access control: Roles, API keys (with subtitle), Notifiers, Shares
  6. Notifications: "In-app alerts" switch tile ("Show a banner when a notification arrives while Hoomi is open."), Notification log, Notification channels
  7. Data: Tools, Imports, Trash
  8. Server: server-URL text field tile (helper "Requires self-hosted plan. Upgrade to configure a custom server."), "Force offline mode" switch ("Developer override...")
  9. Account: Change password, Security, Subscription (payments only), Sync diagnostics (with subtitle), About, Sign out (destructive red; opens `ConfirmDeleteSheet` "Sign out of Hoomi").
- Interactions: tap rows to push screens; inline chips/switches change settings immediately.
- States: no skeleton; storage tile silently hides on loading/error.
- Design observations: ~28 destinations on one scroll with no search; the "Appearance" section mixes inline controls (theme, language) with navigation rows, and contains "Modules" (feature toggles) under a heading that doesn't describe it; a developer override ("Force offline mode") is shown to all users in the main menu, and the Server URL field is wrapped in a premium guard ("Custom Server") so it appears locked/gated for non-self-host users; two near-duplicate "Modules" entries (the optional-module launcher at the top and the enable/disable screen). Admin tiles here are only 6 of the 11 admin pages.
#### Launch, onboarding and auth flow (overview)

Cold start -> **Splash** (`/loading`, session check) -> if first run: **Onboarding wizard** (`/onboarding`, runs *before* login) -> **Login** (`/login`). After login the app guarantees a currency list exists (**Currencies bootstrap**, `/currencies-bootstrap`) and then lands on Dashboard (or the originally requested deep link, carried in a `from` query parameter). Special account states redirect to **2FA** (`/verify-2fa`) or **Blocked** (`/blocked`). Public viewer `/shared/...` bypasses auth.

Note: `/settings` (route id `settings`) renders exactly the same `MoreMenuScreen` as `/more`; they are two routes to one screen.

#### Onboarding / splash

##### Splash (`/loading`)
- Purpose: branded wait screen while the session is checked.
- Layout: full-bleed accent-colour background; centred 15%-white rounded square holding a 48px home_outlined icon (accentInk), wordmark "hoomi" (lowercase, tight -1.6 letter spacing), tagline "your home, organised." (85% opacity), and a small 2.5px circular progress indicator 64px from the bottom. Back is blocked (PopScope).
- States: none other than the spinner; failure routes to login.
- Design observations: wordmark/tagline are hard-coded English literals (not localised); the splash uses the raw accent colour, so a custom/graphite accent changes brand colour of the first screen.

##### Onboarding wizard (`/onboarding`) - `WizardScaffold`
- Purpose: first-run setup of language, currency and enabled modules before the user has an account.
- Shared scaffold: back blocked; bg colour; **step dots** at top (8px dots, active dot stretches to a 24px accent pill, 250ms animation); scrollable centred body with headlineSmall title and bodyMedium subtitle; bottom action area with optional text-button secondary CTA, optional outlined "Back" and a full-width accent filled "primary" button.
- Steps in order (all configurable at build time): 
  1. **Intro / welcome**: title "Welcome to Hoomi", body "Your home, organized your way.", CTA "Get started". No imagery.
  2. **Language**: title "Choose your language", subtitle "We'll translate the whole app."; three bordered radio-style tiles (English, Deutsch, the Arabic name in Arabic script) - selected tile gets a 1.5px accent border + filled radio icon. Next.
  3. **Currency**: "Choose your currency" / "Used for prices and reports."; a single outlined dropdown with 12 hard-coded options (USD, EUR, GBP, AED, SAR, EGP, TRY, INR, CNY, JPY, CAD, AUD, shown as "USD — US Dollar").
  4. **Modules**: "Pick what you'll track" / "Turn off anything you don't need — change anytime."; a row with "Select optional" and "Clear optional" text buttons and a "{n} of {total} picked" counter; then a non-scrolling responsive grid of `ModuleCard`s (max 160px wide, 150px tall each, 8px gaps): icon, module name, short descriptor; enabled cards = accentSoft fill + 1.5px accent border; core modules (Items/Inventory, Locations, Tags, Scanner) are locked on, shown with a small lock icon and a "core" label badge and are not tappable.
  5. **Dashboard**: "Your dashboard" / "We'll pick widgets based on what you chose."; a large dashboard_customize icon in a tinted circle, a wrapped group of chips (module icon + name) for the optional modules chosen, hint text "Find them in the menu or in More > Modules." Primary button reads **"Sign In"** (becomes "Finish" while saving) because the next screen is login.
- Interactions: tap tiles/cards to select, Next/Back; choices are persisted as a draft and flushed after login.
- Design observations: the wizard has no skip and no illustrations; the dashboard step is a summary with no real preview, so it is mostly a dead-end page. The currency list is hard-coded (12) while Settings offers the full list. Module grid is non-scrolling inside a scrolling page (long on small phones). "Sign In" as the final CTA label could surprise users who think they are finishing setup.

##### Currencies bootstrap (`/currencies-bootstrap`)
- Purpose: blocking loader that fetches the currency list after login.
- Layout: centred column: "Loading currencies..." with spinner. On failure: 48px cloud_off icon, title "Could not load currencies", body "We need to load the currency list before you continue. Check your connection and try again.", filled "Retry" (refresh icon) and a text "Sign Out".

#### Auth

All auth screens share `AuthFormShell`: single scrolling column, max content width 420; on widths >= 720 the form is placed inside an elevated `HoomiCard` centred on the page. Top-start `HoomiMark` (48px logo), bold title (tight letter spacing), subtitle, then the form. Optional transparent AppBar with a back button. Tapping outside a field dismisses the keyboard; scrolling dismisses it too. Inputs are filled (surfaceAlt) with 1px hairline-soft outlines, accent 1.5px focus border, danger error border; labels are **not floating**: instead a small UPPERCASE field label (0.6 letter spacing) sits above each field (`AuthFieldLabel`). Errors appear in an `AuthErrorBanner` (error-container strip with error icon, live-region) at the top of the form, plus inline validator messages.

##### Login (`/login`)
- Purpose: sign in to a self-hosted Hoomi server.
- Layout: title "Welcome back", subtitle "Sign in to your Hoomi server. Your data stays where you host it."; error banner (e.g. "Incorrect email or password.", "Too many attempts. Wait a moment and try again.", "Can't reach the server..."); **Server URL** field (URL keyboard, validation "Enter a valid server URL starting with http:// or https://."), an HTTP warning text when insecure ("This server uses HTTP. Use it only for local or trusted development servers."); outlined button "Check Server Connection" + result chip ("Connected" with green check / "Server Not Reachable" red); **Email**; **Password** with show/hide eye; a row with checkbox "Keep me signed in" and text button "Forgot Password?"; full-width 48px filled "Sign In to Hoomi"; optional outlined "Sign in with a passkey" (fingerprint icon; only on supported platforms); optional divider "or continue with" + one outlined button per configured SSO provider ("Continue with {provider}" / "Sign in with single sign-on"); footer "New to Hoomi?" + "Create Account".
- Interactions: Enter moves server -> email -> password -> submit. Failed logins trigger a client-side cooldown (3 failures: 5s, 5: 10s, 10: 30s; server rate-limit also honoured) shown on the primary button as "Try again in {seconds}s"; submit shows "Signing in...". Social login opens the external browser (snackbar "Couldn't open the browser." on failure).
- States: idle, checking connection, submitting (all inputs disabled), error banner, cooldown.
- Design observations: the Server URL field is the very first control on the sign-in form of an app that mostly talks to one default server, which pushes the actual credentials below the fold on small phones; the connection check is a manual button rather than automatic. "Keep me signed in" and "Forgot Password?" share a wrapped row; Forgot Password leads to a dead-end info page.

##### Register (`/register`)
- Purpose: create an account.
- Layout: "Create your Hoomi account" / "Set up access to your home inventory server."; fields Name, Email, **Group Token** (helper "Optional. Paste an invite token to join an existing collection."), Password (show/hide, min 8), Confirm Password ("Passwords do not match"); checkbox list tile "I agree to the Terms of Service" (required: "You must accept the Terms of Service to continue"); filled "Create Account" (spinner while submitting); footer "Already have an account?" + "Sign In Instead". Success snackbar "Account created. Sign in to continue." and back to login. Backend errors e.g. "This server isn't accepting new sign-ups. Ask an administrator for an invite token."
- Design observation: Terms checkbox has no visible link to the terms; the "Group Token" term is jargon vs. "Collection"/"Invite" used elsewhere in the app.

##### Two-factor (`/verify-2fa`)
- Purpose: second login step.
- Layout: title "Two-Factor Verification"; subtitle switches between "Enter the 6-digit code from your authenticator app." and the recovery-code text; either a row of 6 individual PIN boxes (width computed from available space, label "Authentication Code") or a single text field "Recovery Code"; filled "Verify Login Code" ("Verifying code..."); text buttons "Use a recovery code instead" / "Use your authenticator app instead"; "Back to sign in" with back arrow.
- States: validation "Please enter your verification code"; server error "That code didn't work. Check it and try again."

##### Forgot password (`/forgot-password`)
- Layout: title "Forgot your password?", subtitle "Password reset is not available yet. Contact an administrator to reset your password."; an admin_panel_settings icon; filled "Back to sign in". Static informational page.
- Design observation: a screen that offers no recovery path; consider hiding the link or giving contact info.

##### Blocked (`/blocked`)
- Purpose: tells a blocked user to request an unblock.
- Layout: title "Account Blocked", subtitle "Your account has been blocked. Submit a request to the administrator to restore access."; request status card depending on state (schedule icon "Request submitted - ... under review"; check icon "Request approved - ... Tap Check status to continue."; warning icon "Request denied" + admin reason); when no pending request: multi-line **"Reason for unblock request"** text area + filled "Submit Request"; row with outlined "Check status" (refresh) and text "Sign Out" (logout icon). Loading: adaptive spinner.
#### Dashboard

##### Dashboard / Home (`/dashboard`, primary tab 1, module bar chrome, FAB)
- Purpose: at-a-glance home overview composed of reorderable, module-driven sections.
- Layout top to bottom (single `CustomScrollView`, pull-to-refresh):
  1. `CachedStalenessPill` (only when offline/cached): cloud_off icon + "Showing cached data — as of {timestamp}" (relative: "just now", "n minutes ago", "n hours ago").
  2. **Greeting header** (`HoomiOneUiViewingHeader`): time-of-day greeting title ("Good morning, {firstName}" / afternoon / evening; 5-12, 12-18, else), subtitle "Home inventory", and a trailing tune icon button ("Customize dashboard") that opens the customise sheet.
  3. A thin `LinearProgressIndicator` appears under the header while refreshing.
  4. Sections in the user's saved order (default order: Upcoming, Inventory, Expenses, Wardrobe, Pantry, Printing, Subscriptions, Utilities, Maintenance), each only if its module is enabled/permitted and not hidden:
     - **Upcoming**: SectionHeader "Upcoming" with action "Calendar" (if calendar module enabled); a horizontally scrolling row of event chips (~148px wide; accent icon, title, relative date "Today" / "Tomorrow" / date); empty text "Nothing due in the next 7 days". Chip tap opens the source record.
     - **Inventory**: (a) **Home pulse hero card**: full-width card filled with the accent colour, radius 20, label "Total value" (labelLarge, on-accent), large compact-currency number (displaySmall, shrink-to-fit, e.g. "$12K"), caption "Sum of purchase prices · {currency}"; tap opens Reports (or Items if Reports is off). Loading = pale skeleton bar; failed = "—". (b) SectionHeader "Inventory Snapshot" + `StatCardGrid` of KPI `StatCard`s: Total Items, Locations, Tags, Maintenance Due (last only if maintenance enabled), each icon + big number + label, min tile width 132px, columns computed from width; tap opens the list. (c) `GatedStatsSection`: only when payments are enabled and user is not premium - seven blurred, locked tiles (Value by Category, Value by Location, Maintenance Costs, Top Value Assets, Warranty Pulse, Upcoming Maintenance, Lent Items) with lock icon + "Upgrade to unlock"; tap opens `/billing`. (d) **Recent Items**: SectionHeader "Recent Items" + "See all"; list rows (thumbnail/inventory icon, name, meta); empty: icon + "No recent inventory yet" / "New inventory items will appear here after they are added." + "New Item" button; error: inline banner "Recent items could not load. Try refreshing this section." + "Reload Recent Items".
     - **Expenses** (premium-gated section; header + `SubscriptionGuard`): `LowBalanceAlertWidget` (danger-tinted card with warning icon, "Low balance", rows "{account}: balance {amount}" + chevron; hidden when none), `ExpensesDashboardSection` card ("Expenses" + "See all"; three stat cells "This month", "Budgets", "Lowest balance"; skeleton of 3 shimmer cells; empty "No expenses yet — tap + to add a transaction."), `BudgetProgressWidget` ("Budgets" + "Manage"; per-budget row with name, percent of budget used, linear progress bar, warning icon + "Over budget"; empty "No active budgets."), `RecentTransactionsWidget` ("Recent" + "See all"; rows with direction arrow icon (up/down/swap), payee, amount, date; empty "No transactions yet.").
     - **Wardrobe** (premium gated): `WardrobeDashboardCard` (documented in the wardrobe module).
     - **Pantry** (premium gated; sub-widgets individually module-gated): food warnings banner with "View all ({count})"; "Recent Items" food section; "Pantry Expiry" module card (event_busy icon; rows "Expired" / "Expires today" / "Expires tomorrow" / "Expires in {n} days"; empty "Nothing expires in the next 7 days"); "Shopping Lists" card (active list name, progress bar and "{checked} of {total} items checked", checkbox rows toggling items inline, an "Add an item..." text field with + button, "List is empty", empty "No active shopping list" + "New List"); "Recipes" card (recipe rows with chevron; "No recipes yet" + "Add recipe").
     - **Printing** (`PrintingSpoolsWidget`), **Subscriptions** (`SubscriptionTrackerWidget`): module-owned cards.
     - **Utilities** (premium gated; `DashboardModuleCard`s): "Multi-Meter Summary" (meter rows with cost/balance chips, "See all"), "Consumption Trend" (per-meter sparkline `LineChart` with area fill, latest value + unit), "Cost Breakdown" (meter dropdown + donut `PieChart` with segments Base / Overage / Standing and total in the centre), "Ingestion Health" (per-meter status chip "Fresh" / "Stale > 24h", "Last reading: {date}").
     - **Maintenance**: "Maintenance Alerts" + "See all"; alert tiles with item name, `_DueChip` (warning icon + "Overdue" or event icon + "Upcoming"/"No date"); empty "No maintenance due" / "Items with upcoming maintenance will appear here when they need attention."
  5. **All-hidden empty state**: tune icon, "Your dashboard is empty" / "Every section is hidden. Choose what to show here." + "Customize dashboard" button.
  6. **Discover modules card** (`HoomiCard`, dismissible with X): explore icon, "Discover more modules", "You have {count} more modules available to turn on.", up to 4 action chips + "+{count} more", tonal "Browse modules" button.
  7. Floating Action Button: quick-create (+). The last block has extra bottom padding (~88px) to clear the FAB.
- Interactions: pull-to-refresh refreshes every section; tap any card/row to deep-link; chips scroll horizontally; See-all text buttons; tune icon opens customise sheet; checkbox/add field inside the shopping card mutate data directly from the dashboard.
- **Customize dashboard sheet** (bottom sheet): title "Customize dashboard", text button "Reset to default", helper "Drag to reorder. Switch off the sections you don't need.", `ReorderableListView` where each tile has a drag_indicator handle ("Drag to reorder {section}"), section icon + name and a Switch, plus filled "Done".
- States: whole-screen `LoadingView` "Loading your dashboard..." on first load; whole-screen `ErrorView` "Hoomi could not load your dashboard. Check the connection and try again." + "Reload Dashboard"; per-section inline error banners with their own Retry (each section fails independently); per-section skeleton/spinner; offline pill described above; no-collection state (below); premium locked states.
- Responsive: **1 column** under 840 wide; **2 columns** from 840 when each column can be >= 300px (scaled by text size); **3 columns** from 1400 when each >= 360px. Multi-column mode uses a weight-balanced masonry (Expenses weight 4, Inventory list/Pantry/Utilities/Wardrobe 2, Printing/Subscriptions/Maintenance 1.5, Upcoming 1); Upcoming and the Inventory summary (hero + KPI grid) span full width. Max content width 1320, side margins >= 24.
- Design observations: very long single scroll on phone (up to ~10 section groups with 3-5 widgets inside Pantry/Utilities/Expenses); the greeting header consumes ~26% of the screen height before any data. Section header styles differ: some sections use an UPPERCASE `SectionHeader`, others (Expenses, Budgets, Recent, module cards) put their title inside the card with a "See all" text button, so hierarchy is inconsistent. Premium-gated sections show a header and then the guard content. Four different empty-state treatments exist (EmptyStateView, DashboardCardMessage with action, plain text, hidden). The only accent-filled block is the Total value hero, which draws the eye to a purchase-price sum that is the least actionable item on the page. Charts are tiny non-interactive sparklines/donuts (touch disabled).

##### No collection / failed to load (shown inside `/dashboard` when the user has no home)
- Layout: centred card max 480 wide: icon (home_work_outlined, or cloud_off_outlined on load failure), title "No home found" (or "Couldn't load your home"), body "You aren't a member of any home yet. Create your own, or join one with an invite from someone in your household." (or "Check your connection and try again."), buttons stacked at 48px minimum height: filled "Create a home", outlined "Join with invite code", text "Sign out". In the failure variant the primary action is a filled "Retry" and "Sign out" remains.
- Sheets opened: **Create a home** (title, field "Home name" hint "e.g. Our apartment", "Create home" filled button, "Cancel", inline error text; errors like "You've reached the number of homes your plan allows." / "You're offline...") and **Join a home** (body "Enter the invite code, or paste the invite link someone shared with you.", field "Invite code or link", "Join home"; many specific errors: expired, used up, already a member, member limit reached). Success snackbar "Welcome to {name}".
- Same two sheets are reachable from the collection switcher.
#### Search

##### Global search overlay (no route; opened by the app-bar / sidebar search icon, or Ctrl/Cmd+K / Ctrl/Cmd+F)
- Purpose: one search box across every module plus screen-name navigation.
- Presentation: full-screen dialog (`showGeneralDialog`) that **slides down from the top** over a 54% scrim (300ms, zero when reduce-motion); content max width capped for tablets/desktop.
- Layout: AppBar with a text field (hint "Search...", leading search icon, trailing X that reads "Clear search" while text exists, otherwise closes the overlay). Body:
  - Empty query: a "Recent" header with "Clear recent" text button and a wrap of history-icon `ActionChip`s of past queries; below/instead an `EmptyStateView` "Search everything" / "Find items, pantry, shopping, expenses, screens and more"; on desktop a tip line "Tip: press {shortcut} anywhere to open search".
  - Under 2 characters: "Search everything" / "Type at least 2 characters to search".
  - Results (debounced 400ms): a thin 2px linear progress at the top while loading; grouped sections with small section headers - Inventory, Locations, Tags, Maintenance, Food, Supplies, Recipes, Shopping Lists, Stores, Wardrobe, Expenses, Accounts, Subscription Tracker, 3D Printing, Printers, Utilities (meters and readings) - then a **"Screens"** section that matches module/screen names for navigation. Each result is a `SearchResultTile`: 40px accent-soft circle with the kind's outlined icon, title (up to 2 lines, the matched substring bold + accent colour), optional one-line subtitle, chevron. Only sections for enabled/permitted modules appear.
- Interactions: tap result -> closes overlay and pushes the detail route (maintenance/reading results navigate to their parent item/meter); tap recent chip re-runs query; clear recent.
- States: loading bar; "No results" / "Try a different search term" (search_off icon); failure inline notice with Retry ("Could not load results. Try again.", or "You're offline. Connect to the internet to search." with cloud_off icon); partial-failure notice when some sections fail while others return.
- Design observations: results are a flat list of ~16 type sections with equal visual weight and no type filter chips or "show more" per section; no keyboard-visible scope; no preview thumbnails (icon only) even for inventory items; screen results are mixed in at the bottom so a query like "tags" may show data hits first and the Tags screen last.

#### Scanner

##### Scanner (`/scan`, standalone, no shell chrome)
- Purpose: scan a Hoomi QR label or an item barcode and jump to the matching item/location/spool.
- Layout (camera view): full-bleed live camera preview. Over it: a `_TopBar` with a circular overlay back/close button (tooltip "Close scanner"), centred title "Scan" and on the right a switch-camera icon and a torch (flash_on/flash_off) icon button, all on dark translucent circular backgrounds. A viewfinder **scan window** (square, 70% of the shorter side clamped 200-320px, centred at 45% of the height, radius 12) cut out of a 60% black scrim, outlined 2px in the accent colour with 4px white rounded corner brackets. Instruction text "Point camera at a QR code or barcode". A bottom panel (max 560 wide) with a text field styled for dark surface: hint "Enter a barcode or QR value", trailing search icon button "Look up". While resolving, a centred busy indicator "Looking up code...".
- Interactions: auto-detect on scan; manual entry; torch; switch camera. Resolution outcomes: Hoomi item/location/spool label -> pushes that detail route; item in another collection -> sheet; unknown -> sheet or snackbar "Unknown code - not a Hoomi item"; network failure snackbar "Couldn't look up this code. Check your connection and try again.".
- Sheets: **Item Not Found** (`ScanNotFoundSheet`, max 480 wide: search_off icon, "Item Not Found" / "Hoomi could not match this code to an existing item.", a "Scanned code" display, filled "Add Item" (+, opens new-item form prefilled with the code) and outlined "Scan again"; variant "Item not available" (link_off icon, "This label belongs to an item that was deleted or is in another collection. Switch collections and scan again.")) and **In another collection** (`ScanOtherCollectionSheet`: swap icon, "In another collection", "This item isn't in the collection you're viewing. Switch collections to open it.", a Card with folder icon + collection name/item, filled "Switch and open" (open_in_new); snackbar "Switched to {name}").
- States: camera permission denied -> `CameraPermissionView` (empty-state: no_photography icon "Camera Access Required" / "Hoomi needs camera access to scan codes. Grant permission in Settings." + filled "Open Settings" + outlined "Try again"; other errors "Camera unavailable" / "Hoomi couldn't start the camera. You can still enter a code below." + "Try again") with the manual lookup field still available under it; desktop/web -> `DesktopScannerFallback` ("Camera scanning is available on mobile devices" / "Use manual lookup on desktop by entering a barcode or QR value." + manual form); when the page is not the visible route the busy state pauses.
- Design observation: the manual field sits at the bottom, over the camera feed, where the on-screen keyboard will cover the viewfinder; the top bar relies on icon-only buttons.

##### Spool QR scanner (`/scan/printing`)
- Same camera view component with title "Scan spool QR", instruction "Point your camera at a Hoomi spool label", manual hint "Or paste a spool link", button "Look up spool". Success pushes the spool detail; failure snackbar "This code doesn't point to a Hoomi spool".
- Food barcode scanner (`/scan/food`) is owned by the Pantry/food module.

##### QR label sheet (component; opened from item/location detail via `QrLabelButton`)
- A filled "Generate QR Label" button (qr_code icon) opens a Dialog on wide screens or a bottom sheet on phones: title "QR Label", the rendered QR code (`QrImageView`, semantics "QR code for {itemName}") and a wrap of three 48px outlined buttons: Save to Gallery (save_alt), Share (share, anchored popover on iPad), Print (print_outlined). Snackbars: "QR label saved to gallery", "Could not save label. Check storage permissions.", "Could not share label.", "Could not print label.".

#### Notifications (inbox + preferences)

##### Notifications inbox (`/notifications`)
- Purpose: in-app notification feed.
- Layout: AppBar (back; title "Notifications"; actions: done_all "Mark all read" (disabled when nothing unread) and tune "Notification Preferences"). Under it a **filter bar** of two `ChoiceChip`s: "All" and "Unread ({count})". The list is grouped by day with small headers "Today", "Yesterday", "Earlier". Each row = `NotificationTile` (Card): 40px circular icon badge in a topic colour at 15% alpha (icon mapped from topic: inventory, warranty, maintenance, location, pantry, shopping, recipe, subscription, printing, utilities, expenses, wardrobe, warning/error/success), title (bold + 10px accent dot when unread, up to 2 lines), message (up to 3 lines; ink colour when unread, soft otherwise), and a relative time ("Just now", "n minutes ago", "n hours ago", "n days ago", then a medium date).
- Interactions: tap marks read and navigates to the related record (topic -> route mapping); **swipe to delete** (red background with delete icon + "Delete") with snackbar "Notification deleted" + "Undo"; also exposed as a screen-reader custom action; pull-to-refresh; infinite scroll with footer progress bar or "Could not load more notifications." + Retry; Mark-all-read; chip filter.
- States: loading spinner; `ErrorView` "Could not load notifications. Pull to refresh."; empty (Unread filter): mark_email_read icon, "No unread notifications" / "You have read everything. Switch to All to see earlier notifications." + "Show all"; empty (All): notifications_none icon "All caught up" / "No notifications yet. Check back later."; max content width capped on large screens.
- Design observations: swipe-to-delete is the only delete path for sighted users (no multi-select); no per-notification overflow or "mute this type"; titles lack grouping by module.

##### Notification preferences (`/notifications/preferences`)
- Layout: AppBar "Notification Preferences"; centred column (max width) of Cards: (1) a nav card "Notification Channels" - "Push, email digest and quiet hours" (tune icon, chevron -> channel settings); (2) one `_TopicCard` per event topic (Low stock, Warranty expiring, Maintenance due, plus any extras the server returns) each with two switch rows "In-app notifications" and "Webhook notifiers" ("Also send this alert to your webhook notifiers"); (3) "Webhook triggers" card: explainer "Choose which alerts each webhook notifier sends. If none are chosen for an alert, every active notifier sends it." and, per notifier, a webhook-icon row with checkboxes per alert. 2px linear progress while saving; optimistic updates are reverted on failure with snackbar "Could not save that change. It was undone."
- States: spinner on first load; `ErrorView` on failure.
- Design observation: the "Webhook triggers" matrix is a dense checkbox grid; the fallback rule (no selection = everything) is easy to misread.

##### Notification channels (`/settings/notification-channels`)
- Layout: AppBar "Notification Channels" with a "Save" text button (spinner while saving); centred list (max 720): switch tiles "Push Notifications" and "Email Digest", a "Quiet Hours" section with helper text about the device's time zone, and two tappable time tiles "Start" and "End" (value or "Off"; opens a time picker; X icon clears). Snackbar "Channel settings saved". Spinner / `ErrorView` + retry states.
- Design observation: Save is an explicit AppBar action while switches in sibling screens (preferences) auto-save; inconsistent save model.

#### Shared (public viewer)

##### Shared item viewer (`/shared/:token`, public, no login; wardrobe shares use `/shared/wardrobe/:token` in the wardrobe module)
- Purpose: read-only page for a link someone shared from an inventory.
- Layout: AppBar titled with the collection name (fallback "Shared inventory") and a text button "Open Hoomi" at the end. Body (max content width, pull-to-refresh): meta rows "Shared by {name}", "Available until {date}", "{n} items"; a search field "Search shared items" (clear X); a list of item `Card`s each with a thumbnail (network image, inventory icon fallback), name, "Qty {n}", asset id "#...", location row (pin icon + name, 1 line), description (2 lines) and tag pills (secondaryContainer chips). Paging footer: spinner or "Retry".
- States: loading; empty share "No items in this share" (inventory icon); search with no hits `No items match "{query}"`; expired link (link_off icon) "This link has expired" / "Ask the owner to share a new link."; not found (search_off) "Link not found" / "It may have been removed, or the link is incomplete."; generic `ErrorView` "Couldn't load the shared items.".
- Design observations: items are not tappable (no detail view), so the page is a static list; branding is limited to an AppBar button; the page uses stock Material cards rather than `HoomiCard`.
#### Profile and Security

##### Profile (`/profile`, standalone, AppBar "Profile")
- Purpose: account overview with links to edit/password/security.
- Layout (`ResponsiveScaffold`, pull-to-refresh): `HoomiOneUiViewingHeader` "Profile" / "Your account details and sign-in security."; an **identity block** (88px `ProfileAvatar` - circular avatar with initials or "?" fallback, display name or email, email; switches from row to stacked column under 420px or at large text); then a `SettingsCard` of three `SettingsTile`s: **Edit** ("Update your display name and email address."), **Change Password** ("Choose a new password for signing in."), **Security** ("Manage sign-in methods, sessions, and account security."). On wide layouts identity and actions sit side by side (5:4 flex).
- States: `LoadingView` "Loading profile..."; `ErrorView` "Hoomi could not load your profile. Check the connection and try again." + "Reload Profile".
- Design observation: the same three actions are also in the More menu's Account group, and the More menu's profile focus block is itself the only entry to this page, so this page is a pure router with no data beyond name/email.

##### Edit profile (`/settings/edit-profile`)
- Layout: AppBar "Edit Profile"; `HoomiOneUiFormSection` "Account" ("Update the name and email address associated with your account."): avatar preview, **Display Name** (person icon) and **Email Address** (mail icon) fields; submit bar with "Cancel" and "Save Changes".
- Interactions: back with unsaved changes opens an AlertDialog "Discard changes?" ("Your profile changes haven't been saved. If you leave now, they will be lost.") with "Keep editing" / "Discard". Success snackbar "Profile updated successfully."; field errors "Enter a display name before saving.", "Enter a valid email address.", "This email is already used by another account."
- States: loading / error as above; inline error banner when save fails.

##### Change password (`/settings/change-password`)
- Layout: AppBar "Change Password"; three password fields with eye toggles - **Current Password**, **New Password** (min 8), **Confirm New Password** - and a filled "Update Password" button (spinner while saving). Success: pop + snackbar "Password changed successfully."; mismatch "New password and confirmation do not match."
- Design observation: no strength indicator or requirements hint beyond the length validator; uses stock Material outlined fields while login/register use the custom filled auth fields (two visual systems for password inputs).

##### Security (`/profile/security`)
- Purpose: manage 2FA, passkeys, linked accounts, sessions, audit log and account deletion.
- Layout: AppBar "Security"; pull-to-refresh; header "Security" / "Manage how you sign in, review account activity, and protect your data."; two groups (stacked on phone, side-by-side on wide): **Sign-in security** and **Activity and account**.
  - Sign-in security: `SecurityMethodCard`s/`SettingsCard`s - (1) **Authenticator App**: if off, text "Two-factor authentication is not enabled. Add an extra layer of security to your account." + filled "Enable 2FA"; if on, check status line "Two-factor authentication is enabled", recovery-code count line (warning icon when low: "n recovery codes left" / "No recovery codes left"), outlined "Regenerate Recovery Codes", danger text button "Remove Authenticator". The setup step shows a QR code (`QrImageView`), "Open in authenticator app", a copyable "Secret key" row, a 6-digit code field and Cancel. (2) **Passkey / WebAuthn** (only if the server supports them): intro text, list of passkey tiles (key icon, name or "Passkey", "Last used {date}"/"Added {date}", popup menu Rename / Remove), "Add a passkey" outlined button, or "To add a passkey, open Hoomi in a web browser." where unsupported. (3) **Linked Accounts**: `SettingsCard` listing linked providers with an unlink icon button, "No linked accounts", and "Link another account" row which opens a "Choose a provider to link" sheet.
  - Activity: **Active Sessions** `ExpansionTile` (devices icon; per-session `ListTile` with device icon, "device · browser" text, "This device" chip, "Expires {date}", red logout icon "Revoke session"; empty "No active sessions found."; outlined "Sign out all other devices"), **Recent Security Events** `ExpansionTile` (history icon; tiles with event icon + label such as "Successful sign-in", "Password changed", "Two-factor authentication turned on/off", "New recovery codes created", "Linked account added/removed", "Email address changed", "Session signed out", "Failed sign-in attempt", "Passkey added/removed"; "Show older events"; empty "No recent security events."), and a **Danger Zone** header with a `SettingsTile` "Delete Account" (delete_forever icon, subtitle "Permanently delete your account and all associated data. This action cannot be undone.").
- Dialogs/sheets: confirmation bottom sheets (`ConfirmDeleteSheet`) for regenerate codes ("Create new recovery codes?"), remove authenticator, revoke session, sign out other devices, remove passkey, unlink account; **Recovery Codes** non-dismissible sheet (key icon 32px, "Recovery Codes", "Save these codes somewhere safe. Each code works once... They won't be shown again.", codes in a wrap, "Copy All", "I've saved them"); **Delete Account** sheet ("Delete Account?", "Type your email address to confirm:", field "Account email", filled red "Delete Account", "Cancel"); **Re-authentication dialog** (AlertDialog "Confirm it's you" - password or "2FA or recovery code" field with toggle "Use a 2FA or recovery code instead", error "That didn't match. Try again.", Cancel / Confirm) used for sensitive actions.
- States: per-section spinner/inline banners "Failed to load security settings." + Retry, "Failed to load sessions" / "Reload sessions", "Failed to load events" / "Reload events"; generic failure snackbar "Hoomi could not complete that security action. Check the connection and try again."
- Design observations: this is the densest user-facing settings screen (about 6 stacked cards); status is expressed with a mix of icon+text lines, expansion tiles and tiles. The Danger Zone is the same visual weight as other tiles (no red treatment beyond the label) and two collapsed ExpansionTiles hide activity by default.

#### Preferences (data-only module)
- `lib/features/preferences` contains only a model, API, repository and controller for per-user preferences; it has **no screens**. User-facing preference controls live in the More menu (theme, language), Appearance and Notification screens.

#### Settings and collection management

Entry points: the **More menu** (listed above) - there is no separate settings landing page; `/settings` simply renders the More menu. Most sub-screens use `ResponsiveScaffold` (centred max-width column, AppBar with back) and the same list-screen skeleton: optional `AuthErrorBanner` for permission/operation errors at the top, pull-to-refresh list, `LoadingView`, `ErrorView` with retry, `EmptyStateView` with an icon, title and a permission-dependent subtitle, and an **extended FAB** for create actions that is hidden when the user lacks the permission. Destructive actions use `ConfirmDeleteSheet` (bottom sheet) in most places but plain `AlertDialog`s in Tools, Trash (restore all), Subscription (cancel), Notifiers (edit form) and API keys (secret reveal).

##### Appearance (`/appearance`, standalone)
- Purpose: theme/accent/density customisation.
- Layout: AppBar "Appearance"; `SectionHeader` + card groups: **General** (Theme chips Light/Dark/System, Language chips System/English/German/Arabic); **Accent Color** (a card of tiles each with a 16px-radius colour swatch + name + check for the selected: Terracotta, Forest, Indigo, Graphite, Tan; then "Custom accent color" tile showing the hex or "Default palette" with a clear X "Reset" and tapping opens a colour-picker dialog with primary/accent/custom/wheel tabs); **Card Style** (choice chips Flat / Outlined / Elevated); **Density** (Compact / Comfortable / Cozy); **Bottom Bar Style** (Notched / Flat / Liquid Glass).
- Interactions: every choice applies immediately app-wide and is persisted locally; no live preview card.
- Design observation: the screen changes the whole app but shows no sample of a card/list/bottom bar, so Card Style / Density / Bottom Bar choices are abstract labels; Theme and Language are duplicated here and in More.

##### Modules (`/settings/modules`)
- Layout: AppBar "Modules"; helper text "Turn modules on or off. Core modules are always on."; a grid of `ModuleCard`s (same card as onboarding: icon, name, descriptor; enabled = accentSoft + accent border; core locked). Toggles apply immediately.

##### Collection settings (`/settings/collection`)
- Layout: AppBar "Collection Settings" with "Save" text button (spinner while saving); pull-to-refresh; if the user lacks `settings:edit` an `AuthErrorBanner` "Only members who can manage collection settings can change these." and the fields are disabled; `SettingsCard` with fields **Collection Name**, **Currency** (`CurrencyPickerField`, "Select a currency."), **Warranty Alert Days** (number, suffix "days", helper "How many days before a warranty ends you get a reminder. 0 = on the day itself.", validator "Enter a number from 0 to 365."). Success snackbar "Collection settings saved."
- States: linear progress while loading; `ErrorView` "Collection settings could not be loaded. Pull down to retry."

##### Members (`/settings/members`)
- Layout: AppBar "Members"; search field "Search members..."; list of `MemberListTile` (avatar with initial/name, "{name} (you)" for self, email/role subtitle, trailing popup menu "Actions for {name}" with "Change role" and "Remove Member" - hidden when the user can't manage or for themselves; spinner while the action runs). **Role picker sheet** "Role for {name}": `RadioListTile`s of roles with description. Remove -> `ConfirmDeleteSheet` "Remove {name}?" / "This member will lose access to the collection."
- States: loading; error "Members could not be loaded. Pull down to retry."; empty "No members yet." / "Invite someone using the Invitations screen."; empty search "No members match your search."

##### Invitations (`/settings/invites`)
- Layout: AppBar "Invitations"; extended FAB "Create Invitation" (person_add icon; permission gated); list tiles per invitation (link/link_off icon, "Invitation link", "Expires {date}" or "Expired", "n uses left"/"No uses left", red delete icon with "Delete invitation?" confirm sheet). A hint "A link is shown only when you create it. Lost one? Delete it and create a new invitation." explains why tokens aren't listed.
- **Create sheet** "New Invitation": text "New members join with the Member role. You can change it later under Members.", chips for "How many people can use it" (uses) and "Valid for" (1 / 7 / 30 days), filled "Create Invitation" (link icon). Then a **link sheet**: title "Invitation link ready", body "Send this link to the people you want to invite. It is shown only once, so copy or share it now.", outlined "Share" and filled "Copy link"; snackbar "Invitation link copied."
- States: loading / error "Invitations could not be loaded." / empty "No active invitations." + "Create an invitation to add someone."

##### Roles (`/settings/roles`)
- Layout: AppBar "Roles"; extended FAB "Create"; an info banner (info icon) "Built-in roles keep their names, but you can change what they allow (except Owner). Create a custom role for anything else..." or "Only administrators can manage roles."; list of `RoleListTile` (lock icon + "System" tag for built-ins, shield icon for custom; "n members"; red delete icon -> "Delete role?" sheet; deleting a role with members shows a snackbar "n members still have this role. Give them another role first.").
- **Role editor sheet** ("Create Role" / "Edit Role"): "Role name" (disabled helper "Built-in role names can't be changed."), "Description", then "Permissions" as a list of `ExpansionTile`s per category (title + "{selected} of {total}" counter), each permission a `CheckboxListTile`; "Create"/"Save" button.
- Design observation: permissions are a very long nested checkbox list inside a sheet; no "select all in category" or search.

##### API keys (`/api-keys`, standalone)
- Layout: AppBar "API Keys"; extended FAB "Create API Key"; list of key tiles (key icon / key_off when expired, name, "Created {date} · Last used {date}"/"Never used", "Expires {date}"/"Expired", delete icon -> "Delete API Key?" sheet "This key will stop working immediately. This cannot be undone."). **Create sheet** "New API Key": "Key Name" (hint "e.g. My App Integration"), "Inventory access" chips (None / Read only / Read & write, availability depends on the user's permissions), "Notifications access" chips, "Expires after" chips (Never / n days), "Create API Key". Then a non-dismissible AlertDialog "API Key Created" - "Copy this key now — it will not be shown again." with "Copy and Close"; follow-up snackbar "Keep this key secret — treat it like a password."
- States: loading, error "Could not load API keys. Try again.", empty "No API keys yet" / "Create an API key to integrate with external services."

##### Webhook notifiers (`/settings/notifiers`)
- Layout: AppBar "Webhook Notifiers"; extended FAB "Add"; list of `NotifierListTile` (type icon: Discord forum, Slack tag, Telegram, Gotify bell, generic webhook; name; "Active"/"Inactive" status; trailing Switch + popup menu "Test notifier" / "Edit Notifier" / "Delete" (-> sheet 'Delete "{name}"?')). Snackbars "Test notification sent." / "Test failed."
- **Add/Edit dialog** (AlertDialog "New Notifier" / "Edit Notifier"): Name, Type dropdown (Generic, Discord, Slack, Telegram, Gotify, each with an icon), type-specific fields (Generic: "Shoutrrr URL" helper "Use the full Shoutrrr URL for your endpoint."; Discord: "Webhook token" + "Channel ID"; Slack: "Slack webhook URL"; Telegram: "Bot token" ("Copy this value from BotFather.") + "Chat ID"; Gotify: "Host" ("For example, gotify.example.com") + "App token"), an "Active" switch, Cancel / Add|Save (disabled until required fields are filled).
- States: loading / error / empty "No webhook notifiers yet." + "Add one to send alerts to Discord, Slack, Telegram and more."

##### Shared links (`/settings/shares`)
- Layout: AppBar "Shared Links"; extended FAB "Create" (add_link); tiles (link/link_off icon, "Whole collection" or "Selected items", "Created {date}", "No expiry"/"Expires {date}"/"Expired", tap copies the link ("Link copied to clipboard."), delete icon -> "Revoke share link?" sheet). **Create sheet** "Create share link": "Anyone with the link can browse every item in this collection, without prices or private details."; an expiry `ListTile` (event icon, "No expiry"/"Expires {date}", subtitle "Select an optional expiry date.", X "Remove expiry date" or chevron, opens date picker), filled "Create". Result link sheet "Share link ready" (Share / Copy link).
- States: loading / error / empty "No share links yet." + "Create a link so anyone can browse this collection."
- Design observation: list tiles can show scope "Selected items" but the create sheet only offers an expiry date (no scope or item picker).

##### Tools (`/settings/tools`)
- Layout: AppBar "Tools"; `AuthErrorBanner` for failures ("Operation failed."); groups: **Import, export & backup** ("Imports / Exports" - "Download items as a spreadsheet."; "Backup" - "Download all data as a backup file." shown only for superusers or `backups:view`); **Utilities** (maintenance actions, each tile with icon, title, subtitle, a spinner while running, confirmation AlertDialog with "Cancel"/"Run": "Ensure Asset IDs", "Set Primary Photos", "Create Thumbnails", "Zero Datetimes", "Ensure import references"; results via snackbars "Done. Nothing needed changing." / "Done. n items updated."); **Danger Zone**: "Wipe Inventory" ("Permanently delete every item in this collection.") opening a `_WipeConfirmDialog`: warning icon, explanation, three checkboxes "Also delete all tags / locations / maintenance records", a "Type DELETE to confirm" field, red "Delete all items".
- Design observation: the maintenance utilities (e.g. "Zero Datetimes") use developer-ish names and are mixed with user-facing import/export; the Wipe dialog is the strongest friction in the app (type-to-confirm) while other destructive actions are one-tap sheets.

##### Imports / Exports (`/settings/imports`)
- Layout: AppBar "Imports / Exports"; two `Card`s: "Export items" ("Download your items as a CSV spreadsheet.", tonal button "Export CSV") and "Import items" ("Upload a CSV file to add or merge items.", tonal "Choose CSV file"); footnote "Imports use the same CSV format as exports."; `LoadingView` while busy; snackbars "Items exported.", "Imported n items.", "Export failed. Try again.", "Import failed. Check the file and try again."
- Design observation: no import preview, column mapping or progress; success/failure is only a snackbar.

##### Trash (`/settings/trash`)
- Layout: AppBar "Trash" with an "Empty trash" sweep icon (permission gated: `items:delete`); extended FAB "Restore All" (restore icon); an explanatory banner "Deleted items stay here for a while, then the server removes them for good."; tiles (inventory icon, item name, "Deleted {date}", "Removed for good on {date}", restore icon "Restore", delete_forever icon "Delete forever"). Confirmations: sheet "Empty the trash?", AlertDialog "Restore All Items?", sheet 'Delete "{name}" forever?'.
- States: loading / error "Could not load trash." / empty "Trash is empty." + "Deleted items appear here and can be restored." Note: a separate `/trash` route (TrashBinScreen in the items module) is a second trash UI.

##### Notification log (`/settings/notification-log`)
- Layout: AppBar "Notification Log" with overflow menu (Export CSV, Retry Failed, Clear history -> sheet "Clear notification history?"); filter bar of two dropdowns "Event" (All topics / topics) and "Status" (All statuses / Sent / Failed) - side by side or stacked under 420px / large text; list of entries (status icon check_circle "Sent" or error "Failed" with a tooltip "Delivery failed. Technical details are available in secure diagnostics.", notifier name or "Deleted notifier", event, timestamp); "Load older entries" button; linear progress while clearing.
- States: loading / error "Notification history could not be loaded." / empty "No notification history" ("Notifications sent to your configured notifiers will appear here.") or "No matching entries" ("Try a different topic or status filter.").

##### Subscription (`/settings/subscription`, shown only when payments are enabled)
- Layout: AppBar "Subscription"; pull-to-refresh list: **Plan card** ("Current Plan", tier name Free / Premium / Self-Host, status dot + "Active"/"Trial"/"Expired"/"Cancelled"/"Suspended"/"Inactive", "Renews: {date}"/"Expires: {date}", past-due text "Your last payment didn't go through. Update your payment details to keep your plan.", filled "Upgrade Plan" -> `/billing`); **Usage** section with `_UsageMeter`s ("Collections", "Storage (MB)", "AI requests this month": "{used} / {max}" or "Unlimited" with linear progress); **Billing history** list (receipt/error icon, description or "Payment", date, "Payment failed"); **Cancel Subscription** section (title, body, outlined button) which opens an AlertDialog "Cancel Subscription" / "Are you sure you want to cancel? You will retain access until the end of the billing period." Snackbar "Subscription cancelled."
- States: loading; error "Could not load subscription details."; usage failure inline "Usage couldn't be loaded. Pull down to try again."; usage loading bar.

##### About (`/settings/about`)
- Layout: AppBar "About"; one `SettingsCard`: "Version" (info icon, build string), "Open Source Licenses" (code icon, opens Flutter's built-in license page), "Privacy Policy" (privacy_tip icon, open_in_new trailing; external link; snackbar on failure).
- Design observation: very sparse - no logo, no server version, no support/contact link.

##### Sync diagnostics (`/sync-diagnostics`, standalone)
- Purpose: offline-sync status and troubleshooting for power users.
- Layout: AppBar "Sync diagnostics" with refresh icon; `ListView` of: **Status card** (`Card`: state icon (cloud_done / cloud_off / sync / sync_problem), "Online"/"Offline", engine state "Idle" / "Pushing changes" / "Pulling updates" / "Error", `_LabeledRow`s "Last successful sync" ("Not synced yet" / "Last synced {relativeTime}") and "Last error" with a friendly message, filled "Sync now" (sync icon / spinner) and outlined "Retry failed"); **Changes** section (heading with count; each pending mutation as a Card/ListTile "Create/Update/Delete {entity}" with "Queued {time}" or "Failed after n attempts" and a retry icon; empty "No changes are waiting to sync."); **Attachments** (queued/active/failed upload rows with progress bar and retry; empty "No attachments are waiting to upload."); **Conflicts** (warning-coloured compare_arrows tiles "{entity} conflict resolved ({kind})" e.g. "server newer", "local newer", "merged", with a check_circle "Mark as reviewed" button; empty "No conflicts need review."); **Modules** (cached-data rows per module with storage icon; empty "No cached data yet.").
- Responsive: label/value rows switch from side-by-side to stacked under 360px or large text.
- Design observations: highly technical vocabulary (LWW kinds, entity keys like `spool_measure`) surfaces to end users; the status card is the only prominent element and sections are plain stacks of Cards with no collapse.
#### Payments (paywall, only meaningful when `Env.paymentsEnabled`)

##### Paywall / plans (`/billing`, standalone; reached from "Upgrade" buttons, locked tiles, Settings > Subscription)
- Purpose: choose a subscription tier and buy it.
- Layout: plain AppBar (back only, no title); content centred (max 1080): title "Choose Your Plan", subtitle "Pick the subscription that matches how you manage your home inventory."; three `TierCard`s - **Free** ("Free forever", feature rows: Inventory management, Dashboard insights check; Premium modules, Custom server connection crossed out; CTA "Current Plan" when current), **Premium** (flagged with a "Recommended" chip, "$4.99 / month", rows: Inventory management, Dashboard insights, Premium modules, Purchase restoration; CTA "Get Premium"), **Self-Host** ("$149 one-time", rows incl. "Custom server connection"; CTA "Get Self-Host" which pushes the self-host wizard). Each card has a tier-specific decoration (`BoxDecoration` per tier), `FeatureRow`s (check_circle_outline vs remove icon, semantic "Included feature"/"Not included") and a `PurchaseLoadingButton`. Under the cards: text button "Restore Purchases" (restore icon, spinner "Restoring...").
- Layout rules: compact/medium = cards wrap two per row; expanded = all three in one row.
- Interactions: Get Premium opens checkout in the browser (snackbar "Checkout opened in your browser. Your plan updates when you return to Hoomi."); a linear progress bar + "Activating your subscription..." shows while waiting for the purchase stream; restore shows "Purchases restored." / "Hoomi could not restore purchases right now."
- States: `LoadingView` "Loading plans..."; `ErrorView` "Hoomi could not load subscription plans." + Retry; error text "The purchase could not be started. Try again in a moment."; current tier highlighted; buttons disabled while busy.
- Design observations: prices are hard-coded strings in the localisation files rather than store-localised prices; the AppBar has no title; there is no feature comparison table beyond four bullets and no trial/cancellation messaging on the page itself; "Premium modules" is vague.

##### Self-host purchase wizard (`/billing/self-host-purchase`)
- Layout: AppBar "Self-Host Setup"; centred column (max 560) with a `WizardStepIndicator` (3 steps) and per-step content: (1) "Purchase your Self-Host license" - "A one-time license lets you run Hoomi on your own server. After purchase you'll connect the app to it." + `PurchaseLoadingButton` "Purchase Self-Host License" / "Open Checkout"; (2) "Enter your server URL" - "Server URL" field (helper "Use the full address, including http:// or https://", hint `https://hoomi.example.com`) + "Continue"; (3) "Verify your server" - `HealthCheckResultView`: spinner "Checking server health...", success "Your server is reachable. You can finish setup now." + "Finish", failure "Hoomi could not reach that server." + "Retry" / "Go Back". Snackbar "Self-host server saved successfully."
- Validation: "Enter a server URL before continuing.", "Enter a full address, like https://hoomi.example.com".

##### Subscription guard (component used across the app)
- `SubscriptionGuard` wraps premium content. If the user lacks the tier it shows either an inline **upgrade prompt** (centred, max 400: lock icon, "Feature locked", "Upgrade your plan to unlock this feature.", filled "Upgrade to {tier} to access {featureName}" / "Upgrade" with workspace_premium icon -> `/billing`) or a **blurred overlay** (4px blur over the real content with lock icon and "Feature locked"); while loading it shows a spinner/"Loading..." and on failure "Couldn't verify your access to this feature." / "Couldn't verify your access to {featureName}." with Retry. `TierBadge` is a small Chip (Free / Premium / Self-Host) used in the More profile block.

#### Admin panel (superusers; also Backup for users with `backups:view`)

All admin routes live inside one `AdminShell` (route prefix `/admin`, wrapped in an offline guard; non-admins are redirected to the dashboard). Entry is from the More menu (6 of the 11 admin pages are linked there) or the deep link.

##### Admin shell (`/admin`, `/admin/users` ...)
- **Compact/medium (<900)**: AppBar "Admin Panel" with a menu icon (carrying a count badge of pending unblock requests, caps at "99+") opening a Material 3 `NavigationDrawer` (title "Admin Panel" + 11 destinations), plus a home icon action ("Back to dashboard"). **Expanded (>=900)**: AppBar with a back arrow ("Back to dashboard") and a permanent 304px `NavigationDrawer` panel at the start with a 1px divider.
- Destinations (outlined icon, filled when selected): Users, Unblock Requests (badge), Subscriptions, Collections, Branding, Landing Page, Auth Providers, AI / MCP, Backup, Modules, Instance settings. `/admin/support-links` reuses the Branding page on its second tab and `/admin/mcp-config` is an alias of AI / MCP.
- Shared page pattern (`AdminSectionBody`): `HoomiOneUiViewingHeader` (title + one-sentence subtitle) at the top of a pull-to-refresh sliver list, max width 960 for list pages and 720 for form pages, an inline error banner (`HoomiInlineErrorBanner` with Retry) for failed writes, then content. Form pages use an `AdminSaveBar` (bottom bar: "Unsaved changes" text, "Discard", filled "Save changes") and an `AdminUnsavedGuard` dialog ("Unsaved changes" / "You have unsaved changes. Leave without saving?" / "Keep editing" / "Discard"). Confirmations use a shared AlertDialog helper (icon, title, body, Cancel + filled, red when destructive) and snackbars for success.
- Design observations: the admin area uses a different navigation idiom (M3 NavigationDrawer) than the rest of the app (custom module drawer and NavigationRail); eleven flat destinations with no grouping (people/billing/instance/content); More menu exposes only six of them so Landing Page, Auth Providers, AI / MCP, Backup, Instance settings are reachable only through the admin drawer or Tools.

##### Admin users (`/admin`, `/admin/users`)
- Layout: header "Users" / "Find users and manage their access and instance role."; `SearchBar` "Search users..."; a filter row of `ChoiceChip`s "All", "Blocked ({n})", "Admins ({n})" and a sort popup (sort icon, "Sort users": Name, Email, Newest first); a count line "{n} users"; list of `UserListTile`s: avatar, name (or email), subtitle "{collection} ({role})" per membership or "Not in any collection", `HoomiStatusPill`s ("You", "Blocked", "Admin", "2FA on"), trailing popup menu "More options" (Block / Unblock / Delete) with confirmation dialogs ("Block {name}?" - "They're signed out everywhere and can't use Hoomi until you unblock them.", "Unblock {name}?", "Delete {name}?" - "Their account and personal data are permanently removed. This can't be undone.") and snackbars.
- States: loading; error "Failed to load users. Pull to retry."; empty "No users found" / "Try a different search term."

##### Admin unblock requests (`/admin/unblock-requests`)
- Layout: header "Unblock Requests" / "Review blocked-account requests and record a decision."; filter chips Pending / Approved / Denied / All; list of `UnblockRequestCard` (`HoomiCard`: initials avatar, user name/email, "Requested {date}", status pill, "Reason given: {reason}" (the user's reason), and for pending requests "Deny" (text, cancel icon) and "Approve" (filled, check icon)). Deny opens a dialog "Deny unblock request" with "Optional reason" ("The user sees this reason.") + Cancel / Deny. Snackbars "Request approved. The user can sign in again.", "Request denied".
- States: loading; error "Failed to load requests. Pull to retry."; empty "No pending requests" / "All unblock requests have been handled." or "No requests" / "No unblock requests match this filter."

##### Admin subscriptions (`/admin/subscriptions`)
- Layout: header "Subscriptions" / "Manage subscription tiers and assign them to users."; a `SegmentedButton` "Tiers" | "Users" and, on Tiers, a filled "Add Tier" button.
  - **Tiers view**: `TierListTile` cards: layers icon, tier name, price label ("Free" or "{price} · Monthly/Quarterly/Yearly/Lifetime"), chips "Inactive", "Default", "Trial" and limit chips ("Collections: n", "Members per collection", "Storage (MB)", "AI calls per month"; "Unlimited" for 0), popup menu "Edit Tier" / "Delete tier" (confirm: "Delete {name}?" - "No one new can be given this tier. Users who have it keep it until you change their subscription."). **Add/Edit tier form** (full-screen dialog on compact, 640px dialog otherwise; close-X AppBar, "Save changes"): Name, Slug ("Lowercase letters, numbers and dashes, e.g. pro-plan."), Description; section "Pricing" (Price, Currency 3-letter code, Billing interval dropdown, Stripe Link URL); section "Limits" ("0 means unlimited."; Collections, Members per collection, Guests per collection, Storage (MB), AI calls per month, API requests per minute, API requests per hour, Trial length (days)); section "Options" (switches "Active", "Default tier" - "New users get this tier.", "Trial tier"; Sort order).
  - **Users view**: `SearchBar`, "Select all" checkbox row + "{n} users" count, `UserTierListTile` rows (checkbox, name/email, chips: tier name or "No subscription", status (Active/Trial/Expired/Cancelled/Suspended), "Never expires"/"Expires {date}", "Billed by Stripe", manage icon "Manage subscription"). A **bulk assign bar** appears when users are selected ("{n} users selected", "Assign tier" dropdown, "Apply" (confirm "Give {tier} to the selected users?"), clear X). **Manage subscription dialog**: tier dropdown, "No expiration" switch, expiry date button + quick chips "+30 days", "+3 months", "+1 year", "Notes" field, Cancel / "Save changes"; a pre-confirmation "Billed through Stripe" / "Changing this subscription here doesn't change what Stripe bills." / "Change anyway".
- States: loading; errors "Subscription tiers could not be loaded." / "User subscriptions could not be loaded."; empties "No subscription tiers" / "Add a tier to get started.", "No user subscriptions", "No matches".
- Design observation: the largest admin form (about 20 inputs) is a plain scroll list of fields; limits are 8 near-identical integer inputs.

##### Admin collections (`/admin/collections`)
- Layout: header "Collections" / "Review instance collections, membership, and data removal."; `SearchBar` "Search collections"; "{n} collections" count; each collection is a `Card` + `ExpansionTile`: name, "{owner} · {n members}", "Created {date}", chip "2FA required", delete icon "Delete collection" (confirm "Delete {name}?" - "This collection and all its data will be permanently removed."). Expanding lazily loads members as `ListTile`s (avatar, name, "{email} · {role}", popup "Change role" / "Remove member" with confirm "Remove member?"); role dialog "Role for {name}" with radio roles + "Save changes".
- States: loading; "Collections could not be loaded."; empty "No collections" / "Collections created by users will appear here."; members "No members in this collection."; owner shows "Owner unavailable" if missing.

##### Admin branding (`/admin/branding`, `/admin/support-links`)
- Layout: header "Branding" / "Control the public identity, links, and logo for this instance."; `TabBar` "App identity" | "Support links".
  - App identity: section "App identity" ("Choose the public name shown for this Hoomi instance.") with "App name"; section "Logo" ("Upload the image used to identify this instance."): preview box (current logo, image/broken-image placeholder), outlined "Upload logo"/"Replace logo", "Delete logo" (red; becomes "Discard" for a pending upload), notes "PNG, JPEG or WebP image." / "The selected logo will be uploaded when you save."; save bar.
  - Support links: "Help links" (Documentation URL, Report bug URL, Request feature URL, each with an icon) and "Support links" list of rows ("Link {n}": Label, URL, Icon dropdown - Coffee, Heart, Star, GitHub, PayPal, Link - and remove icon) with "Add link" button; two-column rows collapse under a width breakpoint; empty "No support links have been added."
- States: spinners/`ErrorView` per tab ("Branding settings could not be loaded." / "Support links could not be loaded."), snackbars "Branding saved.", "Support links saved.", "Logo removed."
- Design observation: no live preview of how the name/logo appear on login or in the app.

##### Admin landing page (`/admin/landing-page`)
- Layout: header "Landing Page" / "Edit the public HTML shown before users sign in."; section "Page type" with radio tiles "Standard layout" ("Hero, features and call to action. Edit its text in the web admin.") and "Custom HTML"; if Custom: section "HTML Content" ("Scripts, event handlers and embedded frames are removed when you save.") with a large multi-line code-style field (hint `<section>...</section>`); save bar. Snackbar "Landing page saved."
- Design observation: raw HTML textarea with no preview ("Preview on the web frontend.").

##### Admin auth providers (`/admin/auth`)
- Layout: header "Auth Providers" / "Manage the OIDC providers available for instance sign-in."; list of `AuthProviderListTile` (provider icon: Google, GitHub, generic OIDC/key; name; "{clientId} · {status}"; Switch "Enable {name}"; popup "Edit Provider" / "Delete"); extended FAB "Add Provider" (when list non-empty). Deleting a provider in use shows "Provider in use" - "Some users sign in with this provider, so it can't be deleted. Disable it instead? Their accounts are kept." / "Disable instead".
- **Provider dialog** (full-screen on compact, AlertDialog otherwise; non-dismissible): Provider type (Google, GitHub, OpenID Connect, Custom OAuth 2.0), Identifier ("Lowercase letters, numbers and dashes. Part of the sign-in URL; can't be changed later."), Provider name, Client ID, Client secret (eye toggle; "Leave empty to keep the current secret." when editing), URL fields (Issuer URL, Authorization URL, Token URL, User info URL) depending on type, Scopes ("Separate with spaces..."), Allowed email domains ("Separate with commas..."), Sign-in button text, switches "Enabled", "Create accounts automatically", "Redirect to this provider"; a read-only **Redirect URL** tile with copy icon ("Register this URL with the provider.").
- States: loading; "Failed to load auth providers."; empty "No auth providers" / "Add an OIDC provider to enable SSO login." + "Add Provider".
- Design observation: the provider form is a long uninterrupted field list; the redirect URL (needed before the user can finish setting up the provider) appears at the very bottom.

##### Admin AI / MCP (`/admin/ai`, `/admin/mcp-config`)
- Layout: header "AI / MCP" / "Review and update the server-provided AI and MCP options."; sections: "MCP service" (switch "Enable MCP" - "Turn the instance MCP service on or off."; applies to the active collection), "Access Level" (radio: Read only - "AI assistants can look things up but not change them.", Read and write - "Read data and create or update records.", Full access - "Read, change and delete data."), "Allow Admin Operations" (switch), an "API keys" info card (key icon, "AI assistants connect with personal API keys. Each key can be limited further.", outlined "Manage API keys" -> `/api-keys`); save bar. Snackbar "MCP configuration saved".

##### Admin backup (`/admin/backup`; also available to `backups:view` users and linked from Settings > Tools)
- Layout: header "Backup" / "Export, restore, and schedule protected instance snapshots."; `TabBar` "Files" | "Schedules".
  - Files: note "Backups cover the collection you are currently using."; filled "Export Backup" and outlined "Import Backup"; an in-progress `_JobProgress` card ("Exporting..."/"Restoring...", `LinearProgressIndicator` determinate or indeterminate, Cancel); list of `_BackupTile`s (folder_zip or schedule icon, "{size} · {date}", "Scheduled" tag, download/share icon, delete icon -> "Delete backup?"). Dialogs: **Export Backup** ("Export all instance data to a backup file?", checkbox "Include attachments"); **Import Backup** (file picker button "Select file...", "Restore strategy" radios "Merge" - "Adds records from the backup and keeps existing data." / "Replace" - "Deletes current data, then restores the backup. Can't be undone.", "Start Import"); replace additionally confirms "Replace all data?".
  - Schedules: list of `_ScheduleTile`s (event_repeat icon, name, cadence text such as "Daily/Weekly/Monthly ... Day {n} ... {time} UTC", "Last run {date}"/"Not run yet", "Stored on the server" or "{n} extra destinations", "Schedule active" switch, popup "Edit Schedule" / "Delete"), "Add Schedule" button, footnote "Remote destinations (S3, WebDAV, Google Drive) are managed in the web admin and kept when you edit a schedule here." **Schedule dialog**: Schedule name, Frequency (Daily/Weekly/Monthly), Day of week or Day of month ("Days 29 to 31 are not available so every month runs."), Time (UTC) 24-hour picker, "Backups to keep" (1-100), switches "Include attachments", "Schedule active".
- States: per-tab loading/error ("Backup files could not be loaded.", "Backup schedules could not be loaded."), empties "No backups yet" / "Export a backup to create your first snapshot.", "No backup schedules" / "Add a schedule to create backups automatically." + button; job outcome snackbars "Backup created.", "Restore finished.", "Finished with warnings.", "The backup job failed."; owner-only error "Only the collection owner can manage backups."; conflict "A backup or restore is already running...".
- Design observation: times are in UTC only; restore-strategy "Replace" is protected only by a confirm dialog (no type-to-confirm), unlike Wipe Inventory.

##### Admin modules (`/admin/modules`)
- Layout: header "Modules" / "Control which server modules are active for this instance."; note "Changes apply to the collection you are currently using."; list of `_ModuleTile` as `SwitchListTile`s with extension icon, module name, and badges: lock "Required", info "Not included in the current plan"; spinner while toggling.
- States: loading; "Failed to load modules."; empty "No modules" / "No configurable modules are available."; error banner "The module state could not be changed."
- Design observation: this is a second "Modules" toggle surface (user-level in Settings > Modules, server-level here) and the wording is nearly identical.

##### Admin instance settings (`/admin/settings`)
- Layout: header "Instance settings" / "Manage registration, defaults, limits, and instance-wide capabilities."; form sections each with a title + description: **Registration** (switches "Registration enabled", "Invite only", "Require two-factor authentication"); **Localization** (Default currency, Default time zone, side-by-side on wide); **Limits** (Maximum collections per user, Maximum members per collection, Storage limit - "In MB. 0 means unlimited."); **Subscriptions** (switches "Subscriptions enabled", "Allow users to select the free tier"; "Grace period in hours"); **Features** ("Owner role management enabled", "Landing page enabled"); **Maintenance window** (switch "Enable maintenance window", Day dropdown, "Start time (UTC)" 24-hour HH:MM hint 02:00, switch "Show a banner before maintenance"); **Security events** ("Keep events for (days)", switch "Export events before they are deleted"); bottom `AdminSaveBar`. Snackbar "Instance settings saved."
- Design observation: eight stacked sections of mostly numeric text fields; currency and time zone are free text (hint "USD", "UTC") rather than pickers, unlike the Collection settings currency picker.

## B2. Inventory core: items, locations, tags, templates, maintenance, calendar, reports

### Part B - Inventory core: Items, Locations, Tags, Templates, Maintenance, Calendar, Reports, Trash

Conventions used below. Quoted strings come from `lib/l10n/app_en.arb`. "Shell AppBar" means the app shell draws the top bar (route flag `show_drawer: true`); "own AppBar" means the screen draws it. Spacing tokens: `HoomiSpacing` (md/lg/xl by compact/medium/expanded breakpoint). Reusable atoms referenced repeatedly: `HoomiCard`, `HoomiMetaChip` (icon + small text pill), `HoomiStatusPill` (coloured icon + label), `EmptyStateView` (icon, title, subtitle, optional action), `ErrorView` (message + retry), `LoadingView`, `HoomiInlineErrorBanner`, `ConfirmDeleteSheet` (bottom-sheet destructive confirm: icon, title, description, destructive + "keep" button), `ItemCard`, `ItemsSearchField`, `BulkSelectionBar`, `ActiveFilterChips`, `CatalogChips`.

---

#### Items

Module root `/items` is a primary shell branch. Item sub-routes (`/items/new`, `/items/:id`, `/items/:id/edit`, `/items/:id/activity`, `/items/:id/lending`) all draw their own AppBar and show a Back button.

##### Items list - `/items`
**Purpose:** Browse, search, filter, sort, bulk-edit and export the whole inventory.

**Layout (top to bottom)** - no screen AppBar (shell AppBar supplies the menu button). Everything scrolls in one `CustomScrollView` with pull-to-refresh; horizontal padding 16/24/32 by breakpoint.
- `ItemsSearchField`: rounded filled text field with search icon; trailing icon is `i` (Search Tips) when empty, `x` (Clear Item Search) when text is present. Hint "Search items, tags, locations". To its right, a filter icon (`tune`) with a numeric `Badge` = count of active filters (locations + tags + custom-field filters + item types + modules + archived + photo filter).
- Thin `LinearProgressIndicator` while refreshing.
- Header row (swaps with an animated crossfade for the bulk bar when in selection mode): result count text "`{shown}` of `{total}` items shown" (up to 2 lines, grey), then three 48dp icon buttons: sort (popup, check-marked: "Newest Items", "Recently Updated", "Name", "Price: High to Low", "Price: Low to High"), grid/table view toggle, and a kebab menu with "Import CSV", "Export CSV", "Trash".
- `BulkSelectionBar` (selection mode): a `HoomiCard` with "N items selected" + spinner when busy, and a wrapping row of buttons: "Clear Item Selection", "Select all" (hidden when everything loaded is already selected), red outlined "Delete", filled "Choose Bulk Edit Action".
- `ActiveFilterChips`: wrap of deletable `InputChip`s - "Location: X", "Tag: X" (or "Not: X" when tags are negated), "Item types: ..", "Modules: ..", custom-field filters, "Including archived", "Has Photos"/"Without Photos", non-default page size, non-default sort, plus a "Clear All" button.
- Inline error banner (`ItemsInlineError`) if a refresh failed while results are still showing ("Inventory items could not refresh..." family).
- `UnreviewedConflictBanner`: tappable amber merge-icon banner "N unreviewed conflicts" with chevron; hidden when 0; opens the conflict-review sheet.
- Results. **Compact (<`HoomiBreakpoints.compact`)**: single-column list of `ItemCard` (list layout): 60x60 rounded thumbnail (or inventory icon fallback), name (bold, 2 lines) with an "x3" quantity pill when quantity > 1, then a location pill (grey) and a price pill (accent-tinted, formatted with locale currency). Overflow kebab on the right ("Select item", "Save as template", "Duplicate"). **Wider**: grid with max tile width 320 px, aspect 1.08; image fills the top of the card, kebab floats top-right on a translucent circle, info below. **Table mode** (toggle): below 600 px wide, stacked tonal cards with checkbox + name + "location • price"; at >=600 px a `DataTable` with select-all checkbox and columns Name (sortable), Category, Location, Price (sortable, right-aligned), Condition; horizontally scrollable.
- Pagination footer: infinite scroll (loads when within 600 px of the end) plus fallback "Load More Items" filled button, "Loading more inventory items..." text, or inline "More inventory items could not load. The current results are still available." with "Retry Loading More Items". Bottom padding clears the FAB.
- FAB: shared `QuickCreateFab` (plus icon, tooltip "Create New") that opens a bottom sheet of creatable things across modules. It scales to zero while selecting.

**Interactions:** tap card -> item detail; long-press card or kebab "Select item" -> enters multi-select (selected cards get a 2 px primary border and a check-circle; unselected show an empty radio circle); tap toggles in selection mode. Search is live; submitting text that starts with `#` does an asset-ID lookup and jumps straight to that item (snackbar "Asset ID not found" otherwise). Ctrl/Cmd+F focuses the search field (desktop/web). Tapping outside unfocuses. Pull-to-refresh. CSV import opens a system file picker (5 MB cap) and a blocking "importing" dialog; export shares a CSV via the OS share sheet. "Trash" navigates to `/trash`.

**Sheets/dialogs opened:**
- *Filter sheet* (`ItemsFilterSheet`, rounded-top modal, scrollable, keyboard-aware): title "Apply Item Filters"; Locations and Tags pickers (a `TaxonomyPickerField`: label, chips of selected values, "Select" button; stale/deleted ids render flagged); switch "Exclude selected tags"; `CatalogChips` ("What this location stores" item-type chips, "Used by modules" chips); repeating custom-field rows (dropdown "Custom field" + "Value" + remove x) with "Add field filter"; switch "Include Archived Items"; "Has Photos" choice chips Any / Has Photos / Without Photos; "Items Per Page" dropdown (25/50/100); footer "Reset" and "Apply Item Filters". Location/tag pickers open a second bottom sheet on top (searchable, with refresh icon and "N selected" count).
- *Search tips sheet*: three icon+text rows (search by name/notes/description; filter icon; "Start with # to jump directly to an item by asset ID - e.g. #ABC-001").
- *Bulk action sheet* ("Bulk Edit Items", "N items selected"): action dropdown (Set Item Location, Add Tags to Items, Remove Tags from Items, Set Custom Field (actually only Quantity), Archive or unarchive); the body below changes per action (location picker / tag picker / numeric "Quantity" field with helper "Sets the same quantity on every selected item." / "Archived" switch); full-width "Apply Bulk Edit" (turns to "Applying bulk edit..."); result text ("N items updated successfully", "N items could not be updated"); extra outlined "Export selected".
- *Bulk delete confirm*: `AlertDialog` with red "Delete" button.
- *Conflict review sheet*: "Conflict review", per row a label for the conflict kind ("Server was newer", "Local was newer", "Server deleted, local edited", "Local deleted, server edited", "Additive merge", "Sync recorded differently"), item name, "Resolved {date}", buttons "View item" / "Mark reviewed", plus "Mark all reviewed"; empty state "No unreviewed conflicts - Sync is up to date. You're all caught up."
- *Duplicate dialog* (from card kebab, also from detail): checkboxes "Copy maintenance records", "Copy attachments", "Copy custom fields", "Set the copy's quantity to 1"; Cancel / "Duplicate".

**States:** first load = full-screen `LoadingView` "Loading items..."; first-load failure = full-screen `ErrorView` ("Hoomi could not load your inventory. Check the connection and try again." + retry). Empty with no query = inventory icon, "No inventory yet" / "Inventory items will appear here after they are added.", filled "Add your first item" button; empty with query/filters = "No matching inventory items" + outlined "Clear all filters". Snackbars for bulk results, template saved ("Template saved."), duplicate, import/export errors. Taxonomy changes elsewhere that invalidate a selected filter trigger a snackbar and auto-prune the filter.

**Responsive:** compact = list cards; medium/expanded = multi-column grid (min column count driven by 320 px max tile width); table view has a mobile (<600) and desktop variant; horizontal gutters widen with breakpoint.

**Design observations:**
- The header area is very tall before the first result: search row + count/sort/view/kebab row + filter chips + conflict banner + inline error; on a phone the first card can sit below the fold when filters are active. Consider collapsing sort/view into the search row or a sticky header.
- Sort and view-toggle were deliberately moved out of the search row (comment cites 320dp); the filter badge is the only filter affordance and the "tune" icon is small and un-labelled.
- Three overlapping selection affordances exist: kebab "Select item", long-press, and in table mode checkboxes. Long-press has no visual hint.
- Bulk bar uses a four-button Wrap with mixed styles (two text, one outlined-red, one filled); the destructive "Delete" sits next to the primary action with no spacing hierarchy.
- Bulk-action dropdown label "Set Custom Field" actually only sets quantity - copy mismatch.
- Price is the most visually weighted pill (accent fill, w800) on every card even though many items have no price; location pill is low-contrast grey.
- Table view on mobile is just a list of cards with a checkbox, duplicating list view but without thumbnails - low value as a "view mode".
- Conflict banner and sheet are sync-system UI mixed into the main list; its amber merge icon is unexplained for new users.

##### Item detail - `/items/:id`
**Purpose:** Show everything about one item and host its maintenance, lending, activity and condition-history sub-areas.

**Layout:** own `AppBar`: back, item name (title), print-label icon (`qr_code`, tooltip "Print label"), edit pencil (only with `items:edit`), kebab "More actions". A 4 px progress bar under the AppBar while refreshing. Kebab menu: "Copy item link" (copies `hoomi://items/{id}`), check-item "Show all fields" (reveals empty fields as "-"), then if permitted "Duplicate Item", "Create Sub-Item", "Save as Template", a divider and red "Delete Item".

Five tabs: **Details, Maintenance, Lending, Activity, Condition History**.
- **Compact/medium (<800 px):** `NestedScrollView` with a pinned `TabBar` (text tabs, scrollable header) and a swipeable `TabBarView`.
- **Wide (>=800 px):** a left `NavigationRail` (icon + label per tab: info, build_circle, handshake, history, fact_check) next to a bordered `Card` that holds the tab content, centred with a max width; a "Conflict resolved" badge (`ConflictResolvedBadge`, merge icon + text) sits above the card when the item was auto-merged.

*Details tab* (pull-to-refresh, max content width 1120): banners if details may be stale ("Item details may be out of date. Pull to refresh again.") or media upload failed ("Media changes failed. The saved item details are still visible."). Compact = single column; wider = two columns (photo gallery left, sections right).
  - `ItemPhotoGallery` (240 px high card): swipeable `PageView` of photos; overlay buttons - star ("Primary photo"/"Set as primary photo"), add-photo; "1 / 4" counter chip bottom; tap opens a full-screen `ImageViewer` with crop/edit ("Image updated" / "Couldn't sync edits"). Empty: camera icon, "No item photos yet", "Add Item Photo" text button.
  - `_ItemHeaderCard`: item name (headlineSmall), meta chips "Asset ID {x}" (`qr_code_2`) and "Archived", then a "Quantity" row with `-` / count / `+` steppers (PATCH immediately; only when editable).
  - Cards: "Description" (if any); "Item Location" (breadcrumb of `ActionChip`s - each ancestor tappable to the location; the last/current segment is an item chip); "Item Tags" (read-only chips); "Item Information" list of icon-led rows - Serial Number, Model Number, Manufacturer, Condition, Created, Updated.
  - Collapsible `ExpansionTile`s: "Purchase" (Lifetime Warranty chip, Value, From, Purchase Date), "Warranty" (expires + details), "Insurance" (only if insured: provider, coverage, start/end, policy number, notes), "Sold Details" (only if sold), "Custom Fields" (name/value list, booleans "Yes"/"No"), "Sub-items" (only for top-level items with children; tap row opens child), and a notes block. Under "Show all fields", empty rows render "-".
  - Attachments grouped under section headers "Warranty", "Manuals", "Receipts", "Other", each with a "+" and rows (`ItemAttachmentRow`: preview, download, delete, set primary). If none, an outlined "Add attachment" button. Add flow: category sheet ("Choose category": Photo/Warranty/Manual/Attachment/Receipt) then source sheet ("Add {category}": "Take a photo", "Choose from gallery", "Pick a file").
- *Maintenance tab:* list of `MaintenanceEntryItem` tiles (name; `HoomiStatusPill` Scheduled / Overdue (red) / Completed (green); meta chips for scheduled date, completed date, cost, "Every N days"; 2-line description; kebab "Mark as Completed", "Edit Maintenance", "Delete Maintenance"). Swipe right-to-left (end-to-start) to delete with a red background and confirm dialog "Delete Maintenance". Floating extended `ItemTabFab` "Add Maintenance" opens `MaintenanceFormSheet`. Empty: "No maintenance records yet - Schedule and track maintenance for this item. Tap Add Maintenance to get started." with button. No-permission: lock icon "You don't have permission to see this in this collection."
- *Lending tab:* two groups "Active" (empty "No active loans") and "History" ("No lending history"). Tile: borrower name (greyed when returned), status pill (Active / Overdue / Returned), chips "Lent {date}", "Due {date}" (red when overdue), "Returned {date}", up to 3 lines of notes; kebab "Mark as Returned", "Delete Lending Record". Swipe left-to-right = mark returned (confirm dialog), right-to-left = delete. FAB "Lend Item". Empty: "No lending records yet - Track who has borrowed this item. Tap Lend Item to record a loan."
- *Activity tab:* horizontal `FilterChip` row (All / Moves / Field Changes / Condition Changes), then a divider-separated list of `ActivityEventTile` (icon + colour by event type: Created, Edited, Deleted, Moved, Condition, Lent, Returned; body such as "Moved from {from} to {to}", "{field}: {old} -> {new}", "Item moved to trash"), "Load More Activity" button and "All activity loaded." end marker. Empty: "No activity yet - Actions on this item will appear here over time."; filtered empty "Nothing matches this filter - Choose All to see every event for this item."
- *Condition History tab:* divider list of `ConditionEntryTile` (condition values New / Good / Fair / Poor). Empty: "No condition history yet".

**Sheets/dialogs:** `MaintenanceFormSheet` ("Add/Edit Maintenance Record": "Maintenance Name", "Scheduled Date" (date field with calendar icon, clearable), "Cost", "Notes", a "Mark as Completed" switch that reveals "Completed on", "Save Maintenance"; errors e.g. "Pick a scheduled date or mark it completed.", "Enter a valid amount, like 12.50."). `LendItemSheet` ("Lend This Item": "Borrower Name", "Lend Date", "Expected Return Date", "Notes", "Save Lending"; errors "The return date can't be before the lend date.", "This item is already lent out. Mark it as returned first."). `ItemDeleteDialog` bottom sheet ("Delete {name}" / "It moves to the trash. You can restore it from there." / "Move to trash" / "Keep item"); after deleting, snackbar "Item moved to trash." with an **Undo** action (or "Saved offline - will sync when you're back online"). `LabelMakerDialog` (360 px dialog with two tabs "QR Label" / "Label", a rendered QR/label preview, "Download PNG" and "Print").

**States:** loading (`LoadingView` "Loading item details..." under a bare AppBar); not found (search-off icon, "Item not found / This item is no longer available.", "Back to Inventory"); failure ("Hoomi could not load this item." / "Reload Item Details"); offline-queued writes show the "Saved offline" snackbar. Per-tab loading/error/empty/permission states as listed.

**Design observations:**
- Five tabs on a phone is a lot: the Details tab is the only one most users need regularly, and the other four are mostly empty lists with large empty states; Condition History and Activity could merge or move into a "History" sub-screen.
- Details tab is a long vertical stack of seven or more cards plus six accordions; the "Item Information" card lacks Purchase info while Purchase is hidden inside a collapsed accordion, so price (the main value) is easy to miss on the page.
- The "Show all fields" toggle lives in the kebab - nothing on the page hints that hidden/empty fields exist.
- Quantity stepper sits in the header card but the edit pencil is in the AppBar - two different edit patterns; stepper taps patch immediately with no undo.
- Different gestures per tab: swipe-to-delete in Maintenance, bidirectional swipe in Lending, none in Activity. Swipe affordances are not visible.
- Photo gallery is a fixed 240 px card; no thumbnails strip, so multiple photos are discoverable only through the counter chip.
- Wide layout (rail + card) and narrow layout (tabs) have different content containers (card vs plain), so visual weight differs between breakpoints.
- Per-tab FABs overlap the last list row; bottom spacing relies on padding.

##### Item create / edit - `/items/new` and `/items/:id/edit`
**Purpose:** One screen for creating (also sub-items via a `parentId` query, pre-set location from a location page, offline create) and editing an item.

**Layout:** own `AppBar` titled "Create Item" / "Edit Item"; a sticky bottom save bar (full-width filled button "Create Item" / "Save Item Changes", showing a spinner and "Saving..." while busy; max-width-limited). Content is a scrollable form (keyboard-dismiss on drag), centred max 720 px. **At >=720 px** it becomes two columns (flex 5 main / 4 advanced), max 1200 px.
- Optional banner "Sub-item of: {parent}" (card with arrow icon) when the parent is locked.
- **Basic info** (`SectionHeader`): "Item Name" (255 max, required), Quantity + "Purchase price" side-by-side (stack vertically when the available width under 300 px at current text scale), "Condition" choice chips (New / Good / Fair / Poor), "Item Type" dropdown (Durable / Consumable), "Low-Stock Threshold" (only if Consumable), "Description" (1000 max, multiline).
- **Location & tags:** "Location" picker field (required; opens single-select location sheet), "Tags" picker field (multi-select sheet), "Parent Item" row (tappable bordered row with account-tree icon, "No parent item", clear x, chevron; opens `ItemParentPicker` sheet: "Select Parent Item", search "Search items...", check on selected), and a "Sync child item locations" switch ("Update child items when this item's location changes") that animates in only when relevant.
- **Identification** accordion (leading `qr_code_2`): "Asset ID" (digits and dash, hint "e.g. 000-123"), "Barcode", "Serial Number", "Model Number", "Manufacturer".
- **Attachments** card: heading "Attachments", "Add attachment" button, queued rows grouped by category with icons (photo/warranty/manual/attachment/receipt); photos can be drag-reordered ("The first photo is the cover photo. Drag to reorder.", drag-handle with "Reorder" tooltip); saved rows can be renamed/deleted; empty "No attachments yet."
- **Advanced accordions** (right column when wide): "Purchase" (Purchase From, Purchase Date), "Warranty" (Lifetime Warranty switch, Warranty Expires, Warranty Details), "Insurance" (Insured switch, Provider, Policy Number, Insurance Value, Coverage Start/End, Notes), "Sold Details" (Sold To, Sold Price, Sold Date, Sold Notes), "Custom Fields" (`ItemCustomFieldsEditor`: list with type icon, edit/delete, "Add field"; edit sheet "Field name"/"Type: Text / Number / Yes/No"/"Value"; swipe-to-delete with "Custom field removed." + Undo), "Notes", "Status" (Archived switch "Hide this item from active inventory").
- Date fields are tappable outlined fields with calendar icon and clear button (range 1900-2100).

**Behaviours:** Ctrl/Cmd+S shortcut saves; back with unsaved changes shows "Discard changes? - Your unsaved changes to this item will be lost." (Keep editing / Discard). Validation errors scroll to the first bad field and toast "Check the highlighted fields."; inline messages e.g. "Enter an item name before saving.", "Choose a location before saving this item.", "Use digits only, e.g. 000-123.", "Can't be before the purchase date." Possible-duplicate dialog on save ("Possible duplicate - Similar items already exist:" up to 5 tappable matches, Cancel / "Save anyway"). Save errors: "You're offline...", "That item is inside this one, so it can't be its parent.", "Some details aren't valid...". Partial media failure: warning card "The item was saved, but some media still needs attention." + snackbar "Item saved, but some attachments didn't upload." with Retry. Receipt OCR (when a receipt attachment is added) shows a `MaterialBanner` "Receipt scanned - fields pre-filled." with Undo / Dismiss (auto-hides after 8 s) or snackbar "Couldn't read receipt - fill fields manually." Offline create: "Saved offline. Add photos and extra details once it has synced." then returns to the list.

**States:** loading ("Loading item form..."), failure ("Hoomi could not load this item form." + Retry), submitting (button spinner; back blocked).

**Design observations:**
- It is a very long single form; Basic info and Location are on top (good), but the primary action is only visible in the bottom bar and the section order mixes required fields (location) with optional ones (tags, parent) without visual separation.
- Many collapsed accordions with just an icon + title: users cannot see which already contain data (no summary/count/badge on the collapsed header).
- Quantity and price share a row, but price lives before condition/type; "Purchase price" and the "Purchase" accordion's other fields are split.
- Parent item picker looks like a text field but behaves like a picker with a different layout (custom bordered row) from the Location/Tags `_PickerField` - small inconsistency.
- Two-column wide layout puts attachments under basics and all accordions on the right, which separates photos from the rest of identity info.
- OCR banner is transient (8 s) and Undo is the only way to revert pre-filled values.

##### Item activity / Item lending (standalone) - `/items/:id/activity`, `/items/:id/lending`
**Purpose:** Full-screen versions of the Activity and Lending tabs. Reachable by deep link and from the dashboard's "lent" analytics card (`analytics_lent_card`); the detail screen itself uses the in-page tabs instead.
**Layout:** `CustomScrollView` with a `SliverAppBar` titled "Activity" / "Lending". Activity: the filter chip row then the same event list/pagination as the tab. Lending: "Active" and "History" sections of `LendingRecordItem` tiles and an extended FAB "Lend Item". States/empty copy are identical to the tabs (including the permission-denied lock state for lending).
**Design observations:** Duplicates tab UI with a different shell (sliver app bar vs pinned tab bar), so screens look slightly different depending on how you arrive.

---

#### Trash bin

##### Trash - `/trash`
**Purpose:** List soft-deleted items; restore or permanently delete them.
**Layout:** own `AppBar` "Trash" with a `delete_sweep` action ("Empty trash"). Pull-to-refresh list (`ListView`) of rows: inventory icon, item name (title small, 2 lines), subtitle "{location} - Deleted permanently in N days" (turns warning/red colour at <=2 days; "Deleted permanently today" / "in 1 day"), and two icon buttons at the end: restore (`restore`, "Restore") and `delete_forever` in red ("Delete forever"). Rows show a busy state while acting.
**Interactions:** restore is immediate with snackbar "Item restored."; delete-forever and empty-trash are confirmations ("Delete Forever?" / "This item will be permanently deleted and cannot be recovered."; "Empty trash?" with count). Results snackbars: "Item permanently deleted.", "N items could not be deleted".
**States:** loading spinner; error "Could not load trash." + Retry; empty = delete icon "Trash is empty. - Deleted items appear here and can be restored."
**Entry points:** the kebab in the Items list header and the Settings "trash" route (`/settings/trash`, separate screen).
**Design observations:** No preview/thumbnail, deletion date or item detail - just a name and a countdown; a destructive icon button sits directly next to the restore button with no spacing buffer on small widths. Items list is a flat list with no multi-select/restore-all. The "Empty trash" icon is the only bulk action and is unlabeled outside the tooltip. Route is a primary shell branch but not in the drawer.

---

#### Locations

`/locations` is a primary branch, own AppBar (leading `shellLeading`). Sub-routes `/locations/:id`, `/locations/:id/floor-plan`, `/locations/tags` (Tags list, see Tags) have own AppBars.

##### Locations tree - `/locations`
**Purpose:** Browse and manage the hierarchical storage tree (rooms -> shelves -> boxes) with items nested under each node.
**Layout:** `SliverAppBar` "Locations" with menu leading and a kebab ("More options": "Expand All", "Collapse All", divider, "Tags"). Body centred with max width, padded by breakpoint:
- Linear progress while refreshing.
- Search field "Search locations" (clear x).
- `CatalogChips`: section labels "What this location stores" and "Used by modules" with filter chips (Food, Supplies, Other, Filament, Resin, Spool, Spare parts, Receipt, Ingredient, Cleaning, Hardware, Office, Clothing, Shoes, Accessory, Watch, Bag, Jewelry, Perfume, Meter ...) to filter the tree.
- `LocationTreeSection`: a single `HoomiCard` containing the tree. Each `LocationTreeRow`: expand/collapse chevron (or `home_work` icon for a top-level row without children, `inventory_2` for nested rows), name, optional description line, item-count label ("No items" / "1 item" / "N items", recursive), and a kebab "Actions for {name}" with "Add sub-location", "Edit location", "Floor Plan", divider, red "Delete location" (permission-gated). Indentation grows 16 px per level but caps at 32 px on screens narrower than 400 and 72 px otherwise. Expanding a node reveals child locations and its own items as `_ItemTreeRow`s (bordered row with label icon, item name, `open_in_new` icon -> item detail).
- While searching, results flatten into rows with `place_outlined` icon, name, count and parent path.
- FAB "Add Location" (plus) when the user can create and the tree is not empty.
**Interactions:** tap a location row -> detail; chevron expands; pull-to-refresh; deep link `openCreate` opens the form sheet automatically.
**Sheets/dialogs:** `LocationFormSheet` ("New location" / "Edit location": "Name" with hint "e.g. Garage, Kitchen drawer" (255 max), "Description" (1000 max), "Parent location" selector (`LocationParentPicker`: field with account-tree icon; sheet "Choose parent location" with search, "None (top level)" entry and indented rows, blocked descendants show "Can't move a location inside itself"), catalog chips for stored item types/modules, button "Create location" / "Save changes"; errors "A location with this name already exists here.", "This parent can't be used. Choose a different location."). `LocationDeleteDialog` (bottom-sheet confirm: "Delete "{name}"?", count of directly stored items with radio choices "Move them to "{parent}"" or "Move them to the trash (you can restore them later)", note that sub-locations move to the top level; buttons "Delete location" / "Keep location").
**States:** loading ("Loading locations..."), failure ("Hoomi could not load locations..." + "Reload locations"), empty tree (`account_tree` icon, "No locations yet", "Start with a room, then nest shelves, drawers or boxes inside it...", button "Create first location"), no search match ("No locations match "{q}""), no filter match ("No locations match your filter" + "Clear All"), refresh failure banner "Failed to refresh locations. Check your connection." with "Reload Locations".
**Responsive:** content constrained to a centred column; gutters grow with breakpoint; no multi-pane layout.
**Design observations:**
- The tree is a single card with every row styled the same; depth is shown only by indentation that is capped, so deep trees lose hierarchy on phones.
- Items are interleaved with sub-locations when expanded, using a different row style (bordered, label icon) - useful but visually heavy; there is no way to hide items from the tree.
- Row kebab contains four actions including Floor Plan, which is a major feature hidden behind a menu; no visual hint that a location has a floor plan.
- Catalog chips ("What this location stores", "Used by modules") are module-system jargon placed above the tree with no explanation and a long, mixed list of values.
- Search results flatten the tree but still show the full parent path only as subtitle text.

##### Location detail - `/locations/:id`
**Purpose:** Show a location's context and the items stored in it, with search, filtering, bulk actions and quick-add.
**Layout:** own `AppBar`: back, location name, `qr_code_2` icon ("Print location label"), kebab ("Edit location", "Add sub-location", "Floor Plan", "Print location label", red "Delete location"). Under the title the AppBar bottom holds an `ItemsSearchField` ("Search items at this location", max width 800) with filter and sort controls (the field's own sort button is shown by default). Body (pull-to-refresh, centred column):
- `_LocationContext`: "In {parent}" action chip (up-arrow), description text, and a "Sub-locations" wrap of action chips (each opens that location).
- `CatalogBadges` (read-only chips for what the location stores / modules) and `CatalogChips` filters.
- Header row: "{shown} of {total} items shown" plus grid/table toggles ("Grid view", "Table view") - or `BulkSelectionBar` in selection mode.
- `ActiveFilterChips`, inline error banner, then results: `ItemsResultsGrid` (list on compact, grid wider; long-press to select) or `ItemsTableView` (not offered on compact), then `ItemsPaginationFooter`.
- FAB "Add item here" (extended with label at width >= 400 and text scale <= 1.3, otherwise an icon-only plus with tooltip) that opens the item form with this location preselected (hidden during selection).
**Sheets:** the Items filter sheet (same component as the Items list); `LocationBulkActionSheet` ("Bulk Edit Items", icon rows: "Move to location", "Add Tags to Items", "Remove Tags from Items", "Set quantity", "Add maintenance entry", "Duplicate", "Export selected", red "Delete"; follow-ups: `LocationBulkMaintenanceSheet` "Create maintenance entry" (Task name, Cost, Notes, Scheduled date, "Apply to N items"), `LocationBulkDuplicateSheet` "Duplicate items" (Name prefix default "Copy of "), delete confirm "Delete N items? - This permanently removes the selected items."; a non-dismissible `LocationBulkProgressDialog` "{done} of {total}" with Cancel; outcome "N items processed" / "{done} succeeded, {failed} failed"). `LocationLabelDialog` ("Location label": QR code (120-240 px), location name and item count, "Share" and "Print").
**States:** initial loading under a bare AppBar; not found (`location_off` icon, "Could not load location. Pull to refresh." + "Back to locations"); failure with "Reload Inventory"; empty ("No inventory yet - Inventory items will appear here after they are added." / filtered: "No matching inventory items - Try changing the search, filters, or sorting..."). Ctrl/Cmd+F focuses search.
**Design observations:**
- Detail screen is effectively an Items list scoped to a location, so it re-uses the Items header stack; the contextual info (parent, sub-locations, description) is small chip text at the top while the item list dominates - no counts, photo or floor-plan preview of the location itself.
- Search + filter + sort in the AppBar bottom is dense on phones; the FAB collapses to an icon-only plus at narrow widths/large text.
- "Add item here" FAB plus the kebab's "Add sub-location" are the only creation entry points; two FAB-like paradigms (extended FAB here, plain FAB on the tree).

##### Floor plan viewer/editor - `/locations/:id/floor-plan`
**Purpose:** View an uploaded floor-plan image of a location and pin items to positions on it (single screen for viewing and editing, gated by permissions).
**Layout:** own `AppBar` titled "{Location} - Floor Plan" (1 line, ellipsis); actions (permission-gated): `add_photo_alternate` "Replace image" and red `delete_outline` "Delete Floor Plan". A 4 px linear progress bar appears under the AppBar while saving/uploading/deleting; back navigation is blocked during that time ("Saving changes..." snackbar). Body: a `_HintBar` strip (info icon, highlighted with `touch_app` icon while placing) with text "Tap a marker for options. Long-press and drag to move it." or, when placing, "Tap anywhere on the floor plan to place a marker."; then the `FloorPlanCanvas`: image fitted (contain) inside an `InteractiveViewer` (pinch/pan zoom 1x-6x). Markers are 36 px `location_on` pin icons (primary colour, tertiary and scaled 1.25x while dragging) with a drop shadow, anchored by their tip, positioned by image fraction. FAB (editors only, once a plan exists): extended "Add Marker" (`add_location_alt`) that switches to "Cancel placement" (close icon) during placement.
**Interactions:** with placement active, tap on the image drops a pin and opens an `ItemSearchSheet` ("Select Item", search "Search items...", list limited to this location, empty "This location has no items yet.") to choose which item the marker represents. Tap a marker -> bottom sheet with drag handle, item name, "Open item" and red "Remove marker" (editors); long-press then drag moves a marker (saved on release; errors "The server rejected these marker positions, so the change wasn't saved."). Dialogs: "Remove marker? - This will remove the "{item}" marker from the floor plan." (Keep Marker / Remove); "Replace floor plan?" (explains markers keep their position; Cancel / Replace); "Delete floor plan? - This will permanently delete the floor plan image and all markers." (Keep Floor Plan / Delete). Upload: source sheet "Choose from gallery" / "Take a photo"; limits 10 MB, JPG/PNG/GIF/WebP/HEIC.
**States:** loading; failure "Hoomi could not load the floor plan. Check the connection and try again." + Retry; image load failure "Hoomi could not load the floor plan image."; empty "No floor plan yet" (map icon) with "Upload an image to map where items live in this location." + "Upload Floor Plan" button (for non-uploaders: "Ask a collection admin to add a floor plan."); read-only viewers get the image and marker-tap sheet with "Open item" only.
**Design observations:**
- Markers are identical pins with no label or number; with many markers you cannot tell items apart without tapping each. Consider labels/colour-by-tag or a list/legend.
- Edit mode is implicit: moving a marker requires an undiscoverable long-press; the only hint is the text strip. No undo after a drag.
- Pin hit target is 36 px icon (tip-anchored) which may be small when zoomed out on dense plans.
- Zoom/pan has no on-screen controls or reset, and tap-to-place competes with pan/zoom gestures during placement.
- Replace and delete are two adjacent AppBar icons (one red) - easy mis-tap; "Replace image" uses an add-photo glyph that reads as "add".

---

#### Tags

`/tags` is a primary branch (in drawer); it is also mounted at `/locations/tags` as a child of Locations (reached from the Locations kebab "Tags"). Both use the same screen with own AppBar.

##### Tags list - `/tags` (and `/locations/tags`)
**Purpose:** Manage the collection's flat tag vocabulary.
**Layout:** `AppBar` "Tags" (menu leading), extended FAB "New tag" (permission-gated). Centred column, max 720 px, pull-to-refresh. Search field "Search tags" (clear x), then a divider-separated `ListTile` list: leading colour dot (`TagColorDot`, 20 px circle with hairline border), name, subtitle "N items" (+ " - description" when present, 1 line), trailing kebab "More actions for {name}" with "Edit tag" and red "Delete tag" (permission-gated). Tap -> tag detail.
**Sheets/dialogs:** `TagEditorSheet` (rounded-top, max 640 px): "New tag"/"Edit tag"; "Name" (required, "Enter a tag name"), "Description (optional)", "Color" label with a wrap of curated 36 px swatches (check icon on the selected one, contrast-aware) plus "Custom color" row with a `HoomiColorPickerField`; inline error text; Cancel / "Save" or "Create tag". `TagDeleteDialog` as `ConfirmDeleteSheet`: "Delete "{name}"?", "It will be removed from N items. The items themselves..." (count-aware), "Delete tag" / "Keep tag". Snackbar "Tag "{name}" deleted". Error copy: "A tag with this name already exists. Choose another name.", "You're offline...", "This tag no longer exists. It may have been deleted on another device."
**States:** loading; error "Could not load tags. Pull to refresh." + Retry; empty (`sell` icon, "No tags yet", "Tags group items across locations, like "Fragile" or "Under warranty".", "Create first tag"); no search match "No tags match "{q}"".
**Design observations:** Clean, simple list. The colour dot is the only visual identity of a tag (no chip preview in the editor, so you can't see how name + colour will look as a chip). Tag colours are not used anywhere visible in the Items list/cards (item cards don't show tags), so the colour feature has limited payoff. The same screen appears under two different routes with different surrounding navigation (Locations back stack vs primary tab) but identical chrome.

##### Tag detail - `/tags/:id`
**Purpose:** See one tag and the items carrying it.
**Layout:** own `AppBar` (back, tag name or "Tags"; actions: edit pencil "Edit tag" and red delete icon "Delete tag", both permission-gated). Centred 720 px column with pull-to-refresh: a header `Card` (32 px colour dot, name, description, "N items" count), a "Tagged items" section heading, then a list of `ItemCard`s (same card as the Items list; tap -> item detail) and a "Load more items" button / spinner.
**States:** loading; failure (notFound = "This tag no longer exists." with no retry; otherwise "Couldn't load this tag. Check your connection and try again." + Retry); empty (`label_off` icon, "No items with this tag - Add this tag to an item to see it here.").
**Design observations:** Tagged items are always a single-column list even on wide screens; no sort/filter; `ItemCard` list layout has no tag-specific context (e.g., other tags). Deleting from the AppBar uses an icon-only red button.

---

#### Templates

`/templates` is a primary branch (in drawer); `/templates/:id` is a detail page. Both draw their own AppBar.

##### Templates list - `/templates`
**Purpose:** Browse item templates (reusable default values for creating items).
**Layout:** `AppBar` "Templates" (menu leading); extended FAB "Create template" (permission-gated). Pull-to-refresh `ListView`, centred max-width (padding computed from 720). Search field "Search templates" (also matches description), then `TemplateCard`s: a `Card` + `ListTile` with a circular avatar (`copy_all` icon), template name, description (if any) and "N items created" / "No items created yet" / "1 item created", trailing kebab "More actions for {name}": "Edit template", "Create item", "Duplicate template", red "Delete template" (per permission). Tap -> detail.
**Sheets/dialogs:** `TemplateFormSheet` (create/edit; rounded-top scrollable): "Template name" (255, required), "Description" (1000), a section "Item defaults - New items created from this template start with these values." with "Item name" (helper "Leave empty to use the template name."), "Quantity", "Item description", location picker (`TemplateLocationField`, with clear), tags picker (`TemplateTagsField`), "Manufacturer", "Model number", switches "Insured", "Lifetime warranty", "Warranty details", "Notes", button "Save template"; errors such as "Template name is required.", "Enter a whole number of 1 or more.", "The chosen location or a tag no longer exists. Pick another one and try again." `TemplateCreateItemSheet` ("Create item from template", "Values come from "{name}". Change anything before creating the item.": "Item name", location, "Quantity", "Item description", "Create item" -> navigates to the new item). Delete is an `AlertDialog` ("Delete template? - "{name}" will be permanently removed." Keep template / Delete template). Snackbars: "Template created/updated/duplicated/deleted", "Saved offline - will sync when you're back online".
**States:** loading; error "Could not load templates. Pull down to retry." (also snackbar); empty (`copy_all` icon, "No templates - Templates appear here. Create one to reuse item configurations." + Create template); no match "No templates match".
**Design observations:** Cards are plain list tiles with the same icon for every template - no preview of what the template contains (location, tags, default name). "Create item" (the main reason templates exist) is hidden in the kebab and FAB says "Create template", not "Create item". Delete uses an AlertDialog while Items/Tags/Locations use the bottom-sheet `ConfirmDeleteSheet` - inconsistent destructive pattern. Subtitle ends with usage count but does not say which defaults the template sets.

##### Template detail - `/templates/:id`
**Purpose:** Inspect a template's defaults and create an item from it.
**Layout:** own `AppBar` (back, template name; actions: edit pencil "Edit template" and a kebab "More actions for {name}" with "Duplicate template" / red "Delete template"); extended FAB "Create item" (`add_box`). Pull-to-refresh, centred ~720 px list: title + description + "Created {date} / Updated {date}", an info row "Items created", then cards (rounded 12-16): **Item defaults** ("New items created from this template start with these values.") with `_InfoRow`s (icon + label + value) - Item name, Quantity, Location, Tags (chips), Item description, Manufacturer, Model number, Insured (Yes/No), Lifetime warranty (Yes/No), Warranty details; **Custom fields** (if any); **Notes** (if any). Empty fields are omitted.
**States:** loading; not found (`copy_all` icon, "Template not found - It may have been deleted on another device." + "Back to templates"); error "Could not load this template." + retry.
**Design observations:** Read-only data sheet with no visual hierarchy between the template's own metadata (name, description, usage) and the defaults - everything is similar weight. Yes/No rows for Insured and Lifetime warranty always render even if "No", adding noise.

---

#### Maintenance

##### Maintenance (global) - `/maintenance`
**Purpose:** Cross-item list of scheduled and completed maintenance tasks with filters, snooze and completion.
**Layout:** own `AppBar` "Maintenance" (menu leading) with a two-tab bottom `TabBar` - "Scheduled" / "Completed"; below it a persistent search field "Search maintenance" (outlined, clear x, max content width); plain FAB `+` ("Add Maintenance"). Each tab is a `ListView`:
- First row: `ChoiceChip` wrap for date filters "All", "Overdue" (only on the Scheduled tab), "This week", "This month".
- `MaintenanceEntryCard` (rounded Material card, tappable to edit): title (entry name), kebab "More actions" ("Snooze", "Edit Maintenance", red "Delete Maintenance"), a wrap of `HoomiStatusPill` (Scheduled / Overdue red / Completed green), date chip ("Due {date}" / "Completed {date}" / "No date"), cost chip, "Every N days" chip, up to 2 lines of description, then a row with a text button "Open item {name}" (inventory icon) and a tonal "Mark as Completed" button (spinner while busy).
- Footer: spinner, "Load more" button (also infinite-scroll within 300 px), or when filters hide everything an `EmptyStateView` "Nothing matches this filter - Choose another filter to see more entries." with "Show all".
**Interactions:** tap card = edit (`MaintenanceFormSheet`, same as in item detail); "Mark as Completed" is instant with snackbar "Marked as complete" + **Undo** ("Marked as not done"); "Snooze" opens a bottom sheet "Snooze until" with "1 week", "2 weeks", "1 month", and "Pick a date" (date picker) -> snackbar "Snoozed until {date}"; delete confirm dialog "Delete maintenance entry? - {name} will be permanently removed." (Keep Entry / Delete Maintenance). FAB opens an item-picker dialog ("Choose an item", search "Search items", rows with inventory icon + name + location, 480x560 max) and then the form sheet. Offline edits show "Saved offline - will sync when you're back online". Server filters/WS reload keep list in sync.
**States:** loading (`LoadingView`), failure ("Hoomi could not load maintenance records. Check the connection and try again." + "Reload Maintenance"), empty Scheduled ("No scheduled maintenance - Tap + to schedule maintenance for one of your items."), empty Completed ("No completed maintenance - Entries marked complete will appear here."), snackbar errors ("This entry no longer exists.", "Could not snooze. Try again.").
**Responsive:** list constrained to a max content width and centred; no separate wide layout.
**Design observations:**
- Each card carries three competing actions (card tap = edit, kebab, two buttons: "Open item" and "Mark as Completed"); the whole card is also an edit target. Density is high, and the card does not make the item name prominent (it's in a small link-style button at the bottom, while the card title is the task name).
- Overdue is signalled by red pill + red date chip but the card itself has no colour/edge treatment, so overdue items are not scannable in a long list; the "Overdue" filter chip is the main triage tool.
- Date filter chips scroll away with the list (they are the first list row), unlike the pinned search field.
- FAB flow starts by asking for an item (dialog) before the form - an extra step compared with item detail where item is known.
- No calendar/timeline view here; recurring "Every N days" appears only as a chip.

---

#### Calendar

##### Calendar - `/calendar`
**Purpose:** See maintenance, subscription renewals and wardrobe outfit plans on a month calendar or a per-month agenda list.
**Layout:** own `AppBar` "Calendar" (menu leading) with actions: "Go to today" (`today` icon, only when the selected day is not today) and a view toggle ("Switch to month view"/"Switch to list view" - month grid icon vs agenda icon). Content centred max 720 px, pull-to-refresh:
- `_FilterBar` (only if more than one module is available): `ChoiceChip`s "All", "Maintenance", "Subscriptions", "Wardrobe" (shown according to modules enabled for the collection).
- `_MonthHeader`: prev chevron, "October 2026"-style month label (titleMedium bold), next chevron (icons flip in RTL), with tooltips "Previous month"/"Next month".
- Slim progress bar while loading; `_MonthErrorBanner` (red tint, error icon, "Couldn't load events for {month}", "Try again") when a month fails but data exists.
- **Month mode** (default): `CalendarMonthGrid` - custom 7-column grid with weekday header (weekends tinted), day numbers; selected day = filled accent circle, today = accent ring, out-of-month days dimmed; up to a few small coloured dots under each day (maintenance = accent, completed maintenance = different tone, subscription = info colour, wardrobe plan = deep accent). Horizontal swipe (velocity > 200) changes month. Below it, heading "Events for {date}" and the day's `CalendarEventCard`s, or "No events on {date}".
- **List mode:** one agenda grouped by day headers across the whole month.
- `CalendarEventCard` (tappable row): 20 px icon in a tinted rounded square (maintenance = build, subscription = autorenew, wardrobe = checkroom), title (task name / subscription name + amount and billing cycle / look name or note), subtitle (e.g. "Repeats every N days"), and a status line with a coloured dot and label (Scheduled / Overdue / Completed; "Planned" for outfits).
**Interactions:** tap day to select (tapping a day from another month navigates there); tap event: maintenance -> item detail; subscription -> subscription-tracker detail; wardrobe plan -> wardrobe calendar. Changing the enabled-module set resets the filter to All.
**States:** loading (spinner "Loading events"), full error ("Couldn't load calendar events" + "Try again"), empty month ("Nothing scheduled - No events are scheduled for this month"), empty day ("No events on {date}"). The year range is +/-10 years.
**Design observations:**
- Event dots are the only differentiator between module types on the grid and have no legend; colours (accent vs info vs deep accent) are close in tone and rely on the filter chips for meaning.
- Cells are small with no density indicator beyond dot count; multiple events per day all get dots with no "+N".
- The "Go to today" button only appears conditionally, shifting the AppBar action layout.
- Month vs list toggle is an icon only; list mode loses the grid altogether (no hybrid).
- Calendar is read-only: no add-event action; users must go to the Maintenance screen to schedule things.

---

#### Reports

##### Reports - `/reports`
**Purpose:** Generate exports (CSV/PDF) and view collection analytics.
**Layout:** no `Scaffold` AppBar; a `SliverAppBar` "Reports" (menu leading) inside a pull-to-refresh `CustomScrollView`; content centred max 1200 px. **Below 900 px:** one column - section header "Export" then cards, section header "Insights" then charts. **>=900 px:** two columns (exports ~40 %, insights ~60 %).
- **Export section** (`ReportCard`: rounded container; accent icon tile, title, description, optional form children, full-width 48 px filled action button that shows spinner + busy label while working, then a status line - red error or history-icon "cached copy" notice):
  - "Bill of Materials" (`list_alt`): "Download a CSV of all your items with asset IDs, locations, quantities, prices, serial and model numbers." Button "Download CSV" -> "Downloading...".
  - "Insurance Report" (`shield`): "Create a PDF of your items and their insured value for your insurer. A location also includes its sub-locations. Leave the filters empty to include everything." Form: "Locations" and "Tags" `MultiSelectChipField`s (selected chips with x, empty text "All locations"/"All tags", "Add" action chip opens a checkbox dialog with OK/Cancel; loading bar, or "Couldn't load the filter options." + "Try again"), switch "Insured items only". Button "Generate Report".
  - "Label Sheet" (`qr_code_2`): "Create a print-ready PDF of QR code labels for a range of asset IDs." Fields "From ID", "To ID" (errors "Required", "Must be >= From ID", "Up to {max} labels at a time"), "Rows", "Columns" (pairs side by side, stacking below ~300 px at current text scale), collapsible "Page setup" (Sheet width/height mm, Top/bottom margin mm, Side margins mm, "Start at label" with helper "Skip labels already used on the first sheet."), live summary "N labels - M pages", layout error "Labels don't fit: each one needs at least {min} mm...". Button "Generate Labels".
  - Generated files are handed to the OS share/save sheet (anchored to the button's rect for iPad). Errors: "You don't have permission to export reports.", "Can't generate a new report while offline. Reconnect and try again.", "Couldn't create the file. Try again."; if the server is unreachable a cached copy is shared with the notice "Couldn't reach the server, so the copy saved on {date} was shared."
- **Insights section** (reuses dashboard analytics cards, each wrapped in `AnalyticsSectionShell` with its own loading/error/empty state): "Total Value Over Time" (line chart with gradient fill, `fl_chart`; chips 1M / 3M / 6M / 1Y / All; empty "No data for this period"), "Lent Items" (list of items currently lent; rows open item lending), "Value by Category" and "Value by Location" (donut charts with legends; empty "No data available"), "Most Expensive Items" (ranked list), "Upcoming Warranties" ("Expiring within 30 days"; list in warranty mode; empty "No warranties expiring soon"), "Maintenance Costs" (bar chart by period; empty "No maintenance costs recorded"). Currency code from the collection settings.
**States:** each card has its own busy/error/offline state; insight sections independently load/retry; pull-to-refresh reloads insights.
**Design observations:**
- "Export" and "Insights" are unrelated tasks stacked on one scrolling page; on phones the export forms (especially the Label Sheet with six number fields) push the analytics far down. Consider tabs or separating them.
- Report cards are consistent (icon, title, description, button), but the three have very different form heights; only "Label Sheet" has a collapsed advanced section.
- Number fields accept Arabic-Indic digits and comma decimals but show no unit/preview of the sheet; no thumbnail of how labels will look.
- Charts use fl_chart with legends but share the dashboard's styling, so card padding/headers vary between "Insights" (with sub-header chips) and the export cards above.
- Offline/cached-copy notice appears as small grey text under the button, easy to miss.

## B3. Expenses

#### Expenses module (wallets, transactions, budgets, envelopes, analysis, settings)

**What it is for.** Personal/household money tracking inside a group: the user keeps *wallets* (cash, bank, card, savings, debt...), logs *transactions* (income, expense, transfer between wallets, or a balance adjustment) against them, files them under a two-level *category* tree and optional *tags*, sets *budgets* and *envelopes* (savings goals / recurring bills), and analyses spending through charts. It also covers recurring *templates*, multi-currency *exchange rates*, file *import* with merchant clustering, a location *map* of transactions, and an MCP endpoint info page for AI assistants. Amounts are stored as integer minor units and shown in the wallet's currency with the device locale's separators and the currency symbol (e.g. `$12.50`, `12,50 €`).

**Information architecture.** There is no tab bar. `/expenses` (the Wallets list) is the module root and is a drawer destination; the rest is reached from the module **drawer** (labels: Accounts [sic — screens say "Wallets"], Transactions, Categories, Budgets, Tags, Templates, Format, Settings, plus Statistics, Map, Merchant clusters, Envelopes and "MCP (AI assistants)"), or through four `ActionChip` shortcuts on the Wallets screen (Transactions, Categories, Budgets, Statistics). **Settings** (`/expenses/settings`) is a six-tab hub (Tags, Templates, Exchange Rates, Explorers, Import, Format preferences) that embeds standalone screens; Exchange Rates, Explorers, Import and Tag Groups have no drawer entry, and Tag Groups has no link from anywhere in the UI at all (deep link only). Typical flow: Wallets -> Wallet detail -> Add Transaction (FAB on Wallets, All transactions and Wallet detail) -> back to the list, which reloads balances; the main Dashboard (`/dashboard`) carries summary widgets that link into Wallets, Budgets, Budget detail and Transaction detail.

**Navigation chrome conventions.** Most screens do not draw their own AppBar: the shell draws a drawer (hamburger) button on branch roots and a Back button on deeper pages, and the screen shows a large "viewing header" (title + subtitle) in the body. Exceptions that draw their own AppBar: forms (wallet, category, budget, envelope, explorer, template), budget detail, envelope screens, clusters, MCP, settings hub, map, map picker, reorder categories. Every form has a sticky bottom `HoomiOneUiSubmitBar` (Cancel + primary action). Create/edit screens are routes, not bottom sheets, except tags, tag groups, templates (list), import rules and delete confirmations, which use modal bottom sheets.

**Visual vocabulary used here.** Cards are "One UI" blocks: `HoomiOneUiFocusBlock` (prominent summary card), `HoomiOneUiInteractionBlock` (grouped rows), `HoomiOneUiFormSection` (titled form card), `HoomiCard`, `HoomiMetaChip`/`HoomiStatusPill`, `EmptyStateView` (icon + title + body + optional action), `ErrorView` (message + Retry), `HoomiInlineErrorBanner`, `ConfirmDeleteSheet` (shared destructive bottom sheet). Accent colour drives FABs (extended FAB with label on most lists). Content is centred with a max width (about 800-1320 px) on wide screens; breakpoints at 600, 700, 800, 900 and 1024 px switch layouts (e.g. table vs list, grid vs list, inline vs FAB add button). A few screens (Envelopes, Clusters, Template cards, Exchange rate rows, MCP) use stock Material `Card`/`ListTile`/`Chip` styling instead of these blocks.

**Money, colour and privacy conventions.**
- Income = green (`success`), expense = red (`danger`), transfer = blue/neutral or accent, balance adjustment = amber/neutral. Negative balances turn red. Budgets use green < 75 % < amber < 100 % <= red; the dashboard widget uses accent instead of green.
- Amount sign: transaction list rows show "+" / "-"; detail and totals do not.
- **Hide amount:** a transaction can be flagged so its amount shows "••••" in lists, tables, detail and dashboard until tapped (reveal is remembered for the session); totals and charts still use the real numbers.
- Multi-currency: totals are never summed across currencies (one line/block per currency); a symbol is attached only when all rows share one currency (charts).
- Dates use the device locale (the "Format preferences" screen exists, but see its observations).

**Cross-cutting design observations.**
- Terminology drifts: Wallet (screens) vs Account (drawer, some labels such as "Funding account", "Import into account", "Account" column); "Expenses" is used as the module name, the totals-card title and the statistics type.
- Two destructive-action patterns: swipe-to-delete (categories), long-press (budgets), visible trash icons (tags, tag groups, table rows, rules) and overflow menus (templates). No consistent rule.
- Settings tabs duplicate drawer entries (Tags, Templates, Format) and several screens (Clusters, Normalization rules) exist both standalone and inside Import, with different visual styling.
- The longest screens (Transaction form, Import, Templates form) stack many equal-weight cards; the primary fields are not visually prioritised over rare options.
- Chart styling uses three unrelated colour logics (theme primary/error, fixed 8-colour palette, user-picked category colours).
- The map is a static tile mosaic (not an interactive map).

---

##### Wallets list — module home (`/expenses` and `/expenses/wallets`, `ExpensesAccountListScreen`)
- **Purpose:** landing screen of the Expenses module: shows every wallet (account) with its balance, a grand total per currency, and one-tap shortcuts into the rest of the module.
- **Chrome:** `/expenses` is the module root (shell draws the AppBar with the menu button, no own AppBar). `/expenses/wallets` renders the same screen as a drawer entry with a Back button.
- **Layout (top to bottom, single scroll, max content width 1320, centered on wide screens):**
  1. Header row: large title "Wallets" + muted subtitle "N Active Wallets"; at right an "Add Wallet" tonal button (width >= 700) or a tonal icon-only button (card-with-plus icon) on narrow screens. Hidden while there are no wallets.
  2. **Summary focus block** (`HoomiOneUiFocusBlock`): muted label "Total Balance", then one big money line per currency (sorted by code, never summed across currencies; "—" if none). Single currency uses the extra-large title style, several currencies use the smaller title style. If archived wallets exist, an "Archived: N" meta chip with archive icon.
  3. **Module shortcuts:** a wrapped row of four `ActionChip`s with icon + label: Transactions, Categories, Budgets, Statistics (reuses drawer icons/labels). Other module screens are reachable only via the drawer.
  4. **Toolbar:** search field "Search wallets…" (only shown when 5+ wallets or a query is active; matches name, currency, category) and, only when archived wallets exist, three `FilterChip`s: All / Active / Archived.
  5. Section headers "Active" and "Archived" (muted subheader), each followed by wallet cards.
  6. Bottom padding so the FAB never covers the last card.
- **Wallet card** (`_AccountCard`, rounded `surfaceAlt` tile): leading circular avatar tinted 12% with the wallet's own colour and a category icon (cash, bank, credit card, phone, debt, inbox, trending-up, savings, certificate...); title = wallet name (bold, 1 line) + small amber "Archived"/"Closed" badge when not active; subtitle "Category · CUR" (e.g. "Cash · USD"); trailing balance (16px semibold, shrink-to-fit up to 160px wide, red `danger` when negative, otherwise ink) and a chevron. Inactive wallets swap their avatar colour to the warning amber.
- **FAB:** extended "Add Transaction" (accent colour) appears only once at least one wallet exists.
- **Interactions:** tap card -> wallet detail; pull-to-refresh; Ctrl/Cmd+F focuses search, Esc clears/unfocuses it (desktop/keyboard). Returning from any pushed screen reloads balances.
- **States:** loading = full-screen `LoadingView` first time, thin 2px linear progress bar when refreshing existing data; error with no data = `ErrorView` "Could not load wallets. Try again." + Retry, error with data = inline error banner above the list; first-run empty = illustration-less `EmptyStateView` (wallet icon) "No wallets yet" / "A wallet is where your money lives — cash, a bank account or a card. Add your first one, then log expenses and income against it." + filled "Add Wallet"; filter-empty ("No active wallets" / "No archived wallets"); search-empty ("No wallets match your search").
- **Money:** `formatExpensesMoney` = locale currency format (symbol + locale separators) from the wallet's currency; negative balances red; no sign colouring for positives; there is no "hide amounts" mode on this screen.
- **Design observations:** the shortcut chips are the only in-screen navigation to Categories/Budgets/Statistics and look like filters rather than navigation; the module has ~15 further destinations that live only in the drawer. The total card mixes currencies as stacked lines with no per-currency labels beyond the symbol. Search/filter appear and disappear depending on data volume (layout jumps). The FAB label duplicates the page's primary action but the header "Add Wallet" competes with it.

##### Wallet detail (`/expenses/wallets/:id`, `ExpensesAccountDetailScreen`)
- **Purpose:** inspect one wallet and run its actions (add transaction, view its transactions, edit, archive/unarchive, delete).
- **Chrome:** shell AppBar with Back; no FAB. Data comes from the cached wallet list (no separate fetch), pull-to-refresh reloads the list.
- **Layout:** (1) title row: wallet name (2 lines max) + edit pencil icon button; (2) **balance focus block**: 56px coloured circular category icon, muted "Balance" label, large balance (red if negative, shrink-to-fit) and a meta chip with the status ("Active" with check icon, otherwise "Archived"/"Closed" with archive icon); (3) full-width filled "Add Transaction" button (pre-selects this wallet via `?accountId=`); (4) section "Wallet Details" in an interaction block with icon rows: Type, Currency (ISO code), Notes (only when present); (5) section "Quick Actions" list of tinted-icon tiles: "View Transactions" (chevron, -> wallet-filtered transaction list), "Edit wallet" (chevron), "Archive wallet" (amber) or "Unarchive wallet", "Delete wallet" (red label).
- **Dialogs:** archive = bottom sheet (large amber archive icon, title, explanation, filled amber confirm, text cancel); delete = shared `ConfirmDeleteSheet` (red destructive button + "keep"). Results via snackbars ("Wallet archived", "Wallet deleted", errors "Could not delete wallet. Try again.").
- **States:** spinner while list is loading; `ErrorView` "Could not load wallet. Try again." if the id is not found.
- **Design observations:** no transaction preview, sparkline or recent activity here — the screen is mostly an action menu; "Edit" is offered twice (pencil + Quick Actions row). Parent/sub-wallet relationship (a wallet can have sub-wallets) is not shown on the detail at all.

##### Wallet create / edit (`/expenses/wallets/create`, `/expenses/wallets/:id/edit`, `ExpensesAccountFormScreen`)
- **Purpose:** create or edit a wallet. Own AppBar ("Add Wallet" / "Edit Wallet"), sticky bottom `HoomiOneUiSubmitBar` (Cancel + "Save Wallet" / "Save Changes", spinner while saving). Form max width ~ form column, scrolls, keyboard dismisses on drag.
- **Fields (each in a labelled `HoomiOneUiFormSection`; the first is a "focus" card):** Name (required, 64 chars, hint "e.g. Main Account", autofocus on create); Type dropdown (Cash, Checking account, Credit card, Virtual, Debt, Receivables, Investment, Savings account, Certificate of deposit); Currency dropdown "CODE — Name (symbol)" (create only; read-only on edit with hint "Can't be changed after the wallet is created."); Parent wallet dropdown (create only: "No parent" or any active top-level wallet; on edit shown as a disabled read-only field if it has a parent); Color (`HoomiColorPickerField` swatches); Initial balance (create only, signed decimal keyboard, hint "e.g. 0.00", accepts locale decimal separators and Arabic-Indic digits); Status dropdown (edit only: Active / Archived / Closed); Notes (multiline, 255 chars).
- **States/feedback:** inline field errors ("Name is required", "Enter a valid amount"); snackbar "Wallet saved" / "Changes saved" / "Could not save wallet. Try again."; returns `true` to the caller.
- **Design observations:** every field is wrapped in its own section card, producing a long, heavy form for 6 short inputs; section descriptions are empty strings for most so titles repeat the field label (title + floating label duplicate). The "set once" fields are disabled instead of explained inline in a consistent way.

##### Categories list (`/expenses/categories`, `ExpensesCategoryListScreen`)
- **Purpose:** browse, search and manage the category tree (parents with subcategories) used by transactions and budgets.
- **Chrome:** shell AppBar with Back (via drawer entry); no own AppBar in the shell route. On width >= 900 the FAB is dropped and the "Add Category" button moves into the toolbar.
- **Layout:** a single `HoomiCard` toolbar at top containing (a) a search field "Search categories…" with clear (x) button, (b) a filled-tonal swap-vertical icon button (Reorder Categories) and, on desktop, a filled "Add Category" button, and (c) a horizontally scrolling row of `FilterChip`s with counts: "All (n)", "Expense only (n)" (red up-arrow), "Income only (n)" (green down-arrow), and "Transfer (n)" (accent swap icon, only if any transfer category exists). Below: the list.
- **Mobile list:** flat list in backend display order; each root category is a `CategoryTile` and its subcategories follow indented. **Desktop (>= 900 px):** 2-column grid of cards, one per root, containing the root tile and its children stacked inside a scroll area.
- **CategoryTile:** bordered rounded row; 44px rounded tinted square with the category's Material icon in the category colour (fallback grey); name (16px, semibold for roots, medium for children); for roots with children a small status pill "N subcategories"; a type badge pill (`CategoryTypeBadge`: "Income only" green + down arrow, "Expense only" red + up arrow, "Transfer" accent + swap); chevron. Child tiles are indented, with a fainter background and softer border.
- **Interactions:** tap -> edit form; swipe right-to-left (end-to-start) reveals a red tinted delete background -> `ConfirmDeleteSheet` bottom sheet whose body adapts: normal text, or "in use" count of transactions, plus a line about subcategories being deleted too (the backend only hides a category that transactions still reference); pull-to-refresh.
- **States:** loading with message; error with Retry; empty `EmptyStateView` "label" icon + "Add Category" action; "no results" empty state when search/filter yields nothing.
- **Design observations:** the filter chips reuse the type vocabulary "Expense only/Income only" which is wording for a *constraint* ("Applies to") and reads oddly as a filter. Delete is swipe-only (no visible affordance, no long-press/menu), so discoverability and accessibility are weak. On mobile the hierarchy is shown only by indentation (no grouping header or collapse), on desktop as nested cards — two different mental models. Tiles carry up to three pieces of metadata (pill, badge, chevron) on a 44px row, which can crowd long names.

##### Category create / edit (`/expenses/categories/create`, `/expenses/categories/:id/edit`, `ExpensesCategoryFormScreen`)
- **Purpose:** define a category's name, kind, hierarchy, colour and icon. Own AppBar ("Add Category"/"Edit Category") plus sticky bottom submit bar (Cancel + "Save Category"/"Save Changes"). Content max width 800.
- **Layout:** (1) **live preview card** at top (52px tinted icon tile, the typed name or hint "e.g. Groceries", type badge) updating as you edit; (2) Name field (required, 64 chars; duplicate-in-same-parent-and-type is blocked: "A category with this name already exists here"); (3) "Applies to" `SegmentedButton`: Expense only / Income only / Transfer, each with an arrow icon; changing the type clears a mismatching parent; (4) "Parent category" dropdown, only top-level categories of the same type offered, first option "None (top-level)"; locked with helper "This category has subcategories, so it must stay top-level."; once a subcategory has a parent, "None" is disabled (cannot be moved back to top-level); (5) "Color" `HoomiColorPickerField` (fixed palette starting Red, Pink, Purple...); (6) "Icon" picker: grouped grids (Food, Transport, Home, Health, Shopping, Entertainment, Finance, General) of 48px selectable squares (selected one gets accent-tinted fill and 2px border in the chosen colour).
- **Feedback:** snackbars "Category saved" / "Changes saved" / "Could not save category. Try again."; returns true to refresh the list.
- **Design observations:** the max nesting depth is 2 and the rule is only communicated through dropdown filtering and a helper line; the type is a segmented control but labelled "Applies to" with options that say "only" (Expense only / Income only) next to a bare "Transfer". Preview card is a nice affordance worth keeping.

##### Reorder categories (`/expenses/budgets/categories/reorder`, `ExpensesCategoryReorderScreen`)
- **Purpose:** drag categories into the display order used everywhere, or reset to the default set.
- **Layout:** AppBar "Reorder Categories" with Back, a restart icon (Reset to defaults) and a check icon (Save Changes). Body is a `ReorderableListView` of cards: drag-handle icon + 40px tinted icon tile, name, type badge in subtitle; subcategories are indented but are part of the same flat draggable list.
- **Interactions:** long-press/drag to reorder; Save pops with success snackbar "Changes saved"; "Reset to defaults" opens an `AlertDialog` with a red confirm button and warning "This deletes all your categories and restores the default set. Transactions and budgets that use them will lose their category. This cannot be undone."
- **States:** loading, error with Retry, empty "No categories to reorder".
- **Design observations:** the route lives under `/expenses/budgets/...` though it is opened from the Categories screen. A destructive "reset" sits beside the primary Save action as two adjacent icons in the AppBar with no labels.

##### All transactions (`/expenses/transactions`) and wallet transactions (`/expenses/wallets/:id/transactions`) — `ExpensesTransactionsAllScreen`
- **Purpose:** the master ledger — searchable, filterable, selectable, exportable list of transactions in list, table or calendar presentation. The wallet variant is the same screen pre-scoped to one wallet (new transactions started from it pre-select that wallet).
- **Chrome:** shell AppBar with Back; extended accent FAB "Add Transaction" at all times; bottom bar area is used for pagination and the multi-select bar so the FAB floats above them.
- **Layout (one scroll, header/totals/search scroll away with the list):**
  1. Header: "All Transactions" + count subtitle ("No transactions" / "1 transaction" / "N transactions") and a tonal download icon button (tooltip "Export") -> export sheet.
  2. **Totals card** (focus block): title "Expenses", a segmented List | Calendar toggle (icons list/calendar), "N selected" in accent when selecting, then one row per currency (currency code label shown only if more than one) with three stat tiles: Income (green, down-arrow), Expense (red, up-arrow), Net (wallet icon, ink). Tiles sit in one row >= 480px wide, otherwise 2 + 1. Money is formatted with the currency symbol, or as a plain number when totals mix currencies on an unscoped list.
  3. Search row: rounded `SearchBar` "Search note, merchant or place" (live, debounced) + a filled-tonal filter icon button carrying a dot badge when any filter is active.
  4. Content by view and width: **phones (< 600)** list grouped by day with sticky-looking date strips ("Today", "Yesterday", otherwise e.g. "Mon, Oct 19, 2026") of `TransactionListRow`s; **tablet/desktop (>= 600)** a `TransactionTable` data table; **Calendar** view = month grid.
- **TransactionListRow:** optional leading checkbox; 42px tinted rounded square with a type icon (income down-arrow green, expense up-arrow red, transfer swap and modify-balance tune in ink); title = merchant, falling back to category name then wallet name (bold); second line "Category • comment  time(HH:mm)" muted 13px; right column = amount with explicit sign (+ green for income, - red for expense, no sign/ink for transfer and modify-balance), and a tiny grey wallet-name pill (max 120px). Selected rows get an accent 8% tint. Hidden amounts show as "••••" until tapped (reveal persists for the app session, remembered per transaction).
- **TransactionTable (>= 600 px):** one focus block containing a `DataTable` with select-all checkbox column, column headers Date / Type / Comment / Category / Account / Tags (label chips) / Amount, and an Actions column with edit pencil and red trash icons per row; tapping a row opens detail.
- **Calendar view:** month navigation (chevrons, "October 2026" title, a "Today" text button when away from the current month), a Sunday-first weekday header and a 7-column grid of day cells (56-68px tall). Each cell: day number (bold if today or has data, accent border for today), small accent count badge, and compact "+income" (green) / "-expense" (red) lines at 9px. Tapping a day switches to the list view filtered to that day. Loading = thin progress bar; error = inline red row with Retry. Paging is disabled in calendar view.
- **Filter sheet** (`DraggableScrollableSheet` titled "Filters", Reset filters / Apply buttons pinned bottom; used at every width): keyword field, dropdowns Account ("All accounts"), Category ("All categories"), Type ("All types": Modify balance / Income / Expense / Transfer), a date-range picker button ("All dates" with clear x; future dates are allowed), a tag picker (up to 4 tag chips, selected first, "+N more" expands; a match-mode control: "Match any tag", "Match all tags", "Exclude matching tags", "Exclude all selected tags"), and sort controls (Date / Amount / Type with Ascending / Descending arrow).
- **Selection and bulk delete:** ticking any checkbox shows a bottom action bar: close (x), "N selected", red "Delete (N)" -> confirmation bottom sheet ("Delete transactions" / "Are you sure you want to delete the selected transactions?"). Single deletes from the table use a similar sheet ("Delete Transaction" / "This will permanently remove the transaction.").
- **Pagination footer** (list view only): "Showing a-b of N", page-size dropdown, previous/next chevrons.
- **Export sheet:** bottom sheet "Export" with "Export all matching transactions to CSV?" or "Export N selected transactions to CSV?", filled Export button with spinner, Cancel; failure shown inline "Could not export transactions. Try again."; result opens the OS share sheet as `hoomi-transactions-<stamp>.csv`.
- **States:** loading spinner, error with Retry (stale data stays visible if a refresh fails); empty = "No transactions yet / Record your first transaction to get started." + Add Transaction, or, with filters, "No transactions match / Try changing or clearing your filters." + Reset filters.
- **Money:** income green + prefix, expense red - prefix, transfer/modify neutral; wallet currency symbol is used per row; hidden-amount masks per transaction.
- **Design observations:** filtering is hidden behind a single icon even on desktop where there is room (an inline `TransactionFilterBar` exists but is only used inside the sheet); active filters are not summarised as removable chips, only a dot badge. The totals card is titled "Expenses" although it also holds income/net and the view toggle, so it carries three jobs (summary, selection counter, view switch). Row edit/delete exist only in the table; on phones rows have no swipe or menu, so editing requires opening detail first. The table, list and calendar differ a lot in density; the table adds a Tags column that the phone row never shows.

##### Transaction detail (`/expenses/transactions/:txId`, `ExpensesTransactionDetailScreen`)
- **Purpose:** read-only view of one transaction with edit / delete and its picture attachments.
- **Chrome:** shell AppBar with Back; sticky bottom action bar with outlined red "Delete" and filled "Edit".
- **Layout:** viewing header "Transaction Detail" with the type as subtitle (Income / Expense / Transfer / Modify balance); **amount focus block** (muted "Amount" label + very large amount in green for income, red for expense, ink otherwise; no +/- sign here; masked "••••" when the transaction is hidden, tap to reveal); then an interaction block of icon rows, each shown only when set: Wallet, Destination Wallet and Destination amount (transfers across currencies), Date (date and time), Category, Tags, Location (name), Payee, Notes; below, the **Pictures gallery**.
- **Pictures gallery:** section "Pictures" with two icon buttons "Add from Gallery" and "Take Photo"; rows are file-style cards (receipt icon + file name) with a red trash icon; empty state "No pictures yet"; delete via bottom sheet "Remove Picture" ("This picture will be permanently deleted."). Errors: "Could not upload picture. Try again.".
- **Interactions:** pull-to-refresh; delete sheet (red Delete / tonal "Keep"), snackbar "Transaction deleted".
- **States:** loading, error "Could not load transaction. Try again." + Retry.
- **Design observations:** pictures are listed as file rows rather than thumbnails, which is odd for receipts; the type and amount colour carry meaning but the detail drops the sign shown in the list.

##### Transaction create / edit (`/expenses/transactions/create`, `/expenses/transactions/:txId/edit`, `ExpensesTransactionFormScreen`)
- **Purpose:** fast entry (and editing) of income, expense, transfer or balance adjustment; also the landing form for "log as expense" hand-offs from shopping, subscriptions and utilities (prefilled amount/merchant/etc.). Query `accountId` preselects the wallet.
- **Chrome:** shell AppBar with Back plus in-body heading ("Add Transaction"/"Edit Transaction"); sticky bottom submit bar (Cancel + "Save Transaction"/"Save Changes"); a full-width text button "Save and add another" under the form (create only) keeps wallet, type and date and clears the rest.
- **Sections top to bottom, each a `HoomiOneUiFormSection` card:**
  1. **Use template** (create only; hidden when the user has no templates): dropdown "Start from a template" listing template names; applying fills amount/category/etc.
  2. **Amount:** segmented type toggle Modify balance | Income | Expense | Transfer (locked on edit: "Locked while editing"); a large centered amount field (extra-large title style, autofocused on create) with a calculator icon button (opens the calculator sheet); full-width "Scan Receipt" outlined button (camera -> OCR prefill; "Reading receipt…", success "Receipt fields prefilled"); "Hide amount" switch ("Shows •••• in lists until you tap it"). For Modify balance the field takes a signed value with hint "Enter the wallet's new balance. Zero and negative values are allowed."
  3. **Details:** Wallet dropdown (only active leaf wallets; labelled "Destination account" for the target on transfers, plus a second dropdown for the source), Category dropdown (income/expense only; "None", parents selectable with children indented beneath, filtered to the matching type), and for cross-currency transfers a "Destination amount" field.
  4. **Date & time:** a single list tile (calendar icon, formatted "Today"/"Yesterday"/date + time, chevron) -> system date picker then time picker.
  5. **Tags** (income/expense): "No tags assigned" or `InputChip`s plus an "Add tag" action chip -> tag picker bottom sheet (search "Search...", grouped checklists by tag group, inline "Add new tag…" with "New tag name", Apply).
  6. **Location:** "Location name" text field, "Pick on map" (opens the full-screen map picker route) and "Use my location" (GPS) outlined buttons; once set a row "Location set: lat, lng" with a clear x. Permission/GPS-off errors surface as snackbars with an "Open settings" action.
  7. **Notes:** multiline "Optional notes" (255 chars) with inline template suggestions (bolt-icon tiles shown below the field as you type, not an overlay).
  8. **Split transaction** (create only, income/expense): switch; each split line = category dropdown + amount + remove (trash); "Add split"; live "Remaining: x" and an error "Split amounts must equal the total amount".
  9. **Attachment:** queued picture chips (deletable) with "Pick from Gallery" and "Take Photo" buttons; uploaded after the transaction is saved.
- **Calculator sheet:** bottom sheet showing the expression and a 4 x 5 keypad (7 8 9 ÷ / 4 5 6 × / 1 2 3 − / C . 0 + / ⌫ =) with accent-coloured operators and a "Use Result" button.
- **Validation messages:** "Amount is required", "Enter a valid positive amount", "Select a wallet", "Select a destination wallet", same-wallet and invalid-date/destination-amount errors; save failure "Could not save transaction. Try again."; partial failures are reported separately ("Transaction saved, but its tags could not be updated."; picture-upload failure count).
- **Design observations:** this is the longest form in the app (9 stacked cards); the most frequent fields (amount, wallet, category, date) are spread over three cards while rarely used ones (location, split, attachment, hide amount, scan receipt) sit at the same visual weight. The type toggle lives inside the "Amount" card and visibly changes which other cards appear. Currency is never shown next to the amount input (only implied by the wallet). Two different pickers for the same concept (tag picker sheet here vs. chip picker in the filter) and a template dropdown plus inline suggestions duplicate the template entry point.

##### Map view (`/expenses/map`) and location picker (`/expenses/transactions/map-picker`) — `ExpensesTransactionsMapView`, `ExpensesLocationMapPickerScreen`
- **Purpose:** (map view) see where geotagged transactions happened; (picker) choose coordinates for a transaction's location. The map view is reachable only from the drawer ("Map" entry; optional `?accountId=` scope); the picker is opened from the transaction form's "Pick on map" button.
- **Map view layout:** own AppBar "Map view"; the body is a column: a large map area on top, a divider, then a list (max 200px tall) of points below.
  - The "map" is a **static 3x3 grid of raster tiles** (OpenStreetMap through the backend tile proxy) centred on the average of all points at a fixed zoom 13, with solid accent-colour dots (8px radius, white outline) painted at each transaction's coordinates. There is no pan, zoom or marker tap on the canvas.
  - Point list: each `ListTile` has a place-pin avatar, title "location name (or comment, or category) · amount · category", subtitle "lat, lng" (5 decimals), and a trailing open-in-new icon button ("Open in OpenStreetMap") that launches the external browser/app.
  - States: loading spinner, error "Could not load map points." + Retry, empty "No geolocated transactions yet." (map icon).
- **Picker layout:** AppBar "Tap the map to set location"; same static tile map centred on the initial coordinates, or the device position, or 0,0 if neither exist; tapping anywhere converts the touch point to lat/lng and draws a larger accent dot; bottom bar (surfaceAlt) shows "Not picked" or "lat, lng", a Cancel text button and a filled "Use this location" button (disabled until a point is chosen) which returns the coordinates to the form.
- **Design observations:** this is the weakest screen in the module visually — a fixed 3x3 tile mosaic with no pan/zoom/zoom controls/attribution, tile edges visible, picking precision limited to what fits in the viewport at zoom 13, no marker clustering, no tap-to-open-transaction. Amounts in the point list ignore the transaction type colouring and the hide-amount flag. A designer should treat it as a placeholder for a real interactive map.

##### Budgets list (`/expenses/budgets`, `ExpensesBudgetListScreen`)
- **Purpose:** overview of all spending budgets, each with live progress.
- **Chrome:** shell AppBar with Back; extended accent FAB "New Budget".
- **Layout:** "Budgets" viewing header, then one focus-block card per budget: name (16px semibold) + a compact repeat-cycle chip (Weekly / Monthly / Quarterly / Yearly / Custom); period line "Oct 1, 2026 – Oct 31, 2026" (the current cycle for repeating budgets); then the **progress summary**: a 6px linear bar coloured green (< 75 %), amber (75-99 %) or red (>= 100 %), and one row of three small texts: "spent of limit" (e.g. "$120.00 of $400.00"), "N% used" and "$280.00 left" (or "Over budget by $x" in red). While progress is loading a placeholder indeterminate bar with the budget amount below; on failure a red "Could not load budget progress."
- **Interactions:** tap card -> detail; long-press card -> delete confirmation sheet ("Delete Budget" / "This will permanently remove the budget." / Delete / Keep); pull-to-refresh.
- **States:** loading, error with Retry, empty "No budgets yet / Create a budget to start tracking your spending." + "New Budget" button.
- **Design observations:** deleting is long-press only (hidden), the three progress texts are 12px and compete for one line; cards are not sorted/grouped by status (e.g. over-budget first). The red/amber/green bar is the only status signal (also read out in the accessibility label).

##### Budget detail (`/expenses/budgets/:budgetId`, `ExpensesBudgetDetailScreen`)
- **Purpose:** inspect one budget and its current progress; entry to edit or delete.
- **Layout:** own AppBar with the budget name as title and edit (pencil) and delete (trash) icon actions; a header focus block (name in headline size, the budget amount in title size, period, repeat-cycle label, and "Category: X" if linked); a second focus block with the same progress summary as the list but a thicker 8px bar. Pull-to-refresh recomputes progress.
- **States:** progress loading spinner / error + Retry; "This budget no longer exists." empty state if the id is gone.
- **Design observations:** there is no list of contributing transactions or chart of spend over time — the detail is only a bigger copy of the card. The delete action is an unlabeled icon in the app bar.

##### Budget create / edit (`/expenses/budgets/create`, `/expenses/budgets/:budgetId/edit`, `ExpensesBudgetFormScreen`)
- **Purpose:** define a budget. Own AppBar ("New Budget" / "Edit Budget"); sticky submit bar (Cancel + "Save Budget").
- **Sections:** (1) "Budgets" section card with fields Budget Name (required), Amount (positive decimal), Currency; (2) "Category" section: category dropdown (expense categories only, "—" meaning all) and a Wallet dropdown (choosing one follows the wallet's currency because progress only counts transactions in the budget currency); once a category or wallet is linked it cannot be cleared on edit (the "—" option is disabled); (3) "Period": "Repeat" dropdown (Custom / Weekly / Monthly / Quarterly / Yearly); Start Date / End Date pickers (read-only tiles with calendar icon, end shown as the inclusive last day) appear only for Custom — repeating cycles use the current week/month/quarter/year automatically; (4) "Roll over unused budget" switch.
- **Feedback:** "Name is required", "Enter a valid positive amount", snackbars "Budget saved"/"Budget updated"/"Could not save budget. Try again.".
- **Design observations:** the first section card is titled "Budgets" (same as the screen) which is redundant; for repeating cycles the user never sees which dates will actually be used (the current cycle is silently computed), only the list card reveals the resulting period.

##### Envelopes — list, form, detail (`/expenses/envelopes`, `ExpensesEnvelopesScreen`; form and detail are pushed as plain `MaterialPageRoute`s from the list, not router routes)
- **Purpose:** envelope-style saving/budgeting: an envelope is either a **Goal** (save toward a target by a due date) or an **Expense** (recurring bill funded on a cadence), funded from one wallet.
- **List:** AppBar with drawer menu; a full-width `SwitchListTile` "View archived" at the top; list of `Card`s: envelope name + current balance (right, money from int cents in the envelope currency); a muted subtitle joined with " · " from kind (Goal / Expense), cadence (Monthly / Bi-weekly / Weekly), "Due Oct 31, 2026" and "Completed"; when a target exists a linear progress bar and "Target: $x". FAB "+" (tooltip "New envelope"; hidden while viewing archived). Tapping a card opens detail (archived cards are not tappable because the server returns 404 for them). Pull-to-refresh. States: loading, error "Could not load envelopes.", empty "No envelopes yet. Create one to start budgeting." + "New envelope".
- **Form** (AppBar "New envelope" / "Edit envelope", sticky submit bar Cancel + "Save"): inline red error container on save failure; Name (required); "Envelope type" choice chips Goal / Expense (read-only on edit); Target amount; "Funding account" dropdown (if no wallet exists, a red message "Create an account first to fund this envelope."); Currency (ISO 4217, follows the funding wallet); "Funding frequency" choice chips (Monthly / Bi-weekly / Weekly); "Amount per funding"; Due date picker (required, "Pick a due date"); "Start date (optional)" with a clear button (create only); "Roll over surplus" switch; Notes.
- **Detail:** AppBar with the envelope name, edit and archive icon actions; **balance card** (muted "Current balance", large balance, progress bar, "N% of target", "Target: $x" and "Due ..."); **Forecast** section with a `ProjectedStatusBadge` (green "Ahead" trending-up, "On track" flat, red/amber "Behind" trending-down), projected balance and projection date; **Funding events** timeline of tiles (check "Applied", skip "Skipped", clock "Pending") or "No funding events yet."; archive confirmation `AlertDialog` ("Archive envelope" / "This is a one-way soft archive. The envelope will be hidden from the default list.").
- **Design observations:** this feature uses stock Material `Card`/`ListTile`/`ChoiceChip` styling, not the One UI focus/interaction blocks used by the rest of the module, so it looks like a different app section. The list lacks a header/count and visible status colours; amount fields in the form use the generic text-field style rather than the big centred amount field used for transactions. Archiving is irreversible and the archived list is a toggle on the same screen rather than a section.

##### Tags (`/expenses/tags`, also embedded as the first tab of Settings; `ExpensesTagsScreen`) and tag group detail (`/expenses/tags/groups/:groupId`, same screen scoped to a group)
- **Purpose:** manage the tags used to label transactions; scoped to a group when opened with a group id, otherwise shows the ungrouped ("orphan") tags.
- **Layout:** (own AppBar only when opened standalone with its title = group name or "Tags"; the shell shows Back); viewing header "Tags" + "N tags"; on width >= 900 a filled "Add Tag" button in the header, otherwise an accent FAB "+" ("Add Tag"); search field "Search tags..." with clear; a `SegmentedButton` List | Grid (icons only, tooltips "List view"/"Grid view").
- **List mode:** each tag is a row in an interaction block: drag handle (only when not searching) + 24px colour dot, tag name, red trash icon; rows are long-press-drag reorderable (`ReorderableDelayedDragStartListener`). **Grid mode:** wrapped `InputChip`s with colour avatar, name and a close (x) delete affordance.
- **Interactions:** tap a tag -> "Edit Tag" bottom sheet (drag handle bar, icon + title, "Tag name" field with duplicate check "A tag with this name already exists", "Color" picker, Save / Cancel); trash/x -> delete sheet "Delete tag?" ("This tag will be permanently deleted and removed from associated items." / "Delete Tag" / "Keep Tag"); the Add action opens the same sheet titled "Add Tag". Snackbars: "Tag saved", "Tag deleted", "Could not save tag. Try again.".
- **States:** loading, error with Retry, empty "No tags yet / Add tags to organize and filter your transactions." + Add Tag, search-empty "No results", inline error banner on save failure.
- **Design observations:** the same screen doubles as "all ungrouped tags" and "tags of group X" so the title and empty copy do not tell which scope you are in; with the Tag Groups screen unreachable (below) the group-scoped route has no entry point. Delete is a prominent red icon on every row, while reorder is a hidden long-press.

##### Tag groups (`/expenses/tags/groups`, `ExpensesTagGroupsScreen`)
- **Purpose:** manage named groups of tags (used to organise the tag picker in the transaction form and filters).
- **Reachability note:** no widget in the app links to this route (it is not in the drawer and no button navigates to it); it is reachable only by deep link/URL.
- **Layout:** viewing header "Tag Groups", search "Search tag groups...", "Add Group" button (>= 900 px) or FAB; reorderable list (long-press drag) of `ExpansionTile`s: group name, "N tags" subtitle, leading folder/drag icon, trailing icons: tag icon "Tags" (opens the group's tags screen), pencil "Rename group", red trash; expanded content lists the tags (with colour) or "No tags in this group."
- **Sheets/dialogs:** "Add Group"/"Rename group" bottom sheet (field "Group name", validation "Group name is required" / "A group with this name already exists"); delete sheet "Delete tag group?" ("Tags inside the group will be preserved but orphaned." / "Delete Group" / "Keep Group").
- **States:** loading, error with Retry, empty "No tag groups yet / Group related tags together for easier filtering.", search-empty "No results".
- **Design observations:** three icon buttons plus a drag handle and an expander on a single row is dense; the grouping concept (and the fact that groups are orphan-able) is never explained on the Tags screen.

##### Expense settings hub (`/expenses/settings`, `ExpensesSettingsScreen`; supports `?tab=tags|templates|exchange-rates|explorers|import|format`)
- **Purpose:** one place to configure the module, implemented as six embedded sub-screens in a scrollable `TabBar`.
- **Layout:** AppBar "Settings" with the shell drawer button as leading and a scrollable TabBar below: **Tags | Templates | Exchange Rates | Explorers | Import | Format preferences**. Each tab hosts the corresponding standalone screen (Tags without its own AppBar, Templates in embedded mode, Format preferences without its AppBar, etc.). Subtitle copy (used when no AppBar): "Configure expense tags, templates, exchange rates, explorers, and import options."
- **Design observations:** Tags, Templates and Format preferences are also separate drawer entries and standalone routes, so the same screen is reachable in two places with different chrome; Tag Groups, Exchange Rates, Explorers and Import are reachable only through this tab hub (or deep links). Six scrolling tabs is wide: on a phone the later tabs are off-screen and swipe-between-tabs conflicts with nested horizontal gestures in some tab bodies.

##### Templates (`/expenses/templates`, also tab 2 of Settings; `ExpensesTemplatesScreen`) and template form (`/expenses/templates/create`, `/expenses/templates/:templateId/edit`, `ExpensesTemplateFormScreen`)
- **Purpose:** reusable transaction presets (e.g. rent, salary) that autofill the transaction form, optionally **scheduled** so the server posts them automatically.
- **List layout (sliver scroll):** collapsing `SliverAppBar` titled "Templates" (when not embedded) with three icon actions — Import (upload icon), Export (download icon) and Create template (+); a **stat row** of four cards (Total, Normal, Scheduled, Paused — icon in an accent-soft circle, label, count; 2 columns on phones, 4 on wider); a `SegmentedButton` "Normal · n" | "Scheduled · n"; a toolbar with search "Search templates" and two pill buttons "Filter" and "Sort" (accent-tinted when active) plus "Clear filters"; then the cards (single column on phones, 2-3 columns on wider breakpoints).
- **Filter sheet:** radio list All / Adjust balance / Income / Expense / Transfer out / Transfer in plus an Account dropdown and Apply. **Sort sheet:** radio Name / Amount / Type / Next run and Ascending / Descending.
- **TemplateCard:** tinted type icon (green income down-arrow, red expense up-arrow, blue transfer swap, amber tune for adjust-balance), template name, amount in the type colour, badges "Paused" (amber) and "Auto" (blue) for auto-executed schedules, wallet line (transfers show "Wallet → Destination"), category, comment, tag chips (accent-soft) or "No tags", and for scheduled templates a clock line such as "Weekly · Next: Oct 24, 2026". Trailing three-dot menu: Edit template, Duplicate template, Pause/Resume, Delete template (red). Tapping the card opens the edit sheet. Deleting uses a confirmation sheet: “{name}” will be deleted. Transactions it already created are kept.
- **Form (bottom sheet from the list, or routed page with AppBar "Create template"/"Edit template" for deep links):** Template name; Type (Income / Expense / Transfer / Adjust balance, locked after creation); Amount; Account; Category (non-transfer) or Destination account (transfers; must differ from source); Comment; switches "Auto-execute", "Active", "Scheduled" (hint "Creates the transaction automatically on a schedule."; locked when editing a scheduled template); when scheduled, a frequency picker: Schedule type dropdown (Every day / Every N days / Weekly / Monthly / Yearly), "Repeat every N" unit, weekday `FilterChip`s for weekly, monthly "On day" vs "On the 1st-5th weekday", month for yearly, "Next run" date, timezone (hint "e.g. Europe/Berlin"), "Starts on (optional)", "Ends: Never | On date | After N times"; a "Schedule preview" card summarising the result; tag picker grouped by tag group ("N selected", ungrouped under "Other"); "Save template". Errors are inline (red 12px text under fields and a banner above Save) because a snackbar would hide behind the sheet.
- **Tools:** Import (pick a JSON file, "Imported N templates, M failed.") and Export (share sheet) dialogs. Code also contains an import-rule builder, tag presets sheet (Food, Home, Transportation, Health, Entertainment suggested tags) and a "Match Template" dialog ("Paste a payee or description"), but none of these is opened from any screen in the current UI.
- **States:** loading, error "Could not load templates. Pull down to retry.", empty "No templates" + "Templates autofill transactions for recurring payees like rent or salary." + Create template, filter-empty "No templates match" + Clear filters, mutation errors via snackbar "Something went wrong. Try again.".
- **Design observations:** this screen follows a different visual language (stat cards, pill buttons, three-dot menu, collapsing app bar) than the rest of the module and carries the unlabeled import/export icons next to "+". The stat cards take a lot of vertical space for four numbers that the segmented control already repeats. The schedule form is deep (up to 10 inputs) and the "Scheduled" switch both reveals it and cannot be reversed on edit. "Auto-execute", "Active" and "Scheduled" are three adjacent switches with overlapping meaning.

##### Exchange rates (`/expenses/exchange-rates`, also Settings tab 3; `ExpensesExchangeRatesScreen`)
- **Purpose:** view the currency-conversion rates the server uses, refresh them from the central-bank feed, set a manual override, and chart a pair's history. Rates are fetched automatically every day.
- **Layout:** shell AppBar "Exchange Rates" with Back and a refresh icon action; extended accent FAB "Set custom". Scrolling list: top **History card** (focus block): title "Rate history · USD → EUR", `ChoiceChip`s 24H / 7D / 30D / 90D / 1Y, then a smooth line chart (`fl_chart`, curved line, no dots, gradient fill under the line, about 4 axis ticks; hourly labels for 24H, locale day labels otherwise; "No history yet" empty state). Below, one `ListTile` per pair: title "USD → EUR" (16px bold), subtitle "1.0850 · Source name · Oct 19, 2026" (4 decimals; "Custom" for manual overrides) and two trailing accent icon buttons: pencil ("Set custom") and show-chart ("History"). Selected pair row gets an 8% accent tint. Tapping a row selects it for the history card.
- **Set custom dialog** (`AlertDialog` "Set custom rate"): From and To text fields (3-letter ISO code, hint "USD, EUR, SYP …"), Rate field (hint "e.g. 1.10"; validations "Enter a valid 3-letter currency code", "Choose two different currencies", "Enter a rate greater than 0"), Cancel / Save. Snackbars "Custom rate saved".
- **Refresh:** snackbar "Updated from N sources" or "Could not refresh from the central-bank feed. Try again later."
- **States:** loading, error "Could not load exchange rates.", empty "No exchange rates yet — Rates are fetched automatically every day. Tap Refresh to fetch them now, or set a custom rate." + tonal Refresh button.
- **Design observations:** a pair row has two icon buttons and is also tappable, so "History" is triple-reachable while the purpose of the edit pencil is unlabeled; the chart sits above the list so the first screenful is a chart for an arbitrary (first) pair before the user has chosen anything. The chart has no touch tooltip or axis currency labels in the code I read.

##### Statistics (`/expenses/statistics`, `ExpensesStatisticsScreen`)
- **Purpose:** dashboard of six charts over a chosen period and transaction type.
- **Chrome:** shell AppBar "Statistics" with Back. Page background `bg`.
- **Sticky filter block (top, always visible):** an interaction block with a calendar-icon `FilterChip` showing the range "Oct 19, 2025 – Oct 19, 2026" (default: last 12 months; opens the system date-range picker from 2000) and a type `DropdownButton`: "All types" / "Expenses" / "Income" / "Transfers". A 2px linear progress bar appears under it while reloading; previous charts stay on screen during reloads.
- **Chart cards (scrolling `ListView`, each a focus block with a title):** (1) **By category** — donut/pie (centre hole, 60px radius slices) coloured by the category's own colour, percent labels only on slices >= 5 % (label ink flips by luminance), plus a side legend (colour dot, name, percentage); (2) **Monthly trend** (title gets " (Fiscal)" when a fiscal-year start is configured) — 220px grouped bars, income (theme primary) vs expense (theme error) per month with short month labels thinned beyond 12 months and a two-item legend; (3) **Asset trends** — 220px multi-line chart, one line per wallet on a shared date axis, 8-colour fixed palette, wrapped legend with wallet names; (4) **Income → expense flow** — a "Sankey" approximated as 240px horizontal stacked bars (one rod per source, segments coloured per target) with a legend; (5) **Activity heatmap** — GitHub-style grid, 7 weekday rows by week columns (Monday first), cell colour lerped from empty grey to primary by amount, horizontally scrollable, opens on the most recent weeks, tooltip "{date}: N transactions · amount"; (6) **Amounts** — segmented control "By account | By category | By tag" above a 260px grouped income/expense bar chart.
- **Money:** chart values are converted from int64 cents; a currency symbol is attached only when all rows share one currency.
- **States:** loading spinner on first load; error "Could not load statistics." + Retry; each chart has its own empty state ("No category data for this filter.", "No monthly data for this filter.", "No asset-trend data for this filter.", "No flow data for this filter.", "No activity data for this filter.", "No amount data for this filter."). Pull-to-refresh.
- **Design observations:** six equal-weight cards with no summary KPIs (total income / expense / net) on top, so the page begins with a pie and no headline number. Charts use two different colour logics — semantic theme `primary`/`error` for income/expense in the bar charts (so "primary" may not read as green), a fixed 8-colour palette for wallets and sankey targets, and user-picked colours for categories — with no unified legend rules. Income and expense in the app's lists are green/red, but in these bars they are brand-primary/red. The Sankey is only an approximation (stacked bars) and may read as confusing. Only the filter bar is fixed; on small screens it consumes a chunk of the viewport.

##### Format preferences (`/expenses/format`, also Settings tab 6; `ExpensesFormatPreferencesScreen`)
- **Purpose:** per-group display preferences: date/time format, number format, negative style, decimal precision, first weekday, calendar system and fiscal-year start.
- **Layout:** AppBar "Format preferences" (drawer menu leading; save icon action) when standalone; viewing header with "Customize date, time, number, and fiscal year formatting for your group."; **Live format preview** focus block with four tiles (Sample date, Sample time, Sample number, Sample negative) and meta chips (First day: Sunday/Monday, calendar Gregorian/Jalali/Lunar annotation, fiscal year); form sections "Date & time" (Date format text field with clear button, a row of preset `ActionChip`s, Time format 12-hour/24-hour, "First day of the week", "Calendar system" choice chips), "Numbers" (Number format field with presets e.g. 1,234.56 or 1.234,56, "Decimal precision", "Negative format" -10 vs (10)), "Fiscal year" (start month dropdown "Not set"/January (1)…December (12)). Wide screens (>= 800) lay the sections in two columns. Sticky bottom bar: Save and "Reset draft".
- **States:** loading, error "Could not load format preferences." + Retry, save error banner, snackbars "Format preferences saved".
- **Design observations:** the live preview is excellent, but in the code I read the only consumer of these preferences outside this screen is the statistics fiscal-year bucket; the money, date and number displays on other screens use the device locale, so the date/number/calendar settings appear to have no visible effect on the rest of the app. Token syntax is shown in two flavours (`YYYY-MM-DD` vs `yyyy-MM-dd`), which is confusing.

##### Merchant clusters (`/expenses/clusters`, `ExpensesClustersScreen`) and normalization rules (`/expenses/clusters/rules`)
- **Purpose:** after imports, the server groups similar merchant names into clusters; the user accepts (giving a canonical name and optional category) or rejects each. Normalization rules is a read-only list of the resulting rewrite rules.
- **Clusters layout:** AppBar "Merchant clusters" with drawer menu and a rule icon action -> rules screen; a "Status" row of `ChoiceChip`s (Pending / Accepted / Rejected); list of `Card`s: canonical name (or "Unnamed cluster"), "N members · M transactions", up to five merchant-name chips plus a "+N more" chip, then for pending clusters a text "Reject" and filled "Accept" (with spinner while busy; one mutation at a time), for others a status chip. Accept opens a dialog "Accept cluster" with "Canonical name" (required) and "Category (optional)" dropdown; Reject opens a confirmation sheet ("Reject this cluster?" / "These merchant names will stay separate. This can't be undone."). Snackbars "Cluster accepted"/"Cluster rejected"/"This cluster has already been processed.".
- **States:** loading, error "Could not load merchant clusters.", empty (scatter-plot icon) "No clusters awaiting review." (pull-to-refresh works on empty).
- **Rules layout:** AppBar "Normalization rules", an "Active" switch row, cards with replacement text as title, "Source pattern: a · b" subtitle and a green check or grey cancel icon ("Active"/"Inactive"). Empty "No normalization rules yet."
- **Design observations:** the screen is a review queue but has no count badge/entry point from the Import flow (it lives as its own drawer entry named "Merchant clusters"), and no way to see which transactions a cluster contains. Rules are read-only so the "rule" button leads to a dead-end view. Stock `Card`/`Chip` styling again diverges from One UI blocks.

##### MCP / AI assistants (`/expenses/mcp`, `ExpensesMcpInfoScreen`)
- **Purpose:** technical help for connecting an AI assistant (MCP JSON-RPC 2.0 endpoint) to the expense data; informational only.
- **Layout:** AppBar "MCP (AI assistants)" with drawer menu and refresh action; sections with muted titles: **Endpoint** (card with link icon, the URL, copy icon -> "Copied"), **Capabilities** (list of tools reported by the server, bolt icon, or "No tools reported by the server."), **Protocol** ("JSON-RPC version: x"), **How to connect** (paragraph: send JSON-RPC 2.0 POST requests with your bearer token... `tools/list` then `tools/call`) and a **Sample request** code block with copy button.
- **States:** loading, error "Couldn't reach the MCP endpoint. Check your connection and try again." + Retry.
- **Design observations:** developer-oriented content in a consumer app drawer; the bearer token is mentioned but no token-creation or copy affordance exists on this screen. Monospace/code styling and copy buttons are the only interactive elements.

##### Explorers — saved statistics queries (`/expenses/explorers`, `ExpensesExplorersScreen`; Settings tab 4), editor (`/expenses/explorers/create`, `/expenses/explorers/:explorerId/edit`, `ExpensesExplorerFormScreen`) and results (`/expenses/explorers/:explorerId/results`, `ExpensesExplorerResultsScreen`)
- **Purpose:** save a chart configuration (chart type + type filter + date range) as a named "explorer" and re-run it later.
- **List:** viewing header "Explorers" and an accent "+" FAB ("New explorer"); each explorer is a focus-block card: circular accent icon by chart type (pie = Category breakdown, bar = Monthly trend, line = Asset trends, account-tree = Income → expense flow, grid = Activity heatmap), name, optional description (14px muted), a small chart-type label, and a trailing play button ("Re-run") that opens results. Tapping the card opens the editor. Ordered by display order then name; no search, no pinning/favourite markers shown on the card even though the form has those switches.
- **Editor:** AppBar "New explorer"/"Edit explorer" with a red delete icon (edit only) and sticky submit bar (Cancel / "Save"). Section "Details": Name (required, max 64), "Description (optional)", "Chart type" dropdown (the five types above), "Transaction type" dropdown (All types / Expenses / Income / Transfers), "Start date" and "End date" pickers with clear buttons (error "The end date must be on or after the start date."). Section "Settings": "Display order" number field, switches "Mark as favorite" and "Pin to top". Delete confirmation sheet: "Delete explorer?" / "This will permanently remove the explorer and its results."
- **Results:** AppBar with the explorer name, refresh ("Re-run") and edit actions. Summary chips Income (green) / Expense (red) / Net (red if negative); an income-vs-expense grouped bar chart (the same `ExpensesAmountsChart` as the statistics screen); then a list of dimension rows (name; subtitle "income · expense · Count n"; trailing net amount, red/green). Monthly-trend and heatmap explorers have no grouped rows: the screen shows "No results yet" with "Monthly trend and heatmap explorers have no grouped results. Open Statistics to see them over time." and an "Open statistics" button.
- **States:** loading, errors ("Could not load explorers.", "Could not load results.", "This explorer no longer exists."), empty list "No explorers yet / Save a statistics query as an explorer and re-run it any time from here.", empty results "No results yet / Re-run this explorer to populate rows."
- **Design observations:** the Explorers concept is not explained anywhere before the empty state, and the statistics screen has no "save as explorer" action, so users have to rebuild a query manually in the form. Two of the five chart types yield a dead-end screen. The editor shows the chart type but no preview, and display order is a raw number field rather than drag-ordering (the favourite/pin flags do not surface on the list). The list is reachable only through Settings > Explorers.

##### Import (`/expenses/import`, also Settings tab 5; `ExpensesImportScreen`)
- **Purpose:** import bank/accounting files into a wallet, review and roll back batches, manage auto-categorisation rules, and review merchant clusters.
- **Chrome:** viewing header "Import" ("Import transactions from CSV, OFX, or QIF files, manage batches, and configure payee rules.") with a download icon ("Download CSV template", shares a template CSV through the OS share sheet), then a scrollable four-tab bar: **New import | Batches | Rules | Clusters**.
- **Tab "New import" (4-step wizard rendered as stacked numbered step blocks; a step gets a green check when done):**
  1. **Choose a file** — "Pick a CSV / OFX / QIF file from your device.", filled "Choose file" / "Change file" button, text button "Download CSV template", and a file chip with name and size once chosen. Accepts CSV, OFX, QFX, QIF, IIF, CAMT, MT940, Excel, Beancount, GnuCash, Firefly III, Alipay, WeChat Pay, Feidee, JD.com; 35 MB limit ("This file is too large. The limit is 35 MB."; unsupported type, empty file and unreadable file each have their own message).
  2. **Account and format** — "Import into account" dropdown (auto-selected if there is only one; "Create an account first, then import into it." when none) and a "Format" dropdown prefilled from the file extension ("Detected from the file name. Change it if the preview looks wrong.").
  3. **Review** — tonal "Preview" button; shows a `HoomiDataTable` with columns Date, Amount (red negative / green positive), Description, Type, Category and the summary "Total: n · Showing m"; empty hint "No preview yet. Pick a file and tap Preview."; warning "No transactions were found. Check that the format matches your file."
  4. **Import** — "Transactions that were already imported are skipped automatically."; button "Import N transactions" (enabled only after a successful non-empty preview).
  - After confirming, an **`ImportProgressCard`** shows the job: status (Queued / Processing / Completed / Failed / Stalled / Stopped tracking), a progress bar with rows processed / total, counters for inserted / skipped / failed, error text, and CTAs: "Stop tracking" while polling, "Resume" when stalled, "Retry" when failed; below it "View batches" and "Import another" / "Dismiss".
  - Errors appear in a red inline banner with a close x.
- **Tab "Batches":** cards (focus blocks) per imported file: filename, a green "Completed" status pill, "format · N rows · date", and a red undo icon ("Rollback") -> sheet "Rollback this import batch?" ("All N transactions imported from “file” will be deleted. This can't be undone.") and snackbar "Rolled back N transaction(s).". Empty: "No import batches yet. / Every file you import appears here, so you can undo it later."
- **Tab "Rules":** extended FAB "New rule"; cards with pattern, "Category: X · Priority n", edit and delete icons; form sheet "New rule"/edit with "Payee pattern" (hint "e.g. *amazon*"), category dropdown, "Priority" ("Higher numbers are checked first."), description "When a transaction's description contains the pattern, it gets this category."
- **Tab "Clusters":** header block "Pending merchant clusters" + refresh + status choice chips, description "Each summary groups similar merchant descriptions. Accept to promote one to a normalization rule, or reject to keep the originals as-is."; cluster rows with meta chips (members, transactions, status) and Reject / Accept (accept opens the canonical-name dialog); below, a "Normalization rules" block with an "Active" switch and a data table (Source pattern, Replacement, Target).
- **Design observations:** this is the most complex screen in the module (~2000 lines): wizard + three management tabs in one tab bar, and the Clusters tab duplicates the standalone Merchant clusters screen with different styling (focus blocks vs cards). The wizard is a vertical stack of four blocks rather than a stepper; the Preview and Import buttons stay disabled until the earlier steps are valid, and progress is shown only by small numbered circles. "Import rules" (payee -> category) and "normalization rules" (merchant rewriting) are two different concepts living side by side with similar names. The preview table is wide (5 columns) and relies on horizontal scrolling on phones. No column-mapping step: generic CSV is deliberately excluded.

##### Expenses widgets on the main Dashboard (`/dashboard`, `DashboardSectionId.expenses`, a gated section)
- **Purpose:** summarise the expenses module on the app home screen: four stacked pieces with `sm` spacing.
- **Low-balance alert (`LowBalanceAlertWidget`, only rendered when alerts exist):** outlined card with a red warning icon and "Low balance"; one tappable row per wallet whose balance is negative (wallet name + balance, chevron, 48dp tap target) -> wallets list.
- **Expenses summary (`ExpensesDashboardSection`):** elevated card, title "Expenses" with a "See all" text button (-> module root); a 3-cell stat grid: **This month** (net income - expenses; green when positive, red when negative), **Budgets** (active-budget count), **Lowest balance** (red if negative); cells stack to one per line at large text size or narrow widths; skeleton while loading; empty "No expenses yet — tap + to add a transaction."; error "Couldn't load your expenses." + Retry.
- **Budget progress (`BudgetProgressWidget`):** elevated card "Budgets" with "Manage" (-> budgets list); up to three budgets closest to (or beyond) their limit, each a row (tap -> that budget's detail) with name, percentage and a progress bar (accent normally, warning near the limit, danger when over, a warning triangle icon when over; bar clamped to 100 % but the label shows the real value, e.g. 135 %); "Progress unavailable" per row on failure; empty "No active budgets."
- **Recent transactions (`RecentTransactionsWidget`):** elevated card "Recent" with "See all" (-> all transactions); five latest rows (tap -> transaction detail; type-coloured icon: red up-arrow expense, green down-arrow income, neutral swap for transfer; payee; relative date "Today" / "Yesterday" / "3 days ago" / short date; signed amount, masked "••••" when hidden, tap to reveal); empty "No transactions yet."
- **Design observations:** three separate cards in one section means three headers and three "see all/manage" links; the budget bars here use accent/warning/danger while the Budgets screen uses success(green)/warning/danger — the same data gets two colour logics. The section has no add-transaction shortcut except the text in the empty state ("tap + ...") that refers to a control not on this card.


## B4. Pantry, supplies, shopping, recipes

#### Food (Pantry module)

**Purpose.** The Pantry module is the app's food inventory: items with stock batches, expiry tracking, categories, storage locations, an audit log and a barcode scanner. `/pantry` is the module root (a primary shell branch with the drawer menu); everything else is a child route. Supplies (non-food household stock) lives in the same module under `/pantry/supplies` and is reachable from the module drawer, not from the Pantry dashboard.

**How screens connect.**
- Dashboard (`/pantry`) -> quick-action tiles to Scan, All food, Categories, Locations, Audit log; "See all" and item rows go to the Items list or an Item detail.
- Items list (`/pantry/food`) -> Item detail -> Batches / Edit / Item audit. The "category" icon button on the list toolbar opens Categories.
- By-location (`/pantry/food/locations`) -> tapping a location opens the Items list pre-filtered to that location (passed as query parameters, with a "Location" filter chip shown on the list).
- Barcode scanner (`/scan/food`) is a full-screen modal-like route that returns the scanned string to whoever pushed it. The only caller that uses the result is the barcode field in the Create/Edit form.

**Shared visual vocabulary (food).**
- Expiry is expressed in one consistent system. Levels: Expired, Expires today, Expires tomorrow, Expires in N days (<= 7), Expires {date} (later), "No expiry". Filled badges (`FoodExpiryBadge`) use theme containers: Expired = error container (red), today/tomorrow/soon = tertiary container (amber/warm), later = secondary container (calm), none = neutral grey. Inline labels (dashboard rows, batch chips) use HoomiColors danger / warning / success / inkMuted, darkened in light mode for contrast. Icons: event_busy (expired), warning_amber (today), schedule (tomorrow/soon), event_available (later).
- `FoodItemAvatar` is a rounded tile with the item's image if it has one, otherwise its emoji/icon glyph; expired items get an error-container tile, others a primary-container tile.
- Item cards are outlined cards (surfaceContainerLow, 1px outlineVariant border, large radius).
- Several lists share a List / Grid / Table view switcher (items, categories, locations, batches, audit log).

---

##### Food dashboard — `/pantry` (FoodDashboardScreen)

**Purpose.** Landing page of the Pantry module: at-a-glance stock health plus shortcuts into the other pantry screens.

**Layout (top to bottom)** — a single scrolling list, max content width centred on tablets/desktop.
- No AppBar of its own; the shell supplies the menu button. A FAB (+, tooltip "Add food item") appears on compact widths only.
- Optional error banner at top when a refresh fails but cached data exists: red error-container strip with cloud-off icon, "Could not load pantry. Try again." and a "Retry" text button.
- Hero block: large title "Pantry" and subtitle "Track stock, expiry dates, locations, and food safety in one place." On wide layouts the hero also carries a tonal refresh icon button and a filled "Add food item" button.
- "Quick actions" card (bordered rounded panel with `SectionHeader`): wrap-grid of five `QuickActionCard` tiles, each with icon, label and its own accent colour — Scan (primary), All food (info), Categories (success), Locations (warning), Audit log (soft ink). 1–3 columns depending on width, 5 on expanded.
- `FoodStatsGrid`: four `StatCard`s — Total Items, Expiring Soon, Stock Value (compact currency, e.g. $1.2K), Health Score (percentage). 1–4 columns by width/text scale; value is a skeleton/null while loading. On expanded layouts Quick actions (3/5) and stats (2/5) sit side by side; otherwise quick actions come first, stats below.
- `FoodExpiryStatsChip`: two small pill chips — "N expired" (red tone, event_busy icon) and "N expiring soon" (amber tone).
- `FoodWarningBanner` (only if the server returns safety warnings): red-tinted bordered box, warning icon, "Safety Warning" heading, a refresh icon button ("Re-check warnings"), then a bulleted list of warning titles.
- "Expiring Soon" section (bordered panel, header with "See all" action): grid of `FoodExpiryAlertRow` cards — 40px tinted icon square, item name (bold), coloured expiry label, chevron; 1 or 2 columns. Empty: inline grey notice "No food items with an expiry date."
- "Recent items" section: up to 5 `FoodItemCard`s with "See all"; empty uses `EmptyStateView` ("No food items yet" style copy).
- On expanded widths Expiring Soon and Recent sit side by side.

**Interactions.** Pull to refresh (semantics "Refreshing pantry"); tap any quick tile / alert row / item card navigates; FAB or hero button opens the create form; refresh icon on warnings banner re-runs the safety check and shows a snackbar "Could not refresh food warnings." on failure.

**States.**
- Loading: full-screen "Loading pantry..." indicator.
- Error with no data: full-screen "Could not load pantry. Try again." with Retry.
- First-run (no items at all): its own pull-to-refresh empty page — "Your pantry is empty", "Start tracking food items to see expiry alerts and stock levels.", with two buttons "Add food item" and "Scan barcode".
- Normal states as above; error with cached data keeps the page and adds the banner.

**Design observations.**
- Hierarchy is flat: hero, quick actions, stats and warnings are all similarly weighted bordered panels; the safety warning (the most urgent content) sits below quick actions and stats instead of at the top.
- Stats show "Expiring Soon" twice (stat card and the chip row) plus again as a list section — redundant. The Expired count only appears in the small chip.
- Supplies is a sibling feature but has no entry on this screen (only via the drawer), and the five quick actions are all navigation tiles with no "Add" shortcut other than FAB/hero button.
- On the "Scan" tile and the first-run "Scan barcode" button the scanner is opened without consuming its result, so a scan started here has no visible follow-up in the code path I inspected (the result is only used by the Create form). Worth confirming the intended behaviour before designing it.
- Each quick action uses a different accent colour with no semantic meaning (success=Categories, warning=Locations), which can read as status colours.

---

##### Food items list — `/pantry/food` (FoodItemsListScreen)

**Purpose.** Browse, search, filter, sort and act on all food items.

**Layout.**
- Shell-provided back button (no screen AppBar). FAB "Add food item" on narrow widths; on wide widths the add button moves into the page header.
- Page header: title "Food Items", subtitle "Find, filter, and manage your pantry inventory." (+ "Add Food Item" button when wide).
- Toolbar card (rounded, bordered): search field ("Search food items..."; clear button; Ctrl/Cmd+F focuses, Esc clears), then three actions — tonal "Filter Items" button (becomes "N active filters" with a count badge), outlined Sort button showing the current key with an up/down arrow (Name, Category, Quantity, Price, Expiry, Location), and an outlined icon button "Manage categories". Below: quick-filter chips `FoodQuickFilterChips` — All items / Expiring Soon / Expired / Low Stock — a small spinner while a filter applies, a "Showing {shown} of {total}" count, a List / Grid / Table view switch (labels appear only on desktop width), and a "Columns" button when in Table mode.
- Removable active-filter chips beneath the toolbar (e.g. Location, Category, "No Location") each with a "Remove filter" close affordance.
- Results, by view mode:
  - List: `FoodItemCard` — avatar (44/52px), name (2 lines), category (or "No category"), quantity with unit and location lines with icons, `FoodExpiryBadge`, and a three-dot menu (Mark consumed / Delete). Narrow widths stack the meta rows; very narrow/large text puts the avatar and menu on a top row.
  - Grid: `FoodItemGridCard` (avatar, more_horiz menu, name, category, quantity and location lines); column count adapts to width.
  - Table: `FoodTableView`, horizontally scrollable, columns Name (always), Category, Quantity, Price, Expiry, Location chosen via the Columns sheet.
- Pagination footer (load more / retry) at the end of the list.

**Sheets/dialogs it opens.**
- Filter sheet: "Filter Items" with live "Showing N of M"; sections Category (list, "All categories", loading/error/retry/"No categories available."), Status chips (Expiring Soon, Expired, Low Stock), Location ("All locations", "No Location"); footer "Reset Filters" / "Apply Filters", header "Cancel".
- Sort sheet: "Sort items" — key chips/list, Ascending / Descending, Apply.
- Columns sheet: "Table columns" — "Choose the information shown in the table." with checkboxes; name locked ("The item name is always shown.").
- Delete confirmation dialog: "Delete food item" / "Delete this food item and all its batches? This cannot be undone." Cancel / Delete.

**Interactions.** Tap card -> detail; menu -> Mark consumed (snackbars "Item marked as consumed." / "Nothing left to consume: every batch is already used up."); pull to refresh; search is debounced and server-side; view mode and table columns are persisted server-side as preferences.

**States.** Loading ("Loading food items..."), failure with no items ("Could not load food items. Check your connection and try again." + Retry), failure with items shown (inline banner, list stays), empty — two variants: "No food items yet / Tap + to add your first food item." with "Add Food Item", or "No items match your filters / Try adjusting or clearing your filters." with "Clear search and filters". Expiry colours as described in the shared vocabulary; low stock is a filter only (no low-stock marker on the list card itself).

**Design observations.**
- The toolbar stacks many controls (search, filter, sort, categories, 4 quick chips, count, 3 view modes, columns) in one card; the quick-filter chips and the Filter sheet's Status section duplicate each other.
- "Manage categories" is an unlabelled icon button sitting among filter/sort controls; it is a navigation action, not a list control.
- I found no low-stock marker on list cards or grid tiles, although the detail page and filter treat it as a first-class status.
- Three view modes on a list of food items is a lot of surface area; grid and list cards both carry the expiry pill, so the same information is rendered in three densities.

---

##### Food items by location — `/pantry/food/locations` (FoodByLocationScreen)

**Purpose.** Browse the pantry by storage location with item counts and jump into a filtered items list.

**Layout.** Own AppBar "Items by location" with a refresh action. Toolbar: helper text "Browse your pantry by storage location.", search field ("Search locations"), sort menu (Name / Item count, ascending/descending), List / Grid / Table switch, metrics line ("N locations", "N items", "Showing {shown} of {total} locations"). Body: list tiles, grid cards (location icon + name + "N items") or a DataTable with columns Location and Items. A synthetic "No Location" bucket collects items without a location.

**Interactions.** Tap a location -> Items list filtered to it; pull to refresh; clear-search affordance.

**States.** "Loading locations…", "Could not load locations." with "Try again", empty "No locations in use yet.", filtered-empty "No matching locations" / "Change the search or filters to see more locations." with a clear button.

**Design observations.** Read-only (locations themselves are managed elsewhere in the app); the sort/search/view controls make this look like a data grid for what is usually a short list. No indication of expiring or low-stock counts per location.

---

##### Food categories — `/pantry/food/categories` (FoodCategoriesScreen)

**Purpose.** Create, edit, delete and browse food categories. Implemented with the shared `PantryCategoriesView` (same component as Supplies categories).

**Layout.** AppBar "Food Categories" with back button. Toolbar: search ("Search categories"), description filter menu ("Filter categories": All / With description / Without description), sort toggle ("Sort A to Z" / "Sort Z to A"), refresh, and a List / Grid / Table view control (segmented on wide, menu on compact). A loading bar appears under the toolbar during refresh. Rows (`FoodCategoryRow`): outlined card with a category icon tile, name, description (or "No description"), item count ("No items / 1 item / N items") and an actions menu (Edit, Delete category). Grid cards and a DataTable alternative exist. FAB "Add category" on compact; an Add button inline on wide.

**Sheets/dialogs.** Add/Edit form (bottom sheet on compact, dialog on wide): fields Name and Description (multi-line), Cancel / Save; errors "Enter a category name.", "A category with this name already exists.". Delete confirmation sheet with icon: "Delete "{name}"? Items in this category will become uncategorized." plus item-count variant; buttons "Delete category" / "Keep category". Snackbars "Category added/updated/deleted".

**States.** "Loading categories...", "Could not load categories." + retry, empty "No categories yet / Add categories to organize your food items." with "Add category", filtered-empty "No categories match these filters" / "No categories match "{query}"".

**Design observations.** Capable but heavy for a flat name+description list (three view modes, filter, sort). Categories have no icon/colour customisation here, so every row uses the same generic category glyph. Whole row is tappable to edit while also having a menu with Edit — two paths to the same action.

---

##### Food item detail — `/pantry/food/:id` (FoodItemDetailScreen)

**Purpose.** Full view of a single food item: stock status, quick stock actions, batches, product facts and price history.

**Layout.**
- AppBar titled with the item name; actions: Edit (pencil) and an overflow menu with "View history" and "Delete item" (red). A thin linear progress bar shows while refreshing/deleting.
- Overview: `_ItemOverviewCard` — large icon/emoji/image tile, item name, meta chips for category and location ("No location"), description and notes text. `_StockSnapshotCard` — "Total stock" big number with unit (pc, g, kg, mg, oz …); warm warning tint when low; chips "Low stock" (warning), expiry chip (Expired / Expires today / tomorrow / in N days / {date}) and "N batches"; footer "Alert below {threshold} {unit}". Two cards side by side at >= ~760dp, stacked otherwise.
- Warnings (`FoodWarningBanner`) if the item has safety warnings.
- "Stock actions" card: a quantity stepper (minus / numeric field / plus) with a mode toggle between "Consume" and "Add stock" (labels "Quantity to consume" / "Batch quantity"), a primary "Consume" or "Add stock" button, and an outlined "Add to list" (add to shopping list) button. If there are no batches: info message "Add a batch before consuming stock."
- "Batches" header with count, buttons "Manage batches" (outlined) and "Add batch" (tonal); then a responsive grid of `FoodBatchRow` cards (batch number or "Unnamed batch", quantity, expiry chip, price chip, "Consumed" chip, "Purchased {date}", notes, Edit/Delete menu) or empty card "No batches recorded yet." with "Add batch".
- `FoodProductFactsCard` ("Product facts"; shown only if data exists, e.g. from a barcode lookup): Brand, Package size, Allergens, Nutri-Score badge ("Nutri-Score A–E"), table "Nutrition per 100 g/ml" (Energy kcal, Fat, of which saturates, Carbohydrates, of which sugars, Fibre, Protein, Salt).
- "Price History" section: rows of date and price, separated by hairline dividers ("No price history yet." when empty).

**Sheets/dialogs.** Add/Edit batch bottom sheet (shared `PantryBatchFormSheet`: Quantity, Notes, Batch number, Lot, Manufacturer, Price, Purchase date (optional), Expiry date (optional), Cancel/Save); delete item confirmation; delete batch confirmation ("Delete batch?" / "This stock batch will be removed permanently."); add-to-shopping-list sheet.

**Interactions.** Pull to refresh; stepper validates ("Enter a valid quantity", "Quantity exceeds available stock"); consuming shows "Batch consumed"; batch rows have an edit/delete menu.

**States.** "Loading item...", "Item not found / This food item may have been deleted." with "Go back", "Could not load item." + Retry; refresh failure snackbar "Could not refresh item. Pull to try again."; low-stock = amber tint and chip; expiry = chip colours per the shared vocabulary.

**Design observations.**
- Very long scroll: overview, stock snapshot, warnings, stock actions, batches, product facts and price history all stack with similar card weight. Stock action (the most common task) comes below two descriptive cards.
- Stock snapshot, expiry chip and batch chips repeat the same expiry information at three levels.
- The Consume/Add-stock mode toggle is a small switch inside a card; the primary action label changes with it, which is easy to misread.
- "View history" is hidden in the overflow menu although it is the only route to the item's audit log; "Add to list" is the only cross-module action and lives in the stock actions card.
- Price History is a plain divider-separated date / price list (no chart), so price trends are not visualised.

---

##### Food batches — `/pantry/food/:id/batches` (FoodBatchesScreen)

**Purpose.** Manage every stock batch of one item (lots, expiry, price, consumed state).

**Layout.** AppBar "Batches" (compact: + action; wide: add button in body). Summary cards: Total batches, Active batches, Expiring soon, Expired batches. Toolbar: `SearchBar` ("Search batches, lots, manufacturers, or notes"), Sort button ("Sort batches by": Batch number / Expiry / Quantity / Price, Ascending / Descending, "Apply sort"), List / Grid / Table switch, status filter chips (All, Active, Expiring soon, Expired, Consumed) and "Showing {shown} of {total}". Results: batch cards (leading icon, batch number or "Unnamed batch", "Quantity: {q}", expiry chip, Lot, Manufacturer, "Consumed" tag, Edit/Delete menu), grid, or table (Batch number, Quantity, Expiry, Price, Manufacturer, Actions; "Not set" for blanks). Entries animate in.

**Interactions.** Add/edit via bottom sheet (same shared batch form), delete via dialog ("Delete batch?"), snackbars "Batch added / updated / deleted". Grid view is disabled automatically at large text sizes.

**States.** "Loading batches...", retry, empty "No batches yet / Add a batch to track stock and expiry." with "Add first batch", filtered-empty "No matching batches" with "Clear filters".

**Design observations.** Overlaps heavily with the Batches section on the item detail screen (both can add/edit/delete) — the two surfaces differ in density only. Four summary cards above the list push actual batches below the fold on phones.

---

##### Food audit log — `/pantry/food/audit` (global) and `/pantry/food/:id/audit` (single item) (FoodAuditScreen)

**Purpose.** Chronological history of stock changes (created, consumed, restocked, moved, updated, deleted), for all food or one item.

**Layout.** AppBar "Food audit log" or "Item audit log". Toolbar: search ("Search items, actions, categories, or locations…"), List / Grid / Table switch, sort menu (Newest first, Oldest first, Item name, Action), count ("N visible entries"), and a "Show filters / Hide filters" toggle with a badge. Collapsible filters: Action chips ("All actions", Created, Consumed, Restocked, Moved, Updated, Deleted, Other change) and Time period (All time, Today, Last 7 days, Last 30 days). Entries: list card with a coloured circular action avatar (icon + tint per action), item name, action label, quantity chip (scale icon), category and location chips, date/time; grid cards; or a table (Action, Item, Quantity, Category, Location, Date and time). "Not available" for missing values. "Load more" button at the bottom.

**States.** "Loading audit log…", error "Could not load the audit log. Check your connection and try again.", refresh failure banner with Retry (old entries stay), empty "No audit entries yet.", filtered-empty "No matching audit entries".

**Design observations.** Same toolbar vocabulary as the items list but with its own filter model (collapsible panel vs sheet) — inconsistent. Action colour coding is the only status signal; rows have no tap target to the underlying item that I verified.

---

##### Food create / edit — `/pantry/food/new` and `/pantry/food/:id/edit` (FoodItemCreateScreen)

**Purpose.** Create a food item (optionally with a first batch) or edit an existing one.

**Layout.** AppBar "Add Food Item" / "Edit Food Item". Scrolling form of titled sections with descriptions, then a fixed bottom bar (`NavigationBar`-style) with Cancel and a primary "Add Food Item" / "Save Changes" button (48px high).
- Section "Item details" ("Add the name, barcode, image, and description."): icon picker ("Select food icon" opens a grid "Choose an icon" with "Remove icon"), image preview card ("Scanned product" with "Remove product image"), Barcode field (qr icon prefix, camera suffix button "Scan barcode", hint "Scan or enter barcode"), Name (required, "Enter a name"), Brand, Package size ("e.g. 400 g"), Description.
- Section "Storage and stock" ("Choose where the item belongs and when low-stock alerts should appear."): Category picker ("Select category", bottom sheet with search, "No category" option), Location picker (sheet "Locations" with search, "No location"), Unit dropdown, Low stock threshold ("Enter a whole number of 0 or more").
- Notes field.
- "First Batch (optional)" (collapsible; only on create): Quantity, Price, Batch number, Lot number, Manufacturer, Expiry date, Purchase date (date pickers with "Not set" and clear), Batch notes. Collapsed-but-invalid batch fields still block submit.

**Interactions.** Scanning or typing an 8–14 digit EAN triggers a product lookup (OpenFoodFacts) that fills only fields the user hasn't typed in — snackbars "Item details filled from barcode", "No product found for this barcode. Enter the details manually.", "Product lookup is unavailable right now…", "Product lookup needs an 8–14 digit EAN barcode.". Leaving with unsaved edits asks "Discard changes?" (Keep editing / Discard). Errors: "A food item with this name already exists."; success "Food item added" or "Item added — {count} safety warning(s)".

**States.** Edit mode loading/not-found/error states ("Loading item...", "Item not found", Retry); location load failure with "Reload Locations".

**Design observations.** Long single-column form; unit and low-stock threshold are separated from quantity (which lives in the optional first-batch block), so the concept of stock quantity is split across two sections. Category and location are two different picker patterns (sheet vs sheet-with-search vs dropdown for unit). Barcode scan is only here — there is no scan-to-find-existing-item flow in the screens I verified.

---

##### Barcode scanner — `/scan/food` (FoodBarcodeScanScreen)

**Purpose.** Capture a barcode/QR value with the camera (or enter it manually) and hand it back to the calling screen.

**Layout (mobile).** Full-bleed black camera viewport with an animated overlay: dark scrim, centred scan frame with accent-colour corners and a sweeping scan line (turns white while processing). Top bar: close button ("Close scanner"), title "Scan", torch toggle ("Turn flashlight on/off"), camera switch ("Switch camera"). Bottom panel: status text "Point camera at a QR code or barcode" -> "Barcode detected", and a button "Enter manually". Haptic feedback on detection.
**Wide/desktop layout.** Normal surface with a side panel: "Scan", instructions "Center one barcode inside the frame. Scanning happens automatically." and "Use manual lookup on desktop by entering a barcode or QR value."; unsupported platforms show "Camera scanning is available on mobile devices" with "Enter manually".

**Sheets.** Manual entry bottom sheet "Enter barcode" — "Type or paste the value printed below the barcode.", field "Barcode", validation "Enter a barcode or QR value to continue.", Cancel / "Look up".

**States.** Camera error panel "Camera Access Required" / "Camera unavailable" with "Allow camera access to scan, or enter the barcode manually." and Retry.

**Design observations.** The scan screen never shows what was found — it closes immediately on detection, so the feedback ("Barcode detected") is momentary. As noted for the dashboard, only the Create form consumes the result.
#### Supplies (Pantry module, household supplies)

**Overview.** Supplies tracks non-food household consumables (paper towels, detergent, batteries) as quantity-based stock with an optional low-stock threshold, optional expiry, category, location and one or more stock "batches". It lives inside the Pantry module as a sibling of Food: `/pantry/supplies` is a child of the Pantry root and is reachable from the Pantry drawer ("show_in_drawer"), not from the Pantry dashboard quick actions (those link to Food screens only). Flow: Supplies list -> item detail (stock card + batches, Restock / Consume actions) -> edit form; list toolbar -> Categories screen; FAB / header button -> create form. All quantities are whole numbers (integer-only inputs). Cards, rows and the batch form are shared with Food via `core/pantry` (PantryBatchCard, PantryBatchFormSheet, PantryCategoriesView), so these screens look and behave like their Food equivalents.

##### Supplies list — `/pantry/supplies`

**Purpose.** Browse, search, filter, sort and quick-act on all household supply items in list, grid or table form.

**Layout (top to bottom).** The route is mounted without its own AppBar (the shell draws one with a back button; title "Supplies" appears only when the screen is shown standalone).
- Page header (`_SuppliesPageHeader`): title "Supplies", subtitle "Find, filter, and manage household supplies." and, at >=700 px width and normal text size, a trailing "Add Supplies Item" button. Below 700 px that action becomes a FAB: extended FAB "Add Supplies Item" at tablet widths, plain "+" FAB (tooltip "Add supply item") on phones.
- Toolbar block (`_SuppliesToolbar`), responsive in three variants:
  - Wide (>=680 px): one row = search field + "Filters" button (badge count, "{n} active filters") + Sort button (label is the current sort field, arrow icon shows asc/desc) + categories icon button (category_outlined, tooltip "Categories").
  - Compact: search field on its own row, then a row with Filters and Sort as equal-width tonal buttons plus the categories icon button.
  - Narrow or large-text (<430 px or text scale >1.3): Filters / Sort / Categories collapse to three icon-only tonal buttons (filter button carries a numeric badge).
  - Search field: filled, outlined, label "Search supplies", hint "Search supplies…", clear (x) button appears when focused or non-empty. Keyboard shortcuts Ctrl/Cmd+F focuses search, Esc clears.
  - Quick-filter chips row: "All" and "Low stock only" (FilterChip). A small spinner appears at the row's end while a quick filter is being applied. If only a category/location filter is active, neither chip is selected (to avoid "All" falsely implying no filter).
  - Divider, then a meta row: "{count} visible" text on the left; on the right a three-way view toggle (List view / Grid view / Table view — icon-only on phones, labelled on desktop >=900 px) and, only in Table view, a "Columns" action chip.
- Content (one of three views, items sorted per Sort):
  - List (`SupplyItemCard`): edge-to-edge rows with 1 px dividers (indented 84 px). Each row: 52 px rounded tile (emoji icon, or first letter of the name on primaryContainer, or an inventory icon) -> item name (one line) -> meta wrap (category icon + name, location pin + name) -> quantity text (e.g. "12 pcs") + optional "Low stock" label (warning triangle) + expiry label -> trailing three-dot "Actions" menu (Restock, Edit item, Delete item — delete in error colour, restock/edit in success colour per icon).
  - Grid (`SupplyItemGridCard`): bordered cards, 1 column <600 px, 2 <900, 3 <1200, 4 above; fixed card height of about 278 px (grows with text scale). Card: icon tile top-left + actions menu top-right, name (2 lines), category (muted), spacer, location row, quantity + low-stock label, expiry line.
  - Table (<600 px falls back to `SupplyTableItemCard` stacked cards showing only the chosen columns; >=600 px a DataTable `SupplyTableView`): columns selectable among Name, Category, Quantity, Price, Expiry, Location (default Name, Category, Quantity, Location), plus an "Actions" column menu. Empty cells read "None", "No location", "Not available" or "Not set" depending on column.
- Footer: `ItemsPaginationFooter` (load more / retry on append error) for infinite pagination; extra bottom space for the FAB.

**Sheets/dialogs opened.**
- Filters sheet: title "Filters", "Showing {shown} of {total}", "Category" FilterChips ("No categories yet" empty), "Location" FilterChips (loading "Loading locations…", error with Retry, empty "No locations available"), a "Low stock only" switch, buttons "Reset filters" and "Apply filters".
- Sort sheet: "Sort" with radio list (Name, Quantity, Category, Location, Expiry, Price), Ascending/Descending radios, Cancel / Apply buttons.
- Columns sheet (table only): "Columns" checklist of the six columns, Cancel / Apply.
- Restock bottom sheet: title "Add stock", item name beneath, a single autofocused "Quantity" field (whole number >0, "Enter a whole number greater than 0."), Cancel / "Restock". Snackbars: "Stock added", or "Saved offline — will sync when you're back online".
- Delete confirmation bottom sheet (`ConfirmDeleteSheet`, delete icon): "Delete supply item?" / "This will remove the item and all its stock history. This cannot be undone." with "Delete" and "Cancel"; snackbar "Supply item deleted".

**Key interactions.** Tap a row/card -> detail. Overflow menu: Restock / Edit (pushes the edit form, passing the loaded item) / Delete. Pull-to-refresh (adaptive indicator). Search, quick-filter chips, view-mode toggle, and Ctrl/Cmd+F. While an item action is in flight the row's menu is replaced with a spinner and the row ignores taps. No swipe or long-press actions and no multi-select.

**States.** First load with no cache: centered "Loading supplies…". Reload with items: 2 px linear progress bar under the toolbar. Error with items shown: inline error banner "Could not load supplies. Please try again." + Retry above the list; error with no items: full-screen error with Retry. Empty: "No supplies yet" / "Add your first supply item to start tracking stock." with an "Add Supplies Item" button; with filters/search active: "No items match your filters" / "Try clearing filters or adjusting your search." with "Clear search and filters". Offline writes queue and show "Saved offline — will sync when you're back online". Low stock: quantity text turns the warning colour (amber) and a "Low stock" label with a warning triangle appears. Expiry label (list) / line (grid): "Expired" in danger red (event_busy icon); "Expires today", "Expires tomorrow" and "Expires in {n} days" (<=30 days) in warning amber; later dates "Expires {date}" in neutral onSurfaceVariant. Expiry strings are reused from Food batches (`foodBatch*` keys).

**Design observations.**
- The toolbar is the densest area: search, three action buttons, quick chips, count, view toggle and columns chip all stack above the first item; on phones the first row of content starts far below the fold. The "Low stock only" quick chip duplicates the "Low stock only" switch in the Filters sheet, while there is no quick chip for expiry even though expiry is a sort and a status indicator.
- Sort button label shows only the field with an arrow icon for direction; direction is not stated in words except in the sheet.
- Sort and Columns sheets use the button label "Apply Filters" (reused string), which is wrong wording for those sheets.
- Row, grid and table each render low-stock and expiry with different visual treatments (inline label, line, or plain coloured cell); only the list view shows both an icon and text, table relies mostly on colour. Amber warning is used for both "expires tomorrow" and "expires in 30 days", so urgency is not graded.
- Restock/Edit icons in the menu are green and Delete is red; Restock is a primary operation but hidden in a three-dot menu on every row (no inline quantity stepper or quick "+").
- Grid cards have fixed height with a spacer, so cards for items without location/expiry look top-heavy and gaps vary.
- The page header and the shell's AppBar both carry "Supplies"-level context, risking a duplicated title on phones.

##### Supply item detail — `/pantry/supplies/:id` (and `/pantry/supplies/:id/batches`, which renders the same screen)

**Purpose.** Show one supply item's stock level and batches and let the user restock, consume, edit, delete, or add to a shopping list.

**Layout.**
- AppBar: back button, item name (1 line), "Edit item" pencil, red delete icon ("Delete item").
- Scrollable body (max detail content width, pull-to-refresh, 2 px progress bar while refreshing). On >=760 px two columns (3:2), otherwise stacked:
  - Hero card (`HoomiOneUiFocusBlock`): 64 px icon bubble (emoji, first letter, or inventory icon on accent-soft), item name as title, meta chips (category chip when set; location chip, muted "No location" when absent), divider, then description (ink) and notes (softer ink) if present.
  - Stock status card: small tile + heading "Total Stock"; large display-size quantity with unit (animated switch on change, auto-scales to fit); status chips: "Low stock" (amber), expiry chip (same Expired / Expires today / tomorrow / in n days / on date rules as the list), and neutral batch-count chip ("No batches", "1 batch", "{n} batches"); "Alert below {threshold} {unit}" line when a threshold is set; price (bold) when set; and, if the Shopping module is usable and the item is low stock, an outlined "Add to list" button (cart icon).
  - "Stock batches" section header with count and an "Add batch" button, then batch cards (`PantryBatchCard`: quantity, purchased-on date, expiry, batch number/lot info, Edit and Delete actions) — a single-column list on phones/large text, a grid of 410 px max-width cards (180 px tall) on wider screens. Empty: card "No stock batches recorded." with "Add batch".
- Sticky bottom action bar (`HoomiOneUiBottomActionBar`): filled "Restock" and tonal "Consume" buttons side by side (stacked when <420 px wide or large text). Consume is disabled at quantity 0; either button shows a spinner while its request runs.

**Sheets/dialogs.** Restock/Add-batch/Edit-batch share `PantryBatchFormSheet` (title "Add stock" / "Add batch" / "Edit stock batch"; fields Quantity (whole number), Notes, Batch number, Lot, Manufacturer, Price, optional Purchase date and Expiry date (each with "Not set" and a clear button); Cancel / Save; inline errors "This item already has a batch with this number." on 409). Consume sheet: title "Consume" with a stepper (minus / editable quantity / plus), errors "Quantity exceeds available stock" and "Enter a whole number greater than 0." Delete item sheet ("Delete supply item?") and delete batch sheet ("Delete batch?" / "This stock batch will be removed permanently.", buttons "Delete" / "Go back"). Add-to-shopping-list sheet (shared `AddToShoppingListSheet`). Snackbars: "Stock consumed", "Batch added", "Batch updated", "Batch deleted", "Supply item deleted".

**Key interactions.** Pull-to-refresh; tap Edit/Delete on a batch card; tap Edit in the app bar pushes the form and refreshes on return.

**States.** Loading ("Loading supply details…" with an app bar), not found ("Supply not found" / "This item may have been deleted." / "Go back"), error ("Could not load this supply. Please try again." + Retry). Low stock recolours the quantity, the icon tile (warning tint) and shows the amber chip. Note the "batches" route has no distinct batches screen; it simply opens this page.

**Design observations.**
- Stock summary, status chips, threshold, price and shopping CTA are all packed into one card; price is displayed with no label, and threshold is a small low-contrast caption, so the "why is it low?" relationship is weak.
- The page offers two-level destructive access (red delete icon in app bar) next to Edit with no overflow menu; the red icon is always visible, easy to tap accidentally.
- Restock and Consume are persistent bottom buttons, but "Add batch" in the section header and "Restock" in the bar open overlapping forms (add stock vs add batch) with very similar fields, which is conceptually unclear.
- Large detail form fields (Lot, Manufacturer, Batch number) are shared with food and feel heavy for household supplies.

##### Supply create / edit form — `/pantry/supplies/new` and `/pantry/supplies/:id/edit`

**Purpose.** Create a new supply item or edit an existing one (edit is pre-filled from the passed item, or fetched if absent).

**Layout.** AppBar: back button, title "New supply" or "Edit supply". Body is a form of cards (`HoomiOneUiFormSection`); at >=wide breakpoint two columns (left: details + notes, right: storage + stock), otherwise one column in that order: details, storage, notes, stock. Sticky submit bar (`HoomiOneUiSubmitBar`) with "Cancel" and "Add supply" / "Save changes" (spinner while submitting).
- "Supply details" ("Name the item and add the details that help identify it."): emoji icon picker (button "Select supply icon", opens a bottom sheet "Choose an icon" with a grid, and "Remove icon"), "Name" (required, max 80), "Description".
- "Storage and tracking" ("Choose where the item belongs and when low-stock warnings should appear."): Category selector (tap-field showing "None" or the name; opens `SuppliesCategoryPickerSheet`, a drag-handle bottom sheet with a list including a "None" row), Location selector (loading "Loading locations…", error + Retry), Unit dropdown, "Low stock threshold" (digits only, must be >=0).
- "Notes" ("Add purchasing, usage, or storage details for your household.").
- Create mode only: "Opening stock" ("Creates a first batch. Add prices, expiry dates and more batches on the item page.") with "Starting quantity (optional)". Edit mode instead shows an info row: "Stock changes on the item page: restock, consume, or edit a batch."

**Interactions / states.** Validation on user interaction ("Name is required", "Threshold must be zero or higher"). Leaving with unsaved edits triggers a "Discard changes?" dialog ("Your unsaved changes to this supply will be lost." — "Keep editing" / "Discard"). Edit mode loading/failed states: "Loading supply details…", "Supply not found", "Could not load this supply. Please try again." + Retry. Save errors: "A supply with this name already exists." (409) or "Could not save supply. Please try again."; success snackbars "Supply item added", "Supply item updated", or the offline-queued message.

**Design observations.** Price, expiry, purchase date and batch data cannot be entered in this form at all (only via batches afterward), which is a different mental model from Food where expiry is on the item. Section descriptions are wordy for a short form. Category is a tap-to-open sheet while Location and Unit are inline fields, so selection patterns are inconsistent. Unit and threshold share a row on wide screens only.

##### Supply categories — `/pantry/supplies/categories`

**Purpose.** Manage supply categories (create, rename/describe, delete) using the shared pantry categories view.

**Layout.** AppBar "Supply categories" with a refresh action; FAB "+" (tooltip "Add supply category"). Toolbar: search ("Search categories"), description filter (All / With description / Without description), name sort toggle ("Sort A to Z" / "Sort Z to A"), view-mode switch (List / Grid / Table), count text ("{n} categories"). Results: list rows (`SupplyCategoryRow`: category name, description or "No description", Actions menu with "Edit category" and "Delete category?"), grid cards, or a table with a checkbox column. Add/edit opens a dialog or bottom sheet with Name (required) and description.

**Interactions.** Tap a row = edit; actions menu for edit/delete; pull-to-refresh on all views; search and filters combine. Delete confirmation: ""{name}" will be removed. Items in this category will become uncategorized." (Cancel / Delete). Snackbars "Category added", "Category updated", "Category deleted".

**States.** "Loading categories…", "Could not load categories. Please try again.", empty "No categories yet" / "Create a category to organise your supplies." with "Add category"; filtered-empty "No categories match these filters" or "No categories match "{query}"" with "Clear search and filters"; name errors "Enter a category name." and "A category with this name already exists."

**Design observations.** Three view modes for a simple name+description entity is heavy; the toolbar (search, filter, sort, view, refresh) is larger than the content typically is. The explanatory "Items in this category will become uncategorized" is only in the delete confirmation. Category rows show no item count, so users cannot tell which categories are in use before deleting.
#### Shopping (module `shopping`, root `/shopping`)

**Overview.** Shopping is its own primary module (drawer root). The root screen is a tabbed index of shopping lists. From a list you go to the list detail (check-off, add, filter, complete) and from there into a hands-free "Trip mode" grouped by store aisle. Supporting screens, reached from a "more" menu in the lists header: Stores (with aisles and category-to-aisle mapping), List Templates, and Shopping Analytics. Money is stored in minor units and shown in the list's currency. Several flows are bottom sheets rather than routes (create list, add/edit item, complete-list wizard). `/shopping/new` redirects to `/shopping?showCreate=true` (opens the create sheet); `/shopping/stores/new` redirects to the stores screen. All screens are responsive (compact under 600 px, expanded from about 840 px) and use a width-constrained pane.

##### Shopping Lists: `/shopping` (ShoppingListsScreen)
**Purpose:** Browse active, completed and archived lists and start a new one.

**Layout (top to bottom):**
- App bar (only when the shell does not provide one): menu button plus title "Shopping Lists". Below it a large page header repeats "Shopping Lists" (headline, bold) with a one-line summary ("3 active lists" / "No active lists") and a `more` popup menu at the right with three destinations: "Stores", "List Templates", "Shopping Analytics".
- Search field "Search lists…" (with a clear button). It only appears once at least one list exists.
- Pill-shaped `TabBar` in a rounded container: Active / Completed / Archived. Scrollable and start-aligned on compact, filling the width on wide screens.
- Each tab is a pull-to-refresh scroll view. On compact it is a single-column list of `ShoppingListCard`. On wider windows it is a grid with a max cell extent.
- `ShoppingListCard`: tinted surface with hairline border and rounded corners. An optional 6 px colour stripe on the leading edge shows the list colour. Title (bold, up to 2 lines), a status pill (Active = green/success, Completed = blue/info, Archived = muted), an overflow `more_vert` button. Then an optional description (2 lines, muted), a thin rounded progress bar, "{n} / {m} checked", an optional "budget {amount}" label, and a forward chevron.
- Extended FAB "New List" (+) bottom-right.

**Interactions:**
- Tap a card to open the list detail.
- Card overflow menu: Archive (Restore on archived lists) and "Delete list" (red).
- Archive shows snackbar "List archived" with "Undo". Delete asks for confirmation: "Delete "{name}"?" / "This cannot be undone." with Cancel / Delete, then "List deleted".
- Search filters across all tabs. Empty search result shows "No lists match your search." with "Clear search".
- The FAB opens the create-list bottom sheet (below).

**States:**
- Loading: skeleton cards and "Loading lists…".
- Error with no data: "Could not load lists. Check your connection and try again." with Retry.
- Error with cached data: a banner "Could not refresh lists. Showing the last loaded data." with Retry.
- Empty per tab: "No active lists" / "Create a shopping list to get started." (with Create list and "Start from a template" buttons; the template button only shows when templates exist), "No completed lists" / "Completed lists will appear here.", "No archived lists" / "Archived lists will appear here."

**Create list sheet (ShoppingCreateListSheet):** title "New shopping list" with hint "Name the list, set an optional budget, or start from a template." Fields: List name (hint "e.g. Weekly groceries"; may be blank when a template is used), Description (optional), "Default item category (optional)" with Mixed / Food / Supplies choices, Budget (optional, major units, helper "Enter the amount in major units, for example 12.50."). Switch "Start from a template" ("Copy the template items into this new list."), which reveals a "Select template" dropdown. If no templates exist, a hint says to open a list and choose "Save as template". Primary button "Create list". Errors are shown inline in a dismissible banner.

**Design observations:**
- The title appears twice on screens that also have an app bar (app bar title and the large header). The headline is redundant where the shell already labels the module.
- Stores, Templates and Analytics are hidden behind an unlabeled `more` icon. They are major sub-areas with no visible entry point, which hurts discoverability.
- Search lives above the tabs but filters all tabs, and nothing shows counts per tab.
- The card's overflow button overlays the status pill (a 40 px reserve is left in the title row). It is a tight spot on narrow cards.
- Create sheet packs many optional fields; the template switch changes which fields are required (name becomes optional), which is subtle.

##### Shopping List Detail: `/shopping/:id` (ShoppingListDetailScreen)
**Purpose:** View and work a single list: add, check off, edit, filter and reorder items, and run the list lifecycle (trip, complete, archive, share, template).

**Layout, compact (phone):**
- App bar: menu/back, list name, a "Start trip" walking icon (only on active lists with items), and a `more` menu (`ShoppingDetailActionsMenu`). A 2 px indeterminate progress line sits under the bar while an action runs.
- Pull-to-refresh scroll view:
  1. `ShoppingDetailHeader`: description, chips (status icon+label, "{n} / {m} checked"), a live-sync chip (`ShoppingSSEIndicator`: "Live", or "Live · N online" with a group icon when others are viewing), and a thin progress bar.
  2. Stale-data banner "Could not refresh this list. Showing the last loaded data." with Retry (only on error).
  3. `ShoppingBudgetBar` (only when a budget is set): "Budget", "{spent} of {budget}", and a progress bar that is green below 80%, amber from 80%, red at 100% or more. Spent uses the actual total if above zero, else the estimate.
  4. (Active lists) a seasonal banner "In season: {items}" with a leaf icon in the secondary container colour.
  5. "Shop at {storeName}" outlined buttons, one per store, which start a trip pre-set to that store. Shown on active lists with items.
  6. `ShoppingDetailFilterStrip`: FilterChip menus "All categories", "All stores", "Sort" (Name / Quantity / Origin / Custom Order) and a "Clear filters" chip when any filter is on. Category labels include Food / Supplies.
  7. `ShoppingDetailInlineAdd`: text field "Add to list…" with an add button for fast single-item entry.
  8. Item list (`ShoppingDetailItemTile`), divider-separated.
- Extended FAB "Add Item" on active lists (the list scrolls with 104 px bottom space to clear it).

**Layout, expanded (tablet/foldable):** two panes. Left, a fixed 340 px "overview pane" card with the header, stale banner, budget bar, seasonal banner, store buttons, a filled "Start trip" button and the list actions as full-width buttons. Right, a bordered card titled "List Items" with a filled "Add Item" button, filter strip, inline add and the item list.

**Item tile:** leading checkbox; name (up to 2 lines, bold; struck through and muted when checked); metadata line with quantity+unit, "paid {price}" (if an actual price exists) or "est. {price}", a link icon "Linked to a pantry item" and a photo icon "Has a photo", then an italic one-line note. Trailing: a spinner while an update is pending, a `more` menu (Edit, "Record price paid", Move, Photo, a divider, Delete in red), and a drag handle (only in Custom Order). Completed and archived lists make rows read-only.

**Actions menu (depends on state):** "Complete list", "Edit list", "Save as template" (active only); "Sync new items to template" (only if the list came from a template and is active or completed); "Share…"; Archive / Restore; "Delete list".

**Key interactions and sub-flows:**
- Tap the checkbox to toggle. Failure gives "Could not update item status. Try again."
- Swipe an active row right-to-left to delete; the row disappears at once and a snackbar offers "Undo" (it recreates the item; a note says if the photo could not be restored).
- Drag to reorder is only available in Custom Order sort.
- "Add Item" sheet (`ShoppingAddItemSheet`, also used for Edit item): Item name (hint "e.g. Milk"; warns "This item is already on the list."), Quantity with +/- steppers, Unit dropdown, Category (Food / Supplies), "Estimated price (optional)", Notes, and "Stores (optional)" as multi-select FilterChips. If no stores: "No stores saved."
- "Record price paid" opens a small dialog `ShoppingToggleCaptureDialog` ("Capture actuals") with Actual quantity (with "Unit: {unit}") and Actual price.
- Move opens a sheet "Move to list" (search "Search lists…", pick another active list, shows item counts).
- Photo opens a sheet: image preview, "Upload photo" / "Replace photo", "Delete photo" (confirm "Delete photo?"), helper "Choose a JPG, PNG, WebP, or GIF image up to 10 MB."
- A link sheet ("Link to food item" / "Link to supplies item", search plus switch) lets an item be tied to a pantry entry.
- Complete list is a multi-step wizard: (1) if items are unchecked, a sheet "{n} items are still unchecked" with the options "Check all", "Leave unchecked", "Move to a new list" and a Continue button; (2) if items are unlinked, a sheet "Unlinked items" ("These items weren't linked to your pantry. Resolve them now.") where each row has chips "Add to supplies" / "Add to food" / "Link existing" / "Skip", with "Skip all" and "Save selections" (and a "Resolve N more items to continue" counter); (3) a `ShoppingCompletionSummary` sheet with a green task icon, "List complete", the list name, Estimated and Actual totals, a budget bar with "{spent} spent out of {budget}", and buttons "Log as expense" (only if the Expenses module is enabled) and "Done"; (4) for lists made from a template, a final sheet "New items since template" ("These items weren't on the original template. Sync them back?") with checkboxes, Select all / Clear selection, "Skip" and "Sync to template".
- Share opens a format sheet: "Copy as text", "Copy as CSV", "Copy as JSON". Edit list opens a sheet with name, description and budget. Delete list is a confirm dialog.

**States:** loading ("Loading list…"); not found ("List not found. It may have been deleted."); error ("Could not load list. Pull to refresh." with Retry); empty ("List is empty" / "Tap + to add your first item." with an Add Item button); filtered-empty ("No items match these filters" / "Clear one or more filters to see the rest of the list." with "Clear filters"). Real-time updates arrive via SSE and the live chip shows the connection.

**Design observations:**
- It is the densest screen in the module. On phone, six stacked blocks (header, budget, store buttons, filters, inline add, list) sit above the first item, so the checklist can start well below the fold. The two add paths (inline field and FAB / sheet) duplicate each other.
- Item actions are all behind a 3-dot menu; "Record price paid" is important for budgeting but buried. Check-off does not capture a price, so actuals are an extra manual step (or happen in trip mode).
- Swipe-to-delete is the only swipe gesture; there is no swipe to check, and the delete affordance is invisible until swiped.
- The meaning of "Origin" sort and of the link icon is not self-explanatory. Only `Linked` and `photo` are icon-only badges, with tooltips.
- Completion is long (up to four stacked sheets); the "Log as expense" hand-off to the Expenses module is easy to miss in the final sheet.

##### Trip Mode: `/shopping/:id/trip` (ShoppingTripScreen)
**Purpose:** An in-store, one-handed view of the list grouped by the walking order of a store's aisles.

**Layout:**
- If no store has been chosen (`storeId` missing), `ShoppingStorePicker` is shown: "Choose a store" / "Select a store to organize this trip by aisle." ("No stores saved. Add a store before starting a trip." when none exist).
- Header: title "Shopping Trip", list name, a "Change store" button showing the store name (falls back to the label at large text scales), a "Finish trip" button (a compact "Done" on small screens) and a rounded progress bar with "{checked} / {total} checked".
- Body (pull to refresh): groups by aisle in the store's order. Each group has a `SectionHeader` ("Aisle {position}" or the aisle name), with "{n} items" at the right. Items without an aisle fall into "Other items". Each item is a `ShoppingTripItemRow`: a large (min 64 px) full-width tap target with a checkbox, name (struck through and muted when checked), and "{quantity} {unit}".
- Bottom bar: "Total: {amount}" and, with a budget, "{spent} of {budget}" with a progress bar, plus a filled "Scan barcode" button (QR icon) that opens the food barcode scanner, then adds the scanned product to the list for this store ("Adding item…").
- The screen keeps the display awake while open.

**Interactions:** tap anywhere on a row to check/uncheck (spinner while updating, snackbar on failure "Could not update the item. Try again."); change store via the header; Finish returns to the list detail.

**States:** "Loading store...", "Loading trip…", errors with Retry ("Could not load the shopping trip. Check your connection and try again."), a refresh failure snackbar, and an empty state "Nothing on your list" / "Add items to this list before starting a shopping trip."

**Design observations:**
- Good one-hand ergonomics (large rows, wake lock), but the row shows no price, notes, photo or store assignment, so the shopper cannot see why an item is in a given aisle or record a price.
- Header packs title, list name, store switcher, finish and progress; on a phone this is a lot of chrome before the first item. A sticky bottom summary plus a scan button also competes with the list.
- Checked items stay in place (no move-to-bottom or collapse), so long lists keep finished rows in view.
- "Finish trip" does not complete the list; completion happens back in the list detail, which may surprise users.

##### Stores: `/shopping/stores` (ShoppingStoresScreen)
**Purpose:** Manage the stores that drive aisle ordering in trip mode.

**Layout:** app bar with menu and (when more than one store) a sort menu ("Name (A–Z)" / "Recently updated"); page header "Stores" with "Organize stores, aisles, and category mapping." and an "Add store" button; search "Search stores…"; a responsive grid of `ShoppingStoreCard` (1 column under 600 px, 2 under 840, 3 above): a rounded tinted tile in the store's colour (8% fill, 22% border) with a storefront icon, store name, optional address line with a pin icon, "{n} aisles", and a chevron. Extended FAB "Add store" on compact when stores exist.

**Interactions:** tap opens store detail; add opens the store form sheet (below).

**States:** loading ("Loading stores…"), error with Retry, empty ("No stores saved" / "Add a store to enable trip mode and aisle grouping." plus Add store), no search match ('No stores match "{query}"').

**Store form sheet (create/edit):** title "New Store" / "Edit Store". Fields: Store name ("e.g. Carrefour", required), "Address (optional)", Notes, Color (swatch picker), and an inline "Aisles" editor (a reorderable list of named rows with delete, plus an "Add" button; "No aisles. Tap "Add" to create one."). Dismissing with unsaved changes asks "Discard changes?" ("Keep editing" / "Discard").

**Design observations:** the card gives no hint of how many lists use the store or whether it is the default. The header "Add store" button and FAB both exist on compact. Colour is the only identity cue besides the name.

##### Store Detail: `/shopping/stores/:id` (ShoppingStoreDetailScreen)
**Purpose:** Edit a store, arrange its aisles, see lists that use it, and map categories to aisles.

**Layout:** app bar (back only), `ShoppingStoreHeaderCard` (colour tile, name, "{n} aisles", address with pin icon, description), and an action bar: tonal "Edit store" and a red outlined "Delete store". Panels:
- Aisles: title "Aisles" with "Arrange aisles in the order you walk through the store."; a reorderable list of `ShoppingAisleRow` (drag handle, aisle name, "Position {n}", delete icon); "Add aisle" button opening a small dialog (defaults to "Aisle {number}"). Empty: "No aisles yet. Add one to group items by location."
- "Lists for this store": open lists with "{checked} / {total} checked"; tap to open the list. Empty: "No open lists for this store."
- "Category ↔ Aisle mapping": "Tap a category to assign it to one aisle." with "{n} categories assigned" and an "Edit" button that opens `StoreAisleCategoryMapSheet` (aisle by aisle, categories as FilterChips; "Cancel" / "Save mapping").
- Layout is a single column on compact; two columns when wide (aisles and mapping vs lists).

**Interactions:** drag to reorder aisles (saved immediately; "Could not save the aisle order. Try again."), delete aisle (confirm "Delete "{name}"?" - "Items assigned to this aisle will no longer be grouped here…"), delete store (confirm).

**States:** "Loading store...", "Store not found." with "Go back", load error with Retry, a linear progress bar while mutating.

**Design observations:** the screen has no title in the app bar (the name lives in the header card). The mapping UI is a second-level sheet and depends on category names that are only defined elsewhere; a designer might surface unmapped categories. Destructive "Delete store" sits next to "Edit store" at the same level.

##### Shopping Analytics: `/shopping/analytics` (ShoppingAnalyticsScreen)
**Purpose:** Show spending, repeat-purchase and seasonal insights.

**Layout:** app bar (menu + refresh-all action "Refresh all"); header "Shopping Analytics" with "See spending patterns, repeat purchases, and seasonal items at a glance."; a `SegmentedButton` "Analytics period" with Week / Month / Year (default Month). Three sections (`ShoppingAnalyticsSection` cards):
- Spending: "Spending trend" (vertical bar chart with tooltip "{label}, {value}", "Last {n} months", "Total spent"), "By store" (donut chart with a legend row per store, "No store" bucket), and "Top items" (ranked rows with a progress bar and amount). Charts are drawn with fl_chart; bars use ink tooltips, segment colours come from a helper tied to the theme palette.
- "Purchase frequency": on wide screens a DataTable with columns Item / Purchases / Average days / "Next purchase"; on narrower screens a list. Predictions read "Overdue", "Today", "In {n} days", "Unknown", combined as "{status} · {date}".
- "Seasonal suggestions": "Items you usually buy in {month} but haven't bought yet this year.", each tile with "Last bought {date}" and "Bought in N years".

**States:** each section has its own loading ("Loading shopping analytics..."), refresh progress bar, stale error banner ("Latest data could not be loaded. Showing the previous results.") and failure state with Retry, so sections can fail independently. Empty messages are specific per card (e.g. "No spending totals are available for this period.").

**Design observations:** the period selector only drives the Spending section; frequency and seasonal data ignore it, which is not signalled. The trend chart is a bar chart labelled "Spending trend" and its accessibility text says "line chart", so the visual and the name disagree. No currency or axis legend explanation is visible apart from tooltips (tap-only). Section headings are plain text with no collapsing, so the page is a long scroll on phone.

##### Templates: `/shopping/templates` (ShoppingTemplatesScreen)
**Purpose:** Reusable starter lists that can be turned into a new shopping list.

**Layout:** app bar (menu); header "List Templates" with "Create reusable starter lists, then turn one into a fresh shopping list." and a count ("2 templates"); a pull-to-refresh list/grid of template cards (`_TemplateCard`): a dashboard_customize icon tile, name, optional description, an item-count line ("{n} items" with a bullet-list icon), an overflow menu ("More template actions" -> "Delete template" in red) and a filled "Use template" button (becomes "Creating list…" with a spinner while working).

**Interactions:** "Use template" creates a list ("Created a new list from “{name}”.") and navigates to it; delete asks "Delete template?" ("“{name}” will be permanently removed. Lists already created from it…") with "Keep template" / "Delete template".

**States:** loading ("Loading templates…"), stale banner ("Templates may be out of date. Pull down to try again."), error ("Could not load templates. Pull down to retry."), empty ("No templates" / "Open any shopping list and choose “Save as template” to create reusable…" with a "Go to shopping lists" button).

**Design observations:** templates cannot be created or renamed here (the empty state sends the user to the lists screen, and the "Saved as…" toast says "Open Templates to rename" although the card shows no rename control). The card shows an item count but not a preview of items. Delete lives in an overflow menu while the primary action is a full button, which is a clear hierarchy.

##### Related shared sheet: "Add to a shopping list" (AddToShoppingListSheet)
Used by other modules (for example recipe ingredients). Sheet title "Add to a shopping list" with a list picker for active lists ("No active shopping lists. Create one before adding ingredients."), editable ingredient values, and a primary "Add to list". Success snackbar "Added to shopping list". Errors: "Could not load lists…" with Retry.
#### Recipes (module root `/recipes`, own shell branch with drawer entry)

**Overview.** A recipe library with pantry awareness. Each recipe carries a "readiness" computed from linked pantry items (Ready to cook / Partially ready / Ingredients missing / Needs linking) plus a coverage percentage. Flow: Recipes list -> Recipe detail (cook mode, add to shopping list, add to meal plan, edit) -> Create/Edit form. Two side tools hang off the list toolbar: Recipe Tags and Meal Plan calendar. A "Categories" route exists but is only a placeholder. Most screens are responsive (compact < 600, medium, expanded two-column layouts) and handle large text scale by stacking. Shared readiness colour language used everywhere: success (green) = ready/available, warning (amber) = partial, danger (red) = missing, info (blue) = needs linking, muted grey = unknown/not linked.

##### Recipes list - `/recipes` (screen `RecipesScreen`, shell supplies the menu button)

**Purpose.** Browse, search, filter and open recipes, with at-a-glance "can I cook this now?" feedback.

**Layout (top to bottom).**
- No AppBar of its own at this route (shell draws it). Page header inside the scroll view: large headline "Recipes", subtitle "Find a recipe, plan ahead, and start cooking.". On wide/non-FAB layouts a `FilledButton` "Add recipe" sits to the right of the title (stacked beneath it under 720 px or large text). On compact phones the same action is an extended FAB "Add recipe" bottom-end instead.
- Pill-shaped filled search field ("Search recipes…", search icon, clear "x" when non-empty), debounced as you type.
- Action row (right-aligned, wraps): grid/list toggle (filled-tonal icon), Filter (tune icon with an accent count Badge of active filters; tooltip "Filter"), Tags (sell icon, "Manage recipe tags"), Meal plan (calendar icon, "Open meal plan"). A result count text sits beside it: "No recipes / 1 recipe / N recipes".
- Active-filter strip (`_ActiveFilters`): removable chips for readiness ("Ready to cook" etc.), "Favorites only", Category, and each tag; each has a remove tooltip "Remove filter: {label}", plus a "Clear all" action.
- Content: either a grid of `RecipeCard`s (1 column < 600 px, 2 < 840, 3 < 1100, else 4; 1-2 columns when text scale > 1.6) or a vertical list of horizontal `RecipeCard`s (max-width constrained). Grid and list card are the same component in two layouts:
  - Grid card: 16:9 cover image on top (fallback: grey surface with restaurant-menu icon) with a readiness pill (icon + label, tinted background) overlaid on the image; below, recipe name (bold, 2 lines max), meta chips, then "{percent}% in pantry" on the left, "{N} missing" on the right and a thin 6 px rounded progress bar coloured by readiness.
  - List card: image block on the left (about 32% width, 96-168 px, 128 px tall), details on the right, with the readiness label shown as text inside the details.
- Bottom-of-list: "Load more recipes" paging triggered automatically when scrolled within ~600 px of the end.

**Interactions.** Tap card -> detail. Pull-to-refresh. Type-to-search (debounced; Submit forces). Filter button opens the Filter bottom sheet (below). Grid/list preference is persisted. Sort and readiness filtering are applied client-side on the loaded page (sort: Best Stocked by coverage %, Most Recent, Name A-Z default).

**Filter sheet (`RecipeFilterSheet`, modal bottom sheet, rounded top, max width 640).** Header "Filter recipes" with close button; sections: Category (choice chips, "All categories"; own loading/error "Could not load categories." + "Try Loading Again"), Readiness (choice chips: All readiness / Ready to cook / Partially ready / Ingredients missing / Needs linking), Sort (Best Stocked / Most Recent / Name (A-Z)), Recipe Tags (multi-select filter chips; loading/empty "No tags available."), a "Favorites only" switch. Footer: "Reset" and "Apply" (shows "Applying…" while busy; error "Could not apply the filters. Try again.").

**States.** Loading: skeleton list ("Loading recipes…"); refreshing with results already shown: slim linear progress bar "Refreshing recipes…"; error with stale data: banner "Recipes could not be refreshed. The previous results are still shown." with "Try Loading Again"; hard error: "Could not load recipes. Check your connection and try again."; empty: "No recipes yet" / "Add your first recipe to get started." + "Add recipe"; filtered-empty: "No matches" / "Try changing your search or filters." + "Clear search and filters".

**Design observations.**
- Four toolbar icons (view toggle, filter, tags, meal plan) are all same-weight icons with tooltips only; Tags and Meal plan are quite different destinations hidden behind ambiguous glyphs and no labels, and the meal plan (a major sub-feature) has no visual prominence.
- Header block (title + subtitle + CTA) duplicates the shell's app bar title on the root route and pushes the actual content down; on phones the CTA is both a header concept and a FAB.
- Readiness is communicated three times in grid cards (pill on image, "% in pantry", progress bar); strong but redundant; the progress bar and pill share a colour so colour is the only cue besides text.
- Sort and readiness are client-side on the loaded page while search/category/tags are server-side, which can make results feel inconsistent with paging; filter sheet is long for a mobile sheet.
- Favorites can only be filtered here; there is no favourite indicator on the card (not verified in card code).

##### Recipe detail - `/recipes/:id` (`RecipeDetailScreen`)

**Purpose.** Read a recipe, scale servings, check pantry coverage per ingredient, cook with ticks/timers, and act on it (shop, plan, edit, share).

**Layout (top to bottom).**
- AppBar: back button (or home when not poppable), recipe name title, thin progress bar when refreshing, Favorite toggle (heart; "Add to favorites"/"Remove from favorites"), "Edit" icon (pushes edit route) and a "More" overflow menu: "Share recipe", "Duplicate", "Delete".
- `RecipeDetailHeader`: cover image (tap opens full-screen viewer, "Open cover photo"), name, description, then a wrapping meta row: `RecipeReadinessBadge` (status + "{available} of {required} ingredients available"), meta chips for Servings, Prep, Cook, Total Time, Cuisine, kcal, and a source chip ("From URL" / "Imported", tappable "Open source: {source}"). Tag row (`RecipeTagRow`; tapping a tag clears to the list filtered by that tag).
- Action bar: primary filled "Add to Shopping List" (disabled with no ingredients), outlined "Add to plan", outlined "Start cooking" (becomes tonal "Finish cooking" when active). Compact: shopping button full width, other two side by side. While cooking an accent banner explains "Cooking mode: the screen stays on. Tap ingredients and steps to tick them off".
- Sections (`RecipeDetailSection` with title, optional subtitle, optional "Add" action): 
  - Ingredients: subtitle "{available} of {total} in stock", a servings scaler (stepper, "Fewer servings"/"More servings", changes scale locally only), then `RecipeIngredientRow`s: status icon (check-circle green Available, remove-circle red Missing, sync-problem amber Unit mismatch, timelapse amber Partly available, link-off grey Not linked to pantry), scaled quantity + unit, name, "Optional" tag, a small food-vs-supplies icon, and a row menu (Edit / Delete). In cook mode the row shows a checkbox and strikes through when ticked.
  - Steps: numbered circular badge (accent-soft; green check when done), optional title/text, sub-steps, duration with clock icon, an `ActionChip` "Start {n}-minute timer" which turns into a running `InputChip` countdown with cancel, optional step photo thumbnail (opens viewer). Steps are drag-reorderable (`ReorderableListView`, "Reorder step {n}"); row menu Edit/Delete. Progress "{done} of {total} steps done".
  - Instructions (read-only rich-text viewer) shown only if present.
  - Notes & Tips: rich text; "Edit notes" toggles in-place Quill editor with Cancel / "Save notes".
  - Nutrition Facts (kcal, protein, fat, carbs, fiber, sugar, sodium) only if present.
  - Gallery: `RecipeGalleryManager` (see below).
  - Related Recipes: list with "Add link" (opens link picker sheet "Link to another recipe" with search) and per-row "Unlink"; empty "No related recipes yet."
- Expanded width (two columns): left Ingredients + Nutrition; right Steps + Instructions + Notes; then Gallery and Related side by side. Compact: single column in that order.

**Interactions.** Pull-to-refresh; tap ingredient/step to open edit sheet (when not cooking) or tick (cooking); delete ingredient/step via confirm bottom sheet ("Delete ingredient"/"Delete step" with "Keep"); delete recipe via dialog "Delete Recipe" ("This will permanently delete the recipe and all its data…", Keep); duplicate creates "{name} (copy)"; "Add to plan" opens `RecipeAddToPlanSheet`; "Add to Shopping List" opens `RecipeAddToListSheet`.
- Add to plan sheet: title "Add to Meal Plan", "Schedule this recipe for a specific date and meal.", Date picker field, Meal choice chips (Breakfast/Lunch/Dinner/Snack), "Notes (optional)", Cancel / "Add to plan".
- Add to shopping list sheet: title "Add ingredients to a shopping list", list picker ("Shopping list", loading/error/"No active shopping lists. Create one before adding ingredients."), servings stepper, "What to add" chips (Missing / All / Selected), per-ingredient checkboxes with editable quantity and a "This unit can't be used on shopping lists" warning, hint "Quantities are rounded up to whole units on the shopping list.", live count "N ingredients selected", primary "Add to List"; result snackbar "Added {created}, skipped {skipped}" with "Open list".

**States.** Loading: progress bar plus "Loading recipe…"; load error "Could not load recipe." + Retry; not found "Recipe not found" / "It may have been deleted or belongs to another collection." + "Back to recipes"; stale refresh failure: red banner with cloud-off icon "Some recipe data could not be refreshed…" + Retry; offline edits snackbar "Saved offline — will sync when you're back online". Empty sections have icon + message ("No ingredients yet.", "No steps yet.", "No notes added yet.").

**Design observations.**
- Very long single-scroll page; the primary reading content (ingredients, steps) sits below the header block, three-button action bar and banners, so the first screen on a phone is mostly chrome.
- Many edit affordances (header Edit, per-row menus, "Add", in-place notes) coexist with a separate full edit screen; it's unclear which to use for what.
- Servings scaler only changes the display and the shopping-list quantity; nothing signals it isn't persisted.
- Ingredient status relies on small coloured icons whose meaning (amber used for two different states: Unit mismatch and Partly available) is ambiguous; no legend.
- Cook mode is subtle (outlined button + banner); ticking state vs status icon share the same leading slot (checkbox replaces status icon), so pantry status is lost while cooking.
- Delete confirmations differ in form (bottom sheet for items, dialog for recipe).

##### Create / Edit recipe - `/recipes/new` and `/recipes/:id/edit` (`RecipeCreateScreen`)

**Purpose.** Create a recipe manually or by import, or edit an existing one.

**Layout.** AppBar with close (x) icon (guards unsaved changes via PopScope), title "New Recipe" / "Edit Recipe". Sticky bottom action bar (full-width 48 px button on phones, right-aligned min 240 px on wide) with "Save Recipe" / "Save changes" / "Import Recipe" ("Saving…" / "Importing…" while busy).
- Create mode has a `TabBar` with three tabs: "Manual", "Import URL", "Import JSON".
  - Manual: subtitle "Add the essentials first. You can refine ingredients, steps, and photos after saving." then `RecipeCreateForm` cards: Recipe details (Name required, Description, Category dropdown with "No category", Cuisine "e.g. Italian"); Servings and timing (Servings, Prep time (min), Cook time (min)); Instructions (rich text editor, "Optional. You can also add step-by-step instructions after saving."); Nutrition (per serving) (Calories kcal, Protein g, Fat g, Carbs g, Fiber g, Sugar g, Sodium mg); Notes & Tips (rich text).
  - Import URL: "Import from a recipe page", paste field "Paste a recipe URL…" with "Paste" button; "Fetching preview…" then an editable `RecipeScrapePreview`: Recipe name, servings/prep/cook summary, ingredient rows (Qty / Unit / Name, remove), steps, tags editor ("Add tag…"), and a warning banner "Partial extraction — review carefully" when only title/image were parsed.
  - Import JSON: "Import structured recipe data", multi-line "Recipe JSON" field, "Import" button.
- Edit mode has no tabs: the same details form plus managed (immediately saved) sections: Ingredients and Steps (each with "Add", drag handles "Drag to reorder ingredient/step", edit and delete icons per row, opening the ingredient/step editor), and Gallery. Notice: "Changes to ingredients, steps and photos are saved right away."
- Ingredient editor (`RecipeIngredientEditDialog`; bottom sheet under medium width, centred dialog above): "Add ingredient"/"Edit ingredient", Quantity ("e.g. 1.5 or 1/2"), Unit chips/choice (piece, g, kg, mg, oz, …), Name ("e.g. Flour"), "Optional" checkbox, "Link to pantry" segmented choice None / Food / Supplies, linked item display ("No item selected", Choose/Change/Unlink) opening a search sheet ("Search food items…"/"Search supplies…"), warning "This ingredient is not linked to pantry inventory, so readiness may re…". Buttons: Cancel, "Save & add another" (add mode), Save/Add.
- Step editor (`RecipeStepEditDialog`): Title (optional), Instructions, Duration (minutes), repeatable "Sub-steps" ("Add sub-step"/remove), "Upload photo" with "A photo is attached to this step."; Cancel, "Save & add another", Save/Add; validation "Provide instructions or sub-steps".

**Interactions.** Reorder by drag handle (immediately persisted; errors "Could not reorder the steps."); delete confirmations as bottom sheets ("Delete ingredient?" / "Delete step?" with Keep). Validation message "Check the highlighted fields." Import errors: "Could not fetch recipe from that URL…", "The JSON is invalid or does not match the recipe import format."

**States.** Edit loading "Loading recipe…"/error "Could not load recipe." + Retry; offline "Saved offline — will sync when you're back online".

**Design observations.**
- Create-mode tab bar puts a three-way fork (Manual / URL / JSON) first; JSON import is developer-oriented and sits at the same level as the two consumer paths.
- Manual create deliberately omits ingredients and steps, so a user must save and then re-enter edit to add the substance of the recipe; the post-save path is not signposted in the UI beyond the subtitle.
- Create form is a long stack of cards of equal weight (nutrition and notes are as prominent as name); optional sections could be collapsed.
- Edit mixes two save models (form needs "Save changes"; ingredients/steps/photos auto-save) - only a small text notice explains this.
- Ingredient editor combines quantity, unit, name, optional, link-to-pantry (3 states) and "Save & add another" in a single sheet; dense on small screens.

##### Gallery manager (widget in Detail and Edit; `RecipeGalleryManager`)
Grid of photo tiles ("Recipe photo {n}") with a "Cover" badge on the cover; an "Add photo" tile. Each tile has a "Photo actions" menu (bottom sheet): "Set as cover", "Edit caption" (dialog "Photo caption (optional)"), "Replace image", "Delete photo" (confirm "Delete photo?"). Photos can be nudged with "Move photo backward/forward". Snackbars: "Photo uploaded", "Photo replaced", failures "Could not upload the photo. Try again." Design note: reordering is via buttons rather than drag, unlike steps/ingredients.

##### Recipe tags - `/recipes/tags` (`RecipeTagsScreen`)

**Purpose.** Create, rename, delete and jump to recipes by tag.

**Layout.** AppBar "Recipe Tags". Header block: "Recipe Tags", "Create and manage tags to organize recipes and find them faster.", count "No tags / 1 tag / N tags", `FilledButton` "Add tag". Section label "Your tags" with list of rounded `surfaceAlt` tiles: 44 px circular accent-soft icon (label outline), tag name (2 lines), subtitle "Used by N recipes"/"Not used by any recipes", trailing three-dot menu ("More actions for {name}"): "Show recipes" (goes to list filtered by tag), "Rename", "Delete".

**Interactions.** Tap tile = rename; create/rename in a bottom sheet (compact) or dialog (wider) with "Tag name" ("For example, Weeknight"), validation "Enter a tag name." / "A tag with this name already exists."; delete confirm sheet "Delete “{name}”?" with usage-count warning, "Delete tag"/"Keep tag". Pull-to-refresh. Tile shows a spinner while updating.

**States.** Loading "Loading recipe tags…"; error "Could not load recipe tags. Try again." + Retry; empty "No recipe tags" / "Add a tag to start organizing your recipes." + "Add tag".

**Design observations.** Tag list is plain; no colour per tag, no search for long tag lists, and tags in the list have no visual relationship to the tag chips seen on recipe cards/detail. Tapping the row means rename, not "show recipes", which may surprise.

##### Meal plan calendar - `/recipes/meal-plan` (`MealPlanCalendarScreen`)

**Purpose.** Plan recipes onto days/meal slots and bulk-send the planned ingredients to a shopping list.

**Layout.** AppBar "Meal Plan" with actions: week/month toggle ("Show week"/"Show month") and "Today". Extended FAB "Plan a meal" (adds to selected day or today). Body (scrolls, pull-to-refresh): intro "Plan meals by day, then move the recipes you need to a shopping list."; calendar card (table-style calendar, month or week format, previous/next buttons labelled "Previous month/week", "Next month/week") whose day cells show up to a few small coloured meal-slot dots with "+{count}" overflow; a legend "Meal types" (Breakfast = info blue, Lunch = warning amber, Dinner = accent, Snack = muted grey, each with its own icon); status panel; "Planned meals" agenda grouped by day (day label with "Today" highlight, "{n} meals planned", a quick add circle button, entries tappable to open the recipe); then `MealPlanDateRangePicker` "Add planned recipes to a list": choose date range ("Choose date range", max-days cap message), count "N recipes in this range", target "Shopping list" selector, a Switch, progress "{done} / {total}", and the button "Add N recipes to shopping list". Wide layouts (>= wide breakpoint) place calendar+legend+bulk on the left, status+agenda on the right.

**Day sheet (`MealPlanDaySheet`, tall modal bottom sheet, max width 720).** Title "Meals for {date}", "Review the day or assign another recipe."; an "Add Meal" form (Recipe dropdown/search "Select a recipe.", Meal type choice chips, "Notes (optional)", "Assign"; guards "This recipe is already planned for this meal."; empty-recipe notice "Create a recipe before adding it to the meal plan."); a "Planned meals" list of `MealPlanEntryTile`s with menu "Open recipe" / "Edit meal" / "Remove meal". Removal shows an "Undo" snackbar ("{recipeName} removed."). "Edit meal" dialog: Date, Meal type, Notes, Servings (whole number > 0), Cancel/Save.

**States.** Loading: linear progress "Loading meal plan"; error "Couldn't load this month" / "Couldn't load your meal plan" with "The calendar is still available. Check your connection and try again." + "Try again"; empty "No meals planned this month/week" / "Select a day in the calendar to add your first meal." + "Plan a meal".

**Design observations.**
- Meal types are distinguished by colour dots in tiny sizes (6 px in cells); light/dark tokens aside, colour is the main cue in the grid and Snack (muted grey) reads as "disabled".
- Four stacked blocks (calendar, legend, status, agenda, bulk shopping) make the phone layout long; the bulk shopping tool sits at the very bottom where it's easy to miss.
- Two entry paths to add a meal (FAB and per-day circle) plus the day sheet form; the day sheet contains a full inline form above the existing entries, so reviewing the day requires scrolling past the form.

##### Recipe categories - `/recipes/categories` (placeholder)
A bare `Scaffold` with AppBar "Recipe Categories" and a `FeaturePlaceholderView`: apps icon, title "Feature Coming Next", body "This module route is ready now. Its full workflow will arrive in a later phase.", and an action labelled "Coming Soon". Not linked from the list toolbar; categories are instead managed only via the filter sheet/create form category dropdown. Design note: a dead-end route that should either be removed or designed.

## B5. Wardrobe, 3D printing, utilities, subscription tracker

#### Wardrobe (`/wardrobe`)

**Purpose and structure.** A personal clothing inventory plus outfit planning, trips, wishlist, lending and (optional) AI help. The module has a single hub, `/wardrobe` (the item list), with no separate "items" route and no bottom tab bar. Every other destination is a pushed child screen reached from the hub's "Quick actions" grid or its overflow ("Wardrobe tools") menu. Rules are reached from the Looks app bar and are pushed with a plain `Navigator` route, not a manifest route. There is no "Sets" feature anywhere (the backend stub is intentionally not exposed). No wardrobe route points at a placeholder screen. Many actions are owner-only. Members see read-only versions, and owner-only screens (AI, shares) show an "Only the collection owner can open this." empty state. The hub's "Items" list shows no photo thumbnails (cards use a type icon avatar), so the visual identity of clothing is currently weak across list screens.

Common patterns: app-bar-with-title screens; `HoomiCard` rows with `HoomiMetaChip`s; `RefreshIndicator` pull-to-refresh on every list; shared `LoadingView` / `ErrorView` (with "Retry") / `EmptyStateView`; extended FABs for "create"; snackbars for results (several with Undo); modal bottom sheets for pickers and create flows; `AlertDialog`s for small forms and confirmations (wear log, care edit, lend out, status change, resale). Wide layouts (>= 900 px) switch item detail to two columns and the item list to a grid.

##### Wardrobe Home — `/wardrobe`
- **Purpose:** overview + searchable, filterable item list, and launchpad to every Wardrobe sub-screen.
- **Layout (top to bottom):**
  - App bar: menu button (shell leading), title "Wardrobe", overflow "Wardrobe tools" menu with Saved views, Care search, Import, Export CSV, Shared links, Duplicate detection settings, Rebuild stats, AI settings. In multi-select mode the bar becomes a contextual bar: close icon, "N items selected" title, and Share / Move / Delete icons (Share only for owners), plus a thin linear progress bar while a bulk action runs.
  - Overview card (`WardrobeHomeStatusCard`): checkroom icon, "Wardrobe overview" heading, subtitle "Track what you own, what you're wearing, and what's on loan.", and two stat pills (item count, "{n} worn today").
  - Read-only notice for non-owners: "You have read-only access to Wardrobe in this group. Ask an owner for edit access."
  - "Quick actions" grid (`Wrap` of tiles): Today, Looks, Calendar, Lending, Trips, Wishlist, Reports, AI.
  - Unknown-location banner: "{n} items need a location" / "Some of your items don't have a place yet." Tapping opens the unknown-locations bottom sheet.
  - Saved-views bar: horizontal row of pinned `ChoiceChip`s (max 4 pinned). Tapping applies a server-side view and tapping again clears it.
  - "Your items" section header and toolbar: search `TextField` ("Search by name, brand, or notes", clear button); an `InputChip` "Saved view: {name}" with delete when a non-pinned view is active; horizontally scrolling `ChoiceChip` row ("All types" plus one chip per wardrobe type); sort popup (Name A-Z, Name Z-A, Type, Recently added; disabled while a saved view is applied); list/grid toggle icon button.
  - Item list: `WardrobeItemCard` rows or `WardrobeItemGridCard` tiles. Each shows a type avatar icon, name (bold, one line), and meta chips for type, category and primary colour. Owners also get a trailing delete icon.
  - "Load more" control at the end of search results. FAB "Add Item" (owners only).
- **Interactions:** tap a card opens item detail. Long-press (owners) starts multi-select. The trailing trash icon opens a delete confirmation ("Delete this item?"). Bulk Move opens a move sheet, bulk Delete asks for confirmation, and bulk results show a snackbar with "Undo". Pull-to-refresh refreshes the overview, items and unknown queue. Typing in search calls the backend search.
- **States:** loading "Loading your wardrobe…"; error "Couldn't load your items" + Retry; empty "No items yet" / "Add your first item to start tracking your wardrobe." with an Add Item button; filtered-empty "No items match this filter"; search no-results "No matches"; separate overview error "Couldn't load your wardrobe overview".
- **Design observations:** this one screen stacks six distinct blocks (overview card, quick-action grid, banner, saved views, search/filters, list) before the first item, so the list starts well below the fold on a phone. The overview card is mostly decoration (two counts), and the quick-action grid duplicates the information the overflow menu partly repeats. The overflow menu mixes destructive/admin items ("Rebuild stats", "Duplicate detection settings") with everyday ones (Import, Export, Care search). Item cards are icon-only: a wardrobe app would benefit from the cover photo as the primary visual (grid view especially). Multi-select is discoverable only by long-press. Saved views are split across three places (bar chips, applied-view chip, sheet).

##### Home-screen dashboard card (embedded in the app's main Dashboard)
- `WardrobeDashboardCard`: tapping the header opens `/wardrobe`; shows "{n} worn today" with a "Log wear" button (opens `/wardrobe/today`), up to 3 "Lending due" rows (open `/wardrobe/lending`) and up to 3 "Best cost per wear" rows (open the item). Empty copy: "Log a wear or lend an item to see it here". Read-only, with loading and error + Retry states.

##### Item Detail — `/wardrobe/items/:id`
- **Purpose:** full record of one clothing item with all lifecycle actions.
- **Layout:** app bar with item name (ellipsised) and, for owners, Edit and Delete (red) icons; thin progress bar when refreshing. Body is a scrolling stack of titled `WardrobeSectionCard`s (two columns at >= 900 px): Attributes (type, brand, category, colours, pattern, materials, size, fit, seasons, occasions, style tags as label/value rows or chips); Purchase (date, price, discount, tax, shipping, store, payment method, order number, return deadline, return status, refund, warranty expires; or "No purchase details recorded"); Photos (grid of tiles with "Cover", "Private" and "Cutout" badges; "Add photo" button); Location ("Not placed yet" / "Unknown location" / host location link, with "Move item" / "Place item"); "Status & timeline" (current status, "Change status" button, history list); Wear ("N times today", "Cost per wear" or "Not enough data yet", "Log wear" button); "Care & maintenance" (care instructions summary with Edit/Set up care, wash history with "Log wash", damage notes with "Log damage"); Lending (not lent / lent out badge with due-back, contact, condition, "Lend out" / "Mark returned"); "Rules affecting this item" (chips "Rule: {kind}", only if any); "Resale & Listing" (status chip Draft/Listed/Sold/Delisted/Offer pending/Expired, asking and floor price, platform, sale price, net proceeds, profit/loss, buyer; actions Create resale listing, Reduce price, Mark as sold, Unmark as sold, Delist, Copy marketplace description, Export package); "Duplicate & similarity check" (optional barcode / SKU / link fields, "Check duplicates", match tiles with "Exact match" badge, "Dismiss match", "Open item").
- **Dialogs/sheets:** Log wear dialog (occasion, notes, rating 1-5), Change status dialog (dropdown restricted to backend-valid next statuses, optional reason), Edit care / Log wash / Log damage dialogs, Lend out / Return dialogs (date picker, contact, condition), photo source sheet (Take photo / Choose from gallery), photo options sheet (Set as cover, Photo settings, Save/Discard cutout, Delete), Photo settings dialog (type dropdown, switches "Exportable", "AI shareable", "Private"), "Place / move item" sheet (segmented "Specific location" vs "Other place"; pseudo-locations Laundry basket, Lent out, For sale, Dry cleaner, Tailor, In repair, Archived, Other; note required for Other), resale create/reduce/mark-sold dialogs (below-floor warning "Sale is below minimum floor price" with "Force sell"), export sheet.
- **Interactions:** long-press a photo opens its actions; pull-to-refresh; Edit pushes the form and refreshes on return.
- **States:** full-screen loading "Loading item…"; not found ("Item not found"), forbidden ("You can't view this item"), generic error with Retry; each keeps an app bar. Wear/care/lend sections hide mutation buttons for members.
- **Design observations:** a very long single scroll (11 stacked cards) with no section index, no sticky header and no hero photo: the cover image is buried in the Photos card halfway down. Primary daily action (Log wear) lives mid-page. Resale and duplicate-check are secondary power features presented at the same weight as core data. Several different dialog and sheet styles are mixed for similar short forms.

##### Item Create / Edit — `/wardrobe/items/new`, `/wardrobe/items/:id/edit`
- **Layout:** app bar "Add item" / "Edit Item"; form in three `HoomiOneUiFormSection`s with descriptive subtitles; a sticky bottom submit bar ("Add item" / "Save changes").
  - Identity: Name (required), Type (dropdown; locked on edit), Description.
  - Attributes ("Optional details about this item."): Category, Primary color, Secondary colors (comma separated), Pattern, Materials (comma separated), Size, Size system, Fit, Usage frequency, Seasons, Occasions, Style tags (the last four are comma-separated text). Closed enums offer an "other" choice that reveals a "Please specify" field.
  - "Purchase & warranty" (optional): Price, Currency (3-letter code), Purchase date, Store, Order number, Return deadline, Warranty expires (date pickers with "Clear date"), and "Remove purchase" (with note "The purchase details will be removed when you save.").
- **Interactions:** back with unsaved changes opens "Discard changes?" (Keep editing / Discard); invalid submit shows "Check the highlighted fields"; success replaces to detail.
- **States:** edit mode has loading/not-found/forbidden/error states.
- **Design observations:** the form is a long list of plain text fields; list-type fields (colours, seasons, occasions, style tags) are comma-separated text instead of chips/multiselect, and currency is free text with a hint instead of a picker. No photo capture in the create flow (photos can only be added afterwards on detail).

##### Today — `/wardrobe/today`
- **Purpose:** "at the closet" quick loop: one-tap wear log, move to laundry, snap a photo.
- **Layout:** app bar "Today"; list of active items, most worn first. Each `_TodayItemCard` shows item name, "Worn {n} times", "Last worn {date}", and a "{n} worn today" indicator, with three actions: "Wore it", "To laundry", "Snap photo".
- **Interactions:** tap card opens item detail; pull-to-refresh; actions give snackbars ("Wear logged", "Already logged for today", "No connection - saved, will sync automatically" when offline, "Location updated", "Photo uploaded").
- **States:** loading, error "Couldn't load today's wear" + Retry, empty "No items yet" with Add Item.
- **Design observations:** a good focused task screen, but the list is every item in the wardrobe, with no search or filter, which will not scale. Three equal-weight buttons per card makes the list dense. A worn-today state is shown with a success-coloured indicator on the card.

##### Care Search — `/wardrobe/care/search`
- **Layout:** app bar "Care search"; filter area with six dropdowns (Wash temperature, Wash process, Bleach, Drying, Ironing, Professional care; each defaults to "Any"); "Clear filters" and "Search" buttons; results as item cards.
- **States:** idle hint "Choose one or more care instructions, then tap Search."; loading; error "Care search failed" + Retry; no results "No matches". Tap a result opens item detail.
- **Design observations:** six dropdowns for a niche task; care instructions are text, not the care symbols people recognise.

##### Looks list — `/wardrobe/looks`
- **Layout:** app bar "Looks" with a "Rules" action; hint text "Rules warn you when a look mixes pieces that don't go together."; list of look cards (style icon, name or "Unnamed look", chips for occasion, season, dress code; per-card overflow menu "Duplicate look" / "Delete look"); extended FAB "New look" (owners).
- "New look" opens a bottom sheet with the shared meta form (see Look form) and, on save, navigates to the new look.
- **States:** loading, error "Couldn't load looks", empty "No looks yet" / "Put together an outfit from the items you own.". Snackbar after duplicate has an "Open" action.
- **Design observations:** looks are outfits yet cards show no images of the pieces; a collage/thumbnail strip would be the obvious improvement. The Rules entry is a text action hidden in the app bar.

##### Look Detail — `/wardrobe/looks/:id`
- **Layout:** app bar "Look" with Edit icon and overflow (Duplicate / Delete); meta card (chips for occasion, season, weather, dress code; star rating row; notes); "Items in this look" heading with a list of item tiles (icon, item name or "Unknown item", role/slot, "Optional" badge, overflow with "Swap item" / "Remove item"; unavailable items show an error icon and "No longer available - consider swapping it"); extended FAB "Add item".
- **Sheets/dialogs:** item picker sheet (draggable, search "Search your items", role dropdown, slot text "Optional, e.g. base layer", switch "Must-have piece"); "Blocked by an outfit rule" dialog with "Save anyway" (force save); "Saved with rule warnings" snackbar; remove shows snackbar with Undo.
- **States:** loading, not found "This look no longer exists" + "Back to looks", error + Retry, empty items "No items yet".

##### Look edit — `/wardrobe/looks/:id/edit`; also the "New look" sheet
- Fields: Name, Occasion, Season, Weather, Dress code (dropdowns), Notes, Rating (stars, "{n} stars"). Item membership is not edited here. Not-found/loading/error states keep the app bar.

##### Rules — pushed from Looks (no URL)
- **Layout:** app bar "Rules"; extended FAB "New rule"; list of rule cards each with a summary "{kind}: {subject} vs {target}", reason, severity, "Disabled" badge and an enable `Switch`; overflow for Edit rule / Delete rule.
- **Form sheet:** Rule type (excludes, requires, clashes with, restricted to), Subject type, Subject value or "Choose item", Target type, Target value (hints "Colour name, e.g. red", "Category name, e.g. jackets"), "Allowed occasions" as `FilterChip`s, Severity, Reason, Enabled switch. Only combinations the backend evaluates are offered.
- **States:** empty "No rules yet" / "Rules keep clashing pieces out of your looks.".
- **Design observations:** rule semantics (kind x subject x target) are expert-level and will confuse most users; a sentence builder ("Never wear [red] with [green]") would be clearer.

##### Calendar — `/wardrobe/calendar`
- **Layout:** app bar "Calendar" with a "Today" icon; month header with previous/next arrows; `TableCalendar` (locale-first weekday, RTL-aware) with marker dots (planned in accent, worn in success); legend "Planned" / "Worn"; hint "Tap a day to plan a look or see what was worn.".
- **Day sheet (bottom sheet on tap):** "Plans" (each plan tile shows look name, note and a status chip Upcoming / Matched / Different / Not logged, overflow Edit plan / Cancel plan), "Add plan" button, "What was actually worn" list (read-only wear events with item names). Plan dialog: Look dropdown + Note. If no looks exist: dialog "Create a look first" with "Go to looks".
- **States:** loading, error "Couldn't load the calendar" + Retry; pull-to-refresh.
- **Design observations:** planned-vs-actual is a nice concept but only expressed through small dots and a chip; markers are two colours with no count. The plan/actual compare ("Matched" / "Different") would benefit from a clearer visual.

##### Lending — `/wardrobe/lending`
- **Layout:** app bar "Lending"; extended FAB "Record a borrowed item" (owners); two sections "Lent out" and "Borrowed". Lent cards: item name (tap opens item), "Lent to {contact}", due state ("Due {date}", "Due today", "Overdue since {date}"), "Condition before", "Deposit"; "Mark returned" button. Borrowed cards: description, "From {lender}", due date, return action.
- **Sheets/dialogs:** return sheet (Condition after dropdown with "Not recorded", Return notes), borrowing dialog (Description, Lender's name, Contact, Due back date picker, Notes), confirm "Mark as returned?".
- **States:** empty "Nothing lent or borrowed" with hint "To lend something, open the item and choose Lend out."; error "Couldn't load lending & borrowing".
- **Design observations:** lending out is started from item detail only, but borrowing is started here, which is asymmetric. Overdue is signalled with the danger colour on the due line, plus the text.

##### Reports — `/wardrobe/reports`
- **Layout:** app bar "Reports" with a scrollable `TabBar` of six verbs: Keep, Repair, Sell, Donate, Replace, Buy. Each tab: for owners a "Style profile" card (total tracked, "Top categories", "Top colors", "{n} items unworn in 30 days", "{n} items unworn in 90 days", "Recompute" button), a one-line verb description (e.g. "Items you haven't worn in months that still have resale value."), a coverage/info card with a warning icon when data is partial, then candidate cards (checkroom icon or cart icon for "gaps", name, reason sentence such as "Not worn in the last {days} days. You could get back about {price}.", chevron to the item).
- **States:** loading, error "Couldn't load this report" + Retry, empty "Nothing to show" / "No items currently match this report."; pull-to-refresh per tab.
- **Design observations:** read-only by design, so there is no "act on it" path (e.g. "Sell" tab cannot start a resale listing from the card). Six tabs is wide. Reasons are long sentences in small secondary text.

##### Trips & Packing — `/wardrobe/trips`, `/wardrobe/trips/new`, `/wardrobe/trips/:id`
- **List:** app bar "Trips & Packing"; extended FAB "Plan a Trip"; trip tiles with destination, dates/duration, "Laundry available" and counters "{packed} packed · {missing} missing · {returned} returned"; "Load more"; delete via confirmation "Delete this trip?" (owners). Empty: "No trips planned" / "Create a trip to pack items and plan outfits with packing advice.".
- **Detail:** app bar with trip name, "Check packing" action, overflow (Edit, Delete trip). Header card (destination, dates, "{n} days", laundry, activities, notes), progress card ("{done} of {total} packed", "{n} items marked missing"), "Packing advice" section (latest check run: "{n} packing tips found" with per-finding "Dismiss", or "Packing looks good! No warnings found."), "Pack list" with buttons "Add item" and "Add from Look" and rows with state (planned/packed/missing/returned) and a row menu offering only valid next states, plus "Remove from list". Items and looks are chosen via a searchable multi-select picker sheet ("Add N items").
- **Form:** Destination (hint "e.g. Paris"), Start date, End date (with computed duration and an end-before-start error), Luggage capacity, Laundry available switch, Activities as `FilterChip`s (Formal event, Business, Beach, Hiking, Sport), Notes.
- **States:** standard loading/error/empty; not found "Trip not found" with "Back to trips".
- **Design observations:** state-machine pack rows (planned/packed/missing/returned) are powerful but the row UI relies on a small menu; a checklist with checkboxes and swipe would be more natural. Weather for the destination is stored but not shown in the form.

##### Wishlist — `/wardrobe/wishlist`, `/wardrobe/wishlist/new`, `/wardrobe/wishlist/:id`
- **List:** app bar "Wishlist" with a "Show fulfilled items" toggle; extended FAB "Add to Wishlist"; tiles with product name, "{priority} priority" chip, target price, availability, "Buy by {date}" chip and a "Fulfilled" badge; delete confirmation "Remove from wishlist?". Empty: "Wishlist is empty" / "Add items you're eyeing to get purchase advice and price drop alerts.".
- **Detail:** app bar with Edit and overflow (Remove). Header card (product, "Target {price}", priority chip, "Open product page" link), detail rows (Desired size, Desired color, Fabric / Material note, Availability, Purchase deadline, Expected outfits, Reason to buy), "Purchase advice" (rule conflicts or "No rule conflicts found for this purchase."), "Price history" with a line chart (`WardrobeWishlistPriceChart`, flat/empty-safe, "The latest price is at or below your target." note), "Log price observation" dialog (observed price + date), and "Mark Fulfilled" button which opens "Which item did you buy?" picker to link the purchased wardrobe item; once done shows "Bought on {date}" and "View the item".
- **Form:** Product name, Product URL, Desired size, Desired color, Target price, Currency, Priority (choice chips), Availability (dropdown), Purchase deadline (date, clearable), Expected outfits ("How many outfits you could build with it."), Fabric / Material note, Reason to buy.
- **Design observations:** no product image anywhere even though a URL exists. The price chart sits at the bottom of a long detail page.

##### AI — `/wardrobe/ai`, `/wardrobe/ai/settings`, `/wardrobe/ai/audit`
- **AI hub (owner-only):** app bar "AI" with `TabBar` "Suggestions" / "Photo proposals" and actions for "AI settings" and "Audit log"; FAB to create a new suggestion. If the provider is not configured: empty state "AI isn't set up yet" with "Open AI settings". New suggestion sheet: Kind dropdown (Outfit idea, Wardrobe gap analysis, Resale listing copy, Packing list, Capsule wardrobe) + "Hint (optional)" then "Continue". A consent sheet ("Send to AI provider?" / "This will be sent to {provider}." with Send/Cancel, and the data categories listed, "Measurements are always withheld") appears before every submission. Suggestion cards show kind, status chip, "Requested {date}", "Waiting for the AI provider", details, and a decision bar Accept / Reject with Undo; proposal cards show proposed field changes with "{percent} confidence". Empty: "No suggestions yet" / "No photo proposals yet".
- **Settings (owner-only):** Provider base URL, Model, Request timeout (seconds), API key (configured / not), "Clear API key", switches "Provider enabled", "Suggestions enabled", "Photo proposals enabled"; "Test connection" with result card ("Connection ready" / "Connection failed: {code}", tappable model chips from the provider) and last-check status; Save.
- **Audit log:** read-only list "Suggestions" with timestamps, status chip and duration, and "Photo proposal batches" with "{accepted} of {total} accepted".
- **Design observations:** the screen is named "AI" without saying what it does; the "AI stylist" is really an inbox of asynchronous suggestions, not a chat. Status chips and enum labels are all localized. Settings is highly technical (base URL, timeout, dHash style jargon elsewhere) and may be better hidden behind an "Advanced" disclosure.

##### Import — `/wardrobe/import` (URL import, barcode, paste, spreadsheet)
- **Layout:** app bar "Import"; multi-step flow inside one screen. Step 1 source picker (cards with description): "Paste text", "Barcode", "Product link", "Spreadsheet" ("Import many items at once from a CSV file"); only the sources the server supports are listed (spreadsheet always). Step 2 input: paste text area; URL field ("https://…") with "Supported shops" action; barcode field "Barcode / EAN" with "Scan barcode" (opens a live camera scanner sheet). Step 3 preview with per-field `CheckboxListTile`s ("Uncheck anything you don't want. You can review the item before saving it."), image thumbnails for found photos, warnings like "Only a few fields were found on this page - check them carefully.", then "Add item" / "Discard". After apply, the item edit form opens. The spreadsheet flow instead goes: pick file (CSV/TSV, 10 MB, 5,000 rows) -> column mapping (each column dropdown to a wardrobe field or Skip; "First row is a header" switch) -> "Import items" -> result summary ("{n} items imported", skipped rows, per-row errors "Row {row}, column {column}") with "Import more" / "Done".
- **Supported shops sheet (shown only when the server reports the `site_rules` capability):** lists "Built-in" shops and "Your rules"; "Add shop" or "Customize" opens a dialog for Shop domain, Display name, and CSS selectors for Name, Brand, Price, Color, Description, Photos plus photo URL attribute.
- **States:** URL outcome messages ("This site blocked the request. Try pasting the details instead.", "Couldn't reach that page...", "That link isn't allowed."), network error, "No usable fields were found.", partial photo-copy failures.
- **Design observations:** the single screen hides a four-step, four-source wizard without a visible step indicator. The CSS-selector editor is a developer-grade feature and should clearly be an advanced path. Photo-copy happens client-side and can partially fail.

##### Shared links — `/wardrobe/shares` (owner-only) and the create sheet
- **Layout:** app bar "Shared links"; list of share cards: recipient label, status pill (Active / Expired / Revoked), "{n} items", "Created {date}", expiry text ("Never expires", "Expires {date}", "Expired {date}", "Revoked {date}"), copy-link icon, and overflow (Share link, Revoke). Revoke asks "Revoke this link?". Empty: "No shared links yet." / "To share, select items in your wardrobe and tap Share.".
- **Create sheet (from home multi-select "Share"):** title "Share N items"; "Who is this for?"; "Link expires" date picker (end-of-day semantics, removable); switches "Show date added" and "Show description"; explanatory text on what a link reveals; "Create link". Then "Link ready" step with Copy link, Share link and "Done".

##### Public shared wardrobe viewer — `/shared/wardrobe/:token` (no login)
- Reached by web link or `hoomi://wardrobe/shares/:token`. App bar "Shared wardrobe"; header "Shared with {label}" and "Available until {date}"; responsive grid of redacted item cards (photo via network image or placeholder, name); tap opens a detail sheet with a photo `PageView` and fields Category, Colors, Pattern, Materials, Size, Fit, Seasons, Occasions, Style, "Added {date}" (only those present). States: "This link is no longer available" / "It was revoked or has expired."; "Link not found"; "This share has no items."; error; pull-to-refresh. Every state keeps the app bar.
- **Design observations:** this is the only public, brand-facing page in the module and it uses the in-app chrome; it deserves a dedicated, more editorial design.
#### 3D Printing (`/3d-printing`)

**Purpose and structure.** A filament and resin spool inventory for 3D printing: spools (with remaining-weight gauges and QR labels), materials (filament/resin definitions), manufacturers, an external SpoolmanDB catalog, Klipper/Moonraker printers (live status), print jobs per spool, and storage locations shown as a kanban board. The dashboard (`/3d-printing`) is the hub, and its "Quick actions" grid links to everything else. The routes `printingInventory` and `printingLocations` are named `...Placeholder` in `manifest.yaml`, but the screen factory actually maps them to the real `PrintingInventoryScreen` and `PrintingLocationsScreen`, so there are no placeholder screens in practice. `printingPrintersCreate` is the printers list opened with the create sheet already showing; `printingPrinterEdit` renders the same detail screen as `printingPrinterDetail`. A related route outside the module, `/scan/printing`, is the QR scanner (below).

Common patterns: three view modes on list screens (list / grid / table) via `SegmentedButton`; search fields that expand in the app bar; bottom sheets for filter, sort, columns and forms; `AlertDialog`s for material/manufacturer/preset forms; shared `LoadingView` / `ErrorView` / `EmptyStateView`; pull-to-refresh. Spool colour swatches are derived from the material's first colour. The `PrintingWeightGauge` is a colour-coded progress bar with "{remaining}g of {initial}g" semantics.

##### Printing Dashboard — `/3d-printing`
- **Purpose:** overview of stock, analytics and shortcuts.
- **Layout (scrolling slivers):**
  - Overview card (`_DashboardOverviewCard`): description "Manage spool inventory, monitor material usage, and access printing tools from one place.", metric pills (inventory, low stock), and action buttons: Add spool, Scan spool, Batch create, and a "More actions" icon.
  - Optional inline banner "Some printing data could not be updated. Previously loaded information is still shown." with Retry.
  - "Quick actions" grid: Scan spool, Materials, Printers, Locations, "Spools / Bottles", Manufacturers, "Printing settings", "External catalog".
  - Analytics blocks (user-configurable, ordered and toggled in Printing settings): "Summary stats" (5 KPI cards: Total Spools, Active, Total Spend, Weight Used, Success Rate), "Consumption" chart, "Spend" chart, "By Material" donut, "Cost per gram by material", "Print time by material", "Print time by printer". Charts are drawn with fl_chart.
  - "Low Stock Alerts" list (spools below the configured threshold), then "Active Spools" with a "See all" link and spool cards (colour swatch, name, remaining grams, weight gauge, archived chip). Empty: "No spools yet" / "Add your first spool to start tracking filament usage." with an "Add spool" button.
  - Extended FAB "Add spool".
- **Interactions:** tap a spool opens its detail. Long-press enters multi-select: a selection `SliverAppBar` shows "{n} selected" with Archive, Unarchive, Delete; delete opens a confirmation sheet "Delete {count} spools? This cannot be undone." and results show "Archived N" / "Removed N of M" snackbars. Pull-to-refresh refreshes all. An auto-archived snackbar appears when a spool empties.
- **States:** initial loading "Loading spools..."; initial failure "Could not load printing data. Pull to refresh." + Retry; partial failure banner (stale data kept); refresh progress announced as "Refreshing dashboard data".
- **Design observations:** this is a very long scroll. The overview card, the quick-action grid and the more-actions menu overlap heavily (adding a spool is available as a card button, a FAB and a toolbar tooltip). Eight quick-action tiles mix daily tasks (Scan, Add) with set-up pages (Manufacturers, Settings, Catalog). The analytics order is user-configurable, which is powerful but means the layout varies per user and charts compete with the primary task (finding a spool). The "Printers" and "Locations" tiles lead to the biggest screens in the module.

##### Spools / Bottles (Inventory) — `/3d-printing/inventory`
- **Purpose:** the full spool and resin-bottle list with search, filter, sort and bulk actions.
- **Layout:** app bar "Spools / Bottles" (a selection variant shows close, "{n} selected", delete); collapsing header with search field ("Search spools, materials, notes…"), Filter (tune icon) and Sort (swap icon) buttons, a view toggle `SegmentedButton` (List / Grid / Table; grid is the default and the choice is remembered), "Showing {visible} of {total}", "Clear filters". The filter sheet has type chips (All, Spools, Bottles, Low stock). Table view has a "Columns" sheet (Material Name, Material Type, Remaining, Notes) and the chosen columns persist. The "Archived (n)" section is collapsible below active spools. FAB "Add spool".
- **Interactions:** tap opens detail, long-press starts selection (archive/unarchive/delete in bulk), pull-to-refresh.
- **States:** loading, error with Retry, empty "No spools yet" with "Add spool".
- **Design observations:** three view modes plus per-column persistence is considerable machinery for a list that is expected to hold tens of items. Archived items are tucked behind an expander with no count in the main header.

##### Spool create / edit — `/3d-printing/create`, `/3d-printing/:id/edit`
- **Fields (single scrolling form, sticky "Save Spool" button):** Material / Filament (opens a "Select Filament" picker sheet with colour swatches and search "Search filaments…"; required), Location (optional; "Pick a location" sheet with search and "Clear location"), Initial weight (g), Remaining weight (g) (hint "Leave empty for a new, full spool"; validated to not exceed initial), Price (optional), Purchased and Opened (date pickers), Notes (optional). Title "New Spool" / "Edit Spool".
- **Batch create (sheet from the dashboard):** "Batch create spools" with repeating rows (material, initial weight, price, notes; "Add row", "Remove row"; max 50 rows) and a "Create N spools" button.
- **Design observations:** the form does not show the selected material's colour or swatch large enough to confirm the choice; initial vs remaining weight is easy to confuse without a gauge preview.

##### Spool Detail — `/3d-printing/:id`
- **Layout:** app bar with "Weight history" and "Adjust weight" icon buttons and an overflow menu (Edit Spool, Spool label, Archive/Unarchive, Delete spool). Header section: colour swatch, material name, remaining grams and the `PrintingWeightGauge`, archived chip. Detail grid: Name, Total Weight (g), Price, Location (tappable, links to the host location), Purchase Date, Opened Date, "First used" / "Last used" ("Not yet used"). "Print Jobs" section header with an "Add Print Job" button, then job tiles (`PrintingJobTile`: name, status badge Completed / Failed / Cancelled / In Progress, and a weight ('120g') and duration ('45m') summary; overflow Edit job / Delete job), or "No jobs yet. Tap + to add.".
- **Sheets:** "Adjust Weight" sheet with three tabs, "By weight (used)", "By length", "From scale" (gross weight with tare and density helper text, conflict retry); job form sheet (Job name, Weight used (g) with "Spool remaining: {grams} g" helper, Duration (minutes), Status, Printer (optional), Notes; warns "Change job status?" because status changes adjust spool weight); "Spool label" sheet previews the PNG label with Save (file picker or share sheet) and Print (sends to the server's default printer).
- **States:** loading "Loading spool...", not found "Spool not found." with "Go back", error with Retry. Pull-to-refresh.
- **Design observations:** the key action (record usage) is an icon-only "Adjust weight" in the app bar; the three-tab adjust sheet is conceptually heavy (used weight vs length vs scale reading). The details grid is a plain label/value list with no grouping.

##### Weight History — `/3d-printing/:id/weight-history`
- App bar "Weight history"; paginated list, newest first. Each row shows the resulting weight ("{g} g"), a source icon and label (Print job with "Job {id}", Auto-tracked, Manual) and the change. "Load more" footer. Empty: "No weight changes yet for this spool." Plain list, with no chart even though the data is a natural time series.

##### Materials — `/3d-printing/materials`
- **Layout:** app bar "Materials" with expandable search ("Search materials..."), list/grid toggle, filter, a "Browse catalog" action, a "Manufacturers" action and an overflow menu (Browse catalog, Manufacturers, Add material); filter sheet with segmented Type (All / Filament / Resin), Material Type chips and Manufacturer chips; list rows or grid cards showing colour swatch(es), name, manufacturer, material type and spec chips; per-card Edit / Delete menu; FAB "Add material".
- **Form dialog (`PrintingFilamentFormDialog`):** segmented Filament / Resin; sections Basics (Material Name, Material Type with hint "e.g. PLA, PETG", Manufacturer, Density, "Import from catalog"), Color (up to 5 colours, colour name, multi-colour direction Coaxial / Longitudinal, Finish Matte / Glossy, Pattern Marble / Sparkle, Translucent, Glow, External ID), Filament settings (Diameter, print and bed temperature min/max) or Resin settings (Wavelength, Exposure, Bottom exposure, Viscosity), "Costs & details" (Price, Net weight, Empty spool weight, Article number, Notes), plus any custom fields defined in settings.
- **States:** loading, error, empty "No materials yet" / "Add filaments and resins to use when creating spools.", search-empty "No materials found". Delete is blocked with "This material is still used by spools. Delete or reassign them first."
- **Design observations:** the material form is the longest dialog in the module (an AlertDialog with five sections); a full-screen form would suit it better on a phone.

##### Manufacturers — `/3d-printing/manufacturers`
- App bar "Manufacturers" with search ("Search manufacturers...") and list/grid toggle; rows or grid cards with an avatar and name; tap edits; overflow Edit / Delete; FAB add; form is a small dialog. Delete is blocked when filaments reference it ("Cannot delete: filaments still reference this manufacturer."). Empty: "No manufacturers yet" / "Add your filament/printer manufacturers here. Spools can link back to them.".

##### External Catalog — `/3d-printing/catalog`
- **Purpose:** browse the cached public SpoolmanDB and import filaments as materials.
- **Layout:** collapsing app bar with search ("Search filaments or material"), a "Filter Catalog" sheet (Material, Manufacturer, Diameter), "Import JSON URL" action (preview a third-party JSON; a banner "Preview" with "Back to official catalog"), view toggle List / Grid / Table (table is a `DataTable` with checkboxes), active-filter `InputChip`s, multi-select with "Select all visible", "Selected: {n}", "Import selected" (cap shown as "Select up to {max} entries to import"), bottom pagination ("Previous page", "Page {page} of {totalPages}", "Next page"). Tapping an entry opens "Import filament" sheet ("From {manufacturer} · {material}", catalog preview, "Override defaults" fields, "Import filament", conflict handling: "{name} already exists in this group", stale or duplicate entry messages), and bulk import ends with a result dialog.
- **States:** disabled: "External catalog disabled" / "Browse SpoolmanDB and import candidate filaments after enabling this in Printing settings." with "Open Printing settings"; loading "Loading catalog…"; error; empty "No catalog entries yet"; filtered empty "No matches".
- **Design observations:** the densest screen in the module (three view modes, multi-select, bulk import, JSON preview, pagination). Import intent, "Import selected", competes with browsing.

##### Printers — `/3d-printing/printers`, `/3d-printing/printers/create`, `/3d-printing/printers/:id`
- **List:** app bar "Printers" with an add action; rows with name, live status chip (polled every 10 s) and an inline "Enable monitoring" `Switch`; tap opens detail. Empty: "No printers yet" / "Add a Klipper/Moonraker printer to start tracking jobs.".
- **Detail:** app bar with Edit, "Test connection" and overflow Delete. Sections: Connection (Moonraker URL, API key "Stored" / "Not set"), "Active spool" (tappable link to the spool, or "No active spool"), Monitoring switch, "Auto-tracked jobs" list, Actions (Test connection button with result "Connected successfully ({version})" / "Test failed"). Delete says "This stops the monitoring goroutine." (developer jargon in user-facing copy).
- **Form sheet:** Name, Moonraker URL, three-state API key picker (Keep existing / Set new key / Clear), Enable monitoring, active spool picker ("Choose spool", "Unassign spool"), inline Test connection (rejects loopback/link-local addresses), and, in edit mode, a banner "Editing will restart the WebSocket connection.".
- **Design observations:** a niche, technical feature (Klipper hosting) presented in the same visual language as consumer inventory. Live status relies on a chip only.

##### Locations (kanban) — `/3d-printing/locations`
- **Layout:** header with search ("Search by location or material name"), Filter button with count ("{n} filters applied"), List View / Kanban View toggle, refresh; a partial-error banner ("Some location data may be outdated…"); then one section per location, each with colour/icon header, item count ("{n} items"), reorder handle and "Customize {name}" button; items are movable cards (Filament Spool / Resin Bottle, name, "{percent}% Remaining", "Low stock" badge). Cards can be dragged to another location (kanban) or moved via "Move item" -> "Move to {name}" (accessible alternative). Locations can be reordered (reorderable list). The "Edit Location" dialog picks a colour from a swatch palette and an icon from an icon palette with "Reset".
- **States:** loading, error "Hoomi could not load locations…" with "Reload Locations", empty "No printing locations yet" ("Locations will appear here after they are created or synchronized."), no-results.
- **Design observations:** the most interactive screen (drag and drop between columns, reorder, customise), but it has no "add location" action: locations come from the shared host Locations module. The kanban semantics on a phone-width screen will rely on vertical sections rather than true columns.

##### Label Presets — `/3d-printing/label-presets`
- App bar "Label presets"; extended FAB "New preset"; list rows (name with a summary subtitle; tap edits; overflow Delete); form dialog with Name, Paper size (A4, Letter, 62 mm, Custom -> width/height mm), Columns, Rows, Copies per item, four margins, Template (<= 50 chars) and "QR display mode" (URL, Web scheme, Both, None). Delete warns "removed for everyone in this group". Empty: "No presets yet — create one to get started.".
- **Design observations:** 15 fields in a dialog with no label-layout preview; a sheet preview would help.

##### Printing Settings — `/3d-printing/settings`
- App bar "Printing settings" with four tabs (mobile `TabBar`; a side navigation rail on desktop): "Module settings", "Dashboard widgets", "Custom Fields", "Backup & Restore".
  - Module settings: "Stock management" (low-stock threshold slider, "Auto-archive empty spools" switch), "Analytics & history" (Analytics window and History retention in months, 1-120), "Integrations" ("External catalog synchronization" switch with an opt-in dialog "Enable external catalog?" / "Enable and sync"), "Quick links" (Label presets). An "You have unsaved changes" banner and "Save"; leaving asks "Discard unsaved changes?".
  - Dashboard widgets: reorderable list (drag handles) with visibility switches for Summary stats, Monthly consumption, Quarterly spend, Spools by material, Cost per gram by material, Print time by material, Print time by printer; hint "Drag items to reorder. Toggle visibility with the switch.".
  - Custom Fields: entity chips, list of field definitions with type badges and "{n} choices"; "Add field"; edit/delete menu; form dialog.
  - Backup & Restore: Export card ("Export backup") and Import card (file picker, 25 MB cap, preview counts for Filaments, Spools, Print jobs, Manufacturers, Extra fields, "Settings included", confirmation "Import this backup?", result "Approximately {imported} items merged").
- **Design observations:** a settings hub that doubles as a power-user admin area (custom fields, backup, widget layout); the unsaved-banner pattern differs from the instant-apply switches elsewhere in the app.

##### Scan spool QR — `/scan/printing` (screen lives in `features/scanner`)
- Full-screen camera view (`MobileScanner`) with title "Scan spool QR", instruction "Point your camera at a Hoomi spool label", a close button, and a manual fallback "Or paste a spool link" with "Look up spool". Invalid code: "This code doesn't point to a Hoomi spool". A valid code pushes the spool detail route.
#### Utilities (`/utilities`)

**Purpose and structure.** Tracks household utility meters (Electricity, Gas, Water, Heating, Heat, Solar, Other), their readings, supply contracts (rates, allowances, standing charges), attached devices, manual payments, prepayment adjustments and consumption/cost statistics. `/utilities` is the dashboard (the list of meters). Everything else is scoped to one meter: detail (`/utilities/meters/:id`) is the hub and links to full-screen sub-lists for contracts, readings, devices and stats. All `/utilities/*` screens are real; there are no placeholders. A compact `UtilitiesDashboardWidget` is also embedded in the app's main Dashboard (meter name, "Consumed", "Cost", "Prepay balance" chips; tap opens the meter).

Common patterns: type icon + colour per meter type; `HoomiFoldAwarePane` / `HoomiOneUiResponsiveContent` max-width wrappers (content is centred and width-capped on tablets/foldables); bottom sheets for add/edit of readings and meters; destructive confirmations are sheets with "Keep ..." / "Delete ..." buttons; `FloatingActionButton` for the primary add action; `LoadingView` / `ErrorView` (Retry) / `EmptyStateView`; pull-to-refresh.

##### Utilities Dashboard — `/utilities`
- **Purpose:** browse all meters at a glance.
- **Layout:** app bar "Utilities" (the bar is omitted when the screen is embedded) and the subtitle "Monitor usage, costs, and connected meters."; search field "Search meters"; type filter `FilterChip`s ("Filter by type": one per meter type); a "Columns" `ActionChip` (visible for the table view); sort button ("Sort Utilities" sheet) and a List / Grid / Table view switch. Meter cards (`UtilitiesMeterCard`): type icon in the type colour (or a custom icon/emoji and colour), meter name, "{type}", unit, consumed amount ("{value} {unit}"), "Cost {value}", "Balance {value}" and a balance status chip (On track, Low, Shortfall, "—"). Cards load their own stats asynchronously ("Loading stats…" skeletons). FAB "Add meter".
- **Interactions:** tap a card opens meter detail. Pull-to-refresh. Table view has user-selectable columns ("Columns" sheet).
- **States:** skeleton cards while loading; error "Could not load utilities. Pull to refresh." + Retry; empty "No meters yet" / "Add a meter to start tracking your electricity, gas, water, and heating usage." with "Add Meter"; no matches "No matching meters" / "Try clearing filters or adjusting your search.".
- **Design observations:** a meter's key numbers (consumed, cost, balance) are tiny repeated strings on every card with no trend or sparkline, so cards are hard to compare at a glance. Search plus type filter plus sort plus three view modes is a lot of toolbar for what is typically a handful of meters. Balance status relies on a small chip and colour.

##### Meter Create / Edit — `/utilities/meters/create`, `/utilities/meters/:id/edit`
- **Layout:** app bar "Add Meter" / "Edit Meter" (edit has a delete icon); sectioned form: "Basic Details" (Name hint "e.g. Kitchen electricity", Type as chip row, Unit hint "e.g. kWh, m³, L"), "Identification" (Meter number, optional), "Customization" ("Icon Override" via an icon/emoji picker sheet, colour via "Pick a Color" sheet, Notes). Bottom bar: "Add Meter" / "Save Changes" and "Create and add another".
- **Onboarding step:** after creating a meter the screen switches to "Meter created" / "Add a first reading or contract to continue setup." with buttons "Add first reading", "Add first contract" and "Skip for now" (these deep-link to the detail with `?openReading=1` / `?openContract=1`).
- **Edit sheet:** the detail screen's pencil icon opens a bottom sheet version of the same fields (name, type, unit, number, icon, colour, notes).
- **Design observations:** the onboarding follow-up is a good pattern but is only shown on create; contracts, which determine whether costs show at all, are otherwise discoverable only deep in the detail screen.

##### Meter Detail — `/utilities/meters/:id`
- **Purpose:** hub for one meter.
- **Layout:** app bar with the meter name plus Edit and Delete (red) icons; extended FAB "Add reading". Body is a centred, width-capped stack: `MeterDetailMeterHeader` (type icon, name, "{type} · {unit}"); "Stats" (grid of stat tiles: Consumed, MTD cost, Prepaid-to-date, Prepayment balance, Projected settlement, with an anomaly badge) and a "vs prior period" strip of delta chips ("Consumption vs prior", "Cost vs prior"); "Usage" section with a line chart and a link to the full Stats screen; "Devices" (short list, link to manage); "Contracts" ("Add Contract" and "Manage contracts"); "Readings" (recent rows with source and mode, per-row edit and delete icons, "Load more", "Download CSV" and "Import CSV"); "Prepayment adjustments" (inline add form: Amount, Date, Note; edit/delete rows); "Manual payments" (inline add; each row has a "Log as expense" action that hands the payment to the Expenses module; total). Notice when no contract is attached: "No contract selected — adjustments and payments are unavailable until you attach a contract."
- **Sheets/dialogs:** Add reading sheet; edit-reading sheet (Value, Date & time, Notes); delete confirmations ("Delete this reading?", "Remove this payment?", "Remove this adjustment?", "Delete {name}?" for the meter, which cascades to readings, contracts, devices and prepayments); CSV import sheet.
- **States:** loading, error with Retry; each section has its own inline loading/error/empty copy (e.g. "No readings recorded yet for this meter.", "No contracts attached to this meter.", "No devices yet — devices will appear once added.").
- **Design observations:** nine stacked sections in one scroll with three separate inline forms (reading sheet, payment inline-add, prepayment inline-add) using different patterns; payments and prepayments look similar and are easily confused. The usage chart is in the middle, below five stat tiles; the most common action (add reading) is the FAB.

##### Add Reading sheet (with ML Kit photo OCR)
- Bottom sheet "Add reading": Mode `SegmentedButton` (Cumulative / Delta); Value field (hint "0.00") with a camera suffix icon "Scan meter with camera"; Date & time picker; Source dropdown (Manual, API, HomeAssistant, Import); Notes (optional); "Save reading".
- **Photo OCR flow:** tapping the camera icon opens the system camera (`ImagePicker`, max 2048 px); the photo is run through on-device Google ML Kit text recognition, the number printed largest on the meter face is chosen, and the Value field is pre-filled so the user can confirm or correct it. No in-app viewfinder, crop or guide overlay is drawn. If nothing is found the snackbar says "No number found in the photo. Type the value instead.". A spinner replaces the camera icon while scanning. The scan icon is hidden on platforms where ML Kit is unavailable (it is Android/iOS only).
- **Design observations:** because the camera is the stock system camera, the user has no framing guide and no way to see what number was detected beyond the pre-filled field; tall serial numbers can be mistaken for the reading (the code notes this as a known risk). The camera affordance is a small suffix icon inside a text field and is easy to miss.

##### Readings History — `/utilities/meters/:id/readings`
- App bar "Readings" with an overflow "Export CSV"; FAB "Add reading"; paginated list of reading rows (value + unit, date and time, a type badge Cumulative/Delta, source, note), "Load more". Empty: "No readings yet" / "Record your first reading to start tracking consumption for this meter.". CSV import sheet (from the detail screen): "Import CSV readings" with a paste box ("Paste CSV with header row: readingAt,value,readingType,source,deviceId,note"), "Download template", header validation ("Header looks good"), preview table of the first 10 rows, "Import", then a result block (rows imported, failed rows, Errors list).
- **Design observations:** CSV import by pasting text into a field is developer-oriented; there is no file picker.

##### Contracts List — `/utilities/meters/:id/contracts`
- App bar "Contracts"; search "Search by provider or number..."; FAB "Add Contract"; contract cards show provider, billing model, billing period, active/inactive badge ("Active" / "Inactive") and summary rows (Base price, Overage rate, Unit rate, Standing charge as applicable) with tag pills; swipe end-to-start (`Dismissible`) to delete, confirmed by a sheet "Delete contract?" / "Keep contract". Tap opens the edit form. Empty: "No contracts yet" / "Add a contract to track rates, allowances, and standing charges for this meter.".

##### Contract Create / Edit — `/utilities/meters/:id/contracts/create`, `.../:cid/edit`
- **Layout:** app bar "Add Contract" / "Edit Contract"; sectioned cards with sticky submit bar. "Basic Information" (Provider, Contract number); billing model as three radio cards (Allowance: "Fixed allowance with overage above the included units.", Flat rate: "Single flat price for the whole period.", Per unit: "Charge per unit consumed."); currency picker; "Billing & Dates" (Billing period, Period start, Valid from, Valid until, Auto-renew switch); "Rates & Allowances" (Base price, Included units, Overage rate, Unit rate, Standing charge with its cycle, prepayment amount and cycle, an allowance-warning threshold slider, notes). Each field has a "?" help dialog with an example (e.g. Provider, Valid until).
- **Validation:** date overlap with another contract is reported ("These dates overlap another contract on this meter...").
- **Design observations:** fields change meaning by billing model, but all sections are always visible, so users see inputs that do not apply to their model; a progressive form keyed on the chosen model would be simpler. Help is hidden behind per-field icons.

##### Devices — `/utilities/meters/:id/devices`
- App bar "Devices"; FAB "Add device"; list rows with the device name; swipe to delete (confirmed by "Delete device?" sheet); tap to rename (dialog: Name hint "e.g. Fridge", "External ID" hint "Optional HomeAssistant entity id or similar", Active switch). Empty: "No devices yet" / "Add devices attached to this meter to track their power draw.".

##### Stats — `/utilities/meters/:id/stats`
- **Layout:** app bar "Stats" with a "Chart Settings" (tune) action; period tabs "1D, 7D, 1M, 3M, 1Y, Year, Max, Custom" (custom opens a date-range dialog, validated "From must be before To and not in the future"); stat tiles (Total usage, Average per bucket, Peak usage "Peak: {value} on {date}"); a line chart card (optionally with a prior-period overlay and a cost series), "Consumption vs prior" and "Cost vs prior" delta chips; "Device breakdown" rows; "Anomalies" list ("{n} anomalies", each with a ± sigma value).
- **Chart Settings sheet:** Granularity (Auto, Day, Week, Month, Quarter, Year), switches "Compare to prior period", "Cumulative Chart", "Show cost", each with a plain-language instruction line.
- **States:** loading, "Could not load meter stats." + Retry, "No readings in this period", "No device breakdown available", "No anomalies detected in this period".
- **Design observations:** analytics-grade controls (granularity, cumulative, sigma anomalies) are exposed to a household audience in statistical vocabulary; the "σ" anomaly values will mean little to most users.
#### Subscription Tracker (`/subscription-tracker`)

**Purpose and structure.** Tracks recurring paid services (streaming, software, insurance...) with billing cycles, renewals, spend analytics and monthly budgets. `/subscription-tracker` is the dashboard (the shell draws its app bar with the menu button, so the screen has none of its own). Quick actions lead to the full list (`/all`), expenses analytics (`/expenses`), budgets (`/budgets`) and CSV import (`/import`); `/create`, `/:id` (detail) and `/:id/edit` complete the set. `/subscription-tracker/calendar` and the legacy `/subscriptions`, `/subscriptions/all`, `/subscriptions/expenses` routes only redirect (calendar redirects to the dashboard; the calendar screen code exists but is not wired). Dashboard, list, create and expenses are wrapped in an `OfflineGuard` (the module needs a connection). Mutating actions (create/edit/delete, pause, cancel, budgets, import, documents) are for the household owner only: others see "Only the household owner can change subscriptions.". Money is always formatted in each subscription's own currency, and totals are grouped by currency (no cross-currency conversion).

Common patterns: `SubscriptionCard` rows and `SubscriptionGridCard` tiles (name, amount in its currency, `BillingCycleBadge` Weekly/Monthly/Quarterly/Yearly/Custom, category badge, status pill, "Next: {date}"); `SubscriptionStatusPill` for paused/cancelled; fl_chart bar chart for monthly history; progress-bar style category breakdown; layouts adapt to width (wide >= 900 px puts sections side by side) and to large text sizes (stat grid 4 -> 2 -> 1 columns); pull-to-refresh (adaptive indicator).

##### Dashboard — `/subscription-tracker`
- **Layout (top to bottom):** optional inline banner "Could not load subscriptions. Pull to refresh." when only part of the data failed; KPI grid (`SubscriptionTrackerStatsGrid`: "Monthly Total", "Yearly Total" in the primary currency, "Active", "Renewing soon" "Next 7 days", with "+N more currencies" overflow note); when several currencies exist a "Monthly totals by currency" chip group; "Quick actions" tile grid ("All subscriptions", "Expenses", "Budgets", "Import CSV"); then the content area with two cards: "Upcoming Renewals" ("Next 7 days"; up to a few `SubscriptionCard`s and a "View all" button; empty "No renewals coming up") and "Spend by Category" ("/ month", labelled progress bars per category and currency, largest first). Extended FAB "Add subscription" on wide screens (plain `+` FAB on narrow).
- **A home-screen widget (`SubscriptionTrackerWidget`)** shows the monthly total, "Annual projection:", "Next:" payment and a trend chip, wrapped in the subscription guard.
- **States:** skeleton blocks while loading; error with "Refresh" action; first-run empty state "No subscriptions yet" with the body "Add the services you pay for regularly, like streaming, software or insurance, to see your...", and two buttons "Add subscription" / "Import CSV"; the FAB is hidden in first-run.
- **Design observations:** the Quick actions tiles sit between the KPIs and the actual content, so the first thing under the numbers is navigation rather than "what's renewing". "Budgets" and "Import CSV" are given the same prominence as "All subscriptions". Totals use a primary currency only: users with mixed currencies need to read the chip group.

##### All Subscriptions — `/subscription-tracker/all`
- **Layout:** app bar "All Subscriptions" with Import (upload icon) and Expenses (chart icon) actions; search field "Search subscriptions..."; filter button (Status: All / Active / Paused / Cancelled; Category; plus a "Custom date range"), sort button ("Sort by" sheet), view toggle (List / Grid / Table), table "Columns" `ActionChip`; result count ("{n} subscriptions"); FAB "Add subscription". View mode, table columns and sort persist between launches. The table view scrolls horizontally with minimum column widths.
- **States:** loading, error "Could not load subscriptions. Try again." + Retry, empty "No subscriptions yet" / "Add your first subscription to get started.", no matches "No subscriptions found" / "Try adjusting your search or filters." with "Clear filters".
- **Design observations:** the same list-grid-table-columns toolbar pattern is repeated in the Utilities and Printing modules, which is consistent, but it carries a lot of chrome for what is normally a short list.

##### Add / Edit Subscription — `/subscription-tracker/create`, `/subscription-tracker/:id/edit`
- **Layout:** app bar "Add Subscription" / "Edit Subscription"; two cards and a sticky "Save Subscription" bottom bar.
  - "Essentials" ("What it is, what it costs and when it renews."): Subscription name (hint "e.g. Netflix"), Amount, Currency, Billing Cycle (Weekly / Monthly / Quarterly / Yearly / Custom, with "Repeats every (days)" for custom), Next Billing Date, Category.
  - "More details" ("Optional: provider, website, start date, payment, contract and notes."): Provider, Website URL, Start date, Cancel By (clearable date), Auto Renew switch ("Renews automatically at the end of each cycle"), Payment Method (hint "e.g. Visa ending 4242, PayPal"), Contract Duration (No fixed contract / 2 Years / 3 Years), Notes.
- **Interactions:** leaving with unsaved changes asks "Discard changes?" (Keep editing / Discard). Validation messages: "Enter an amount greater than 0, e.g. 9.99", "The next billing date can't be before the start date". Create success pushes the detail screen. Edit sends only the fields shown (tags/icon/visibility are untouched).
- **States:** edit loading "Loading subscription...", not found "Subscription not found", error + Retry.
- **Design observations:** the Essentials / More details split is good progressive disclosure. Category is a dropdown, and the form has no icon/logo or colour picker, so cards cannot carry a service's brand identity.

##### Subscription Detail — `/subscription-tracker/:id`
- **Layout:** app bar with the subscription name, Edit icon and overflow menu (Open website, Documents, Log as expense, Delete Subscription). Scrolling body: header card (name, provider, status pill, `PaymentHealthPill`: Healthy / No payment method, renewal forecast "Renews in {n} days" and "{amount} / month"), quick stats tiles, "Details" card (Next Billing Date, Billing Cycle, Category, Auto Renew Yes/No, Started Date, Payment Method, Contract Duration, Cancel By, Notes, "Paused until {date}" when paused), and an "Insights" card (Payment Health, "Price History" list of past prices with cycle and currency, "Activity" timeline: Added, Updated, Paused, Resumed, Cancelled, Reactivated, Reminder sent, "No activity yet.", a documents summary tile "{n} documents" and a cancel-reminder banner, plus tag chips). On wide screens the details and insights sit side by side. Owners get a sticky bottom lifecycle bar with "Pause Subscription" / "Resume Subscription" and "Cancel Subscription" / "Reactivate Subscription".
- **Sheets/dialogs:** pause sheet ("Pause Subscription", "Pausing stops billing reminders.", "Pause until a date" toggle, "Resume on" date picker); cancel confirmation ("Cancel "{name}"?" / "This marks the subscription as cancelled. You can reactivate it later."); delete confirmation; Documents sheet ("Add Document": Title, Type Invoice / Contract / Receipt / Document, URL "Link to the file, e.g. in your cloud storage", Notes; list rows open the link externally; delete with confirmation); "Log as expense" hands the subscription to the Expenses module.
- **States:** loading, not found ("It may have been deleted on another device." with "Back to subscriptions"), error + Retry; all keep a plain "Subscription Details" app bar.
- **Design observations:** documents are stored as external links, not uploaded files. Pause/Cancel are prominent bottom-bar actions, so a destructive-adjacent action (Cancel) sits next to the harmless one (Pause) at equal weight. The "Insights" card mixes several unrelated data types (health, price history, activity, documents).

##### Expenses — `/subscription-tracker/expenses`
- **Layout:** app bar "Expenses" with a filter (tune) icon (category filter sheet, local to this screen) and an export menu (Export CSV, Export JSON); summary cards ("Monthly Total", "Yearly Total"); period `ChoiceChip`s ("6 Months", "1 Year", "2 Years"); "Monthly History" bar chart (fl_chart, localized month labels thinned when narrow) with the note "Amounts in {currency}. Other currencies aren't included."; "Subscriptions" list of per-subscription expense cards (amount shown "/mo").
- **States:** loading "Loading expenses...", error + Retry, empty "No expense data yet" / "Add active subscriptions to see your spending history.", per-section "Couldn't load this section".
- **Design observations:** the chart covers only the primary currency, which is stated only in a small note. Export is a hidden icon menu.

##### Budgets — `/subscription-tracker/budgets`
- **Layout:** app bar "Budgets" with a "Clear all budgets" (sweep) icon; extended FAB "Add Budget"; list of budget cards, one per currency: "{spent} spent of {limit}", a progress bar, "{percent} used", an exceeded state "Budget exceeded", tap to "Edit {currency} budget"; a footnote "Not counted (no budget): {currencies}" for currencies without a limit. Edit/add sheet: Currency, "Monthly limit", Save, "Remove budget" (confirms "Remove the {currency} budget?"). Clear-all confirms "Clear all budgets?" / "Every monthly limit will be removed. Subscriptions are not affected.".
- **States:** empty "No budgets yet" / "Set a monthly limit for each currency you use."; error "Budgets could not be loaded. Try again."; read-only users see "Only the household owner can change subscriptions.".
- **Design observations:** budgets are keyed by currency, and the dashboard does not surface budget progress (it appears only on this screen).

##### Import CSV — `/subscription-tracker/import`
- **Layout:** app bar "Import CSV"; step 1 description "Choose a CSV file up to 5 MB, review every detected column, then import." with "Pick CSV file"; step 2 column mapping list ("Maps to" dropdown per detected column to Name, Amount, Currency, Billing Cycle, Category, Provider, Start date, Next Billing Date, Notes or "Not mapped"), required fields marked "*", a "{n} rows detected" preview with per-row problems ("Row {row}: amount is not a positive number", "date is not valid (use YYYY-MM-DD)"), a note on defaults (missing category becomes Other, missing start date becomes today), "{n} rows will be skipped", truncation notice "Only the first {shown} of {total} rows can be imported at once.", "Choose another file"; sticky bottom button "Import N subscriptions". Result: "{n} subscriptions imported", "Rows that failed" list, "View subscriptions".
- **States:** "File exceeds 5 MB", preview/commit errors, platform without file path.
- **Design observations:** a solid guided importer; validation feedback is a list of text rows ("Row {row}: ...").

