# UI Completeness Audit Report: Design Handoff vs Flutter App

**Date:** 2026-05-17
**Canonical Handoff Reference:** `/home/kinan/Other/Develope/Hoomi-Test/hoomi/frontend/UI_FUNCTIONALITY_DESIGN_HANDOFF.md`
**Flutter App:** `/home/kinan/Other/Develope/hoomi_app/` (commit `673e413`, branch `master`)

---

## Executive Summary

### Overall Coverage

**Audited sections: 8 of 8** (All sections complete)

| # | Section | Checked | Exists | Partial | Missing | Coverage |
|---|---------|---------|--------|---------|---------|----------|
| 1 | Auth and Onboarding | 33 | 21 | 0 | 12 | 64% |
| 2 | Dashboard | 15 | 4 | 3 | 4 | 47% |
| 3 | Inventory | 147 | 113 | 3 | 17 | 84% |
| 4 | Reports and Tools | 51 | 27 | 7 | 17 | 60% |
| 5 | Account Pages | 32 | 15 | 3 | 12 | 52% |
| 6 | Collection Settings | 55 | 32 | 7 | 15 | 65% |
| 7 | Admin Pages | 94 | 39 | 13 | 42 | 48% |
| 8 | Shell, Reusable, Permissions | 91 | 53 | 6 | 23 | 65% |
| **Overall** | **518** | **304** | **42** | **142** | **63%** |

**Counting rule:** Full = 1.0, Partial = 0.5, Missing = 0.0. Coverage = (Exists + 0.5 * Partial) / Checked.

Overall score: **(304 + 21) / 518 = 325 / 518 = 63%**

### Gap Count by Severity

| Severity | Count | Description |
|----------|-------|-------------|
| Critical | 34 | Route or screen entirely missing |
| Major | 54 | Key feature, action, or widget missing |
| Minor | 58 | UI detail, option, or polish item missing |
| **Total** | **146** | Across all 8 sections |

---

## Section 1: Auth and Onboarding

Audited against: `UI_FUNCTIONALITY_DESIGN_HANDOFF.md` lines 84-153

### Route Audit

| # | Handoff Item | Handoff Ref | Flutter File:Line | Status | Severity | Fix |
|---|---|---|---|---|---|---|
| R1 | `/` landing page | L86-98 | N/A | MISSING | Minor | Low-priority; Flutter app uses `/login` as entry. Landing page is web-only concept. |
| R2 | `/login` | L100-108 | `lib/core/routing/app_router.dart:143` | EXISTS | - | - |
| R3 | `/forgot-password` | L110-111 | `lib/core/routing/app_router.dart:158` | EXISTS | - | - |
| R4 | `/2fa` (handoff) -> `/verify-2fa` (Flutter) | L114-122 | `lib/core/routing/app_router.dart:154` | EXISTS | - | - |
| R5 | `/blocked` | L124-132 | `lib/core/routing/app_router.dart:163` | EXISTS | - | - |
| R6 | `/subscribe` (handoff) -> `/subscriptions` (Flutter) | L134-141 | `lib/core/routing/app_router.dart:253` | EXISTS | - | - |
| R7 | `/subscribe/success` | L143-145 | N/A | MISSING | Major | Add `/subscriptions/success` route with polling screen that refreshes subscription state and redirects to dashboard after activation. |
| R8 | `/no-collections` | L147-152 | N/A | MISSING | Major | Add `/no-collections` route with screen offering create-collection and join-by-invitation actions. |

### Feature Audit

| # | Route | Feature | Flutter File:Line | Status | Severity | Fix |
|---|---|---|---|---|---|---|
| F1 | `/login` | Email field | `lib/features/auth/ui/login_screen.dart:35` | EXISTS | - | - |
| F2 | `/login` | Password field | `lib/features/auth/ui/login_screen.dart:36` | EXISTS | - | - |
| F3 | `/login` | Demo handling | N/A | MISSING | Minor | Add demo credential auto-fill if server status indicates demo mode. |
| F4 | `/login` | OIDC provider buttons | `lib/features/auth/ui/login_screen.dart:42` | EXISTS | - | - |
| F5 | `/login` | Registration mode toggle / Create account link | `lib/features/auth/ui/login_screen.dart:226` | EXISTS | - | - |
| F6 | `/login` | Blocked user redirect | `lib/core/routing/app_router.dart:93` | EXISTS | - | - |
| F7 | `/login` | 2FA redirect | `lib/core/routing/app_router.dart:88` | EXISTS | - | - |
| F8 | `/login` | Footer links (branding/login page links) | N/A | MISSING | Minor | Add configurable footer links from branding settings below login form. |
| F9 | `/register` | Name field | `lib/features/auth/ui/register_screen.dart:22` | EXISTS | - | - |
| F10 | `/register` | Email field | `lib/features/auth/ui/register_screen.dart:23` | EXISTS | - | - |
| F11 | `/register` | Password field | `lib/features/auth/ui/register_screen.dart:24` | EXISTS | - | - |
| F12 | `/register` | Group/invitation token | `lib/features/auth/ui/register_screen.dart:25` | EXISTS | - | - |
| F13 | `/forgot-password` | Email field | `lib/features/auth/ui/forgot_password_screen.dart:24` | EXISTS | - | - |
| F14 | `/forgot-password` | Submit action | `lib/features/auth/ui/forgot_password_screen.dart:33` | EXISTS | - | - |
| F15 | `/2fa` | TOTP code input | `lib/features/auth/ui/two_factor_screen.dart:19` | EXISTS | - | - |
| F16 | `/2fa` | Recovery code input | `lib/features/auth/ui/two_factor_screen.dart:20` | EXISTS | - | - |
| F17 | `/2fa` | Tab toggle (TOTP / Recovery) | `lib/features/auth/ui/two_factor_screen.dart:55-63` | EXISTS | - | - |
| F18 | `/2fa` | Verify button | `lib/features/auth/ui/two_factor_screen.dart:89` | EXISTS | - | - |
| F19 | `/2fa` | Back to login link | N/A | MISSING | Minor | Add a back-to-login TextButton that navigates to `/login` and clears 2FA state. |
| F20 | `/blocked` | Blocked status display | `lib/features/auth/ui/blocked_screen.dart:125` | EXISTS | - | - |
| F21 | `/blocked` | Unblock request form | `lib/features/auth/ui/blocked_screen.dart:94` | EXISTS | - | - |
| F22 | `/blocked` | Submit unblock request | `lib/features/auth/ui/blocked_screen.dart:44` | EXISTS | - | - |
| F23 | `/blocked` | Denial reason display | N/A | MISSING | Major | Show previous denial reason when user's last request was denied. |
| F24 | `/blocked` | Pending status display | N/A | MISSING | Major | Show "request under review" state when unblock request is pending. |
| F25 | `/blocked` | Sign out action | N/A | MISSING | Major | Add sign-out button that calls `authController.signOut()`. |
| F26 | `/subscribe` | Pricing grid (tier cards) | `lib/features/payments/ui/screens/paywall_screen.dart:146-189` | EXISTS | - | - |
| F27 | `/subscribe` | Free tier self-selection | `lib/features/payments/ui/screens/paywall_screen.dart:146-151` | EXISTS | - | - |
| F28 | `/subscribe` | Stripe checkout | `lib/features/payments/ui/screens/paywall_screen.dart:212` | EXISTS | - | - |
| F29 | `/subscribe` | Restricted-state messaging | N/A | MISSING | Minor | Show message when no user-selectable tier available. |
| F30 | `/subscribe/success` | Poll/refresh subscription state | N/A | MISSING | Major | Implement polling screen that checks subscription activation. |
| F31 | `/subscribe/success` | Redirect after activation | N/A | MISSING | Major | Auto-redirect to `/dashboard` once subscription active. |
| F32 | `/no-collections` | Create collection action | N/A | MISSING | Major | Create screen with "Create Collection" button wired to API. |
| F33 | `/no-collections` | Join collection by invitation | N/A | MISSING | Major | Add "Join Collection" action accepting invitation code/link. |

### Platform Adaptations

| # | Handoff Item | Adaptation | Notes |
|---|---|---|---|
| PA1 | `/2fa` route path | Flutter uses `/verify-2fa` instead of `/2fa` | Functionally equivalent |
| PA2 | `/subscribe` route path | Flutter uses `/subscriptions` instead of `/subscribe` | Functionally equivalent |
| PA3 | Login/Register mode toggle | Flutter uses separate `/login` and `/register` routes | Functionally equivalent |
| PA4 | `/` landing page | Flutter uses `/login` as unauthenticated entry point | Mobile/desktop app pattern |
| PA5 | 2FA tab UI | Flutter uses `SegmentedButton` instead of card tabs | Functionally equivalent |

### Coverage: 21/33 (64%)

- Critical: 0
- Major: 8 (R7, R8, F23, F24, F25, F30, F31, F32, F33)
- Minor: 4 (R1, F3, F8, F19, F29)

---

## Section 2: Dashboard

Audited against: `UI_FUNCTIONALITY_DESIGN_HANDOFF.md` lines 154-175

### Route Audit

| Handoff Route | Flutter Route | Screen File | Status |
|---|---|---|---|
| `/home` | `/dashboard` | `lib/features/dashboard/ui/dashboard_screen.dart:20` | EXISTS (platform adaptation) |

### Feature Audit: Dashboard Widgets

| # | Handoff Widget | Flutter Widget | File:Line | Status | Severity | Notes |
|---|---|---|---|---|---|---|
| W1 | Value by Category | Not implemented | -- | MISSING | Major | No category value breakdown. Fix: Add API endpoint + chart widget. |
| W2 | Value by Location | Not implemented | -- | MISSING | Major | No per-location value breakdown. Fix: Add API endpoint + chart widget. |
| W3 | Maintenance Costs | Not implemented | -- | MISSING | Major | `MaintenanceAlert.cost` field exists but never rendered. Fix: Add cost display. |
| W4 | Top Value Assets | `RecentItemsSection` | `recent_items_section.dart:12` | PARTIAL | Minor | Shows recently created items, NOT top-value assets. |
| W5 | Warranty Pulse | `HomePulseCard` | `home_pulse_card.dart:9` | PARTIAL | Minor | Shows total insured value, NOT warranty health overview. |
| W6 | Upcoming Maintenance | `MaintenanceAlertsSection` | `maintenance_alerts_section.dart:13` | EXISTS | -- | Matches handoff intent. |
| W7 | Lent Items | Not implemented | -- | MISSING | Major | No lent items widget on dashboard. Fix: Create `LentItemsSection`. |

### Feature Audit: Behaviors and Gating

| # | Feature | Status | Severity | Evidence |
|---|---|---|---|---|
| B1 | Cards load stats from API | EXISTS | -- | `dashboard_controller.dart:148-152` |
| B2 | Cards link to related items | PARTIAL | Minor | Only RecentItemsSection has navigation links |
| B3 | Responsive bento grid layout | PARTIAL | Minor | Vertical Column with responsive padding, not bento grid |
| G1 | Widget subscription/module gating | MISSING | Major | No gating checks in dashboard widgets |

### Platform Adaptations

| Handoff | Flutter | Type |
|---|---|---|
| Route `/home` | Route `/dashboard` | Path rename |

### Coverage: 7/15 (47%)

- Critical: 0
- Major: 5 (W1, W2, W3, W7, G1)
- Minor: 4 (W4, W5, B2, B3)

---

## Section 3: Inventory

Audited against: `UI_FUNCTIONALITY_DESIGN_HANDOFF.md` lines 177-466

### A. Items List `/items`

#### Route Audit

| Route | Status | File:Line |
|---|---|---|
| `/items` | EXISTS | `lib/core/routing/app_router.dart:317` |

#### Feature Audit

| # | Feature | Status | Severity | File:Line | Notes |
|---|---|---|---|---|---|
| A1 | Search input | EXISTS | - | `items_search_field.dart:7` | |
| A2 | Search button / submit | EXISTS | - | `items_list_screen.dart:177` | |
| A3 | Location filter multi-select | EXISTS | - | `items_filter_sheet.dart:74` | |
| A4 | Tag filter multi-select | EXISTS | - | `items_filter_sheet.dart:86` | |
| A5 | Options: include archived | PARTIAL | Minor | `items_filter_sheet.dart:12` | No explicit archived toggle |
| A6 | Options: custom field selector | MISSING | Minor | - | No custom field filter |
| A7 | Options: negate tags | MISSING | Minor | - | No negate tags toggle |
| A8 | Options: photo filters | EXISTS | - | `items_filter_sheet.dart:124` | |
| A9 | Options: order by / sort | EXISTS | - | `items_list_screen.dart:174` | |
| A10 | Options: reset filters | EXISTS | - | `items_list_screen.dart:196` | |
| A11 | Tips popover (query syntax) | EXISTS | - | `items_search_tips_sheet.dart:6` | |
| A12 | Asset ID search | EXISTS | - | `tokenized_id_input.dart:6` | |
| A13 | Card vs table view toggle | EXISTS | - | `items_list_screen.dart:470` | |
| A14 | Table columns | EXISTS | - | `items_table_view.dart:48` | |
| A15 | Pagination / page size | EXISTS | - | `items_pagination_footer.dart` | |
| A16 | Table row selection | EXISTS | - | `items_table_view.dart:80` | |
| A17 | Table sort columns | EXISTS | - | `items_table_view.dart:24` | |
| A18 | Bulk actions: set location | EXISTS | - | `bulk_action_sheet.dart:21` | |
| A19 | Bulk actions: add/remove tags | EXISTS | - | `bulk_action_sheet.dart:13` | |
| A20 | Bulk actions: set field/quantity | EXISTS | - | `bulk_action_sheet.dart:106` | |
| A21 | Bulk selection bar | EXISTS | - | `bulk_selection_bar.dart` | |
| A22 | Active filter chips | EXISTS | - | `active_filter_chips.dart` | |
| A23 | Per-item dropdown (open/edit/duplicate/delete) | MISSING | Major | - | No PopupMenu on item cards |
| A24 | Export CSV | EXISTS | - | `items_list_screen.dart:103` | |
| A25 | Import CSV | EXISTS | - | `items_list_screen.dart:102` | |
| A26 | Export JSON (per-item) | MISSING | Minor | - | |
| A27 | Row expansion (table) | MISSING | Minor | - | |

**Sub-section A coverage: 21/27 (78%)**

### B. Item Create Modal

| Route | Status | File:Line |
|---|---|---|
| `/items/new` | EXISTS | `lib/core/routing/app_router.dart:321` |

| # | Feature | Status | Severity | File:Line | Notes |
|---|---|---|---|---|---|
| B1 | Name field | EXISTS | - | `item_form_fields.dart:103` | |
| B2 | Quantity field | EXISTS | - | `item_form_fields.dart:26` | |
| B3 | Location picker | EXISTS | - | `item_form_fields.dart:25` | |
| B4 | Parent item picker | EXISTS | - | `item_parent_picker.dart` | |
| B5 | Tags field | EXISTS | - | `item_form_fields.dart:28` | |
| B6 | Template selector | MISSING | Major | - | Not wired to create form. Fix: add template picker. |
| B7 | Item type | EXISTS | - | `item_form_fields.dart:27` | |
| B8 | Condition | EXISTS | - | `item_form_fields.dart:29` | |
| B9 | Low stock threshold | MISSING | Minor | - | |
| B10 | Photo upload/capture/rotate/delete/primary | EXISTS | - | `item_form_screen.dart:227` | |
| B11 | Receipt OCR | EXISTS | - | `item_form_screen.dart:63` | |
| B12 | QR scanner / barcode lookup | EXISTS | - | `app_router.dart:324` | |
| B13 | Duplicate detection dialog | EXISTS | - | `duplicate_item_dialog.dart:11` | |
| B14 | Create-and-close action | EXISTS | - | `item_form_screen.dart:21` | |
| B15 | Create-and-add-another | MISSING | Minor | - | |
| B16 | Description field | EXISTS | - | `item_form_fields.dart:30` | |
| B17 | Serial/model/manufacturer | EXISTS | - | `item_form_fields.dart:32-34` | |
| B18 | Asset ID field | EXISTS | - | `item_form_fields.dart:37` | |
| B19 | Barcode field | EXISTS | - | `item_form_fields.dart:31` | |

**Sub-section B coverage: 15/19 (79%)**

### C. Item Detail `/items/:id`

| Route | Status | File:Line |
|---|---|---|
| `/items/:id` | EXISTS | `lib/core/routing/app_router.dart:333` |

| # | Feature | Status | Severity | File:Line | Notes |
|---|---|---|---|---|---|
| C1-C13 | Core detail features (name, tags, condition, quantity, location, asset ID, edit, delete, share, back, create subitem, duplicate, save as template) | EXISTS | - | `item_detail_header.dart`, `item_detail_screen.dart` | All 13 items present |
| C14 | Breadcrumb path | MISSING | Minor | - | |
| C15 | Asset label / QR label maker | MISSING | Minor | - | |
| C16 | 6 tabs | PARTIAL | Minor | `item_detail_screen.dart:170-175` | 5 tabs present; Moves is Activity filter |
| C17-C23 | Tabs + photo gallery + detail sections | EXISTS | - | Various tab views | All 7 items present |

**Sub-section C coverage: 20/23 (87%)**

### D. Item Edit `/items/:id/edit`

| Route | Status | File:Line |
|---|---|---|
| `/items/:id/edit` | EXISTS | `lib/core/routing/app_router.dart:336` |

23 of 25 features exist. Missing: D23 (advanced-view toggle, Minor), D24 (duplicate warning banner, Minor).

**Sub-section D coverage: 23/25 (92%)**

### E. Item Sub-tabs

All 15 features exist including activity timeline, filters, condition history, lending, and maintenance tabs. Moves integrated as activity filter (platform adaptation).

**Sub-section E coverage: 15/15 (100%)**

### F. Locations

| Route | Status |
|---|---|
| `/locations` | EXISTS |
| `/location/:id` | **MISSING** |

8 of 9 features exist. F6 (`/location/:id` detail page) is a **Critical** gap.

**Sub-section F coverage: 8/9 (89%)**

### G. Tags

| Route | Status |
|---|---|
| `/tag/:id` | **MISSING** |

4 of 6 features exist. G1 (`/tag/:id` detail page) is a **Critical** gap. G4 (tag items list) is a **Major** gap.

**Sub-section G coverage: 4/6 (67%)**

### H. Templates

| Route | Status |
|---|---|
| `/templates` | EXISTS |
| `/template/:id` | **MISSING** |

8 of 12 features exist. H10 (`/template/:id` detail page) is a **Critical** gap. H5 (template custom fields) is a **Major** gap.

**Sub-section H coverage: 8/12 (67%)**

### I. Maintenance

All 4 features exist. Route, list, cards, create entry, mark complete.

**Sub-section I coverage: 4/4 (100%)**

### J. Calendar

5 of 7 features exist. J6 (calendar event type filters) is a **Major** gap. J7 (overdue/urgent styling) is a **Minor** gap.

**Sub-section J coverage: 5/7 (71%)**

### Inventory Platform Adaptations

| Adaptation | Handoff Expects | Flutter Implementation |
|---|---|---|
| Item detail sub-routes as tabs | Separate routes per tab | TabBar within ItemDetailScreen (5 tabs) |
| Moves as activity filter | `/item/:id/moves` route | Moves is a filter chip in Activity tab |
| Tags management inline | `/tag/:id` standalone page | Tags via TagBoardSection inline editor |
| Label/QR generation | `/label/:id` URL route | QR via scanner module |

### Excluded Routes (per CONTEXT.md)

| Route | Reason |
|---|---|
| `/assets/:id` | URL alias redirect to `/item/:id` |
| `/a/:id` | URL alias redirect to `/item/:id` |
| `/label/:id` | Platform-adapted: QR via scanner module |

### Inventory Coverage: 123/147 (84%)

- Critical: 3 (F6, G1, H10)
- Major: 5 (A23, B6, G4, H5, J6)
- Minor: 13 (A5, A6, A7, A26, A27, B9, B15, C14, C15, C16, D23, D24, H11, J7)

---

## Section 4: Reports and Tools

Audited against: `UI_FUNCTIONALITY_DESIGN_HANDOFF.md` lines 468-563

### A. Reports `/reports`

| # | Feature | Status | Severity | File:Line |
|---|---|---|---|---|
| A1 | Route exists | EXISTS | -- | `app_router.dart:305` |
| A2 | Insurance report card | EXISTS | -- | `reports_screen.dart:51` |
| A3 | Location filter | EXISTS | -- | `insurance_report_card.dart:80` |
| A4 | Tag filter | EXISTS | -- | `insurance_report_card.dart:120` |
| A5 | Preview table before download | MISSING | Major | -- |
| A6 | Loading state | EXISTS | -- | `insurance_report_card.dart:163` |
| A7 | Empty state | PARTIAL | Minor | -- |
| A8 | Preview state | MISSING | Major | -- |
| A9 | Download action | EXISTS | -- | `insurance_report_card.dart:163` |

**Sub-section A: 6/9 (67%)**

### B. Label Generator

| # | Feature | Status | Severity |
|---|---|---|---|
| B1 | Separate route | PARTIAL | Minor |
| B2 | Sheet dimensions/spacing | MISSING | Major |
| B3 | Rows/columns/margins | PARTIAL | Major |
| B4 | QR code sizing | MISSING | Minor |
| B5 | Start position/count | EXISTS | -- |
| B6 | Replace-Hoomi behavior (5 modes) | MISSING | Major |
| B7 | Custom replacement text | MISSING | Major |
| B8 | Paginated printable pages | PARTIAL | Minor |
| B9 | Labels show QR code | EXISTS | -- |
| B10 | Labels show asset ID | EXISTS | -- |
| B11 | Labels show item name | MISSING | Major |
| B12 | Labels show location | MISSING | Major |

**Sub-section B: 3/12 (25%)**

### C. Settings Tools `/settings/tools`

| # | Feature | Status | Severity |
|---|---|---|---|
| C1 | Route exists | EXISTS | -- |
| C2 | Asset labels link | MISSING | Minor |
| C3 | BOM download | PARTIAL | Minor |
| C4 | Insurance report link | PARTIAL | Minor |
| C5 | Import CSV | EXISTS | -- |
| C6 | Export CSV | EXISTS | -- |
| C7 | Ensure asset IDs | EXISTS | -- |
| C8 | Ensure import references | MISSING | Minor |
| C9 | Zero/repair datetime fields | EXISTS | -- |
| C10 | Set primary photo | EXISTS | -- |
| C11 | Create missing thumbnails | EXISTS | -- |
| C12 | Wipe inventory with confirmation | EXISTS | -- |

**Sub-section C: 8/12 (67%)**

### D. Settings Imports

Functionality consolidated into `/settings/tools` (platform adaptation). 2/3 exist.

### E. Settings Trash

Full coverage: 3/3 (100%). Route, trash list, empty state all present.

### F. Shared Links

| # | Feature | Status | Severity |
|---|---|---|---|
| F1 | `/settings/shares` route | EXISTS | -- |
| F2 | Create share | EXISTS | -- |
| F3 | Location scope | PARTIAL | Major |
| F4 | Expiry input | MISSING | Major |
| F5 | Share cards | EXISTS | -- |
| F6 | Copy link | EXISTS | -- |
| F7 | Revoke share | EXISTS | -- |
| F8 | `/shared/:token` route | MISSING | Critical |
| F9 | Empty layout, no auth shell | MISSING | Critical |
| F10 | Loads shared inventory by token | MISSING | Critical |
| F11 | Shows collection header + shared items | MISSING | Critical |
| F12 | Handles invalid/expired token | MISSING | Critical |

**Sub-section F: 5/12 (42%)**

### Reports Platform Adaptations

| Adaptation | Description |
|---|---|
| Label generator as card, not route | Card within `/reports` instead of separate page |
| Imports consolidated into tools | `/settings/imports` merged into `/settings/tools` |
| Report tools on `/reports` not `/settings/tools` | BOM and insurance cards live on `/reports` |
| CSV export via Share sheet | Mobile platform pattern |
| Backup module (extra) | Full backup/restore not in handoff -- exceeds scope |

### Reports Coverage: 30.5/51 (60%)

- Critical: 5 (F8, F9, F10, F11, F12)
- Major: 10 (A5, A8, B2, B3, B6, B7, B11, B12, F3, F4)
- Minor: 9 (A7, B1, B4, B8, C2, C3, C4, C8, D1)

---

## Section 5: Account Pages

Audited against: `UI_FUNCTIONALITY_DESIGN_HANDOFF.md` lines 566-630

### A. Profile `/account/profile`

Flutter route: `/settings/edit-profile` (platform adaptation).

| # | Feature | Status | Severity |
|---|---|---|---|
| A1 | Route exists | EXISTS | -- |
| A2 | Profile details display | EXISTS | -- |
| A3 | Change password dialog | EXISTS | -- |
| A4 | Language selector | EXISTS | -- |
| A5 | Duplicate item default settings | MISSING | Minor |
| A6 | Delete account danger zone | EXISTS | -- |

**Sub-section A: 5/6 (83%)**

### B. Security `/account/security`

Flutter route: `/profile/security` (platform adaptation).

| # | Feature | Status | Severity |
|---|---|---|---|
| B1 | Route exists | EXISTS | -- |
| B2 | Two-factor setup/management | EXISTS | -- |
| B3 | Recovery codes | EXISTS | -- |
| B4 | WebAuthn/passkey management | PARTIAL | Major |
| B5 | Linked accounts | EXISTS | -- |

**Sub-section B: 4/5 (80%)**

### C. Appearance `/account/appearance`

No dedicated route. Partial coverage in SettingsScreen.

| # | Feature | Status | Severity |
|---|---|---|---|
| C1 | Route exists | MISSING | Critical |
| C2 | Theme picker with MD3 seed color | PARTIAL | Major |
| C3 | Date format select | MISSING | Minor |
| C4 | Time format select | MISSING | Minor |
| C5 | Timezone select | MISSING | Minor |
| C6 | Legacy image-fit preference | MISSING | Minor |

**Sub-section C: 1/6 (17%)**

### D. Notifications `/account/notifications`

Flutter route: `/notifications/preferences`. Full coverage: 2/2 (100%).

### E. API Keys `/account/api-keys`

Flutter route: `/api-keys`.

| # | Feature | Status | Severity |
|---|---|---|---|
| E1-E3 | Route, list, created date | EXISTS | -- |
| E4 | Expiry display | PARTIAL | Minor |
| E5 | Module permissions display | MISSING | Major |
| E6 | Last used display | EXISTS | -- |
| E7 | Expired state indicator | MISSING | Minor |
| E8 | Create API key dialog | PARTIAL | Major |
| E9 | One-time key reveal with copy | EXISTS | -- |
| E10 | Revoke key confirmation | EXISTS | -- |

**Sub-section E: 7/10 (70%)**

### F. Homes `/account/homes`

No route registered. No equivalent screen found. 0/3 (0%).

| # | Feature | Status | Severity |
|---|---|---|---|
| F1 | Route exists | MISSING | Critical |
| F2 | Lists user homes/collections | MISSING | Critical |
| F3 | Active collection + membership info | MISSING | Major |

### Account Platform Adaptations

| Handoff Path | Flutter Path | Reason |
|---|---|---|
| `/account` | `/profile` | Flutter uses "Profile" as account entry point |
| `/account/profile` | `/settings/edit-profile` | Edit profile under settings navigation |
| `/account/security` | `/profile/security` | Security is a sub-route of profile |
| `/account/notifications` | `/notifications/preferences` | Notifications has own top-level namespace |
| `/account/api-keys` | `/api-keys` | API Keys has own top-level route |

### Known Stubs

| File | Line | Stub | Reason |
|---|---|---|---|
| `security_webauthn_section.dart` | 31 | "coming soon" placeholder text | WebAuthn/passkey not implemented |

### Account Coverage: 16.5/32 (52%)

- Critical: 3 (C1, F1, F2)
- Major: 4 (B4, C2, E5, E8)
- Minor: 7 (A5, C3, C4, C5, C6, E4, E7)

---

## Section 6: Collection Settings

Audited against: `UI_FUNCTIONALITY_DESIGN_HANDOFF.md` lines 632-730

### Coverage Summary

| Sub-section | Items | Exists | Partial | Missing | Coverage |
|---|---|---|---|---|---|
| Parent/Sidebar | 3 | 1 | 1 | 1 | 50% |
| A: General | 6 | 4 | 1 | 0 | 83% |
| B: Members | 8 | 4 | 0 | 4 | 50% |
| C: Invites | 7 | 5 | 1 | 1 | 79% |
| D: Roles | 10 | 8 | 1 | 1 | 85% |
| E: Notifiers | 7 | 6 | 0 | 1 | 86% |
| F: Notification Log | 4 | 0 | 0 | 4 | 0% |
| G: Subscription | 10 | 4 | 3 | 3 | 65% |
| **Total** | **55** | **32** | **7** | **15** | **65%** |

### Key Gaps

- **Notification Log** (`/settings/notification-log`): Entire screen missing (Critical) -- no route, no filters, no event table
- **Settings nav gating**: No permission/module checks; all items shown to all users (Critical)
- **Members screen**: Missing sort controls and grouped-by-home mode (Major)
- **Telegram wizard**: No Telegram bot setup in notifiers (Major)
- **Subscription screen**: Missing module availability, billing portal, downgrade action (Major)
- **Known stub**: Billing history "View All" button has `onPressed: null`

### Platform Adaptations

| Handoff | Flutter | Rationale |
|---|---|---|
| `/settings/general` | `/settings/collection` | Flutter uses "Collection" as general settings label |
| Responsive sidebar | Flat `ListView` with section headers | Mobile-first pattern |

### Collection Settings Coverage: 35.5/55 (65%)

- Critical: 4 (notification-log route/filters/table, nav gating)
- Major: 6 (member sort, grouped-by-home, Telegram wizard, module availability, billing portal, downgrade)
- Minor: 8 (group defaults, superuser/2FA indicators, desktop table, remaining uses, category toggle, payment display, show-more stub)

Full details: `sections/06-collection-settings.md`

---

## Section 7: Admin Pages

Audited against: `UI_FUNCTIONALITY_DESIGN_HANDOFF.md` lines 752-975

### Coverage Summary

| Sub-section | Items | Exists | Partial | Missing | Coverage |
|---|---|---|---|---|---|
| Admin Parent/Sidebar | 5 | 3 | 1 | 1 | 70% |
| A: Instance Settings | 10 | 0 | 0 | 10 | 0% |
| B: Users | 6 | 3 | 1 | 2 | 58% |
| C: Subscriptions | 15 | 7 | 4 | 4 | 60% |
| D: Collections | 6 | 1 | 1 | 4 | 25% |
| E: Branding | 4 | 3 | 0 | 1 | 75% |
| F: Authentication | 3 | 3 | 0 | 0 | 100% |
| G: AI Access | 6 | 1 | 0 | 5 | 17% |
| H: Support Links | 6 | 0 | 0 | 6 | 0% |
| I: Backup | 15 | 8 | 4 | 3 | 67% |
| J: Unblock Requests | 5 | 2 | 1 | 2 | 50% |
| K: Modules | 4 | 2 | 1 | 1 | 63% |
| L: Landing Page | 10 | 3 | 0 | 7 | 30% |
| **Total** | **95** (94 exc.) | **39** | **13** | **42** | **48%** |

### Key Gaps

- **Instance Settings** (`/admin/settings`): Entire screen missing (Critical, 10 items) -- registration, security, limits, subscription system, landing page config
- **Support Links** (`/admin/support-links`): Entire screen missing (Critical, 6 items) -- docs/bug/feature URLs, custom links
- **AI API Keys** (`/admin/ai`): MCP config exists but API key management entirely absent (Critical, 4 items) -- list, create, reveal, revoke
- **Collections**: Missing search, sort, view-members, copy-ID (Major)
- **Landing Page**: Only code editor mode; no visual editor with hero/features/testimonials/CTA sections (Major, 5 items)
- **Users**: Missing sort and per-user homes display (Major)
- **Subscriptions**: Tier limits as raw JSON instead of typed fields; user management incomplete (Major)

### Platform Adaptations

| Handoff | Flutter | Rationale |
|---|---|---|
| `/admin/ai-access` | `/admin/ai` | Shorter path, functionally equivalent |
| Admin sidebar as permanent rail | Responsive `NavigationRail`/`Drawer` | Breakpoint-based layout |
| Export/Import as separate tabs | Single "Files" tab | Combined export/import actions |
| Tier limits as individual fields | Generic JSON map | Functional but less user-friendly |
| `/admin/roles` | Excluded | Compatibility route per CONTEXT.md |

### Admin Coverage: 45.5/94 (48%)

- Critical: 18 (Instance Settings 10, Support Links 6, AI API Keys 4)
- Major: 18 (sidebar items, unblock badge, user sort/homes, tier limits, user management, collections search/sort/members, branding links, AI toggle, backup schedules, unblock filters, module versions, landing visual mode)
- Minor: 15 (per-home role, tier slug/active/trial/currency, collection layout, backup tabs/modules/import, unblock status/cancel, module warnings, landing preview/pricing)

Full details: `sections/07-admin.md`

---

## Section 8: Shell, Reusable Components, Permissions

Audited against: `UI_FUNCTIONALITY_DESIGN_HANDOFF.md` lines 18-82, 976-1060

### A. App Shell Layout

| # | Feature | Status | Severity | Reference |
|---|---|---|---|---|
| A1 | Collapsible sidebar (LTR/RTL) | EXISTS | -- | `adaptive_shell.dart`, `module_drawer.dart` |
| A2 | Mobile sidebar trigger | EXISTS | -- | `adaptive_shell.dart` |
| A3 | Global item search | EXISTS | -- | `global_search_overlay.dart` |
| A4 | Notification bell | EXISTS | -- | `notification_bell.dart` |
| A5 | Scanner button | PARTIAL | Minor | Scanner is full nav tab, not top-bar button |
| A6 | Profile menu (popover) | PARTIAL | Minor | Profile is bottom-nav tab, not popover |
| A7 | Theme toggle | MISSING | Major | No theme toggle in shell |
| A8 | Help/support links | MISSING | Major | No help/support in shell |
| A9 | Settings/admin links | EXISTS | -- | `module_drawer.dart:85` |
| A10 | Sign out | EXISTS | -- | `profile_screen.dart` |

**Sub-section A: 7/10 (70%)**

### B. Sidebar

| # | Feature | Status | Severity |
|---|---|---|---|
| B1 | Sidebar greeting | MISSING | Minor |
| B2 | Collection selector | EXISTS | -- |
| B3 | Create dropdown | EXISTS | -- |
| B4 | Create dropdown permission gating | EXISTS | -- |
| B5 | Nav items from modules | EXISTS | -- |
| B6 | Locked icon not clickable | EXISTS | -- |
| B7 | Warned icon with banner | PARTIAL | Minor |
| B8 | Subscription banners (suspended/past-due) | MISSING | Major |

**Sub-section B: 5.5/8 (69%)**

### C. Global Singleton Modals/Dialogs

| # | Feature | Status | Severity |
|---|---|---|---|
| C1 | Subscription blocked modal | MISSING | Critical |
| C2 | Confirm modal (generic) | EXISTS | -- |
| C3 | Outdated app modal | MISSING | Major |
| C4 | Item create modal | EXISTS | -- |
| C5 | Wipe inventory dialog | EXISTS | -- |
| C6 | Tag create modal | EXISTS | -- |
| C7 | Location create modal | EXISTS | -- |
| C8 | Barcode lookup modal | EXISTS | -- |
| C9 | Quick menu modal | EXISTS | -- |
| C10 | Scanner modal | EXISTS | -- |
| C11 | Collection create modal | MISSING | Critical |
| C12 | Collection join modal | MISSING | Critical |
| C13 | Collection invite modal | EXISTS | -- |

**Sub-section C: 8/13 (62%)**

### D. Keyboard/Action Behavior

Full coverage: 4/4 (100%).

### E. Reusable Components

19 of 39 items exist. Key missing items:

| Type | Missing Items | Severity |
|---|---|---|
| Selectors | Location selector combobox (E11), Item selector (E12) | Major |
| Components | Receipt OCR (E22), Markdown renderer (E8), Drop zone (E9) | Major, Minor, Minor |
| Modals | Collection create (E25), Collection join (E26) | Critical |
| Backup | Progress banner, Module selector, Import config, Schedule card, Destination form (E34-E38) | Minor |

**Sub-section E: 19/39 (49%)**

### F. Permission and Subscription Rules

6 of 7 items exist. F7 (subscription status banners) is **Major** gap.

**Sub-section F: 6/7 (86%)**

### G. Responsive and Accessibility

Full coverage: 10/10 (100%).

### Shell Platform Adaptations

| Handoff Feature | Flutter Adaptation | Rationale |
|---|---|---|
| Profile as top-bar popover | Profile as bottom-nav tab | Mobile-first pattern |
| Scanner as button-triggered modal | Scanner as full nav tab | Full-screen camera UX |
| Create dropdown in sidebar | QuickCreateFab + QuickCreateSheet | FAB + bottom sheet standard |
| Keyboard shortcuts | Desktop/web only | No mobile physical keyboard |
| Item create as modal dialog | QuickCreateSheet to form screen | Full form better for complex input |

### Shell Coverage: 59.5/91 (65%)

- Critical: 3 (C1, C11/E25, C12/E26)
- Major: 6 (A7, A8, B8/F7, C3, E11, E12, E22)
- Minor: 13 (A5, A6, B1, B7, E1, E8, E9, E14, E20, E24, E33, E34-E38)

---

## Prioritized Gap Summary

### Critical Gaps (Route/Screen Missing)

| # | Section | Item | Description | Fix Recommendation |
|---|---------|------|-------------|-------------------|
| 1 | 4-Reports | F8-F12 | `/shared/:token` public view route and all features (5 items) | Add unauthenticated route with empty shell layout, token-based data loading, invalid/expired handling |
| 2 | 3-Inventory | F6 | `/location/:id` detail page missing | Add GoRoute + LocationDetailScreen with header, items list, child locations, edit/delete |
| 3 | 3-Inventory | G1 | `/tag/:id` detail page missing | Add GoRoute + TagDetailScreen with color/name header, edit dialog, items list |
| 4 | 3-Inventory | H10 | `/template/:id` detail page missing | Add GoRoute + TemplateDetailScreen with detail/edit view |
| 5 | 5-Account | C1 | No dedicated appearance route | Create `/settings/appearance` route with AppearanceScreen |
| 6 | 5-Account | F1-F2 | `/account/homes` route and collection membership list missing | Create HomesScreen listing all collections user belongs to |
| 7 | 8-Shell | C1 | Subscription blocked modal missing | Create SubscriptionBlockedDialog shown when subscription limits hit |
| 8 | 8-Shell | C11/E25 | Collection create modal missing | Create CollectionCreateSheet with name/description form |
| 9 | 8-Shell | C12/E26 | Collection join modal missing | Create CollectionJoinSheet with invite code input |
| 10 | 6-Settings | F1-F4 | `/settings/notification-log` route and all features missing (4 items) | Create NotificationLogScreen with filter bar, clear history, event table |
| 11 | 6-Settings | Nav | Settings nav has no permission/module gating | Add permission/module checks to settings nav items |
| 12 | 7-Admin | F6-F15 | `/admin/settings` Instance Settings screen missing (10 items) | Create AdminSettingsScreen with registration, security, limits, subscription system, landing page config |
| 13 | 7-Admin | F56-F61 | `/admin/support-links` screen missing (6 items) | Create AdminSupportLinksScreen with docs/bug/feature URLs and custom links |
| 14 | 7-Admin | F52-F55 | `/admin/ai` API key management missing (4 items) | Add API key list, create dialog, one-time reveal, revoke to AdminAiScreen |

**Total unique Critical gaps: 34 items across 15 distinct features**

### Major Gaps (Key Feature/Action Missing)

| # | Section | Item | Description | Fix Recommendation |
|---|---------|------|-------------|-------------------|
| 1 | 1-Auth | R7, F30-F31 | `/subscribe/success` route + polling + redirect | Add success route with subscription state polling |
| 2 | 1-Auth | R8, F32-F33 | `/no-collections` route + create/join actions | Add no-collections screen with collection actions |
| 3 | 1-Auth | F23-F25 | Blocked screen: denial reason, pending state, sign out | Add denial/pending state display + sign-out button |
| 4 | 2-Dashboard | W1 | Value by Category widget missing | Add category-breakdown API + chart widget |
| 5 | 2-Dashboard | W2 | Value by Location widget missing | Add location-breakdown API + chart widget |
| 6 | 2-Dashboard | W3 | Maintenance Costs display missing | Render `MaintenanceAlert.cost` field |
| 7 | 2-Dashboard | W7 | Lent Items widget missing | Create `LentItemsSection` + repository method |
| 8 | 2-Dashboard | G1 | No subscription/module gating on widgets | Add module-check conditionals to dashboard sections |
| 9 | 3-Inventory | A23 | Per-item dropdown actions on card | Add PopupMenuButton to ItemCard |
| 10 | 3-Inventory | B6 | Template selector in create form | Add template picker to ItemFormFields |
| 11 | 3-Inventory | G4 | Tag-scoped items list | Add items list to tag detail page |
| 12 | 3-Inventory | H5 | Template custom fields in form | Add custom fields editor to TemplateFormSheet |
| 13 | 3-Inventory | J6 | Calendar event type filters | Add CalendarFilter enum + filter chip row |
| 14 | 4-Reports | A5, A8 | Insurance report preview table/state | Add preview DataTable between filter and download |
| 15 | 4-Reports | B2-B3 | Label sheet dimensions/spacing/rows/margins | Add dimension and spacing inputs |
| 16 | 4-Reports | B6-B7 | Replace-Hoomi behavior modes + custom text | Add mode selector + custom text field |
| 17 | 4-Reports | B11-B12 | Labels show item name and location | Fetch item data and render on labels |
| 18 | 4-Reports | F3-F4 | Share create: location scope + expiry | Add location picker + date picker to create flow |
| 19 | 5-Account | B4 | WebAuthn/passkey "coming soon" stub | Implement passkey registration, listing, removal |
| 20 | 5-Account | C2 | No MD3 seed color picker | Add color swatch picker to theme settings |
| 21 | 5-Account | E5, E8 | API key module permissions + create dialog incomplete | Extend create dialog + add permission display |
| 22 | 5-Account | F3 | Homes collection membership info | Add membership info to homes screen |
| 23 | 6-Settings | B3 | Members sort controls missing | Add sort dropdown (name, email, role, joined date) |
| 24 | 6-Settings | B4 | Members grouped-by-home mode missing | Add toggle between flat and grouped-by-home views |
| 25 | 6-Settings | E7 | Telegram wizard entry missing | Add Telegram bot setup wizard to notifiers |
| 26 | 6-Settings | G5 | Module availability/warnings missing | Add module status display to subscription screen |
| 27 | 6-Settings | G6 | Manage billing portal missing | Add Stripe billing portal redirect button |
| 28 | 6-Settings | G8 | Downgrade action missing | Add downgrade option with confirmation dialog |
| 29 | 7-Admin | F3 | Admin sidebar nav items incomplete | Add Instance Settings and Support Links nav entries |
| 30 | 7-Admin | F4 | Unblock requests count badge missing | Add badge widget to unblock nav item |
| 31 | 7-Admin | F17 | Admin users sort missing | Add sort dropdown to users screen |
| 32 | 7-Admin | F18 | Per-user homes/collections display missing | Add homes/collections to user model and display |
| 33 | 7-Admin | F29 | Tier limits as raw JSON | Replace with discrete form fields per limit type |
| 34 | 7-Admin | F33-F34 | User subscription management incomplete | Add manage sheet with expiry, quick-add, notes |
| 35 | 7-Admin | F36 | Stripe override warning missing | Add confirmation for reassigning Stripe subscriptions |
| 36 | 7-Admin | F37-F38 | Collections search/sort missing | Add search field and sort dropdown |
| 37 | 7-Admin | F40 | View collection members missing | Add members expansion or dialog |
| 38 | 7-Admin | F46 | Branding login page links missing | Add dynamic link list (icon, label, URL, add/remove) |
| 39 | 7-Admin | F50 | AI access enable switch missing | Add dedicated toggle switch |
| 40 | 7-Admin | F74 | Backup schedule enable/disable missing | Add switch toggle per schedule |
| 41 | 7-Admin | F76 | Backup test destinations missing | Add test button per schedule |
| 42 | 7-Admin | F77 | Unblock filter tabs missing | Add pending/approved/denied TabBar |
| 43 | 7-Admin | F83 | Module version info missing | Add version/update fields to model and display |
| 44 | 7-Admin | F87, F90-F93 | Landing page visual mode missing | Add Visual tab with hero/features/testimonials/CTA sections |
| 45 | 8-Shell | A7 | Theme toggle in shell missing | Add ThemeToggle widget to app bar or settings |
| 46 | 8-Shell | A8 | Help/support links in shell missing | Add help icon/link to app bar or drawer |
| 47 | 8-Shell | B8/F7 | Subscription status banners (suspended/past-due) | Create SubscriptionBanner widget in shell |
| 48 | 8-Shell | C3 | Outdated app modal missing | Add version check + update prompt dialog |
| 49 | 8-Shell | E11 | Location selector combobox missing | Create LocationSelector with search/clear |
| 50 | 8-Shell | E12 | Item selector combobox missing | Create ItemSelector with async search |
| 51 | 8-Shell | E22 | Receipt OCR component missing | Implement ReceiptOCR upload + field extraction |

**Total Major gaps: ~54 items**

### Minor Gaps (UI Detail/Option Missing)

| # | Section | Items | Description |
|---|---------|-------|-------------|
| 1 | 1-Auth | R1, F3, F8, F19, F29 | Landing page, demo handling, footer links, back-to-login, restricted messaging |
| 2 | 2-Dashboard | W4, W5, B2, B3 | Top value vs recent items, warranty pulse detail, card navigation, bento layout |
| 3 | 3-Inventory | A5-A7, A26-A27, B9, B15, C14-C16, D23-D24, H11, J7 | Filter options, export options, form fields, breadcrumbs, view toggles |
| 4 | 4-Reports | A7, B1, B4, B8, C2-C4, C8, D1 | Empty state, label route, QR sizing, pagination, tool links |
| 5 | 5-Account | A5, C3-C6, E4, E7 | Duplicate defaults, date/time/timezone formats, image-fit, expiry display |
| 6 | 6-Settings | A5, B7-B8, C3, C6, D8, D10, G9-G10 | Group defaults, superuser/2FA indicators, desktop table, remaining uses, category toggle, permission switches, payment display, show-more stub |
| 7 | 7-Admin | F19, F27-F28, F30-F31, F39, F42, F62-F63, F67-F69, F71, F78, F81, F84, F89, F94 | Per-home role, tier slug/active/trial/currency, collection layout, backup tabs/modules/import, unblock status, module warnings, landing preview/pricing |
| 8 | 8-Shell | A5-A6, B1, B7, E1, E8-E9, E14, E20, E24, E33-E38 | Scanner placement, greeting, warnings, components, backup UI |

**Total Minor gaps: ~58 items**

---

## Platform Adaptations (Not Gaps)

These are intentional Flutter adaptations of the web-first handoff design. They are functionally equivalent and are NOT counted as gaps.

### Route Path Differences

| Handoff | Flutter | Rationale |
|---|---|---|
| `/home` | `/dashboard` | GoRouter convention |
| `/2fa` | `/verify-2fa` | Path naming convention |
| `/subscribe` | `/subscriptions` | Path naming convention |
| `/account` | `/profile` | Flutter uses "Profile" as entry |
| `/account/profile` | `/settings/edit-profile` | Settings navigation in Flutter |
| `/account/security` | `/profile/security` | Sub-route of profile |
| `/account/notifications` | `/notifications/preferences` | Own top-level namespace |
| `/account/api-keys` | `/api-keys` | Own top-level route |
| `/settings/general` | `/settings/collection` | Flutter uses "Collection" label |
| `/admin/ai-access` | `/admin/ai` | Shorter path |

### UX Pattern Differences

| Handoff Pattern | Flutter Pattern | Rationale |
|---|---|---|
| Landing page (`/`) | `/login` as entry point | Mobile apps skip landing pages |
| Login/Register mode toggle | Separate `/login` and `/register` routes | Navigation between them via callbacks |
| Item detail sub-routes | TabBar within ItemDetailScreen | Mobile-native tab pattern |
| Moves as separate route | Activity tab filter chip | Integrated into activity timeline |
| Tags as standalone pages | TagBoardSection inline editor | Inline management on locations page |
| Profile as top-bar popover | Profile as bottom-nav tab | Mobile-first navigation |
| Scanner as button-triggered modal | Scanner as full navigation tab | Full-screen camera UX |
| Create dropdown in sidebar | QuickCreateFab + QuickCreateSheet | FAB + bottom sheet pattern |
| Keyboard shortcuts | Desktop/web only via dialog | No mobile physical keyboard |
| Label generator as separate route | Card within `/reports` | Fewer navigation steps |
| Settings imports as separate route | Consolidated into `/settings/tools` | Fewer screens |
| CSV export via download | Share sheet | Mobile platform standard |
| Responsive settings sidebar | Flat `ListView` with section headers | Mobile-first pattern |
| Admin sidebar as permanent rail | Responsive `NavigationRail`/`Drawer` | Breakpoint-based |
| Backup Export/Import separate tabs | Single "Files" tab | Combined actions |
| Tier limits as individual fields | Generic JSON map | Functional but less friendly |

---

## Exclusions (per CONTEXT.md)

These items are explicitly excluded from the audit per decisions made during planning:

| Item | Reason |
|---|---|
| `/collection/*` routes | Backwards-compat redirects, not distinct features |
| `/settings/auth` route | Legacy compatibility route |
| `/admin/roles` route | Legacy compatibility route |
| `/settings/auth` route | Legacy compatibility route |
| `/settings/ai-access` route | Backwards-compat redirect |
| `/assets/:id` route | URL alias redirect to `/item/:id` |
| `/a/:id` route | URL alias redirect to `/item/:id` |
| Web-only keyboard shortcuts | Flagged as platform-adapted, not missing |

---

## Methodology

### Verification Depth Definitions

| Level | Definition |
|---|---|
| **Exists** | Route registered in GoRouter AND screen widget class renders |
| **Functional** | Core actions callable -- buttons/forms trigger correct controller methods (static analysis, not runtime) |
| **Dialog** | Dialog class exists AND is invoked from expected trigger |
| **Permission gating** | Permission checks exist in code (grep for role/subscription guards) |

### Analysis Approach

- **Static analysis only** -- grep-based code search, not runtime verification
- **Scope:** All files under `lib/` in the Flutter app
- **Reference:** Canonical handoff document at the path specified in header
- **Counting rule:** Each handoff item is one checklist entry. Routes and features counted separately.

### Coverage Calculation

- **Full (EXISTS):** 1.0 point
- **Partial:** 0.5 point (feature exists but incomplete or different scope)
- **Missing:** 0.0 points
- **Coverage %** = (Full + 0.5 * Partial) / Total Checked * 100

### Limitations

1. **Static analysis only** -- runtime behavior not tested
2. **Handoff ambiguity** -- some handoff items are vague; auditor judgment applied
3. **File references are snapshot** -- line numbers may shift with code changes

---

*Report generated: 2026-05-17*
*All 8 sections audited*
*518 items checked | 304 exist | 42 partial | 142 missing | 63% coverage*
