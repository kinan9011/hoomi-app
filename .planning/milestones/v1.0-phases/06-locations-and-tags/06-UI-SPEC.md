---
phase: 6
slug: locations-and-tags
status: approved
shadcn_initialized: false
preset: none
created: 2026-05-12
reviewed_at: 2026-05-12T14:07:51+02:00
---

# Phase 6 - UI Design Contract

Visual and interaction contract for Phase 6: Locations and Tags. Generated inline by `gsd-ui-phase`, verified against the `gsd-ui-checker` dimensions.

## Design System

| Property | Value |
|----------|-------|
| Tool | Flutter Material 3 theme extensions |
| Preset | not applicable |
| Component library | Flutter Material 3 plus Hoomi core widgets |
| Icon library | Flutter Material Icons |
| Font | Plus Jakarta Sans via `google_fonts`; fallback to system sans if unavailable |

Source decisions:
- Reuse the approved Phase 1 through Phase 5 Hoomi design contracts.
- Reuse `HoomiSpacing`, `HoomiColors`, `HoomiTypography`, `HoomiShadows`, `HoomiCard`, `LoadingView`, `ErrorView`, and `EmptyStateView`.
- Reuse `HoomiBreakpoints`: phone `<600dp`, tablet `600-899dp`, desktop `>=900dp`.
- Replace the relevant Phase 3 location/module placeholder with the real location tree surface while preserving the authenticated shell.
- Replace Phase 5 manual location/tag ID fields with real searchable picker widgets owned by the locations/tags feature.
- Follow the `ScreenLocations` reference for the feature feel: warm inventory surfaces, compact hierarchy cards, visible item counts, clear top actions, and lightweight management.
- Translate the reference into existing Flutter tokens rather than importing raw reference values such as 12px card padding, 44px icon tiles with 12px radius, 700/800 weights, negative letter spacing, swipe-only destructive controls, or emoji-only location identity.
- English and Arabic ARB strings are required for every visible label, tooltip, status, empty state, inline error, retry action, picker label, mutation feedback note, delete warning, and confirmation action.

## Phase UI Scope

Phase 6 must build:
- Location and tag management models, repositories, controllers, and UI states for `/api/v1/locations`, `/api/v1/locations/tree`, and `/api/v1/tags`.
- Location tree screen with top-level locations collapsed by default, tap-to-expand children, recursive item totals on parent locations, and session-only expansion memory.
- Location create/edit bottom sheets with name fields and a parent picker that includes `No Parent` plus searchable tree/list choices.
- Location delete confirmation dialog that explains child and item impact using available counts.
- Tag management UI as a responsive chip board with color chips, item counts, quick actions, inline create/edit affordances, curated colors, and optional hex entry.
- Tag delete confirmation dialog showing item usage count where available.
- Reusable searchable multi-select location and tag pickers consumed by `ItemsFilterSheet` and `BulkActionSheet`.
- Stale taxonomy handling: after location/tag mutation, refresh taxonomy options, prune deleted IDs from active item filters, and show a visible note.

Phase 6 must not build:
- Item detail, item create/edit forms, item delete, photo/gallery upload, attachment upload, scanner flows, QR label generation, labelmaker workflows, floor-plan upload, floor-plan markers, subscription gating, permissions UX, or backend changes.
- Full-screen create/edit forms for locations or tags.
- Swipe-only destructive behavior. Delete may have row actions, menus, or icon buttons, but confirmation is mandatory.
- Fake navigation from location rows to item detail or filtered item lists unless the target workflow already exists and the planner explicitly integrates it.
- Marketing-style hero sections, nested cards, decorative gradients, decorative blobs, or purely atmospheric artwork.

Allowed integration behavior:
- Location/tag pickers may be embedded in Phase 5 filter and bulk-action sheets.
- Location/tag CRUD mutation notes may appear above the item filter chips or inside the taxonomy picker surface.
- Tag hex entry is an escape hatch behind the curated palette, not the primary color input.

## Layout Contract

Breakpoints:

| Width | Taxonomy Pattern | Grid Contract |
|-------|------------------|---------------|
| `<600dp` | Single-column management surface | Location tree cards stack vertically; tag chip board wraps in one column with stable chip heights |
| `600-899dp` | Tablet surface inside rail shell | Location tree and tag board may be separate tabs or stacked sections; pickers use constrained bottom sheets or dialogs |
| `>=900dp` | Desktop surface inside sidebar shell | Location tree and tag board may sit side by side when each panel remains at least 320px wide |

Responsive behavior:
- Keep all content under `SafeArea` and clear of Phase 3 bottom navigation, rail, and desktop sidebar.
- Use a single vertical scroll container when location and tag sections are stacked.
- If desktop uses side-by-side panels, each panel owns its internal scroll and keeps headers/actions visible.
- On phones, location create/edit opens as a modal bottom sheet with 16px maximum corner radius.
- On tablet and desktop, location create/edit may use a constrained modal sheet or dialog, but it must preserve the same fields and action order.
- Tag create/edit remains inline inside the chip board across breakpoints; on phone, the inline editor may wrap below the active chip row.
- Location and tag pickers in item filters use searchable modal surfaces on phone and constrained dialogs or side sheets on larger widths.
- In Arabic, tree indentation, expand chevrons, chip order, action placement, sheet placement, and picker selection indicators mirror through Flutter directionality.

Location tree hierarchy:
- Header: localized `Locations` title, short subtitle, refresh action, and `Create Location` primary action.
- Tree body: parent row/card, recursive item count, child count when known, expand/collapse affordance, and edit/delete actions.
- Child rows use indentation and connecting structure through spacing and neutral outlines, not extra nested cards.
- Empty tree uses `EmptyStateView` with `Create First Location`.
- Loading/error states preserve loaded tree data during refresh whenever possible.

Tag board hierarchy:
- Header: localized `Tags` title, tag count, and inline `Create Tag` affordance.
- Chip board: chips show color swatch, tag name, item count, and quick edit/delete actions.
- Inline editor: tag name field, curated color palette, optional hex entry, and `Update Tag` or `Create Tag` action.
- Empty tag state uses a compact inline empty row with `Create First Tag`.

## Spacing Scale

Declared values (must be multiples of 4):

| Token | Value | Usage |
|-------|-------|-------|
| xs | 4px | Icon gaps, chip swatch gaps, expand affordance gaps, compact metadata spacing |
| sm | 8px | Tree indentation steps, chip gaps, row action gaps, inline editor field gaps |
| md | 16px | Default page padding, card padding, bottom sheet field gaps, picker option gaps |
| lg | 24px | Phone page padding, section padding, header-to-content gap, dialog content padding |
| xl | 32px | Tablet and desktop content padding, panel gaps, major section groups |
| 2xl | 48px | Initial empty/error vertical spacing and large group breaks |
| 3xl | 64px | Desktop top/bottom inset for no-data and first-load states |

Exceptions:
- Minimum touch target: 44px for expand/collapse, edit, delete, chip remove, picker option, retry, refresh, and create controls.
- Density row heights may use existing Hoomi presets: compact 56px, comfortable 64px, cozy 72px.
- Location tree indentation uses 8px per level and should cap visual indentation after three visible levels by relying on breadcrumbs or labels instead of pushing content off-screen.
- Desktop panel minimum width may use 320px to preserve readable tree rows and chip editors.
- Dialogs and bottom sheets use `HoomiSpacing.radiusXl` 16px maximum. Location cards use `HoomiSpacing.radiusMd` 8px. Chips may use Material chip shape or `HoomiSpacing.radiusXs` 4px.

Density contract:

| Preset | Padding Token | Gap Token | List Height |
|--------|---------------|-----------|-------------|
| compact | sm | sm | 56px |
| comfortable | md | md | 64px |
| cozy | lg | lg | 72px |

## Typography

Exactly two weights are allowed in Phase 6: regular 400 and semibold 600.

| Role | Size | Weight | Line Height |
|------|------|--------|-------------|
| Label | 14px | 600 | 1.43 |
| Body | 16px | 400 | 1.50 |
| Heading | 20px | 600 | 1.30 |
| Display | 28px | 600 | 1.20 |

Typography rules:
- Use `Theme.of(context).textTheme`; do not hardcode font sizes in taxonomy widgets.
- Use Label for item counts, child counts, chip text, color palette labels, picker option metadata, stale-filter notes, retry labels, and destructive warning metadata.
- Use Body for location/tag names in dense rows, form field text, empty/error body copy, picker search input, and confirmation copy.
- Use Heading for section headers, bottom sheet titles, dialog titles, and prominent root location names on wider layouts.
- Use Display only for the page title on expanded layouts if the shell leaves enough vertical room; never use Display inside tree cards, chips, pickers, dialogs, or sheets.
- Letter spacing is 0 unless Material controls apply their default internally.
- Arabic uses the same role mapping and must avoid clipped location names, long tag names, count phrases, confirmation text, and picker options.

## Color

| Role | Value | Usage |
|------|-------|-------|
| Dominant (60%) | `#FBFAF6` | Taxonomy background and broad content area |
| Secondary (30%) | `#FFFFFF`, `#F3F1EC` | Location cards, tag board surface, picker surfaces, bottom sheets, dialogs, neutral chips |
| Accent (10%) | `#B86B45` | `Create Location`, `Create Tag`, focused picker search, selected picker chips, expanded-tree indicator, active color swatch ring, mutation note emphasis |
| Destructive | `#C62828` | Location delete, tag delete, destructive confirmation primary action, destructive inline errors only |
| Success | `#2E7D32` | Successful create/edit/delete note and valid custom hex confirmation only |
| Warning | `#F9A825` | Delete impact warning, stale filter pruning note, and used-tag caution only |
| Info | `#1565C0` | Neutral taxonomy refresh status and picker helper status only |

Accent reserved for:
- Primary create actions: `Create Location`, `Create First Location`, `Create Tag`, and `Create First Tag`.
- Focus rings for search fields in pickers and inline editors.
- Selected picker chips and selected picker rows.
- Expanded parent indicator in the location tree.
- Active color swatch ring in tag editing.
- Mutation note emphasis after taxonomy refresh.
- Active Inventory/Locations destination inherited from the shell when applicable.

Do not use accent for every location icon, every tree connector, every tag chip, every count badge, every row border, or every inline action. Neutral content uses surface, outline, and `onSurfaceVariant` tokens. Tag colors come from a curated app-safe palette and are represented as small swatches/chip tones, not full-surface saturation.

Surface rules:
- Location rows use `HoomiCard` or equivalent Material surfaces. Do not put location cards inside another `HoomiCard`.
- Child locations use indentation and outline rhythm rather than nested card stacks.
- Tag chips can use color-tinted containers but must preserve readable text contrast in light and dark mode.
- Delete confirmations use destructive color only for the destructive action and warning icon/text, not the whole dialog surface.
- Dark mode uses `HoomiColors.dark`; preserve contrast for tree connectors, chip swatches, focused controls, selected picker states, and destructive warnings.

## Visual Hierarchy

Phone focal point:
- First focal point is the location tree header and `Create Location` action when the tree is empty or sparse.
- Second focal point is the first expanded parent location and its recursive item count.
- Third focal point is the tag chip board and any stale taxonomy note.

Tablet focal point:
- First focal point is the location tree with visible expand/collapse state.
- Second focal point is the tag board and active inline editor.
- Third focal point is picker integration feedback in item filters.

Desktop focal point:
- First focal point is the location tree panel.
- Second focal point is the tag management panel when presented side by side.
- Third focal point is mutation feedback and stale filter pruning notes.

Loaded taxonomy hierarchy:
- Page title: `Locations`.
- Subtitle: `Where things live`.
- Location section: tree, recursive counts, child counts, row actions.
- Tag section: chip board, tag counts, color swatches, inline editor.
- Integration notes: refreshed filters, pruned selections, and picker availability.

Shape and surface:
- Default card radius: 8px.
- Bottom sheet and dialog radius: 16px maximum.
- Chips use stable dimensions and do not resize the board when quick actions appear.
- Icon-only controls require localized labels/tooltips.
- Avoid decorative gradients, decorative blobs, large hero artwork, or one-note Terracotta saturation.

## Interaction Contract

Location tree:
- Tree loads from `GET /api/v1/locations/tree`.
- Initial tree display opens collapsed to top-level locations only.
- Tapping a parent expand affordance reveals children without navigating.
- Expanded/collapsed state is remembered within the current app session only.
- Refresh preserves current expansion state where matching location IDs still exist.
- Parent item counts display recursive totals including all child locations.
- Missing or unknown counts show a localized fallback, not a blank gap.

Location create/edit:
- `Create Location` opens a bottom sheet on phone and an equivalent constrained surface on larger layouts.
- The bottom sheet includes location name and parent picker.
- Parent picker includes `No Parent` and searchable tree/list options.
- `Create First Location` is the primary empty-state action when there are no locations.
- Successful create/edit refreshes the tree and keeps matching expansion state where possible.
- Failed create/edit keeps the sheet open, preserves entered values, and shows a retryable inline error.

Location delete:
- Delete always opens a confirmation dialog.
- Confirmation copy explains child count and recursive item count impact when available.
- Destructive action label is `Delete Location`.
- Successful delete refreshes the tree, prunes stale selected picker/filter IDs, and shows a visible note.
- Failed delete keeps the dialog or returns to the row with an inline retry path.

Tag board:
- Tags load from `/api/v1/tags`.
- Tags appear as a responsive chip board with color swatch, tag name, item count, edit action, and delete action.
- Create/edit happens inline in the chip board, not in a full-screen form or bottom sheet.
- The curated palette is the primary color picker. Optional hex entry appears as an advanced field.
- Invalid hex values show an inline validation message and do not apply silently.
- Successful create/edit refreshes taxonomy options and keeps the chip board position stable.

Tag delete:
- Delete always opens a confirmation dialog.
- Confirmation copy shows item usage count where available.
- Destructive action label is `Delete Tag`.
- Successful delete refreshes tags, prunes stale selected picker/filter IDs, and shows a visible note.

Picker integration:
- Replace Phase 5 manual location/tag ID fields in `ItemsFilterSheet` with searchable multi-select pickers.
- Replace Phase 5 manual bulk action values for `set_location`, `add_tags`, and `remove_tags` in `BulkActionSheet` with the same picker widgets.
- Location picker supports single selection for set-location bulk action and multi-selection for filters.
- Tag picker supports multi-selection for filters and bulk add/remove actions.
- Picker search filters by visible name and may also match IDs for support/debug use, but raw IDs are not the primary visible label.
- Applying picker selections preserves Phase 5 `ItemsQuery` semantics: location IDs feed `locations`; tag IDs feed `tags`.
- After taxonomy mutations, deleted IDs are pruned from active item filters and bulk-action draft values with a visible localized note.

Accessibility:
- Expand/collapse, edit, delete, refresh, create, chip remove, color swatch, picker option, and selected-state controls have localized tooltip or semantic labels.
- Tree expanded/collapsed state and selected picker state are exposed through semantics.
- Delete impact warnings are communicated by text and semantics, not color alone.
- Tap targets are at least 44px.
- Keyboard users can reach tree rows, row actions, picker search, picker options, color palette choices, and dialog actions on desktop.
- Arabic mirrors direction-sensitive icons, indentation, chip actions, picker selection placement, and dialog action order.

## Copywriting Contract

All copy must be localized through ARB files. Existing generic common action keys such as `save`, `cancel`, `ok`, `submit`, `noResults`, and `somethingWentWrong` must not be used as Phase 6 CTAs, empty states, or error states.

| Element | Copy |
|---------|------|
| Screen title | Locations |
| Screen subtitle | Where things live |
| Location section heading | Location Tree |
| Tag section heading | Tags |
| Primary CTA | Create Location |
| Secondary CTA | Create Tag |
| Empty location heading | No locations yet |
| Empty location body | Create the first place where inventory items can live. |
| Empty location action | Create First Location |
| Empty tag heading | No tags yet |
| Empty tag body | Create tags to group inventory items across locations. |
| Empty tag action | Create First Tag |
| Location loading | Loading locations... |
| Tag loading | Loading tags... |
| Location error state | Hoomi could not load locations. Check the connection and try again. |
| Tag error state | Hoomi could not load tags. Check the connection and try again. |
| Location retry action | Reload Locations |
| Tag retry action | Reload Tags |
| Refresh taxonomy action | Refresh Taxonomy |
| Create location sheet title | Create Location |
| Edit location sheet title | Edit Location |
| Location name field | Location Name |
| Parent picker field | Parent Location |
| No parent option | No Parent |
| Parent picker search hint | Search locations |
| Create location action | Create Location |
| Update location action | Update Location |
| Location create error | Hoomi could not create this location. Review the fields and try again. |
| Location update error | Hoomi could not update this location. Review the fields and try again. |
| Location delete dialog title | Delete Location |
| Location delete confirmation | Delete {locationName}? This affects {childCount} child locations and {itemCount} inventory items. |
| Location delete action | Delete Location |
| Location delete error | Hoomi could not delete this location. Check its inventory impact and try again. |
| Tag inline create label | New Tag |
| Tag inline edit label | Edit Tag |
| Tag name field | Tag Name |
| Tag color field | Tag Color |
| Custom hex field | Custom Hex Color |
| Invalid hex error | Enter a valid hex color such as #B86B45. |
| Create tag action | Create Tag |
| Update tag action | Update Tag |
| Tag create error | Hoomi could not create this tag. Review the fields and try again. |
| Tag update error | Hoomi could not update this tag. Review the fields and try again. |
| Tag delete dialog title | Delete Tag |
| Tag delete confirmation | Delete {tagName}? It is used by {itemCount} inventory items. |
| Tag delete action | Delete Tag |
| Tag delete error | Hoomi could not delete this tag. Check its item usage and try again. |
| Location picker title | Select Locations |
| Single location picker title | Select Location |
| Tag picker title | Select Tags |
| Picker empty state | No matching taxonomy options |
| Picker empty body | Try a different search term or refresh taxonomy options. |
| Picker apply location filters | Apply Location Filters |
| Picker apply tag filters | Apply Tag Filters |
| Picker apply set location | Set Item Location |
| Picker apply add tags | Add Tags to Items |
| Picker apply remove tags | Remove Tags from Items |
| Stale filter note | Some deleted taxonomy options were removed from active filters. |
| Mutation success note | Taxonomy options refreshed. |
| Destructive confirmation | Delete Location and Delete Tag require count-aware confirmation dialogs before the backend mutation runs. |

Localization key guidance:
- Add English and Arabic keys for every row above.
- Location count, child count, item count, selected count, and tag usage count must use localized plural handling.
- Avoid raw backend labels such as `labels`, `parentId`, `withItems`, `locations`, `tags`, or raw UUIDs in visible copy unless the user explicitly searches by ID.
- Avoid `Open Item`, `Create Item`, `Scan Item`, `Generate Label`, `Upload Floor Plan`, and `Manage Subscription` labels in Phase 6 because those workflows belong to later phases.

## Component Contracts

| Component | Required States | Visual Contract |
|-----------|-----------------|-----------------|
| `LocationsScreen` | initial loading, loaded, empty, total error, refreshing, mutation note, RTL | Single taxonomy management surface, tokenized padding, shell-safe layout |
| `LocationTreeSection` | collapsed roots, expanded parents, deep children, empty, loading, error, refreshing | Tree rows/cards with indentation, recursive counts, no nested card stacks |
| `LocationTreeRow` | leaf, parent collapsed, parent expanded, editing available, deleting available, unavailable count, RTL | 44px action targets, clear expand affordance, item count metadata, neutral surfaces |
| `LocationFormSheet` | create, edit, submitting, validation error, backend error, parent selected, no parent selected | Bottom sheet/dialog with stable fields and specific create/update action |
| `LocationParentPicker` | loading, loaded, empty, search active, selected, disabled current node, RTL | Searchable tree/list options, selected state by icon/text/semantics |
| `LocationDeleteDialog` | child count known, item count known, counts unavailable, submitting, failure | Count-aware warning copy and destructive action only for final delete |
| `TagBoardSection` | loaded, empty, loading, error, refreshing, inline editor open, RTL | Responsive wrapping chip board with stable chip and editor dimensions |
| `TagChip` | color set, color missing, count known, edit action, delete action, selected in picker | Color swatch plus label/count; action targets do not shrink label unreadably |
| `TagInlineEditor` | create, edit, palette choice, custom hex, invalid hex, submitting, backend error | Inline affordance inside board, curated palette first, optional hex second |
| `TagDeleteDialog` | item count known, count unavailable, submitting, failure | Count-aware warning copy and destructive action only for final delete |
| `TaxonomyMutationNote` | created, updated, deleted, stale filters pruned, refresh failed | Compact note using success/warning/info tones with specific recovery copy |
| `LocationMultiSelectPicker` | loading, loaded, empty, search, selected multiple, error, RTL | Reusable picker for filters; selected chips use accent only for selected state |
| `LocationSingleSelectPicker` | loading, loaded, empty, search, selected one, error, RTL | Reusable picker for set-location bulk action; includes clear/no-location behavior only if backend supports it |
| `TagMultiSelectPicker` | loading, loaded, empty, search, selected multiple, error, RTL | Reusable picker for filters and bulk add/remove actions |
| `ItemsFilterSheet` integration | current selections, taxonomy refresh, stale IDs pruned, applying | Manual ID inputs are replaced with picker summary rows and removable selected chips |
| `BulkActionSheet` integration | set location, add tags, remove tags, submitting, partial success, failure | Manual token values are replaced with picker-driven values for taxonomy actions |

## Data and State Display Contract

Backend-aligned display:
- Use `/api/v1/tags`, not stale `/api/v1/labels`, for Phase 6 tag UI and picker data.
- Use `GET /api/v1/locations/tree` for tree display and parent picker source data.
- Use location and tag IDs internally for repository calls, but present names and counts first.
- Item counts must be treated as recursive totals for parent locations per Phase 6 context.
- Floor-plan and labelmaker routes are out of scope even though they are adjacent in backend routing.

Loading:
- Initial full-screen loading may use `LoadingView` when no taxonomy data is available.
- Section loading may use compact skeleton rows/chips with stable dimensions.
- Refresh keeps current taxonomy data visible until replacement data is available.

Errors:
- Total location load failure renders `ErrorView` with `Reload Locations`.
- Total tag load failure renders `ErrorView` or section-level error with `Reload Tags`.
- If one taxonomy section fails and the other succeeds, render the successful section normally and show an inline error for the failed section.
- Mutation failures preserve current form/editor input and provide a specific retry path.

Stale data:
- After deleting a location or tag, remove deleted IDs from active item filters and picker drafts.
- Show `Some deleted taxonomy options were removed from active filters.` when pruning happens.
- Preserve selected IDs that still exist after refresh.

## Registry Safety

| Registry | Blocks Used | Safety Gate |
|----------|-------------|-------------|
| none | none | not required |

No shadcn or third-party component registry is used. Flutter widgets are implemented locally under `lib/features/locations/`, `lib/features/tags/`, and shared picker widgets consumed by `lib/features/items/`.

## Checker Sign-Off

- [x] Dimension 1 Copywriting: PASS
- [x] Dimension 2 Visuals: PASS
- [x] Dimension 3 Color: PASS
- [x] Dimension 4 Typography: PASS
- [x] Dimension 5 Spacing: PASS
- [x] Dimension 6 Registry Safety: PASS

**Approval:** approved 2026-05-12
