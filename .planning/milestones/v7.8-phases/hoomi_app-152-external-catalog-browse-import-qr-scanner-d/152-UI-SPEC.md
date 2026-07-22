---
phase: 152
slug: external-catalog-browse-import-qr-scanner-d
status: approved
shadcn_initialized: false
preset: none
created: 2026-07-21
---

# Phase 152 — UI Design Contract

> Visual and interaction contract for the External Catalog Browse/Import screen
> and the Printing QR Scanner screen. Generated for v7.8 Phase D (backend phase 22,
> original surface — sync / bulk-import / JSON-URL preview are Phase 155;
> durable WS events + QR rendering modes are Phase 154).

---

## Design System

| Property | Value |
|----------|-------|
| Tool | none (Flutter, Hoomi in-app design system) |
| Preset | Hoomi v2 (no new component primitives required) |
| Component library | Hoomi widgets (`HoomiCard`, `EmptyStateView`, `LoadingView`, `ErrorView`, `HoomiColorPickerField`, `ScanOverlay`, `ScanNotFoundSheet`, `DesktopScannerFallback`, `TorchButton`, `CameraPermissionView`) |
| Icon library | Material Icons (existing convention) |
| Font | App theme default (no new font work) |

Notes:
- No new design tokens are introduced. Phase 152 reuses the established
  Hoomi palette (`accent`/`accentSoft`/`accentInk`, `surface`/`surfaceAlt`,
  `ink`/`inkSoft`/`inkMuted`, `success`/`warning`/`danger`/`info`) and the
  `HoomiSpacing` scale.
- The catalog list cards and import sheet follow the same shapes as
  `PrintingFilamentCard` and `ScanNotFoundSheet` respectively — no bespoke
  card component is introduced.

---

## Spacing Scale

Reused from `HoomiSpacing` — all multiples of 4 (no changes):

| Token | Value | Usage |
|-------|-------|-------|
| xs | 4px | Inline gaps, swatch-to-label spacing |
| sm | 8px | Card internal padding (tight), icon-button margin |
| md | 16px | Default list row padding, sheet gutter |
| lg | 24px | Section padding, dialog/sheet content padding |
| xl | 32px | Screen horizontal padding (expanded), between result cards |
| 2xl | 48px | Major section breaks |
| 3xl | 64px | Empty-state vertical centering top/bottom |

Density (via `HoomiDensity` extension) drives row padding, gap, and list-item
height for the catalog list — same compact / comfortable / cozy values already
used by `PrintingFilamentsController`'s list.

Exceptions: none. Scanner overlay's scan window (280/320 px) and dark scrim
(`Color(0xAA000000)`) are unchanged from the existing scanner, see
`ScanOverlay`.

---

## Typography

Reused from the Flutter `ThemeData` (no overrides). The phase locks exactly two
font weights — `400` (regular) and `600` (semibold) — across every text style
in the catalog, import sheet, scanner, and settings toggle surface. No `500`
or `700` is permitted on text in this phase; any inherited default that weighs
`500`/`700` is resolved to `400` (regular) or `600` (emphasis) at the call
site.

| Role | Size | Weight | Line Height |
|------|------|--------|-------------|
| Body | 14 px | 400 | 1.35 |
| Label | 13 px | 600 (badges, button labels, density value) | 1.2 |
| Heading | 18–22 px | 600 | 1.25 |
| Display | 28 px (empty-state title) | 600 | 1.2 |

Specific uses:
- Catalog row title — `theme.textTheme.titleLarge`, weight clamped to 600 (matches `PrintingFilamentCard`).
- Catalog row meta (manufacturer · material) — 13 px `colors.inkMuted`, weight 400 (matches existing card).
- Catalog row density value — `titleSmall.copyWith(color: colors.accent, fontWeight: FontWeight.w600)` (matches settings threshold readout).
- Import-sheet preview label/value pair — `labelLarge` / `bodyMedium`.
- QR scanner bottom instruction — `bodyLarge.copyWith(color: Colors.white70)` (existing).
- QR scanner manual-entry input — `TextStyle(color: Colors.white)` on dark scrim
  (`Color(0x88000000)`), matches existing scanner.

---

## Color

Reused from `HoomiColors` (light + dark resolved from accent palette — no new
colors):

| Role | Value | Usage |
|------|-------|-------|
| Dominant (60%) | `bg` / `surface` | Catalog screen background, import-sheet surface |
| Secondary (30%) | `surfaceAlt` / `bgRaised` | Catalog rows (HoomiCard), error/info container backgrounds |
| Accent (10%) | `accent` / `accentSoft` / `accentInk` / `accentDeep` | Import CTA, accent text (density %), scan-window border, active page pill |
| Destructive | `danger` | Duplicate-import 422 banner text + icon |
| Warning | `warning` | Stale catalog 404 banner text + icon |
| Success | `success` | Import-success snackbar action color (default snackbar accent) |
| Info | `info` | External-catalog setting help icon, invalid-code scanner message |

Accent reserved for:
- Import CTA (`FilledButton` with `accentInk` foreground, `accent` background)
- Density percentage readout in catalog rows
- Scan-window overlay stroke (`ScanOverlay` already binds `accentColor`)
- Active page pill in the catalog pagination footer
- Toggle thumb + track on the `externalCatalogEnabled` `SwitchListTile`

Everything else uses `ink` / `inkSoft` / `inkMuted` and `surface` / `surfaceAlt`.
No new accent gradients, glows, or shadows are added.

---

## Copywriting Contract

Reused verbatim from `AppLocalizations` keys added in D-18. Snackbar/inline
copy for catalog + scanner:

| Element | Copy |
|---------|------|
| Catalog screen title | "External catalog" |
| Catalog search hint | "Search filaments or material" |
| Catalog search clear (a11y) | "Clear search" |
| Catalog empty (initial load) | Heading: "No catalog entries yet"; Body: "The cached external catalog is empty. Pull to refresh, then check back." |
| Catalog empty (filter) | Heading: "No matches"; Body: "{q} returned no catalog entries." |
| Catalog loading | "Loading catalog…" |
| Catalog error | "Couldn't load catalog. Pull to refresh or retry." |
| Catalog refresh (a11y) | "Refresh catalog" |
| Catalog pagination previous | "Previous page" |
| Catalog pagination next | "Next page" |
| Catalog page indicator | "Page {page} of {totalPages}" |
| Catalog import-from-form button | "Import from catalog" |
| Catalog materials AppBar action (a11y) | "Browse catalog" |
| Catalog FAB (when listing) | (none — catalog browsing is entry-point driven, not FAB) |
| Import sheet title | "Import filament" |
| Import sheet subtitle | "From {manufacturerName} · {material}" |
| Import sheet preview label | "Catalog preview" |
| Import sheet override section header | "Override defaults" |
| Import sheet override helper | "Leave fields empty to keep catalog values" |
| Import sheet color-override helper | "Replace the catalog color — leave empty to keep it" |
| Import sheet primary CTA | "Import filament" |
| Import sheet submitting CTA | "Importing filament…" |
| Import success snackbar | "Imported {name}" |
| Import duplicate 422 inline (problem) | "This catalog entry is already linked to a filament" |
| Import duplicate 422 inline (solution path) | "Open the existing material or choose another catalog entry." |
| Import duplicate 422 inline CTA | "View existing material" |
| Import stale 404 inline (problem) | "This catalog entry is no longer available" |
| Import stale 404 inline (solution path) | "Refresh the catalog and pick the entry again before importing." |
| Import stale 404 CTA | "Refresh catalog" |
| Import sheet cancel | "Discard import" |
| Settings: external-catalog toggle label | "External catalog synchronization" |
| Settings: external-catalog help | "When on, the backend may refresh the cached catalog. Browsing and importing still work when off." |
| Settings: saved snackbar | "Settings saved" |
| Scanner screen title | "Scan spool QR" |
| Scanner instruction | "Point your camera at a Hoomi spool label" |
| Scanner close (a11y) | "Close scanner" |
| Scanner manual entry hint | "Or paste a spool link" |
| Scanner manual entry submit | "Look up spool" |
| Scanner invalid code (unknown scheme / non-UUID) | "This code doesn't point to a Hoomi spool" |
| Scanner invalid code CTA | "Scan another spool" |
| Scanner desktop fallback title | "Manual spool lookup" |
| Scanner desktop fallback helper | "Paste a Hoomi spool QR payload — `WEB+HOOMI:S-{id}` or a /printing/spools/{id} URL" |

Error-state copy follows the existing `printingSettingsError` / `printingMaterialsErrorState`
pattern: "Problem + solution path" — never bare exception text.

Destructive confirmation: none in Phase 152. Import is non-destructive (creates
a new filament; existing materials are never overwritten, see D-09).

---

## UI Considerations

> State-rooted UI-state coverage. Empty/error/loading/populated/partial/overflow/zero-one-many/long-text.

Applicable state considerations resolved: 23 covered, 1 backstop, 0 unresolved.

| Category | Element(s) | Status | Resolution / Reason |
|----------|------------|--------|---------------------|
| empty (initial) | catalog list | ✅ covered | Initial-load empty renders documented "No catalog entries yet" copy + pull-to-refresh affordance |
| empty (filter) | catalog list | ✅ covered | Query returning 0 results renders documented "No matches" copy including the active query |
| loading | catalog list | ✅ covered | First-load renders `LoadingView`; refresh shows `RefreshIndicator` progress on the list, not a blocking spinner |
| error | catalog list | ✅ covered | Empty failure uses `ErrorView` with retry; populated failure keeps rows and exposes refresh |
| populated | catalog list | ✅ covered | Rows use the documented HoomiCard layout with density, pagination, and row tap action |
| partial | catalog list | ✅ covered | Missing nullable color/date values render muted fallbacks without collapsing row structure |
| overflow | catalog list | ✅ covered | List scrolls vertically; pagination remains in a bounded footer; row metadata truncates safely |
| zero-one-many | catalog list | ✅ covered | Zero uses EmptyStateView, one uses the same row/card rhythm, many use separated rows and page controls |
| long-text | catalog list | ✅ covered | Manufacturer/material metadata uses `maxLines: 1` and ellipsis; title allows bounded wrap |
| empty (no override) | import sheet | ✅ covered | Override fields may remain empty; helper copy explains that catalog defaults are retained |
| loading (submit) | import sheet | ✅ covered | Primary CTA changes to "Importing filament…" and disables duplicate submit while sheet remains scrollable |
| error (422/404) | import sheet | ✅ covered | Inline danger/warning banners use problem + solution path; duplicate and stale-entry CTAs are distinct |
| partial | import sheet | ✅ covered | Nullable `colorHex` and fetched date use documented muted fallback; optional overrides remain independently editable |
| overflow | import sheet | ✅ covered | `isScrollControlled` sheet and safe-area padding allow all fields/footer to scroll above keyboard |
| long-text | import sheet | ✅ covered | Name is max 255 with bounded field wrapping; manufacturer/material subtitle ellipsizes |
| empty (manual input) | QR scanner | ✅ covered | Empty manual submit uses existing inline validation and leaves camera route open |
| loading (camera) | QR scanner | ✅ covered | Camera initialization/permission state uses existing permission/loading view before scan window is active |
| error (invalid payload) | QR scanner | ✅ covered | Invalid payload shows documented non-modal message + "Scan another spool" and resumes scanning |
| populated | QR scanner | ✅ covered | Active camera shows centered bounded scan window, instruction strip, torch, and manual fallback |
| partial | QR scanner | ✅ covered | Missing camera permission or desktop camera is replaced by the documented manual fallback, not a blank surface |
| overflow | QR scanner | ✅ covered | Scan window clamps to 280/320 px; manual form and instruction use safe-area placement |
| long-text | QR scanner | ✅ covered | Pasted payload stays in a single-line field with horizontal text scrolling; feedback wraps within scaffold |
| overflow | settings toggle | ✅ covered | Long helper copy wraps inside the existing scroll view and never pushes the save action off-screen |
| long-text | settings toggle | ✅ covered | Localized label/helper reflow naturally at text scale and RTL; switch remains trailing and tappable |
| 🧪 backstop — text scaling | catalog rows + import sheet | 🧪 backstop | Held-out widget test at system text scale 1.5× / 2.0× asserts no `RenderFlex` overflow and preserves CTA reachability |

---

## Registry Safety

| Registry | Blocks Used | Safety Gate |
|----------|-------------|-------------|
| pub.dev — existing deps | `mobile_scanner` 6.x, `app_links` (already pinned) | not required (no new deps; reuse installed) |
| In-app widget registry | `HoomiCard`, `EmptyStateView`, `LoadingView`, `ErrorView`, `HoomiColorPickerField`, `ScanOverlay`, `ScanNotFoundSheet`, `DesktopScannerFallback`, `TorchButton`, `CameraPermissionView`, `SwitchListTile` (Material) | not required (no new primitives) |

No new third-party UI libraries, no `shadcn`, no registry install. No new
colors, fonts, or icons beyond the standard Material set already shipped.

---

## Screen Contracts (reference)

> Not part of the template — kept as a sub-section because Phase 152 ships
> two new screens and a sheet, and downstream planner/executor agents need a
> structural map.

### Focal Points (primary screens)

> Each primary surface declares exactly one focal point so eye flow, accent
> color, and interaction weight converge on the same element. The focal point
> is the single element that uses `accent` color, sits first in tab order, and
> pulls the user's eye on entry.

| Screen | Focal point | Why |
|--------|-------------|-----|
| `PrintingCatalogScreen` | First row of the populated catalog list (the top `HoomiCard`); its entire row surface is the primary tap target that opens `PrintingCatalogImportSheet`. | The screen is an entry-point-driven browse; row tap is the only productive action, so the first row carries the eye, the accent is reserved for the density readout inside it (not the row outline), and the row's chevron stays at the trailing edge. |
| `PrintingCatalogImportSheet` | The primary `FilledButton` "Import filament" in the footer. | The sheet exists to commit or discard an import; all preview/override content is informational, so the CTA is the only accent surface, sits visually below the form, and is the first focusable in the bottom-up tab order. |
| `PrintingQRScanScreen` | The `ScanOverlay` scan-window rectangle (280 px / 320 px width-bounded). | The screen's only productive action is targeting a label inside that window; the rectangle uses the `accent` 3 px stroke, is visually centered, and is the implicit aim point on entry. |
| `Settings toggle — external catalog synchronization` | The `SwitchListTile` thumb (state-on) of the `_ExternalCatalogToggle` row. | This is a settings surface whose only Phase 152 action is the toggle; the thumb is the only element that changes color based on state, and the row is positioned in the top half of the settings list. |

### PrintingCatalogScreen (`/3d-printing/catalog`)

- **Chrome:** AppBar title "External catalog"; trailing AppBar action is the
  same "Browse catalog" / refresh icon used by `PrintingMaterialsScreen`;
  back-button chrome (manifest: `show_back_button: true`, `show_drawer: false`).
  No FAB (catalog is entry-point driven, not creation-driven).
- **Body:** `RefreshIndicator` wrapping a state-aware body:
  - `loading` + empty rows → `LoadingView(message: loadingCatalog)`.
  - `failure` + empty rows → `ErrorView(message: catalogError, retryLabel: retry, onRetry: controller.refresh)`.
  - `populated` → `ListView.separated` of `_CatalogRow` cards (HoomiCard
    surface, density-driven padding), with `SearchBar`-style text input docked
    in the AppBar `bottom` slot (`PreferredSize`, ~56 px).
  - `empty` (initial / filter) → `EmptyStateView` with the documented copy
    and a refresh CTA.
- **Pagination footer:** `BottomAppBar` pinned above the safe area: page
  indicator (text-only) flanked by previous/next `IconButton`s; disabled
  state at boundaries.
- **Row tap:** opens `PrintingCatalogImportSheet` for the selected row; it does
  not push the catalog route again.

### PrintingCatalogImportSheet (modal)

- `isScrollControlled: true`, `useSafeArea: true`, `HoomiSpacing.radiusLg`
  rounded top, drag handle (matches `ScanNotFoundSheet`).
- Header: title "Import filament", subtitle "From {manufacturer} · {material}",
  close (×) `IconButton`.
- Body sections (each in `HoomiSpacing.lg`-gapped column):
   1. **Catalog preview** — read-only grid: density (g/cm³, 2 dp), diameter (mm,
      1 dp), the nullable `colorHex` swatch (24 px circle, fallback to
      `colors.info`), and fetched-at timestamp (relative, e.g. "Updated 2 hours
      ago").
   2. **Override defaults** — `Form` with: name (TextFormField, max 255),
      material (TextFormField), density (TextFormField, numeric, 2 dp),
      diameter (TextFormField, numeric, 1 dp), and optional colors
      (`HoomiColorPickerField`). Each override has a `helper` line "Leave empty
      to keep catalog value"; submit omits any field that equals the catalog
      default (per D-08).
- Footer: `FilledButton.tonal` "Discard import" + `FilledButton.tonal`
  "View existing material" (visible for a duplicate 422) + `FilledButton`
  "Import filament" (primary, `accent` background, `accentInk` foreground).
  The primary label toggles between "Import filament" and "Importing
  filament…" while `_submitting == true` to prevent duplicate taps (D-07).
- Error banner above the footer row:
  - duplicate 422 → `danger` background (`danger.withValues(alpha: 0.12)`),
    danger icon, problem + solution-path copy, and "View existing material"
    CTA that closes the sheet and returns to the materials surface.
  - other 422 validation → same danger treatment with backend-safe field
    message; keep editable values for correction.
  - 404 → `warning` background, warning icon, documented problem +
    solution-path copy, and a "Refresh catalog" `TextButton` CTA that closes
    the sheet and calls `printingCatalogController.refresh()`.
- Success path: sheet closes, `printingFilamentsControllerProvider` is
  refreshed/invalidated, success snackbar with the imported name, and the
  screen pops to `/3d-printing/materials` and opens the existing
  `PrintingFilamentFormDialog(existing: returnedFilament)` (per D-09).

### PrintingQRScanScreen (`/scan/printing`)

- Root-level fullscreen route (mirrors the existing pantry food scanner), so
  it does not collide with `/3d-printing/:id` (D-13).
- **Chrome:** AppBar transparent over camera; leading circular back button
  (existing pattern, `Color(0x66000000)` scrim, `Icons.arrow_back`); trailing
  `TorchButton` (existing `TorchButton` widget). No drawer.
- **Body:**
  - Mobile: `ScanOverlay` (existing) + scan-window highlight (uses
    `colors.accent`, 3 px stroke, `HoomiSpacing.radiusLg`). Scanner configured
    with formats `qr_code`, `data_matrix`, `aztec`, `pdf417` only (D-14).
  - Desktop (Linux/macOS/Windows): `DesktopScannerFallback(onLookup: _onParsed)`
    with helper copy documented in the copywriting contract.
- **Bottom instruction strip:** "Point your camera at a Hoomi spool label",
  white70, ~88 px above the manual-entry row.
- **Manual entry:** `TextFormField` (dark scrim `Color(0x88000000)`, white
  text/hint) + `FilledButton` "Look up spool". Empty submit shows the existing
  inline validation error; on submit the value flows through the same parser.
- **Invalid payload behavior:** show a non-modal `SnackBar` "This code doesn't
  point to a Hoomi spool" + a `ScanNotFoundSheet`-style action "Scan another
  spool" that dismisses the sheet and resumes the scanner (D-17). Scanner is
  never dismissed on an unknown payload.
- **Detection guard:** `_processing` boolean stops the controller, navigates,
  and resumes only on `mounted` and route still active (mirrors existing
  scanner's `_handleBarcode` flow).

### Settings toggle (existing `PrintingSettingsScreen`)

- A new `_ExternalCatalogToggle` row, structurally identical to
  `_AutoArchiveToggle` (`SwitchListTile` + archive-style secondary icon, here
  `Icons.cloud_sync_outlined`). Positioned below the auto-archive toggle,
  above the "Extra field definitions" link, separated by `HoomiSpacing.lg`.
- Includes label + helper copy from the contract above. Seeded from
  `settings.externalCatalogEnabled` (default false) (D-11). Save flow is
  unchanged: full `SettingsUpdate` request on every save (partial-update
  semantics).

### Entry points

- `PrintingMaterialsScreen` AppBar gains a new `IconButton(Icons.inventory_2_outlined)`
  before the manufacturer icon, tooltip "Browse catalog" — pushes
  `Routes.printingCatalog_` after closing any open filament dialog (D-06).
- `PrintingFilamentFormDialog` (create mode only) gains a `TextButton.icon` near
  the top of the Basics section: `Icons.download_outlined` + "Import from
  catalog" — closes the dialog then pushes the catalog route (D-06).
- `PrintingDashboardScreen` gains a `FloatingActionButton.extended` labeled
  "Scan spool" with `Icons.qr_code_scanner`, positioned in the bottom-right,
  that pushes `Routes.printingScanPrinting_` (D-13).
- The generic `ScannerScreen` / `DesktopScannerFallback` gains a secondary
  action "Look up a Hoomi spool" that pushes the printing scanner route — a
  small `OutlinedButton` under the existing inventory lookup field, so users
  on either platform can reach printing lookup without changing inventory
  behavior (D-13).

### Deep-link handler (`lib/app.dart`)

- Extends `_handleDeepLink` rather than adding a second stream. It delegates
  the raw URI string to the shared parser:
  ```dart
  final id = extractSpoolUuid(uri.toString());
  if (id != null) {
    router.go(Routes.printingSpoolDetail_(id: id));
    return;
  }
  ```
  The existing `hoomi://` branch remains unchanged (D-16).
- Android/iOS platform metadata: add `web+hoomi` to the existing
  `<intent-filter>` / `CFBundleURLTypes` blocks next to the `hoomi` scheme so
  the OS resolves the custom scheme directly to the app.

### Pure QR parser

- One helper, e.g. `lib/features/printing/data/printing_qr_parser.dart`:
  - `String? extractSpoolUuid(String raw)` — returns the UUID if raw matches
    `WEB+HOOMI:S-{uuid}` (case-insensitive) OR `https?://{any-host}/printing/spools/{uuid}`
    (allow trailing slash); returns `null` otherwise.
  - `_isUuid` accepts the standard 8-4-4-4-12 hex form, lowercase or upper.
  - No network calls. No host allow-listing. The parser is unit-tested for
    both accepted forms + 6 malformed inputs (D-19).

---

## Checker Sign-Off

- [x] Dimension 1 Copywriting: PASS
- [x] Dimension 2 Visuals: PASS
- [x] Dimension 3 Color: PASS
- [x] Dimension 4 Typography: PASS
- [x] Dimension 5 Spacing: PASS
- [x] Dimension 6 Registry Safety: PASS

**Approval:** verified (yolo checker, 2026-07-21)
