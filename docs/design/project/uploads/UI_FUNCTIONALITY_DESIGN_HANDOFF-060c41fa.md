# Hoomi Frontend UI Functionality Handoff

This document describes the current Nuxt frontend pages, reusable UI surfaces, options, and user-facing functions so a design agent can rebuild the same product behavior in a new visual system.

It is based on the current `frontend/pages`, `frontend/components`, layout, theme, and route files. Preserve the functional coverage and permission/subscription gates even if the new UI changes layout, styling, or component library.

## Product Model

Hoomi is a home inventory application. The main objects are:

- Collections/homes: the shared inventory workspace selected in the sidebar.
- Items/assets: inventory records with optional parent item, location, tags, quantity, photos, attachments, purchase/warranty/insurance/sold data, custom fields, asset IDs, QR labels, condition, and item type.
- Locations: tree-structured places that contain items and child locations.
- Tags: colored labels applied to items.
- Templates: reusable item presets.
- Maintenance, lending, activity, moves, condition history, reports, shares, subscriptions, roles, notifications, backups, and admin instance settings.

## App Shell

Primary shell: `layouts/default.vue`.

Global layout behavior:

- Uses a collapsible left sidebar on LTR locales and right sidebar on RTL locales (`ar`, `he`).
- Top bar contains mobile sidebar trigger, global item search, notification bell when notification module is enabled, scanner button, profile menu, theme toggle, help/support links, settings/admin links, and sign out.
- Sidebar header greets the user, shows collection selector, and has a Create dropdown.
- Create dropdown actions are permission and subscription gated:
  - Create item/asset.
  - Create location.
  - Create tag.
- Sidebar nav comes from `modules.json` plus Home:
  - Home `/home`.
  - Locations `/locations`.
  - Search/items `/items`.
  - Templates `/templates`.
  - Maintenance `/maintenance`.
  - Calendar `/calendar`.
- Module states matter:
  - Locked modules show a lock icon and are not clickable.
  - Warned modules show an alert icon and page-level downgrade warning banner.
  - Suspended and past-due subscriptions show full-width banners.
- Global singleton modals/dialogs mounted in the layout:
  - Subscription blocked modal.
  - Confirm modal.
  - Outdated app modal.
  - Item create modal.
  - Wipe inventory dialog.
  - Tag create modal.
  - Location create modal.
  - Barcode lookup modal.
  - Quick menu modal.
  - Scanner modal.
  - Collection create/join/invite modals.

Global keyboard/action behavior:

- Global search submits to `/items?q=...`.
- Scanner requests camera permission, then opens scanner dialog.
- Quick menu combines create actions and navigation actions.
- Create shortcuts shown in UI: item `Shift+1`, tag `Shift+2`, location `Shift+3`.

## Current Design System Baseline

The current visual system uses:

- Nuxt 4, Vue, Tailwind, shadcn-vue/Reka primitives, Pinia, VueUse, unplugin-icons Material Design Icons.
- CSS variables in `assets/css/main.css`.
- Fonts:
  - Headline: Manrope.
  - Body: Inter.
- Tailwind semantic colors:
  - `background`, `foreground`, `card`, `popover`, `primary`, `secondary`, `muted`, `accent`, `destructive`, `border`, `input`, `ring`.
  - Sidebar-specific tokens.
  - Surface tokens: `surface-low`, `surface-lowest`, `surface-high`, `surface-highest`.
- MD3 dynamic theme support:
  - `useMD3Theme()` stores seed color and dark mode in local storage.
  - Presets: Purple, Blue, Teal, Red, Orange, Pink.
  - Theme picker supports custom seed color and dark mode toggle.
- Important primitives in `components/ui`:
  - Button, ButtonGroup, Card, Dialog, AlertDialog, Sheet, Drawer, DropdownMenu, Sidebar, Table, Tabs, Select, Switch, Checkbox, Input, Textarea, Badge, Alert, Tooltip, Popover, Command, Pagination, Skeleton, Sonner toast.

New design systems should keep the same interaction patterns: sidebar shell, command/create actions, card/table dual inventory view, modal forms, confirmation flows, toasts, loading/skeleton states, responsive mobile sidebars, and RTL support.

## Public And Authentication Pages

### `/`

Landing page. Uses instance-configured landing content.

- If landing content is custom HTML code mode, renders sanitized/custom content.
- Otherwise renders default landing sections:
  - Navigation.
  - Hero.
  - Features.
  - Pricing.
  - Testimonials.
  - CTA.
- Admin can configure this via `/admin/landing-page`.

### `/login`

Auth layout page.

- Supports login and registration mode.
- Login form: email, password, optional demo handling, optional OIDC provider buttons.
- Registration form: name, email, password, optional invitation/group token.
- Handles blocked users, 2FA redirects, and registration availability from status.
- Footer links come from branding/login page links.

### `/forgot-password`

Auth layout page with forgot-password form.

### `/2fa`

Two-factor verification page.

- Card with tabs:
  - TOTP code.
  - Recovery code.
- Verify buttons submit to auth context.
- Back to login link.

### `/blocked`

Blocked account page.

- Shows blocked account status.
- If no pending request, user can submit an unblock request message.
- If denied, can submit a new request and sees denial reason.
- If pending, shows review status.
- Sign out action.

### `/subscribe`

Subscription selection page.

- Shows pricing grid.
- Supports free tier self-selection if enabled.
- Supports Stripe checkout if configured.
- Shows restricted-state messaging when no user-selectable tier/payment path is available.

### `/subscribe/success`

Empty layout card that polls/refreshes subscription state, then redirects after activation.

### `/no-collections`

Empty state for users with no collections.

- Create collection.
- Join collection by invitation.

## Home Dashboard

### `/home`

Dashboard grid built from `modules.json`.

Visible widgets are subscription/module-gated:

- Value by Category.
- Value by Location.
- Maintenance Costs.
- Top Value Assets.
- Warranty Pulse.
- Upcoming Maintenance.
- Lent Items.

Widget behavior:

- Dashboard cards load stats from API classes.
- Cards link to related items, locations, maintenance, warranties, or lending where applicable.
- Layout is a responsive bento grid: main, side, and bottom sections.

## Inventory Pages

### `/items`

Search/list page for inventory items.

Primary controls:

- Search input and Search button.
- Location filter multi-select.
- Tag filter multi-select.
- Options popover:
  - Include archived.
  - Enable custom field selector.
  - Negate tags.
  - Only without photo.
  - Only with photo.
  - Order by name, created date, or updated date.
  - Reset search.
- Tips popover with query syntax hints.
- Custom field filters when enabled:
  - Select field.
  - Select field value.
  - Add/remove field filters.
- Supports `#assetId` search with asset ID parsing feedback.
- Syncs search state to query params: `q`, `loc`, `tag`, `fields`, `archived`, `fieldSelector`, `negateTags`, `onlyWithoutPhoto`, `onlyWithPhoto`, `orderBy`, `page`.
- Results render through `ItemViewSelectable`.

Item results:

- User can switch between card and table views.
- View preference is persisted.
- Table has configurable columns, pagination, page size, row expansion, selection, quick actions, and bulk actions.
- Bulk actions support set location, add tags, remove tags, and set field/quantity.
- Per-item dropdown supports open, edit, duplicate, delete, export selected table rows as CSV/JSON, and multi-open where applicable.

### Item create modal

Global dialog from `components/Item/CreateModal.vue`.

Fields and options:

- Name, quantity, location, parent item, tags.
- Template selector with template details preview and clear/restore template.
- Item type: durable or consumable.
- Condition: new, good, fair, poor.
- Low stock threshold for consumables.
- Description/notes and other main item fields.
- Upload/select photo, camera capture, image preview, rotate image, delete image, set primary.
- Receipt OCR can apply purchase fields.
- QR scanner and barcode lookup entry points.
- Duplicate detection dialog allows creating anyway.
- Actions:
  - Create and close.
  - Create and add another.

### `/item/:id`

Item detail parent page.

Header:

- Breadcrumb path through location/item hierarchy.
- Item icon, name, tags, created/updated dates.
- Asset label/QR label maker.
- Create subitem.
- More actions:
  - Duplicate.
  - Save as template.
  - Delete.
- Markdown description.

Tabs:

- Details `/item/:id`.
- Maintenance `/item/:id/maintenance`.
- Activity log `/item/:id/activity`.
- Move history `/item/:id/moves`.
- Lending history `/item/:id/lending`.
- Condition history `/item/:id/history`.
- Edit `/item/:id/edit` when user can edit items.

Details tab:

- Details card with show-empty toggle and copy-current-URL action.
- Quantity has inline decrement/increment buttons.
- Photos gallery opens image dialog.
- Attachments grouped into manuals, attachments, warranty files, and receipts.
- Purchase details.
- Warranty details.
- Insurance details when insured.
- Sold details.
- QR code card when asset ID exists, with print QR action.
- Child/subitems list through `ItemViewSelectable`.

### `/item/:id/edit`

Item edit page.

Controls:

- Sticky advanced-view switch and Save button.
- Duplicate warning banner when save detects likely duplicates:
  - Save anyway.
  - Cancel/dismiss.
  - Acknowledged state with dismiss.
- Main fields:
  - Location selector.
  - Parent item selector/search.
  - Sync child item locations switch.
  - Tag selector.
  - Item type durable/consumable.
  - Condition new/good/fair/poor.
  - Low stock threshold for consumables.
  - Name.
  - Quantity.
  - Description markdown editor.
  - Serial number.
  - Model number.
  - Manufacturer.
  - Notes markdown editor.
  - Insured switch.
  - Archived switch.
  - Asset ID.
- Advanced custom fields:
  - Add field.
  - Name/value pairs.
  - Delete field.
- Attachments:
  - Drag/drop zones for photos, warranty, manuals, attachments, receipts.
  - File picker.
  - Camera capture.
  - Attachment list with view image, delete, and edit metadata.
  - Attachment edit dialog: title, type, primary photo switch.
- Advanced purchase fields:
  - Receipt OCR.
  - Purchased from, purchase price, purchase date.
- Advanced warranty fields:
  - Lifetime warranty, warranty expiry, warranty details.
  - Hidden for consumable item type.
- Insurance fields when insured:
  - Provider, policy number, start/end dates, value, notes.
- Advanced sold fields:
  - Sold to, sold price, sold at.

### `/item/:id/activity`

Activity log timeline.

- Loads paginated item activity.
- Event types: created, deleted, move, condition change, field change.
- Color-coded dots.
- Load more button.

### `/item/:id/moves`

Move history timeline.

- Loads only move activity.
- Shows old location/value to new location/value with timestamp.
- Load more button.

### `/item/:id/history`

Condition history timeline.

- Loading skeleton.
- Empty state.
- Timeline with condition dots:
  - New green.
  - Good blue.
  - Fair yellow.
  - Poor red.
- Shows relative date, absolute date tooltip, actor/system label, and notes.

### `/item/:id/lending`

Lending management.

- Current loan banner if item is actively lent.
- Mark returned action.
- Lend item dialog:
  - Borrower name.
  - Lent date.
  - Expected return date.
  - Notes.
- Return dialog:
  - Return notes.
- Lending history table:
  - Borrower, lent date, expected return, returned date/status, notes.
  - Delete lending record if permitted.

### `/item/:id/maintenance`

Delegates to `Maintenance/ListView.vue` for maintenance records for the item.

### `/locations`

Location tree page.

- Fetches location tree with item counts.
- Controls:
  - Expand all.
  - Collapse all.
  - Show/hide items in tree.
- Tree root has create-location action.
- Nodes support nested open/closed state, links to location detail pages, and item display when enabled.

### `/location/:id`

Location detail page.

- Header card with location name, description, and action buttons.
- Actions:
  - Create item in this location.
  - Edit location.
  - Delete location.
- Edit dialog/form:
  - Name.
  - Description.
  - Parent location selector.
- Shows item list in this location.
- Shows child locations as location cards.

### `/tag/:id`

Tag detail page.

- Header card with tag color/name.
- Edit tag dialog:
  - Name.
  - Description.
  - Color selector.
- Delete tag action.
- Shows items with that tag through `ItemViewSelectable`.

### `/templates`

Templates list page.

- Shows template cards.
- Create template action.
- Empty state with create action.

Template create modal:

- Template name/description.
- Default fields:
  - Insured.
  - Lifetime warranty.
  - Warranty details.
  - Custom template fields.
- Add/remove fields.

Template card:

- View/edit template by route.
- Duplicate template.
- Delete template.

### `/template/:id`

Template detail/edit route. Preserve ability to inspect and manage a single item template.

### `/maintenance`

Maintenance list route. Delegates to `Maintenance/ListView.vue` for scheduled/completed maintenance work across items.

### `/calendar`

Calendar route. Delegates to `Calendar/CalendarView.vue`.

Expected behavior:

- Month/week calendar views.
- Filters for all, maintenance, warranty.
- Today navigation.
- Event cards for maintenance and warranties, including overdue/urgent state.

### `/assets/:id`

Asset ID lookup page.

- Loads one or more items for an asset ID.
- Shows not-found messaging or item cards.

### `/a/:id`

Alias/redirect-style asset route. Preserve as a short-link entry for assets.

### `/label/:id`

QR/label route. Renders a page QR code for the given ID.

## Reports And Tools

### `/reports`

Insurance report page.

- Filters:
  - Location.
  - Tag.
- Preview table before download.
- Shows loading, empty, and preview states.
- Download insurance report action opens generated report URL.

### `/reports/label-generator`

Printable asset label generator.

Inputs/options:

- Label sheet dimensions and spacing.
- Rows/columns/margins.
- QR code sizing.
- Start position/count.
- Replace-Hoomi behavior:
  - Show.
  - Item no name and no location.
  - Item no name.
  - Item no location.
  - Always replace.
- Custom replacement text.
- Generates paginated printable pages from items ordered by asset ID.
- Labels can show QR code, asset ID, item name, and location depending on settings.

### Settings Tools `/settings/tools`

Collection-level reports/tools hub.

Report tools:

- Asset labels -> `/reports/label-generator`.
- Bill of materials download.
- Insurance report -> `/reports`.

Import/export:

- Import CSV.
- Export CSV.

Data actions:

- Ensure asset IDs.
- Ensure import references.
- Zero/repair datetime fields.
- Set primary photo.
- Create missing thumbnails.
- Wipe inventory with confirmation/config.

### `/settings/imports`

Simpler import/export page:

- Export CSV.
- Import CSV dialog.

### `/settings/trash`

Trash empty-state page for items deleted in the last 30 days. Currently only describes the area and empty state.

## Shared Links

### `/settings/shares`

Manage public/shared inventory links.

Create share:

- Optional location scope.
- Optional tag scope exists in loaded data but current form focuses location.
- Optional expiry input.
- Creates share token and displays generated `/shared/:token` link.

Existing shares:

- Share cards show scope, expiry, token/link.
- Copy link.
- Revoke share.

### `/shared/:token`

Public shared inventory view.

- Empty layout, no authenticated shell.
- Loads shared inventory by token.
- Shows collection/share header and shared item cards/table.
- Handles invalid/expired token state.

## Account Pages

Parent: `/account`.

Responsive account sidebar:

- Profile `/account/profile`.
- Security `/account/security`.
- Appearance `/account/appearance`.
- Notifications `/account/notifications`.
- API Keys `/account/api-keys`.
- Homes `/account/homes`.

### `/account/profile`

Profile/preferences page.

- User profile/account details.
- Change password dialog.
- Language selector.
- Duplicate item default settings dialog.
- Delete account danger zone.

### `/account/security`

Personal security page.

- Two-factor setup/management.
- Recovery codes.
- WebAuthn/passkey management.
- Linked accounts.

### `/account/appearance`

User appearance/preferences page.

- Theme picker with MD3 seed color and dark mode.
- Date format select.
- Time format select.
- Timezone select with auto-detected option.
- Legacy image-fit preference reset/action.

### `/account/notifications`

Notification preferences page. Uses `NotificationPreferences.vue`.

### `/account/api-keys`

Personal API keys page.

- List active keys, created date, expiry, module permissions, last used, expired state.
- Create API key dialog:
  - Name.
  - Optional expiry date.
  - Module permissions.
  - Per module read-only/read-write access.
- Created-key one-time reveal with copy action.
- Revoke key confirmation dialog.

### `/account/homes`

Homes/collections membership page.

- Lists user homes/collections.
- Shows active collection and basic membership info.

## Collection Settings Pages

Parent: `/settings`.

Responsive collection settings sidebar:

- Home Settings `/settings/general`.
- People `/settings/members`.
- Invites `/settings/invites`.
- Roles & Permissions `/settings/roles`.
- Notifications `/settings/notifiers`.
- Shared Links `/settings/shares`.
- Reports & Tools `/settings/tools`.
- Imports / Exports `/settings/imports`.
- Trash `/settings/trash`.
- Subscription `/settings/subscription`.

Nav visibility is permission/module gated.

### `/settings/general`

Collection settings.

- Load and edit selected collection.
- Name.
- Currency.
- Other group defaults.
- Save button.

### `/settings/members`

Collection member management.

- Search members.
- Sort table by name, email, role, joined date, 2FA.
- Handles grouped-by-home and standard table modes.
- Role select for members when permitted.
- Remove member action.
- Shows superuser and 2FA status.

### `/settings/invites`

Collection invitations.

- Create invite action opens global invite modal.
- Lists invitations as mobile cards and desktop table.
- Shows token, expiry, remaining uses.
- Delete invite.

### `/settings/roles`

Roles and permissions management.

- Load roles and permission categories.
- Create role.
- Edit role.
- Delete role when allowed.
- Form fields: name, description, permissions.
- Toggle individual permission.
- Toggle whole permission category.
- Role cards show assigned user count and permission switches.

### `/settings/notifiers`

Notification endpoint management.

- List notifiers.
- Create/edit notifier dialog:
  - Name.
  - URL.
  - Enabled status.
- Test notifier.
- Delete notifier.
- Telegram wizard entry.

### `/settings/notification-log`

Notification delivery log.

- Filters:
  - Topic.
  - Status: all, sent, failed.
- Clear history.
- Table of events with status/error/date.

### `/settings/subscription`

Current subscription management.

- Current plan card.
- Status badges.
- Usage meters for plan limits.
- Module availability/warnings.
- Manage billing portal action.
- Cancel subscription confirmation.
- Upgrade/downgrade actions with downgrade confirmation.
- Billing history table with event date, type, amount, status.
- Show more/less history.

### `/settings/notifications`, `/settings/auth`, `/settings/ai-access`, `/settings/backup`, `/settings/branding`, `/settings/datetime`, `/settings/security`, `/settings/support-links`, `/settings/theme`

Thin redirect/compatibility routes that keep older URLs valid by forwarding into the current settings/account/admin areas.

## Collection Management Routes

Parent: `/collection`.

This is an older collection management wrapper with button tabs:

- Members `/collection/members`.
- Invites `/collection/invites`.
- Notifiers `/collection/notifiers`.
- Settings `/collection/settings`.
- Tools `/collection/tools`.

Header action:

- Leave collection if other members exist.
- Delete collection if current user is the only member.

The nested pages mirror the collection settings pages above.

## Admin Pages

Parent: `/admin`.

Responsive admin sidebar:

- Instance Settings `/admin/settings`.
- Users `/admin/users`.
- Subscriptions `/admin/subscriptions`.
- Collections `/admin/collections`.
- Branding `/admin/branding`.
- Authentication `/admin/auth`.
- AI Access `/admin/ai-access`.
- Support Links `/admin/support-links`.
- Backup & Restore `/admin/backup`.
- Unblock Requests `/admin/unblock-requests`.
- Modules `/admin/modules`.

Unblock requests nav item shows a count badge.

### `/admin/settings`

Instance settings.

- Registration:
  - Allow registration.
  - Invite only.
- Security:
  - Require 2FA for all users.
- Collection defaults:
  - Default currency.
  - Default timezone.
- Limits:
  - Default storage limit.
  - Max collections/members or related resource limits.
- Subscription system:
  - Enable subscriptions.
  - Enable self-select free tier.
  - Owner role management.
  - Stripe billing portal/config link.
- Landing page:
  - Enable landing page.
  - Link to landing page editor.
- Save settings.

### `/admin/users`

Global user management.

- Search users.
- Sort by name, email, homes, joined date, 2FA.
- Shows each user's homes/collections.
- Per-home role select.
- Block/unblock user with confirmation.
- Delete/remove user with confirmation.

### `/admin/subscriptions`

Admin subscription management.

Tier management:

- List tiers in table/cards.
- Create tier.
- Edit tier.
- Delete tier.
- Tier fields include:
  - Name.
  - Slug.
  - Active switch.
  - Max collections.
  - Storage limit MB.
  - AI calls per month.
  - API requests per minute.
  - Max members per collection.
  - Max guests per collection.
  - Price/currency.
  - Trial duration.
  - Stripe link.

User subscription management:

- List users with current tier/status/assigned-by/expiry/notes.
- Manage user sheet:
  - Assign active tier.
  - Expiration date or no expiration.
  - Quick add 30 days, 3 months, 1 year.
  - Notes.
- Bulk assign default/free subscriptions.
- Warn before overriding Stripe-managed subscriptions.

### `/admin/collections`

Global collection management.

- Search collections.
- Sort by name, owners, member count, created date, require 2FA.
- Copy collection ID.
- View members.
- Delete collection.
- Table and mobile card layouts.

### `/admin/branding`

Branding/login links.

- App name form.
- Logo upload/delete.
- Login page links list:
  - Icon select.
  - Label.
  - URL.
  - Add/remove link.
  - Save links.

### `/admin/auth`

Authentication providers page.

- Lists auth providers.
- Uses provider list/form components.
- Supports configuring authentication provider entries.

### `/admin/ai-access`

Instance-level AI/MCP access.

- Enable AI access switch.
- Save MCP/API key config.
- List API keys across users.
- Create API key dialog:
  - Name.
  - Expiry.
  - Module permissions.
  - Read-only/read-write access.
- One-time key reveal and copy.
- Revoke key confirmation.

### `/admin/support-links`

Support/help link configuration.

- Docs URL.
- Bug report URL.
- Feature request URL.
- Additional support links:
  - Label.
  - URL.
  - Icon.
  - Add/remove.
- Save.

### `/admin/backup`

Backup and restore.

Tabs:

- Export.
- Import.
- Schedules.

Export:

- Select modules.
- Start export job.
- Shows active job progress.
- Lists backup files with download/delete.

Import:

- Drag/drop or choose `.zip`.
- Validate archive.
- Show import config with module selection and strategy.
- Start import job.
- Shows active job progress.

Schedules:

- List backup schedules.
- Create/edit schedule.
- Enable/disable schedule.
- Delete schedule.
- Test destinations.

### `/admin/unblock-requests`

User unblock request queue.

- Filter tabs: pending, approved, denied/all depending implementation.
- Request cards show user/message/status.
- Approve request.
- Deny request with reason.
- Cancel deny inline form.

### `/admin/modules`

Module status and controls.

- Loads module status.
- Shows current and latest version/update availability.
- Module cards with icon, enabled state, warning/locked state, and switches.
- Admin can toggle modules where allowed.

### `/admin/landing-page`

Landing page editor.

- Save action.
- Mode tabs:
  - Visual.
  - Code.
- Code mode:
  - Code editor.
  - Preview action.
- Visual mode:
  - Hero section: title, subtitle/body, CTA text, CTA link.
  - Features section: add/remove features, icon name, title, description.
  - Testimonials section: add/remove testimonials, quote/body, author name, author title.
  - CTA section: heading, subheading, button text, button link.
  - Pricing section note/read-only because pricing is managed by subscription tiers.

## Reusable Component Behavior To Preserve

Core base components:

- `Base/Container.vue`: consistent page width/padding wrapper.
- `Base/Card.vue`: titled card with optional description, collapsible support, title actions, and content slots.
- `Base/SectionHeader.vue`: reusable section heading pattern.
- `global/DetailsSection`: label/value detail rows with slots for custom values.
- `global/StatCard`: metric card.
- `global/CopyText`: copy-to-clipboard action.
- `global/Currency` and `global/DateTime`: formatted display components.
- `global/Markdown`: markdown rendering.
- `global/DropZone`: drag/drop target.
- `global/LabelMaker` and `global/PageQRCode`: QR/label utilities.

Selector components:

- `Location/Selector`: combobox with search/clear.
- `Item/Selector`: item combobox with async search, clear, exclude list.
- `Tag/Selector`: tag selection.
- `Template/Selector`: template combobox with selected template event.
- `Collection/Selector`: sidebar collection switcher with collection management links.

Inventory views:

- `Item/Card`: compact item card with image/thumbnail and metadata.
- `Item/View/Selectable`: wraps card/table view toggle and item list controls.
- `Item/View/table/data-table`: table view with column order settings, page size, quick actions, row selection, bulk bar, expansion, and pagination.
- `Item/BulkActionBar`: bulk set location, add tags, remove tags, set field.
- `Item/ImageDialog`: image preview/delete.
- `Item/BarcodeModal`: barcode product lookup and create item from selected product.
- `Item/ReceiptOCR`: upload receipt, show limit warning/403 handling, apply extracted purchase fields.
- `Item/CameraCapture`: open camera, capture photo, fallback file input.
- `Item/DuplicateSettings`: duplicate options for maintenance, attachments, custom fields, child items, quantity/name behavior.

Collection/location/tag modals:

- Create collection.
- Join collection.
- Create invite.
- Create location.
- Create tag.

Notifications:

- Notification bell.
- Notification item.
- Notification preferences.
- Telegram wizard.

Backup:

- Progress banner.
- Module selector.
- Import config.
- Schedule card/editor.
- Destination form.
- Time picker.

## Permission And Subscription Rules

Do not treat UI controls as always visible. The current UI gates actions with `usePermissions()` and `useSubscription()`:

- Item create/edit/delete actions require item permissions.
- Location/tag/member/role/share/notifier/report/tool actions require matching permissions.
- Settings nav items appear only if user has permission or admin role.
- Admin section requires auth, subscription, and admin middleware.
- Notifications UI appears only when notifications module is enabled.
- Module nav and dashboard widgets are hidden, locked, or warned based on subscription/module status.
- Subscription suspended/past-due/warned states show banners.

## Responsive And Accessibility Expectations

Preserve these interaction behaviors:

- Mobile sidebars for account/settings/admin.
- Desktop sticky sidebars for account/settings/admin.
- Main app sidebar collapses to icon rail.
- Most data tables need mobile card alternatives or horizontal scroll.
- Dialogs must be keyboard accessible.
- Destructive actions require confirmation.
- Long names, URLs, IDs, and table values must wrap/truncate without breaking layout.
- RTL locales should flip sidebar side and document direction.
- Loading states should use skeletons/spinners where the current app does.
- Empty states should provide the next available action when the user can act.

## Route Inventory

Public/auth:

- `/`
- `/login`
- `/forgot-password`
- `/2fa`
- `/blocked`
- `/subscribe`
- `/subscribe/success`
- `/no-collections`

App:

- `/home`
- `/items`
- `/locations`
- `/location/:id`
- `/tag/:id`
- `/assets/:id`
- `/a/:id`
- `/label/:id`
- `/templates`
- `/template/:id`
- `/maintenance`
- `/calendar`
- `/reports`
- `/reports/label-generator`
- `/shared/:token`

Item detail:

- `/item/:id`
- `/item/:id/edit`
- `/item/:id/maintenance`
- `/item/:id/activity`
- `/item/:id/moves`
- `/item/:id/lending`
- `/item/:id/history`

Account:

- `/account`
- `/account/profile`
- `/account/security`
- `/account/appearance`
- `/account/notifications`
- `/account/api-keys`
- `/account/homes`

Collection settings:

- `/settings`
- `/settings/general`
- `/settings/members`
- `/settings/invites`
- `/settings/roles`
- `/settings/notifiers`
- `/settings/notification-log`
- `/settings/shares`
- `/settings/tools`
- `/settings/imports`
- `/settings/trash`
- `/settings/subscription`
- Compatibility routes: `/settings/auth`, `/settings/ai-access`, `/settings/backup`, `/settings/branding`, `/settings/datetime`, `/settings/notifications`, `/settings/security`, `/settings/support-links`, `/settings/theme`.

Collection legacy wrapper:

- `/collection`
- `/collection/members`
- `/collection/invites`
- `/collection/notifiers`
- `/collection/settings`
- `/collection/tools`

Admin:

- `/admin`
- `/admin/settings`
- `/admin/users`
- `/admin/subscriptions`
- `/admin/collections`
- `/admin/branding`
- `/admin/auth`
- `/admin/ai-access`
- `/admin/support-links`
- `/admin/backup`
- `/admin/unblock-requests`
- `/admin/modules`
- `/admin/landing-page`
- Compatibility route: `/admin/roles`.
