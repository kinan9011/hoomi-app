---
phase: 7
slug: item-detail-and-crud
status: approved
shadcn_initialized: false
preset: none
created: 2026-05-12
reviewed_at: 2026-05-12T20:30:00+02:00
---

# Phase 7 - UI Design Contract

Visual and interaction contract for Phase 7: Item Detail and CRUD. Generated inline by `gsd-ui-phase`, verified against the `gsd-ui-checker` dimensions.

## Design System

| Property | Value |
|----------|-------|
| Tool | Flutter Material 3 theme extensions |
| Preset | not applicable |
| Component library | Flutter Material 3 plus Hoomi core widgets |
| Icon library | Flutter Material Icons |
| Font | Plus Jakarta Sans via `google_fonts`; fallback to system sans if unavailable |

Source decisions:
- Reuse the approved Phase 1 through Phase 6 Hoomi design contracts.
- Reuse `HoomiSpacing`, `HoomiColors`, `HoomiTypography`, `HoomiShadows`, `HoomiCard`, `LoadingView`, `ErrorView`, and `EmptyStateView`.
- Reuse `HoomiBreakpoints`: phone `<600dp`, tablet `600-899dp`, desktop `>=900dp`.
- Reuse Phase 6 `LocationSingleSelectPicker`, `TagMultiSelectPicker`, and taxonomy picker-field patterns for item create/edit forms.
- Convert existing Phase 5 item cards and Phase 4 recent item rows into navigational entry points for the canonical `/items/:id` detail route without breaking long-press selection.
- Follow the `ScreenItemDetail` and `ScreenAddItem` references for the feature feel: phone hero-photo detail, sheet-like information hierarchy, dedicated attachment cards, inline photo preview, and a single scrollable add/edit form.
- Translate the reference into existing Flutter tokens rather than importing raw reference values such as 28px sheet radii, 22px/800 title weights, monospace currency, negative letter spacing, 36px icon-only buttons, barcode autofill behavior, Lend/Move/QR actions, or decorative placeholder striping as the only no-photo state.
- English and Arabic ARB strings are required for every visible label, tooltip, status, field, validation error, sheet title, empty state, retry action, delete warning, media action, attachment action, and mutation feedback note.

## Phase UI Scope

Phase 7 must build:
- Canonical item detail screen at `/items/:id` reachable from item cards and dashboard recent items.
- Item detail loading, loaded, empty/not-found, total error, refreshing, delete-submitting, media-mutating, and partial media failure states.
- Phone detail layout with a hero photo/gallery region and a sheet-like content area.
- Tablet and desktop detail layout with denser split or compact information layout that keeps the gallery and primary facts visible without a marketing hero.
- Full item detail display for identity, location breadcrumb, quantity, value, tags, photos, attachments, purchase info, warranty, insurance, custom fields, notes, condition, and maintenance timeline.
- Create and edit screens or modal surfaces using one scrollable form with required name, location, quantity, and value fields.
- Inline primary photo/gallery preview in the form and a focused attachment sheet for non-photo attachments.
- Photo capture/gallery selection affordances, photo upload progress, primary photo selection, photo delete, and no-photo placeholder with add-photo action when editing is allowed.
- Non-photo attachment upload, preview/download, rename/update if backend payload is supported, and delete.
- Delete item confirmation that returns to the items list and refreshes list/dashboard surfaces after success.
- Share action for the saved item detail using platform-appropriate share behavior where available.

Phase 7 must not build:
- Scanner-driven add/find flows, barcode lookup autofill, QR label generation, duplicate item behavior, move history, move workflow, lend/lending workflows, subscription gating, imports/exports, floor plans, broad reporting, backend changes, or template-driven item creation.
- Functional `Lend`, `Move`, `QR`, duplicate, labelmaker, scan-to-add, or report actions even if the design reference shows adjacent buttons.
- Full maintenance editing. The detail screen may show a prominent read-only maintenance timeline from available data, but scheduling/editing maintenance belongs outside this phase unless already implemented elsewhere.
- Nested cards, decorative gradients, decorative blobs, one-note Terracotta saturation, fake media uploads, snackbar-only destructive behavior, or generic placeholder copy.

Allowed disabled/deferred affordances:
- Duplicate, QR, move, lend, scan barcode, and label actions may appear only if visually secondary, disabled, localized, and clearly marked as unavailable in this phase.
- Attachment preview/download may hand off to platform file handling when native inline preview is not available, but the UI label remains `Preview Attachment`.

## Layout Contract

Breakpoints:

| Width | Detail Pattern | Form Pattern |
|-------|----------------|--------------|
| `<600dp` | Phone hero-gallery with sheet-like details | Single scrollable form; media preview first; attachment sheet for files |
| `600-899dp` | Tablet detail inside rail shell with gallery above or beside facts | Single scrollable form with two-column field groups only when each field stays readable |
| `>=900dp` | Desktop detail inside sidebar shell using split gallery/facts plus section column | Constrained content width; optional two-column facts and advanced panels |

Responsive behavior:
- Keep all content under `SafeArea` and clear of Phase 3 bottom navigation, rail, and desktop sidebar.
- Phone detail starts with a 220-260dp hero photo/gallery region. The content below uses a sheet-like surface with a 16px maximum top radius.
- Tablet/desktop detail avoids an oversized hero. Use a split region where gallery, title, value, tags, and primary actions remain visible above folded advanced sections.
- Detail content uses a single vertical scroll on phones. Wider layouts may use one page scroll or a split layout with stable section panels, but each section must have readable width.
- Create/edit uses one scrollable form on all breakpoints. Do not introduce a wizard.
- On phones, attachment management opens a modal bottom sheet with 16px maximum corner radius and explicit close/apply actions.
- On tablet and desktop, attachment management may use a constrained dialog or side sheet, but it must preserve the same upload, preview/download, and delete actions.
- Core sections are expanded by default: identity, location, value, tags, photos, and attachments.
- Advanced sections are collapsed by default: purchase, warranty, insurance, custom fields, notes, and similar deeper record data.
- Maintenance history appears as a prominent full timeline section on detail, below core facts and media, not as a tiny preview.
- In Arabic, hero controls, sheet alignment, form field ordering where direction-sensitive, breadcrumb chevrons, gallery navigation, timeline direction, dialog action order, and attachment-row actions mirror through Flutter directionality.

Detail hierarchy:
- Top controls: back, share, edit, overflow if needed.
- Hero/gallery: primary photo, carousel controls when multiple photos exist, no-photo placeholder with `Add Item Photo` when editable.
- Identity summary: item name, condition/status chips, tags, quantity, value, asset ID or created/updated metadata when available.
- Location: breadcrumb from `/api/v1/items/{id}/path`.
- Core facts: value, purchase info summary, warranty/insurance summary, notes preview.
- Media: photo gallery and non-photo attachments.
- Maintenance timeline: read-only chronological maintenance entries.
- Advanced collapsed groups: purchase, warranty, insurance, custom fields, notes, backend metadata.

Form hierarchy:
- App bar or top bar: `Create Item` or `Edit Item`, close/back action, and primary action.
- Inline media preview: selected primary photo, add/change photo, gallery count, queued upload state.
- Required fields: item name, location, quantity, and value.
- Core optional fields: tags, condition, description/notes.
- Collapsed advanced groups: Purchase, Warranty, Insurance, Custom Fields, Notes/Attachments.
- Attachment sheet: file list, upload action, queued files, preview/download, delete, and per-file failure states.

## Spacing Scale

Declared values (must be multiples of 4):

| Token | Value | Usage |
|-------|-------|-------|
| xs | 4px | Icon gaps, chip icon-to-label gaps, gallery dot gaps, compact metadata spacing |
| sm | 8px | Attachment row gaps, field helper gaps, timeline connector gaps, form field internal groups |
| md | 16px | Default page padding, card padding, form field gaps, bottom sheet field gaps, section gaps |
| lg | 24px | Phone page padding, detail sheet padding, hero-to-content overlap rhythm, dialog content padding |
| xl | 32px | Tablet and desktop content padding, split layout gaps, major form groups |
| 2xl | 48px | Empty/error vertical spacing and major detail section breaks |
| 3xl | 64px | Desktop top/bottom inset for no-data, first-load, and wide detail states |

Exceptions:
- Minimum touch target: 44px for back, share, edit, overflow, gallery controls, add photo, attachment upload, preview/download, delete, retry, save, and picker controls.
- Density row heights may use existing Hoomi presets: compact 56px, comfortable 64px, cozy 72px.
- Phone hero/gallery height may use 220-260dp because it is a media content dimension, not a spacing token.
- Form media preview may use 150-180dp on phone and 180-240dp on larger screens.
- Responsive panel minimum widths may use 320px for detail facts and 360px for form columns.
- Detail cards use `HoomiSpacing.radiusMd` 8px. Sheets and dialogs use `HoomiSpacing.radiusXl` 16px maximum. Hero media clips to the page edge on phone and uses 8px radius only in wider split layouts.

Density contract:

| Preset | Padding Token | Gap Token | List Height |
|--------|---------------|-----------|-------------|
| compact | sm | sm | 56px |
| comfortable | md | md | 64px |
| cozy | lg | lg | 72px |

## Typography

Exactly two weights are allowed in Phase 7: regular 400 and semibold 600.

| Role | Size | Weight | Line Height |
|------|------|--------|-------------|
| Label | 14px | 600 | 1.43 |
| Body | 16px | 400 | 1.50 |
| Heading | 20px | 600 | 1.30 |
| Display | 28px | 600 | 1.20 |

Typography rules:
- Use `Theme.of(context).textTheme`; do not hardcode font sizes in item detail, media, or form widgets.
- Use Label for chips, metadata, field labels, validation labels, attachment metadata, timeline dates, retry labels, and destructive warning metadata.
- Use Body for item names in dense rows, form field text, note bodies, empty/error body copy, attachment names, and timeline descriptions.
- Use Heading for detail section headers, form titles, dialog titles, sheet titles, and prominent item names.
- Use Display only for the item name on wide detail layouts or the hero-detail title when the phone sheet leaves enough room; never use Display inside cards, chips, attachment rows, dialogs, sheets, or timeline rows.
- Currency and quantity values use the app text theme and locale-aware formatting. Do not introduce monospace currency styling.
- Letter spacing is 0 unless Material controls apply their default internally.
- Arabic uses the same role mapping and must avoid clipped item names, long attachment names, validation messages, timeline text, and destructive confirmations.

## Color

| Role | Value | Usage |
|------|-------|-------|
| Dominant (60%) | `#FBFAF6` | Item detail background, form background, broad content area |
| Secondary (30%) | `#FFFFFF`, `#F3F1EC` | Detail sections, form surfaces, gallery placeholders, attachment rows, dialogs, sheets |
| Accent (10%) | `#B86B45` | Edit Item, Create Item, Save Item Changes, Add Item Photo, selected primary photo ring, active gallery dot, focused form fields, selected location/tag picker chips |
| Destructive | `#C62828` | Delete Item, Delete Photo, Delete Attachment, destructive confirmation primary action, destructive inline errors only |
| Success | `#2E7D32` | Saved-item confirmation note, successful media upload note, valid upload completion, positive condition/status chips only |
| Warning | `#F9A825` | Unsaved media queue warning, delete impact warning, upload partially failed warning, warranty nearing expiry chips only |
| Info | `#1565C0` | Neutral upload progress, attachment preview status, refreshed detail/list status only |

Accent reserved for:
- Primary item actions: `Create Item`, `Save Item Changes`, `Edit Item`, and `Add Item Photo`.
- Focus rings for form fields, taxonomy picker fields, media picker controls, and attachment upload controls.
- Selected primary photo ring and active gallery dot.
- Selected location and tag picker chips in create/edit forms.
- Pull-to-refresh and detail refresh progress indicator.
- Active Items destination inherited from the shell.

Do not use accent for every icon, every detail row, every attachment card, every timeline marker, every value, every tag chip, every media thumbnail border, or every control. Neutral content uses surface, outline, and `onSurfaceVariant` tokens. Semantic colors are reserved for state meaning, not decoration.

Surface rules:
- Detail sections use `HoomiCard` or equivalent Material surfaces. Do not put detail cards inside another `HoomiCard`.
- Phone hero overlays may use a dark translucent scrim behind back/share controls only over actual media or the designed no-photo placeholder.
- No-photo placeholder uses a warm neutral or accent-soft surface with icon, text, and add action; it must not be an empty gray box.
- Attachment rows use neutral surfaces with file-type icons. Delete uses destructive color only on the delete affordance and confirmation.
- Timeline connectors use outline or neutral surface tones; warning/success/info appear only for semantic status.
- Dark mode uses `HoomiColors.dark`; preserve contrast for media overlays, selected photo rings, attachment rows, destructive actions, and timeline markers.

## Visual Hierarchy

Phone focal point:
- First focal point is the hero photo/gallery or designed no-photo placeholder.
- Second focal point is the item name, value, location breadcrumb, and edit/share actions in the sheet header.
- Third focal point is attachments/media status or maintenance timeline depending on available content.

Tablet focal point:
- First focal point is the item identity summary beside or below the gallery.
- Second focal point is the core facts and location breadcrumb.
- Third focal point is media/attachments and maintenance timeline.

Desktop focal point:
- First focal point is the split gallery plus item identity panel.
- Second focal point is the core facts/form fields.
- Third focal point is advanced collapsed groups, attachments, and maintenance timeline.

Create/edit focal point:
- First focal point is the save action state and required field group.
- Second focal point is inline photo/gallery preview.
- Third focal point is location/tag picker state and queued attachment status.

Loaded-detail hierarchy:
- Screen title or semantic page identity: `Item Details`.
- Item summary: name, condition, quantity, value, tags, and location breadcrumb.
- Media: primary photo/gallery and no-photo add action.
- Core detail sections: identity, location, value, tags, photos, attachments.
- Maintenance timeline: read-only full timeline.
- Advanced collapsed groups: purchase, warranty, insurance, custom fields, notes.

Shape and surface:
- Default card radius: 8px.
- Sheets and dialogs: 16px maximum radius.
- Hero media on phone may edge-align to the top; wider media panels use 8px radius.
- Icon-only controls require localized labels/tooltips.
- Attachment cards/rows use stable dimensions and do not resize when progress, preview, or delete controls appear.
- Avoid decorative gradients, decorative blobs, purely atmospheric artwork, nested cards, and hero-scale typography inside compact panels.

## Interaction Contract

Routing and entry points:
- Add a single canonical shared `/items/:id` detail route inside the authenticated shell.
- Normal tap on an item card opens `/items/:id` only when not in Phase 5 selection mode.
- Long-press on item cards continues to enter selection mode and must not navigate.
- Dashboard recent items open the same `/items/:id` route after Phase 7.
- Add/create route may be `/items/new` or equivalent, but after successful create it must open the saved `/items/:id` detail.
- Edit opens from detail and returns to the saved detail after success.

Detail loading and refresh:
- Initial detail load uses `LoadingView`.
- Not found uses an item-specific empty/not-found state with a return-to-inventory action.
- Total load failure uses `ErrorView` with `Reload Item Details`.
- Refresh preserves the last loaded detail when possible and shows refresh progress without replacing useful content.
- After create, edit, delete, and media mutations, refresh or invalidate item list and dashboard recent item data.

Detail actions:
- `Edit Item` opens the edit form for the current item.
- `Share Item` shares the saved item detail; if platform sharing is unavailable, show a localized unavailable state.
- `Delete Item` opens a confirmation dialog before any backend mutation.
- Duplicate, QR, move, and lend are disabled/deferred if shown and must not call backend routes in Phase 7.

Delete item:
- Delete always opens a confirmation dialog.
- Confirmation copy names the item and explains the user will return to Inventory.
- Destructive action label is `Delete Item`.
- Successful delete returns to the items list and refreshes previous list/dashboard surfaces.
- Failed delete keeps the user on detail or returns to a stable detail state with a retryable error.

Create/edit form:
- Required before saving: name, location, quantity, and value.
- Required-field validation appears inline near the field and does not wait for a snackbar.
- Single scrollable form remains usable with the keyboard open.
- Location uses `LocationSingleSelectPicker`; tags use `TagMultiSelectPicker`.
- Advanced groups are collapsed by default: Purchase, Warranty, Insurance, Custom Fields, Notes/Attachments.
- Submitting disables duplicate submission and keeps field values visible.
- Successful create/edit opens the saved item detail so the user can verify the record and continue with media.
- Failed create/edit keeps the form open, preserves values and queued media, and shows a retryable error.

Photo/gallery behavior:
- Photos are backend attachments with type `photo`, but the UI presents them as a dedicated gallery.
- On create, save the item first, then upload queued photos against the returned item ID.
- The first uploaded photo becomes primary unless the user changes it.
- Users can add/change photos from the inline media preview.
- Users can mark a photo as primary, preview it, and delete it when editing is allowed.
- If an item has no photos, the hero/gallery slot remains visible with a designed placeholder and `Add Item Photo`.
- Upload progress and failures are per-photo when practical; partial media failures do not hide the saved item record.

Non-photo attachments:
- Attachments are managed from a focused sheet/dialog.
- Users can upload, preview/download, and delete non-photo attachments in Phase 7.
- Attachment upload uses multipart form data with fields `file`, `name`, explicit `type` where practical, and optional `primary`.
- Attachment preview/download uses the item attachment endpoint and platform-safe handling.
- Attachment delete always asks for confirmation when the attachment is user-recognizable by name.
- Attachment failure keeps existing attachments visible and shows a retry path for the failed action.

Maintenance timeline:
- Maintenance history appears as a prominent full read-only timeline on the detail page.
- Empty maintenance timeline uses an explicit state that maintenance history will appear here when recorded.
- Do not add maintenance create/edit/delete actions in Phase 7.

Accessibility:
- Back, share, edit, overflow, save, add photo, photo preview, primary photo selection, upload, preview/download, delete, picker options, retry, and disabled/deferred actions have localized tooltip or semantic labels.
- Gallery selected photo and primary photo state are exposed through semantics.
- Required fields expose validation messages to screen readers.
- Delete and attachment warnings are communicated by text and semantics, not color alone.
- Tap targets are at least 44px.
- Keyboard users can reach form fields, section expanders, picker controls, attachment actions, dialog actions, and detail toolbar actions on desktop.
- Arabic mirrors direction-sensitive icons, breadcrumb order, timeline direction, gallery controls, form field alignment, and dialog action order.

## Copywriting Contract

All copy must be localized through ARB files. Existing generic common action keys such as `save`, `cancel`, `ok`, `submit`, `noResults`, and `somethingWentWrong` must not be used as Phase 7 CTAs, empty states, or error states.

| Element | Copy |
|---------|------|
| Detail screen title | Item Details |
| Create screen title | Create Item |
| Edit screen title | Edit Item |
| Primary CTA | Save Item Changes |
| Create primary action | Create Item |
| Detail edit action | Edit Item |
| Detail share action | Share Item |
| Detail delete action | Delete Item |
| Back to inventory action | Back to Inventory |
| Detail loading | Loading item details... |
| Detail refreshing | Refreshing item details... |
| Detail error state | Hoomi could not load this item. Check the connection and try again. |
| Detail retry action | Reload Item Details |
| Detail not found heading | Item not found |
| Detail not found body | This inventory item may have been deleted or is no longer available. |
| No photo heading | No item photos yet |
| No photo body | Add a photo so this item is easier to recognize. |
| Add photo action | Add Item Photo |
| Change photo action | Change Item Photo |
| Set primary photo action | Set as Primary Photo |
| Delete photo action | Delete Photo |
| Photo upload error | This photo could not upload. Keep the item saved and try again. |
| Core section heading | Item Information |
| Location breadcrumb label | Item Location |
| Quantity label | Quantity |
| Value label | Value |
| Tags label | Tags |
| Attachments heading | Attachments |
| Add attachment action | Add Attachment |
| Preview attachment action | Preview Attachment |
| Download attachment action | Download Attachment |
| Delete attachment action | Delete Attachment |
| Attachment empty heading | No attachments yet |
| Attachment empty body | Receipts, manuals, and warranty files will appear here after upload. |
| Attachment upload error | This attachment could not upload. Check the file and try again. |
| Attachment preview error | Hoomi could not open this attachment. Try downloading it instead. |
| Maintenance timeline heading | Maintenance History |
| Maintenance empty heading | No maintenance history yet |
| Maintenance empty body | Maintenance records will appear here when they are available. |
| Purchase group title | Purchase |
| Warranty group title | Warranty |
| Insurance group title | Insurance |
| Custom fields group title | Custom Fields |
| Notes group title | Notes |
| Item name field | Item Name |
| Location field | Location |
| Quantity field | Quantity |
| Value field | Value |
| Required name error | Enter an item name before saving. |
| Required location error | Choose a location before saving this item. |
| Required quantity error | Enter a quantity before saving this item. |
| Required value error | Enter a value before saving this item. |
| Create form error | Hoomi could not create this item. Review the fields and try again. |
| Edit form error | Hoomi could not update this item. Review the fields and try again. |
| Media queue warning | Save the item to upload queued media. |
| Media partial success | The item was saved, but some media still needs attention. |
| Delete item dialog title | Delete Item |
| Delete item confirmation | Delete {itemName}? You will return to Inventory after this item is removed. |
| Delete item confirm action | Delete Item |
| Delete item error | Hoomi could not delete this item. Check the connection and try again. |
| Delete attachment dialog title | Delete Attachment |
| Delete attachment confirmation | Delete {attachmentName}? This file will be removed from the item. |
| Delete attachment confirm action | Delete Attachment |
| Deferred action label | Available in a later phase |
| Destructive confirmation | Delete Item, Delete Photo, and Delete Attachment require named confirmation dialogs before backend mutations run. |

Localization key guidance:
- Add English and Arabic keys for every row above.
- Currency, dates, purchase dates, warranty dates, item counts, photo counts, attachment counts, and timeline dates must use locale-aware formatting and localized plural handling.
- Avoid raw backend labels such as `assetId`, `locationId`, `tagIds`, `primary`, `type`, `full-path`, `labels`, or raw UUIDs in visible copy unless used as secondary support/debug metadata.
- Avoid `Lend`, `Move`, `Generate QR`, `Duplicate Item`, `Scan Barcode`, `Create Report`, and `Manage Subscription` as functional labels in Phase 7.

## Component Contracts

| Component | Required States | Visual Contract |
|-----------|-----------------|-----------------|
| `ItemDetailScreen` | initial loading, loaded, not found, total error, refreshing, delete submitting, RTL | Canonical detail page with shell-safe layout, hero/split media, and tokenized sections |
| `ItemDetailToolbar` | phone overlay, wide inline, sharing, editing, deleting, disabled deferred actions | Back/share/edit/delete controls with 44px targets and localized tooltips |
| `ItemHeroGallery` | primary photo, multiple photos, no photos, upload in progress, failed media, RTL | Phone hero region or wide media panel; no-photo placeholder includes add action |
| `ItemSummaryHeader` | full data, missing value, missing condition, many tags, RTL | Item name, value, quantity, condition, tags, and metadata without clipped text |
| `ItemLocationBreadcrumb` | full path loaded, path missing, path failed, RTL | Uses `/api/v1/items/{id}/path`; names first, IDs hidden unless support metadata |
| `ItemCoreFactsSection` | loaded, missing optional fields, collapsed advanced groups | Core expanded facts with neutral surfaces and no nested cards |
| `ItemAdvancedSection` | purchase, warranty, insurance, custom fields, notes; expanded/collapsed | Advanced groups collapsed by default with stable expanders |
| `ItemAttachmentsSection` | loaded files, empty, uploading, partial failure, deleting, previewing, RTL | Neutral attachment rows/cards with upload, preview/download, delete actions |
| `AttachmentManagerSheet` | empty, queued files, uploading, failed upload, preview/download, delete confirm | Focused sheet/dialog with explicit action labels and stable file rows |
| `AttachmentDeleteDialog` | known filename, submitting, failure | Named warning copy and destructive final action only |
| `MaintenanceTimelineSection` | loaded entries, empty, loading, error, RTL | Prominent read-only timeline with neutral connectors and no edit actions |
| `ItemFormScreen` | create, edit, submitting, validation errors, backend error, queued media, RTL | Single scrollable form with required fields first and collapsed advanced groups |
| `ItemMediaFormPreview` | no media, selected primary, multiple queued, upload pending, upload failed | Inline preview before required fields; warns that create uploads after save |
| `ItemRequiredFieldsSection` | empty, valid, invalid, backend validation error | Name, location, quantity, value fields with inline validation |
| `ItemTaxonomyFields` | locations loaded, tags loaded, picker loading/error/empty, stale IDs, RTL | Reuses Phase 6 location single-select and tag multi-select pickers |
| `ItemDeleteDialog` | item name known, submitting, failure | Named destructive confirmation and return-to-inventory copy |
| `ItemMutationNote` | created, updated, deleted, media partial failure, refresh failed | Compact note using success/warning/info tones with specific recovery copy |
| `ItemsListScreen` integration | normal tap, selection mode, refreshed after mutation | Card tap navigates only outside selection mode; long-press remains selection |
| `RecentItemsSection` integration | recent item tap, refreshed after mutation, RTL | Recent rows navigate to same `/items/:id` route with semantic labels |

## Data and State Display Contract

Backend-aligned display:
- Use `GET /api/v1/items/{id}` for full item detail.
- Use `POST /api/v1/items`, `PUT /api/v1/items/{id}`, `PATCH /api/v1/items/{id}`, and `DELETE /api/v1/items/{id}` for CRUD.
- Use `GET /api/v1/items/{id}/path`, not stale `/api/v1/items/{id}/full-path`, for the location breadcrumb.
- Use `POST /api/v1/items/{id}/attachments`, `GET /api/v1/items/{id}/attachments/{attachment_id}`, `PUT /api/v1/items/{id}/attachments/{attachment_id}`, and `DELETE /api/v1/items/{id}/attachments/{attachment_id}` for attachment behavior where implemented by repository scope.
- Use explicit attachment type `photo` for photos where practical; non-photo files use attachment type behavior.
- Use `GET /api/v1/items/{id}/maintenance` or existing maintenance route only for read-only timeline display if available; do not design maintenance mutation UI in Phase 7.
- Do not call `/items/{id}/duplicate`, `/items/{id}/qrcode`, labelmaker, lending, import, export, floor-plan, or subscription endpoints in Phase 7 UI.

Skeleton/loading:
- Initial full-screen detail loading uses `LoadingView`.
- Gallery skeletons keep media dimensions stable.
- Attachment upload progress keeps existing attachments visible.
- Form submission keeps fields visible and disables only duplicate submission.
- During refresh, keep existing detail content visible and add progress affordance only.

Partial failures:
- Detail data failure with no cached data shows whole-screen `ErrorView`.
- Location path failure shows an inline breadcrumb error while the rest of detail remains usable.
- Photo upload failure shows per-photo retry/remove state and does not discard the saved item.
- Attachment upload/preview/delete failure shows inline file-specific error and keeps the file list stable.
- List/dashboard refresh failure after mutation shows a recovery note without undoing a successful item mutation.

Validation:
- Required fields are name, location, quantity, and value before save.
- Quantity must show a clear numeric validation error.
- Value must show a clear locale-aware numeric/currency validation error.
- Queued media on create must visibly wait until item save succeeds before upload begins.

## Registry Safety

| Registry | Blocks Used | Safety Gate |
|----------|-------------|-------------|
| none | none | not required |

No shadcn or third-party component registry is used. Flutter widgets are implemented locally under `lib/features/items/` and reuse local `lib/core/`, `lib/features/locations/`, and `lib/features/tags/` foundations.

## Checker Sign-Off

- [x] Dimension 1 Copywriting: PASS
- [x] Dimension 2 Visuals: PASS
- [x] Dimension 3 Color: PASS
- [x] Dimension 4 Typography: PASS
- [x] Dimension 5 Spacing: PASS
- [x] Dimension 6 Registry Safety: PASS

**Approval:** approved 2026-05-12
