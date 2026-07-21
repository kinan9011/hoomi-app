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
- [x] **ITEM-03**: User can view attachments grouped by type (manuals, attachments, warranty files, receipts) in item detail
- [x] **ITEM-04**: User can view purchase details section (price, purchased-from, purchased-at date, lifetime-warranty flag)
- [x] **ITEM-05**: User can view warranty details section (warranty-expires date, warranty notes)
- [x] **ITEM-06**: User can view insurance details section when item is marked as insured
- [x] **ITEM-07**: User can view sold/disposed details section when item is sold
- [ ] **ITEM-08**: User can view QR/asset-ID card with print action when item has an asset ID assigned
- [ ] **ITEM-09**: User can inline-increment and inline-decrement item quantity from Details tab without opening edit form
- [x] **ITEM-10**: User can duplicate an item with configurable options (copy maintenance records, attachments, custom fields, child items; name-suffix and quantity behavior)
- [x] **ITEM-11**: User can save an item as a template from item detail actions menu
- [x] **ITEM-12**: User can create a sub-item directly from item detail header action
- [x] **ITEM-13**: User can toggle show/hide empty fields in item Details tab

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
| ITEM-01 – ITEM-13 | Phase 42 | ITEM-03–07, ITEM-10–13 complete; ITEM-01, ITEM-02, ITEM-08, ITEM-09 pending |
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

---
*Requirements defined: 2026-05-20*
*Last updated: 2026-05-20 — traceability updated after roadmap creation*
