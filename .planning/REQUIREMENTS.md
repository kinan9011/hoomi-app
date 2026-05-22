# Requirements: Hoomi Flutter App — v3.0 Complete Web Frontend Parity

**Defined:** 2026-05-20
**Core Value:** Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.
**Web source:** `/home/kinan/Other/Develope/Hoomi-Test/hoomi/frontend`
**Reference:** `UI_FUNCTIONALITY_DESIGN_HANDOFF.md`

---

## v2.0 Requirements — All Validated ✓

*(Archived to traceability table below — all 47 requirements delivered across Phases 33–40)*

---

## v3.0 Requirements

Requirements derived from systematic comparison of every web frontend page, component, and behavior against the current Flutter app. Each requirement = a verifiable user-facing capability gap or incomplete port.

### AUTH — Authentication & Public Flows

- [ ] **AUTH-01**: User sees correct validation feedback and error messages for all auth form fields (login, register, forgot-password, 2FA) matching web field-level rules
- [ ] **AUTH-02**: User can complete the full registration flow with all web form fields and validation (name, email, password, confirm-password, terms acceptance)
- [ ] **AUTH-03**: User sees blocked-account screen with all web options (unblock request action, contact info display)
- [ ] **AUTH-04**: User can complete subscribe/paywall flow matching web `/subscribe` and `/subscribe/success` states

### ITEM — Item Detail Screen

- [ ] **ITEM-01**: User can view Move History tab in item detail showing location-change timeline (old→new location with timestamps, load-more pagination) — web: `/item/:id/moves`
- [ ] **ITEM-02**: User can view and navigate to subitems (child items) list from item detail Details tab
- [ ] **ITEM-03**: User can view attachments grouped by type (manuals, attachments, warranty files, receipts) in item detail
- [ ] **ITEM-04**: User can view purchase details section (price, purchased-from, purchased-at date, lifetime-warranty flag)
- [ ] **ITEM-05**: User can view warranty details section (warranty-expires date, warranty notes)
- [ ] **ITEM-06**: User can view insurance details section when item is marked as insured
- [ ] **ITEM-07**: User can view sold/disposed details section when item is sold
- [ ] **ITEM-08**: User can view QR/asset-ID card with print action when item has an asset ID assigned
- [ ] **ITEM-09**: User can inline-increment and inline-decrement item quantity from Details tab without opening edit form
- [ ] **ITEM-10**: User can duplicate an item with configurable options (copy maintenance records, attachments, custom fields, child items; name-suffix and quantity behavior)
- [ ] **ITEM-11**: User can save an item as a template from item detail actions menu
- [ ] **ITEM-12**: User can create a sub-item directly from item detail header action
- [ ] **ITEM-13**: User can toggle show/hide empty fields in item Details tab

### ITEMS — Items List Screen

- [ ] **ITEMS-01**: User can search items using `#assetId` syntax with asset-ID parsing feedback in search bar
- [ ] **ITEMS-02**: User can add custom-field filters (select field + select field value, add/remove multiple filter rows)
- [ ] **ITEMS-03**: User can enable "negate tags" filter option to exclude items with selected tags
- [ ] **ITEMS-04**: User can filter by "only without photo" or "only with photo" options
- [ ] **ITEMS-05**: User can sort items by name, created date, or updated date from options
- [ ] **ITEMS-06**: User can reset all active search/filter state via a single reset action
- [ ] **ITEMS-07**: User can export selected table-view rows as CSV or JSON file
- [ ] **ITEMS-08**: User can save an item as template from per-item action dropdown in list
- [ ] **ITEMS-09**: User can duplicate an item with options from per-item action dropdown in list
- [ ] **ITEMS-10**: User can see query-syntax tips (popover or help dialog) from items list screen

### LOC — Locations & Tags

- [ ] **LOC-01**: User can view complete location detail matching web `/location/:id` — items at this location list, sub-locations list, metadata, all CRUD actions
- [ ] **LOC-02**: User can view complete tag detail matching web `/tag/:id` — items with this tag (paginated), tag color/metadata, edit and delete actions
- [ ] **LOC-03**: User can access, view, and interact with floor plan from location detail (view image, upload/replace plan image, pin items to floor plan)

### TMPL — Templates

- [ ] **TMPL-01**: User can view an individual template detail screen showing all template fields and metadata — web: `/template/:id`
- [ ] **TMPL-02**: User can create a new item from a specific template via the template detail screen
- [ ] **TMPL-03**: User can edit a template's fields and metadata from the template detail screen

### RPT — Reports & Tools

- [ ] **RPT-01**: User can configure and generate printable asset label sheets with all web options (sheet dimensions, rows/columns/margins, QR code sizing, start position/count, replace-Hoomi behavior mode, custom replacement text)
- [ ] **RPT-02**: User can download a Bill of Materials report (CSV/printable) for the current collection
- [ ] **RPT-03**: User can generate and view/download an insurance report for the current collection
- [ ] **RPT-04**: User can run all data-action tools from Settings → Tools: ensure asset IDs, ensure import references, zero/repair datetime fields, set primary photo, create missing thumbnails

### SHARE — Shared Links

- [ ] **SHARE-01**: User can view a shared item via public token URL (`/shared/:token`) without authentication, seeing the item details as configured by the sharer
- [ ] **SHARE-02**: User can create, view, copy link, and delete share links from Settings → Shares, matching web `/settings/shares` options (expiry, permissions)

### SET — Collection Settings

- [ ] **SET-01**: User can view notification history log (list of past sent notifications with type, target, timestamp, status) from collection settings
- [ ] **SET-02**: User can manage all notifier types matching web — create/edit/delete/test notifiers for Discord, Slack, Telegram, Gotify, Generic Webhook, and other supported types
- [ ] **SET-03**: User can manage collection subscription from settings with all web options (current plan display, upgrade/downgrade action, billing cycle, payment info link)

### ACCT — Account & Profile

- [ ] **ACCT-01**: User can edit all profile fields matching web `/account/profile` — display name, email, avatar upload/remove, language, currency, date/time format preferences
- [ ] **ACCT-02**: User can manage security settings matching web `/account/security` — change password, view active sessions list, revoke individual sessions or all sessions
- [ ] **ACCT-03**: User can create, view, copy, and delete personal API keys matching web `/account/api-keys` — shows key name, created date, last-used, and scopes

### ADMIN — Admin Panel

- [ ] **ADMIN-01**: Superuser can manage support links (create, edit, delete, reorder) from admin panel matching web `/admin/support-links`
- [ ] **ADMIN-02**: All existing admin screens are verified complete against web — users, subscriptions, collections, branding, auth providers, AI access, backup schedule/config, unblock requests, modules, landing-page editor

### NOTIF — Notifications

- [ ] **NOTIF-01**: User can view notification list with all web actions: mark single as read, mark all as read, delete notification, filter/group by type
- [ ] **NOTIF-02**: User can configure notification preferences for all notification event types matching web `/account/notifications` behavior

### CAL — Calendar

- [ ] **CAL-01**: User can use calendar with all web features: month and list/agenda views, maintenance events displayed, click-through to item detail, date-range navigation, event color coding by type

### MAINT — Maintenance

- [ ] **MAINT-01**: User can manage maintenance tasks with all web features: create, edit, mark complete, snooze, filter by status (scheduled/overdue/completed) and due-date range, navigate to linked item

### ANA — Analytics

- [ ] **ANA-01**: User can view all analytics chart types and their filter/drill-down options matching web — location breakdown, tag breakdown, value over time, maintenance cost, condition distribution, label stats, purchase date histogram

---

---

## v4.0 Requirements — Pantry Module

Requirements derived from the pantry module backend API (78 REST endpoints across 4 domains) and Vue frontend (50+ pages/components). Source: `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/pantry`.

### PINF — Pantry Shared Infrastructure

- [ ] **PINF-01**: Shared pantry enums (PantryUnit, MealSlot, ShoppingListStatus, RecipeReadinessStatus), API path constants, and WebSocket event variants are defined and usable by all pantry sub-features
- [ ] **PINF-02**: Pantry sub-routes are registered in GoRouter with AppRoutes constants for all food/supplies/shopping/recipes detail/create/category screens

### FOOD — Food Inventory

- [ ] **FOOD-01**: User can view food dashboard with stats (total items, expiring soon, stock value, health score), quick filters, and recent items list
- [ ] **FOOD-02**: User can browse all food items with pagination, category/location/status filters (expired, expiring, low stock), and pull-to-refresh
- [x] **FOOD-03**: User can create a food item with name, description, category, location, unit, low-stock threshold, barcode, notes, icon, image, and first batch (quantity + expiry + price)
- [x] **FOOD-04**: User can view food item detail showing aggregated quantity/expiry/price from batches, warnings, and price history
- [x] **FOOD-05**: User can consume food (FEFO across batches) and mark items fully consumed
- [x] **FOOD-06**: User can CRUD food batches per item (add, edit quantity/expiry/price, delete)
- [x] **FOOD-07**: User can CRUD food categories with item counts displayed
- [x] **FOOD-08**: User can scan a barcode to look up food item info from OpenFoodFacts
- [x] **FOOD-09**: User can view food safety warnings matched to their items
- [ ] **FOOD-10**: User can view food audit log (added/consumed/restocked/deleted history)

### SUPP — Supplies (Non-Food Consumables)

- [ ] **SUPP-01**: User can browse supplies items with pagination and category filters
- [ ] **SUPP-02**: User can create/edit/delete supplies items with name, description, category, location, unit, low-stock threshold, notes
- [ ] **SUPP-03**: User can restock supplies items and CRUD batches per item
- [ ] **SUPP-04**: User can CRUD supplies categories with item counts displayed

### SHOP — Shopping Lists

- [ ] **SHOP-01**: User can view shopping lists grouped by status (active/completed/archived) with create action
- [ ] **SHOP-02**: User can view shopping list detail with items checklist, toggle check, add items, and budget progress
- [ ] **SHOP-03**: User can complete a shopping list with per-item actions (add new food/supplies, link to existing, skip)
- [ ] **SHOP-04**: User can save a list as template and create new lists from templates
- [ ] **SHOP-05**: User can CRUD stores with address, color, logo, aisle management, and category-aisle mapping
- [ ] **SHOP-06**: User can view store-optimized shopping trip (items grouped by aisle, check-off mode)
- [ ] **SHOP-07**: User can view shopping analytics: spending overview, frequency table, seasonal suggestions
- [ ] **SHOP-08**: Shopping list detail updates in real-time via SSE when another user modifies the list
- [ ] **SHOP-09**: Shopping items auto-link to food/supplies items by name when created

### RECP — Recipes

- [ ] **RECP-01**: User can browse recipes with search, category/tag/favorites filters, and readiness indicators
- [ ] **RECP-02**: User can create a recipe manually (name, description, servings, prep/cook time, cuisine, calories, nutrition, instructions) or import from URL via web scraper
- [ ] **RECP-03**: User can CRUD recipe ingredients with quantity, unit, optional flag, and link to food/supplies items
- [ ] **RECP-04**: User can CRUD recipe steps with title, body, position, duration, sub-steps, and step photos; reorder steps
- [ ] **RECP-05**: User can manage recipe photo gallery: upload, reorder, set cover, delete
- [ ] **RECP-06**: User can CRUD recipe tags and attach/detach tags from recipes
- [ ] **RECP-07**: User can toggle recipe as favorite and add recipe ingredients to a shopping list
- [ ] **RECP-08**: User can view recipe readiness status (ready/partial/missing/needs-linking) computed from pantry stock
- [ ] **RECP-09**: User can link related recipes to each other

### MEAL — Meal Planning

- [ ] **MEAL-01**: User can view meal plan calendar (day/week view) with recipes assigned to meal slots (breakfast/lunch/dinner/snack)
- [ ] **MEAL-02**: User can create and delete meal plan entries (date + slot + recipe)

### PINT — Pantry Cross-Domain Integration

- [ ] **PINT-01**: Dashboard shows food expiry widget (expiring-soon items with count) and active shopping list widget (progress indicator)
- [ ] **PINT-02**: Cross-domain search returns results from food items, supplies items, recipes, and shopping lists in a unified view
- [ ] **PINT-03**: WebSocket events for pantry mutations invalidate relevant controllers (food changes refresh recipe readiness, etc.)

---

## Future Requirements (deferred)

- Animated onboarding illustrations (Lottie or Rive)
- Custom accent color picker beyond 5 presets
- RTL layout for all v3.0 new screens
- Web platform support
- `/assets/:id`, `/a/:id` deep-link handling (mobile uses QR scanner instead)
- Landing page (`/`) — not applicable for mobile app

## Out of Scope

| Feature | Reason |
|---------|--------|
| Backend API changes | All gaps are Flutter-only; backend API already supports these features |
| New features not in web | Parity milestone only — nothing beyond what web frontend offers |
| Platform-native UX divergence | Mobile bottom sheets vs web modals are intentional differences, not gaps |
| Admin panel restyling | Visual polish is v2.0 scope; v3.0 is about functional completeness |

---

## Traceability

### v2.0 Requirements (all validated)

| Requirement | Phase | Status |
|-------------|-------|--------|
| DSYS-01 – DSYS-07 | Phase 33 | ✓ Complete |
| NAV-01 – NAV-04, SCR-07 | Phase 34 | ✓ Complete |
| SCR-01 – SCR-06 | Phase 35 | ✓ Complete |
| AUTHU-01 – AUTHU-04 | Phase 36 | ✓ Complete |
| DASH-01 – DASH-03, INV-01 – INV-06 | Phase 37 | ✓ Complete |
| ORG-01 – ORG-03, WORK-01 – WORK-03 | Phase 38 | ✓ Complete |
| SET-01 – SET-05 | Phase 39 | ✓ Complete |
| MOD-01 – MOD-05 | Phase 40 | ✓ Complete |

### v3.0 Requirements

| Requirement | Phase | Status |
|-------------|-------|--------|
| AUTH-01 – AUTH-04 | Phase 41 | Pending |
| ITEM-01 – ITEM-13 | Phase 42 | Pending |
| ITEMS-01 – ITEMS-10 | Phase 43 | Pending |
| LOC-01 – LOC-03 | Phase 44 | Pending |
| TMPL-01 – TMPL-03 | Phase 44 | Pending |
| RPT-01 – RPT-04 | Phase 45 | Pending |
| SHARE-01 – SHARE-02 | Phase 45 | Pending |
| SET-01 – SET-03 | Phase 46 | Pending |
| ACCT-01 – ACCT-03 | Phase 46 | Pending |
| ADMIN-01 – ADMIN-02 | Phase 47 | Pending |
| NOTIF-01 – NOTIF-02 | Phase 47 | Pending |
| CAL-01 | Phase 48 | Pending |
| MAINT-01 | Phase 48 | Pending |
| ANA-01 | Phase 48 | Pending |

**v3.0 coverage:** 52 requirements across 13 categories | 52/52 mapped to Phases 41-48

### v4.0 Requirements

| Requirement | Phase | Status |
|-------------|-------|--------|
| PINF-01, PINF-02 | Phase 49 | Pending |
| FOOD-01 – FOOD-10 | Phases 50-52 | Pending |
| SUPP-01 – SUPP-04 | Phases 53-54 | Pending |
| SHOP-01 – SHOP-09 | Phases 55-57 | Pending |
| RECP-01 – RECP-09 | Phases 58-60 | Pending |
| MEAL-01, MEAL-02 | Phases 58-60 | Pending |
| PINT-01 – PINT-03 | Phase 61 | Pending |

**v4.0 coverage:** 38 requirements across 7 categories | 38/38 mapped to Phases 49-61

### v5.0 Requirements — Extended Modules

#### PRNT — 3D Printing Module

- [ ] **PRNT-01**: App defines all Freezed models for the 3D Printing domain (Filament, Spool, PrintJob, analytics DTOs) matching backend Go schemas with correct JSON serialization
- [ ] **PRNT-02**: App provides a PrintingRepository with typed methods for all 22+ printing API endpoints (filament CRUD, spool CRUD, job CRUD, stats, analytics, label)
- [ ] **PRNT-03**: App provides Riverpod controllers for spools list (paginated, filterable), spool detail (family), filaments list, and analytics state
- [ ] **PRNT-04**: Routes registered in GoRouter — `/3d-printing` (dashboard), `/3d-printing/create`, `/3d-printing/materials`, `/3d-printing/:id` — with premium subscription gate
- [ ] **PRNT-05**: User can view 3D printing dashboard showing 5 KPI stat cards, consumption/spend/material-type charts, spool list, and low stock alerts
- [ ] **PRNT-06**: User can create/view/edit/delete spools and print jobs, with weight gauge visualization and manual weight adjustment
- [ ] **PRNT-07**: User can manage material/filament library (CRUD) with filament vs resin type toggle, and printing module appears as dashboard widget showing top active spools

#### SUBT — Subscription Tracker Module

- [ ] **SUBT-01**: App defines all Freezed models for subscription tracking (TrackedSubscription, stats DTOs, CategoryTotal, CurrencyTotal, MonthlySpend) matching backend schemas
- [ ] **SUBT-02**: App provides a SubscriptionTrackerRepository with typed methods for all 13+ subscription tracker API endpoints (CRUD, lifecycle actions, stats, categories, monthly history)
- [ ] **SUBT-03**: App provides Riverpod controllers for subscription list (filterable by category/status), subscription detail (family, lifecycle actions), and stats FutureProviders
- [ ] **SUBT-04**: Routes registered in GoRouter — `/subscription-tracker` (dashboard), `/subscription-tracker/all`, `/subscription-tracker/create`, `/subscription-tracker/expenses`, `/subscription-tracker/:id` — with premium gate
- [ ] **SUBT-05**: User can view subscription tracker dashboard showing 4 stat cards, spend-by-category chart, multi-currency breakdown, and upcoming renewals grid
- [ ] **SUBT-06**: User can create/view/edit/delete tracked subscriptions with full lifecycle management (pause/resume/cancel/reactivate) and status visualization
- [ ] **SUBT-07**: User can view 12-month expense history with chart and table, and subscription tracker appears as dashboard widget showing monthly total with trend indicator

#### v5.0 Traceability

| Requirement | Phase | Status |
|-------------|-------|--------|
| PRNT-01 – PRNT-04 | Phase 62 | Pending |
| PRNT-05 – PRNT-07 | Phase 63 | Pending |
| SUBT-01 – SUBT-04 | Phase 64 | Pending |
| SUBT-05 – SUBT-07 | Phase 65 | Pending |

**v5.0 coverage:** 14 requirements across 2 categories | 14/14 mapped to Phases 62-65

---
*Requirements defined: 2026-05-20*
*Last updated: 2026-05-22 — v5.0 extended modules requirements added*
