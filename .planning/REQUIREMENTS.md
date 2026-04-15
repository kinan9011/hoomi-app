# Requirements: Hoomi App

**Defined:** 2026-04-16
**Core Value:** Users can manage their home inventory from any device with a fast, beautiful, responsive interface that connects to either the Hoomi cloud or their own self-hosted instance.

## v1 Requirements

Requirements for initial release. Each maps to roadmap phases.

### Core Infrastructure

- [ ] **CORE-01**: App uses Material 3 theme with light/dark mode support
- [ ] **CORE-02**: App has consistent design tokens (colors, typography, spacing, radius)
- [ ] **CORE-03**: Dio HTTP client configured with auth interceptors, error handling, and timeout
- [ ] **CORE-04**: Common error types mapped from API HTTP status codes (401, 403, 404, 500)
- [ ] **CORE-05**: Reusable loading, error, and empty state widgets
- [ ] **CORE-06**: Responsive breakpoint system (compact <600px, medium 600-900px, expanded >900px)

### Authentication

- [ ] **AUTH-01**: User can log in with email and password
- [ ] **AUTH-02**: User can register a new account
- [ ] **AUTH-03**: Auth token stored securely (flutter_secure_storage)
- [ ] **AUTH-04**: Token refresh handled automatically on 401 with request queueing
- [ ] **AUTH-05**: User can log out (clears all local state)
- [ ] **AUTH-06**: Session persists across app restart
- [ ] **AUTH-07**: User can set up 2FA (TOTP)
- [ ] **AUTH-08**: User can verify 2FA during login

### Adaptive Navigation

- [ ] **NAV-01**: Bottom navigation bar on compact (phone) layout
- [ ] **NAV-02**: Navigation rail on medium (tablet) layout
- [ ] **NAV-03**: Sidebar navigation on expanded (desktop) layout
- [ ] **NAV-04**: Navigation state preserved across layout changes (resize/rotation)
- [ ] **NAV-05**: Deep linking support for all major screens

### Dashboard

- [ ] **DASH-01**: Dashboard shows inventory summary statistics (total items, total value, items per location)
- [ ] **DASH-02**: Dashboard shows recent activity / recently added items
- [ ] **DASH-03**: Dashboard shows maintenance reminders due soon
- [ ] **DASH-04**: Dashboard layout adapts to screen size (cards rearrange)

### Items

- [ ] **ITEM-01**: User can view items list with pagination
- [ ] **ITEM-02**: User can search items by name and description
- [ ] **ITEM-03**: User can filter items by location, tag, and status
- [ ] **ITEM-04**: User can sort items (name, date, value)
- [ ] **ITEM-05**: User can view item detail with all fields
- [ ] **ITEM-06**: User can create a new item
- [ ] **ITEM-07**: User can edit an existing item
- [ ] **ITEM-08**: User can delete an item (with confirmation)
- [ ] **ITEM-09**: Item detail shows custom fields
- [ ] **ITEM-10**: Item detail shows photo gallery
- [ ] **ITEM-11**: User can add/remove photos on an item (camera + gallery picker)
- [ ] **ITEM-12**: User can view and manage item attachments/documents
- [ ] **ITEM-13**: User can bulk-select and edit multiple items
- [ ] **ITEM-14**: Items list uses grid layout on wider screens, list on compact

### Locations

- [ ] **LOC-01**: User can view locations in a tree/hierarchy view
- [ ] **LOC-02**: User can create a new location (with parent selection)
- [ ] **LOC-03**: User can edit a location
- [ ] **LOC-04**: User can delete a location (with confirmation)
- [ ] **LOC-05**: User can assign items to locations
- [ ] **LOC-06**: Location detail shows items in that location

### Tags

- [ ] **TAG-01**: User can view all tags
- [ ] **TAG-02**: User can create, edit, and delete tags
- [ ] **TAG-03**: User can filter items by tag
- [ ] **TAG-04**: Tag chips display on item cards and detail views

### Maintenance

- [ ] **MAINT-01**: User can view maintenance schedules per item
- [ ] **MAINT-02**: User can create/edit maintenance entries
- [ ] **MAINT-03**: User can mark maintenance as complete
- [ ] **MAINT-04**: User can view maintenance history
- [ ] **MAINT-05**: Overdue maintenance highlighted with visual indicators

### Lending

- [ ] **LEND-01**: User can lend an item (set borrower, due date)
- [ ] **LEND-02**: User can view all active lendings
- [ ] **LEND-03**: User can mark an item as returned
- [ ] **LEND-04**: Overdue lendings highlighted

### Sharing

- [ ] **SHARE-01**: User can generate share links for items
- [ ] **SHARE-02**: User can view and manage active share links
- [ ] **SHARE-03**: Shared items accessible via link (public viewer)

### Subscription & Payment

- [ ] **SUB-01**: User can view available subscription tiers with comparison
- [ ] **SUB-02**: User can subscribe via RevenueCat (Android/iOS) or Stripe (web)
- [ ] **SUB-03**: User can view current subscription status and details
- [ ] **SUB-04**: User can cancel subscription (redirect to store/Stripe portal)
- [ ] **SUB-05**: User can purchase self-hosting plan (one-time, platform-appropriate payment)
- [ ] **SUB-06**: User can restore previous purchases
- [ ] **SUB-07**: Features gated by subscription tier's allowedModules
- [ ] **SUB-08**: Self-hosting URL input unlocked only after purchase

### Collections & Groups

- [ ] **COLL-01**: User can view their collections/groups
- [ ] **COLL-02**: User can create a new collection
- [ ] **COLL-03**: User can invite members to a collection
- [ ] **COLL-04**: User can assign roles to collection members
- [ ] **COLL-05**: User can accept/decline collection invitations
- [ ] **COLL-06**: Collection members see shared inventory

### User Profile

- [ ] **PROF-01**: User can view and edit their profile (name, email)
- [ ] **PROF-02**: User can change their password

### Settings

- [ ] **SET-01**: User can toggle light/dark theme
- [ ] **SET-02**: User can set custom server URL (after self-hosting purchase)
- [ ] **SET-03**: Server URL input validates format and tests connectivity
- [ ] **SET-04**: User can reset server URL back to cloud default

### Notifications

- [ ] **NOTIF-01**: User can view notification list in-app
- [ ] **NOTIF-02**: User can configure notification preferences
- [ ] **NOTIF-03**: User can mark notifications as read

### Backups

- [ ] **BACK-01**: User can view backup history
- [ ] **BACK-02**: User can create a manual backup
- [ ] **BACK-03**: User can download/export a backup
- [ ] **BACK-04**: User can import/restore from a backup file

### Reports

- [ ] **RPT-01**: User can generate insurance report PDF
- [ ] **RPT-02**: User can generate bill of materials / value summary

### Search

- [ ] **SRCH-01**: Global search across all entities (items, locations, tags)
- [ ] **SRCH-02**: Search results link to entity detail views

### Advanced Features

- [ ] **ADV-01**: User can scan barcode/QR to find or add items
- [ ] **ADV-02**: User can generate QR label for an item
- [ ] **ADV-03**: User can create items from templates
- [ ] **ADV-04**: User can view item move history
- [ ] **ADV-05**: User can track consumable quantities with low-stock alerts
- [ ] **ADV-06**: User can track item condition (new, good, fair, poor)
- [ ] **ADV-07**: User can view activity/audit log
- [ ] **ADV-08**: Duplicate detection shows warnings when creating similar items
- [ ] **ADV-09**: User can manage API keys

## v2 Requirements

Deferred to future release. Tracked but not in current roadmap.

### Future Modules

- **FUT-01**: Recipes module (browse, create, search recipes, ingredients from inventory)
- **FUT-02**: Shopping module (shopping lists, auto-generate from inventory)
- **FUT-03**: Floor Plans module (visual layout with item placement)
- **FUT-04**: Food / Pantry module (expiry tracking, meal planning)

### Offline Support

- **OFF-01**: Items available offline with local cache
- **OFF-02**: Offline-created items sync when connection restored
- **OFF-03**: Conflict resolution for offline edits

### Push Notifications

- **PUSH-01**: Push notifications for maintenance reminders
- **PUSH-02**: Push notifications for lending due dates
- **PUSH-03**: Push notifications for collection invitations

### Internationalization

- **I18N-01**: App supports multiple languages
- **I18N-02**: Date/currency formatting respects locale

## Out of Scope

| Feature | Reason |
|---------|--------|
| Admin panel | Separate admin UI, not end-user app |
| SSO/OAuth provider setup | Admin-only backend configuration |
| Webhook management | Backend operational concern |
| Real-time WebSocket updates | REST polling sufficient for v1 |
| Offline-first sync engine | Overkill for v1, defer to v2 |
| Social features (comments, likes) | Not in backend, not in scope |
| Custom app theming beyond light/dark | Deferred to v2 |

## Traceability

| Requirement | Phase | Status |
|-------------|-------|--------|
| CORE-01 → CORE-06 | Phase 1 | Pending |
| AUTH-01 → AUTH-08 | Phase 2 | Pending |
| NAV-01 → NAV-05 | Phase 3 | Pending |
| DASH-01 → DASH-04 | Phase 4 | Pending |
| ITEM-01 → ITEM-14 | Phase 5-6 | Pending |
| LOC-01 → LOC-06 | Phase 7 | Pending |
| TAG-01 → TAG-04 | Phase 7 | Pending |
| MAINT-01 → MAINT-05 | Phase 8 | Pending |
| LEND-01 → LEND-04 | Phase 8 | Pending |
| SHARE-01 → SHARE-03 | Phase 9 | Pending |
| SUB-01 → SUB-08 | Phase 10 | Pending |
| COLL-01 → COLL-06 | Phase 11 | Pending |
| PROF-01 → PROF-02 | Phase 12 | Pending |
| SET-01 → SET-04 | Phase 12 | Pending |
| NOTIF-01 → NOTIF-03 | Phase 13 | Pending |
| BACK-01 → BACK-04 | Phase 14 | Pending |
| RPT-01 → RPT-02 | Phase 14 | Pending |
| SRCH-01 → SRCH-02 | Phase 15 | Pending |
| ADV-01 → ADV-09 | Phase 16-17 | Pending |

**Coverage:**
- v1 requirements: 95 total
- Mapped to phases: 95
- Unmapped: 0 ✓

---
*Requirements defined: 2026-04-16*
*Last updated: 2026-04-16 after initial definition*
