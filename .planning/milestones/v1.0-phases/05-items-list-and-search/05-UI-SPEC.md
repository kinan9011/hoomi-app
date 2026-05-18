---
phase: 5
slug: items-list-and-search
status: approved
shadcn_initialized: false
preset: none
created: 2026-05-09
reviewed_at: 2026-05-09T22:11:12+02:00
---

# Phase 5 - UI Design Contract

Visual and interaction contract for Phase 5: Items List and Search. Generated inline by `gsd-ui-phase`, verified against the `gsd-ui-checker` dimensions.

## Design System

| Property | Value |
|----------|-------|
| Tool | Flutter Material 3 theme extensions |
| Preset | not applicable |
| Component library | Flutter Material 3 plus Hoomi core widgets |
| Icon library | Flutter Material Icons |
| Font | Plus Jakarta Sans via `google_fonts`; fallback to system sans if unavailable |

Source decisions:
- Reuse the approved Phase 1 through Phase 4 Hoomi design contracts.
- Reuse `HoomiSpacing`, `HoomiColors`, `HoomiTypography`, `HoomiShadows`, `HoomiCard`, `LoadingView`, `ErrorView`, and `EmptyStateView`.
- Reuse `HoomiBreakpoints`: phone `<600dp`, tablet `600-899dp`, desktop `>=900dp`.
- Replace the Phase 3 `/items` placeholder inside the authenticated shell with the real inventory browsing surface.
- Follow the `ScreenInventory` reference for the item browsing feel: search at the top, active chips visible, warm item cards, readable thumbnail/name/location/value hierarchy, and compact inventory metadata.
- Translate the reference into existing Flutter tokens rather than importing raw reference values such as 6px gaps, 10px padding, 14px thumbnail radii, 700/800 weights, monospace price type, negative letter spacing, or pill-only decorative controls.
- English and Arabic ARB strings are required for every visible label, tooltip, status, chip, filter field, sheet title, empty state, inline error, retry action, pagination action, and bulk-selection affordance.

## Phase UI Scope

Phase 5 must build:
- Items list screen at `/items` with searchable, filterable, sortable inventory results.
- Adaptive item cards: rich vertical cards on phones and a denser responsive card grid on tablet and desktop.
- Debounced live backend search through the `q` query parameter.
- Filter panel with backend-ready filters for location IDs, tag IDs, archived state, photo presence, sort order, and page size.
- Temporary tokenized manual location/tag ID entry with removable chips until Phase 6 provides real pickers.
- Active filter chips below the search bar with one-tap removal and a clear-all action.
- Explicit `Load More Items` pagination with default page size 25.
- Pull-to-refresh that reloads the current query from page 1.
- Long-press bulk selection with selected-item count, card selection toggles, and backend-supported bulk edit actions.
- Context-aware loading, empty, error, and append-error states.

Phase 5 must not build:
- Item detail navigation, detail previews, item create/edit forms, delete item, photo capture, gallery upload, attachment upload, barcode scanner behavior, location/tag management screens, real location/tag pickers, subscription gating, or backend changes.
- Tappable card behavior for item details. Cards stay display-focused unless selection mode is active.
- Export, bulk delete, selected-item sharing, or fake snackbar-only bulk actions.
- Marketing-style hero sections, nested cards, decorative gradients, decorative blobs, or analytics previews.

Allowed temporary affordances:
- Location and tag filters may accept typed or pasted IDs and render them as removable chips.
- Bulk edit value entry may use tokenized/manual inputs for location IDs, tag IDs, and custom field values until Phase 6 replaces them with proper pickers.
- Add-item and scan affordances from the design reference must be omitted or visibly disabled with localized coming-soon copy if shell precedent requires them to remain visible.

## Layout Contract

Breakpoints:

| Width | Items Pattern | Grid Contract |
|-------|---------------|---------------|
| `<600dp` | Single-column phone inventory | Vertical item cards with 56px thumbnail region and stable value column |
| `600-899dp` | Tablet inventory inside rail shell | Two-column card grid when each card can remain at least 280px wide; otherwise one column |
| `>=900dp` | Desktop inventory inside sidebar shell | Responsive grid with 280px minimum card width and readable max content width |

Responsive behavior:
- Keep all content under `SafeArea` and clear of Phase 3 bottom navigation, rail, and desktop sidebar.
- Use a single vertical scroll container with `RefreshIndicator` so pull-to-refresh is predictable.
- Search, filter chips, and sort affordances stay above results and remain reachable without competing with shell navigation.
- On phones, the filter panel opens as a modal bottom sheet with 16px maximum corner radius.
- On tablet and desktop, the filter panel may use a side sheet or constrained dialog, but it must not obscure the selected results grid without a clear close action.
- Active filters render as horizontally scrollable chips on phones and wrapping chips on tablet/desktop.
- Item cards use stable dimensions with responsive constraints so selection borders, thumbnails, labels, and loading placeholders do not resize the surrounding grid.
- Preserve loaded results during refresh and during append failures; do not replace useful content with a whole-screen loader after the first successful load.
- Initial load with no usable data may show a whole-screen `LoadingView` or `ErrorView`.
- In Arabic, the screen mirrors horizontal alignment, chip order where direction-sensitive, thumbnail/value column ordering, sheet placement, and icon placement through Flutter directionality.

Results hierarchy:
- Header/search region: localized title, result count when known, search field, filter button, sort button.
- Active filters: removable chips and clear-all action.
- Results: adaptive cards showing thumbnail/placeholder, name, location, quantity, tags, and value.
- Pagination footer: load-more button, loading-more indicator, end-of-list message, or inline append error with retry.
- Selection bar: appears only in selection mode and takes priority over the normal title/filter actions.

## Spacing Scale

Declared values (must be multiples of 4):

| Token | Value | Usage |
|-------|-------|-------|
| xs | 4px | Icon gaps, chip icon-to-label gaps, compact metadata spacing |
| sm | 8px | Search field inner gaps, chip gaps, card metadata gaps, inline retry spacing |
| md | 16px | Default page padding, item card padding, filter field gaps, section gaps |
| lg | 24px | Phone page padding, sheet padding, header-to-results gap |
| xl | 32px | Tablet and desktop content padding, grid gaps, major filter groups |
| 2xl | 48px | Initial empty/error vertical spacing and large group breaks |
| 3xl | 64px | Desktop top/bottom inset for no-data and first-load states |

Exceptions:
- Minimum touch target: 44px for icon-only search, filter, sort, chip remove, selection, retry, and load-more controls.
- Density row heights may use existing Hoomi presets: compact 56px, comfortable 64px, cozy 72px.
- Item thumbnail sizes may use 56px on phone cards and 96px to 128px in wider grid cards because they are content dimensions, not spacing tokens.
- Responsive card minimum width may use 280px to preserve readable inventory cards.
- Filter sheets and dialogs use `HoomiSpacing.radiusXl` 16px maximum. Item cards use `HoomiSpacing.radiusMd` 8px.

Density contract:

| Preset | Padding Token | Gap Token | List Height |
|--------|---------------|-----------|-------------|
| compact | sm | sm | 56px |
| comfortable | md | md | 64px |
| cozy | lg | lg | 72px |

## Typography

Exactly two weights are allowed in Phase 5: regular 400 and semibold 600.

| Role | Size | Weight | Line Height |
|------|------|--------|-------------|
| Label | 14px | 600 | 1.43 |
| Body | 16px | 400 | 1.50 |
| Heading | 20px | 600 | 1.30 |
| Display | 28px | 600 | 1.20 |

Typography rules:
- Use `Theme.of(context).textTheme`; do not hardcode font sizes in items widgets.
- Use Label for chips, filters, sort labels, selected count, item metadata, result count, page-size controls, retry labels, and card value labels.
- Use Body for search input text, item names in dense phone cards, empty/error body copy, and filter helper text.
- Use Heading for screen title, filter panel title, bulk action sheet title, and prominent item names in wider cards.
- Use Display only for a top-level inventory count or page title on wider layouts; never use Display inside item cards, chips, filters, or sheets.
- Letter spacing is 0 unless Material controls apply their default internally.
- Currency values use the standard app text theme, not a new monospace style, unless the existing theme later provides a tokenized numeric role.
- Arabic uses the same role mapping and must avoid clipped tags, long item names, filter chips, and pagination buttons.

## Color

| Role | Value | Usage |
|------|-------|-------|
| Dominant (60%) | `#FBFAF6` | Items background and broad content area |
| Secondary (30%) | `#FFFFFF`, `#F3F1EC` | Item cards, search field, filter sheet, chips, pagination footer, shell surfaces |
| Accent (10%) | `#B86B45` | Search focus ring, active filter chips, selected item border/checkmark, primary filter apply action, load-more action, pull-to-refresh indicator |
| Destructive | `#C62828` | Only for explicit destructive copy or failed bulk edit summaries; Phase 5 does not delete items |
| Success | `#2E7D32` | Successful bulk edit summary and positive item condition/status chips only |
| Warning | `#F9A825` | Partial bulk edit success and archived-state warning chips only |
| Info | `#1565C0` | Neutral informational inline status, append loading, and manual-ID helper states only |

Accent reserved for:
- Focused search field and focused filter inputs.
- Active filter chips and their selected state.
- Selected item card border, selected checkbox/checkmark, and selection-mode toolbar emphasis.
- Primary action in the filter panel: `Apply Item Filters`.
- Primary pagination action: `Load More Items`.
- Pull-to-refresh progress indicator.
- Active Items destination inherited from the Phase 3 shell.

Do not use accent for every item thumbnail, every tag chip, every icon, every item value, every filter label, or every card border. Neutral cards and secondary controls use surface, outline, and `onSurfaceVariant` tokens.

Surface rules:
- Search field uses a secondary surface with an outline; it must not look like a floating hero card.
- Item cards use `HoomiCard` surfaces. Do not put item cards inside another `HoomiCard`.
- Active filters use chip surfaces with accent only for active state and remove affordance.
- Selected item cards use a clear border/checkmark and semantics; do not communicate selection by color alone.
- Dark mode uses `HoomiColors.dark`; preserve contrast for thumbnails, chips, selection borders, and inline errors.

## Visual Hierarchy

Phone focal point:
- First focal point is the search field and current result count.
- Second focal point is the first visible item card name and value.
- Third focal point is active filter chips or the selection bar when selection mode is active.

Tablet focal point:
- First focal point is the search/filter row plus active filters.
- Second focal point is the first row of item cards.
- Third focal point is the load-more footer or selected count.

Desktop focal point:
- First focal point is the top query controls with result count.
- Second focal point is the responsive item grid.
- Third focal point is the filter panel state or pagination footer.

Loaded-results hierarchy:
- Screen title: `Inventory`.
- Result count: `{shownCount} of {totalCount} items shown` when total is available.
- Search field: placeholder and current query.
- Active filters: chips for location IDs, tag IDs, archived/photo toggles, sort, and page size.
- Item card: thumbnail/placeholder, item name, location, quantity, tags, value.
- Footer: load-more, loading-more, no-more-results, or append retry.

Selection hierarchy:
- Selection bar replaces the normal title actions.
- Selected count appears first.
- Clear selection appears as a secondary action.
- Bulk action menu exposes only supported actions: set location, add tags, remove tags, and set custom field.
- The bulk action sheet shows selected count, required value inputs, and the specific apply action.

Shape and surface:
- Default card radius: 8px.
- Search field may use a pill shape only if implemented through existing Material input tokens and still meets 44px target height.
- Chips use small radius or Material chip shape consistent with the theme.
- Filter sheet/dialog radius: 16px maximum.
- Avoid nested cards, decorative gradients, decorative blobs, and purely atmospheric artwork.

## Interaction Contract

Search:
- Search uses a debounced live backend query through `q`.
- Search changes reset loaded results and reload page 1.
- Clearing search removes the query, resets loaded results, and reloads page 1.
- The search field exposes localized hint text and semantics.
- Search errors preserve the last useful result set when available and show an inline query error with retry.

Filters and sort:
- Filter button opens the filter panel.
- Location IDs and tag IDs are entered manually and committed as removable chips.
- Invalid manual IDs stay in the input with an inline validation message; do not silently discard them.
- Active filters appear below the search bar with one-tap removal and clear-all.
- Sort uses a curated product menu with: newest, recently updated, name, value high to low, and value low to high.
- Raw backend field names must not appear in the UI.
- Applying filters resets loaded results and reloads page 1.
- Closing the filter panel without applying keeps the current query unchanged.

Pagination and refresh:
- Default page size is 25.
- Page-size controls may offer 25, 50, and 100.
- `Load More Items` loads the next page explicitly; do not use infinite scroll in Phase 5.
- Loading more shows an inline footer spinner and keeps existing cards visible.
- Append failure keeps existing cards visible and shows an inline bottom error with `Retry Loading More Items`.
- End of results shows a subdued localized footer, not a disabled primary button.
- Pull-to-refresh reloads the current query from page 1 and preserves old results until replacement data is available.

Item cards:
- Cards display thumbnail or neutral placeholder, name, location, quantity, tags, and value.
- Cards are not tappable for item detail in Phase 5.
- Long-press enters selection mode.
- While selection mode is active, tapping a card toggles selection.
- Selected cards expose a visual selected state and semantics selected state.
- Item names truncate to two lines on phone and preserve full text in accessibility labels.
- Missing location, tags, photo, value, or quantity render explicit localized fallbacks instead of blank gaps.

Bulk selection:
- Long-press enters selection mode and selects the pressed item.
- Selection mode exposes selected count, clear selection, and bulk action menu.
- Supported bulk edit actions are only: set location, add tags, remove tags, and set custom field.
- Bulk action value entry uses tokenized/manual inputs until Phase 6 provides real pickers.
- Applying a bulk edit shows progress, disables duplicate submission, and preserves selected IDs until the backend response returns.
- Full success exits selection mode, clears selected IDs, refreshes the current query, and shows a success summary.
- Partial success shows updated count plus backend error details, refreshes current query, and keeps a clear recovery path.
- Total failure keeps selection mode active and shows a retryable error.

Accessibility:
- Icon-only search clear, filter, sort, chip remove, selection, and bulk action controls have localized tooltip and semantic labels.
- Search, filters, sort, and load-more controls are keyboard reachable on desktop.
- Selection state is communicated by semantics, icon/checkmark, border, and text, not color alone.
- Tap targets are at least 44px.
- Loading, empty, error, append-error, refreshing, selected-count, and partial-success states expose localized semantic labels.
- Arabic mirrors direction-sensitive icons, chip removal placement, card columns, filter sheets, and result count text.

## Copywriting Contract

All copy must be localized through ARB files. Existing generic common action keys such as `save`, `cancel`, `ok`, `submit`, `noResults`, and `somethingWentWrong` must not be used as Phase 5 CTAs, empty states, or error states.

| Element | Copy |
|---------|------|
| Screen title | Inventory |
| Result count | {shownCount} of {totalCount} items shown |
| Search hint | Search items, tags, locations |
| Search clear tooltip | Clear Inventory Search |
| Filter action | Open Item Filters |
| Sort action | Sort Inventory Items |
| Primary CTA | Apply Item Filters |
| Clear filters action | Clear Item Filters |
| Empty state heading | Your inventory list is empty |
| Empty state body | Added items will appear here when inventory records are available. |
| Empty query heading | No matching inventory items |
| Empty query body | Adjust the search terms or remove filters to see more inventory items. |
| Error state | Hoomi could not load inventory items. Check the connection and try again. |
| Whole-screen retry action | Reload Inventory Items |
| Inline query error | Inventory results could not refresh. Keep the current results or try again. |
| Inline query retry action | Retry Inventory Search |
| Load more action | Load More Items |
| Loading more label | Loading more inventory items... |
| Append error | More inventory items could not load. The current results are still available. |
| Append retry action | Retry Loading More Items |
| End of results | All matching inventory items are shown |
| Filter sheet title | Item Filters |
| Location ID field label | Location IDs |
| Location ID field helper | Enter a location ID and press add. |
| Tag ID field label | Tag IDs |
| Tag ID field helper | Enter a tag ID and press add. |
| Invalid ID error | Enter a valid ID before adding this filter. |
| Archived filter label | Include Archived Items |
| Photo filter label | Has Photos |
| Page size label | Items Per Page |
| Sort newest | Newest Items |
| Sort updated | Recently Updated |
| Sort name | Name |
| Sort value high | Value: High to Low |
| Sort value low | Value: Low to High |
| Selected count | {count} items selected |
| Clear selection action | Clear Item Selection |
| Bulk action menu | Choose Bulk Edit Action |
| Bulk set location action | Set Item Location |
| Bulk add tags action | Add Tags to Items |
| Bulk remove tags action | Remove Tags from Items |
| Bulk custom field action | Set Custom Field |
| Bulk apply action | Apply Bulk Edit |
| Bulk success | Bulk edit updated {updatedCount} items. |
| Bulk partial success | Bulk edit updated {updatedCount} items. Review {errorCount} item errors. |
| Bulk failure | Hoomi could not update the selected items. Check the values and try again. |
| Destructive confirmation | Bulk Remove Tags: Review {count} selected items and tag IDs before applying. This changes inventory metadata only; no item data is deleted. |

Localization key guidance:
- Add English and Arabic keys for every row above.
- Currency and dates must use locale-aware formatting.
- Result count, selected count, updated count, and error count must use localized plural handling.
- Avoid `Add Item`, `Open Item`, `See Details`, `Scan Item`, and `Delete Item` labels in Phase 5 because those workflows belong to later phases.
- Avoid raw backend labels such as `orderBy`, `locations`, `labels`, `pageSize`, or `q` in user-visible copy.

## Component Contracts

| Component | Required States | Visual Contract |
|-----------|-----------------|-----------------|
| `ItemsListScreen` | initial loading, loaded, empty inventory, empty query, total error, refreshing, append loading, append error, selection mode | Single scrollable inventory surface, tokenized padding, `RefreshIndicator`, no shell reshaping |
| `ItemsQueryHeader` | title, total known, total unknown, RTL | Inventory title, result count, no add/detail actions |
| `ItemsSearchField` | idle, focused, query active, debouncing, error, disabled during full reload | Search icon, clear action, localized hint, 44px target height |
| `ItemsFilterButton` | inactive, active filters, disabled while applying | Icon plus label/tooltip, active count badge or chip state using accent only when filters are active |
| `ItemsSortMenu` | newest, updated, name, value high, value low | Product labels only; no raw backend field names |
| `ActiveFilterChips` | no filters, one filter, many filters, removable chips, clear all | Phone horizontal scroll, tablet/desktop wrap, accessible remove controls |
| `ItemsFilterSheet` | default values, dirty values, applying, validation error, RTL | Modal bottom sheet on phone, constrained side sheet/dialog on larger layouts |
| `TokenizedIdInput` | empty, focused, invalid ID, chips present, removing chip | Manual ID entry with helper copy and stable chip layout |
| `ItemsResultsGrid` | one column, two columns, responsive desktop grid, loading placeholders, selection mode | 280px minimum card width, stable gutters, no nested cards |
| `ItemCard` | image available, image missing, value missing, location missing, tags missing, selected, disabled during bulk apply, RTL | `HoomiCard`, thumbnail/placeholder, name, location, quantity, tags, value, no detail tap |
| `ItemThumbnail` | network image, missing image, loading image, image error | Neutral placeholder surface, no decorative stock imagery |
| `ItemsPaginationFooter` | load more, loading more, append error, no more results | Footer stays below existing results; retry is specific and localized |
| `ItemsEmptyState` | no inventory, no query results | `EmptyStateView` with context-specific heading/body and no fake add-item action |
| `ItemsInlineError` | query refresh failed, append failed, partial bulk edit failed | Compact `ErrorView`-style card with section-specific message and retry label |
| `BulkSelectionBar` | one selected, many selected, applying bulk action, RTL | Selected count first, clear selection secondary, supported bulk action menu |
| `BulkActionSheet` | set location, add tags, remove tags, set custom field, applying, partial success, total failure | Shows selected count, value entry, confirmation copy, and one specific apply action |

## Registry Safety

| Registry | Blocks Used | Safety Gate |
|----------|-------------|-------------|
| none | none | not required |

No shadcn or third-party component registry is used. Flutter widgets are implemented locally under `lib/features/items/` and shared `lib/core/widgets/`.

## Checker Sign-Off

- [x] Dimension 1 Copywriting: PASS
- [x] Dimension 2 Visuals: PASS
- [x] Dimension 3 Color: PASS
- [x] Dimension 4 Typography: PASS
- [x] Dimension 5 Spacing: PASS
- [x] Dimension 6 Registry Safety: PASS

**Approval:** approved 2026-05-09
