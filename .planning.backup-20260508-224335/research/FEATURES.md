# Features Research — Hoomi App

## Feature Categories

### Table Stakes (must have or users leave)

#### Authentication & Security
- Email/password login with session persistence
- Token refresh with automatic retry on 401
- Secure token storage (not plain SharedPreferences)
- Logout that clears all local state
- Two-factor authentication (TOTP)
- **Complexity:** Medium

#### Inventory Core
- Items list with search, sort, filter
- Item detail view with all fields
- Create/edit/delete items
- Photo gallery per item (camera capture + gallery)
- Attachment management (upload, view, download, delete)
- Custom fields display
- **Complexity:** High — most UI surface area

#### Organization
- Locations list with tree/hierarchy view
- Tags list with CRUD
- Categories (via labels/tags)
- Item filtering by location, tag, status
- **Complexity:** Medium

#### Navigation & UX
- Responsive layout: phone/tablet/desktop
- Bottom nav (phone), rail (tablet), sidebar (desktop)
- Multi-tab navigation with state preservation
- Pull-to-refresh on lists
- Infinite scroll / pagination
- Loading states, error states, empty states
- **Complexity:** High — fundamental architecture

#### User Profile
- View/edit profile (name, email)
- Change password
- **Complexity:** Low

### Differentiators (competitive advantage)

#### Maintenance & Reminders
- Maintenance schedules per item
- Maintenance history view
- Push notification integration for reminders
- **Complexity:** Medium

#### Lending & Checkout
- Track who borrowed what
- Due date management
- Return flow
- Active lending count badge
- **Complexity:** Medium

#### Barcode/QR Scanning
- Scan to find item
- Scan to add item
- QR label generation
- **Complexity:** Medium (camera integration)

#### Subscription & Payment
- View available tiers with comparison
- Subscribe via RevenueCat (mobile) / Stripe (web)
- Self-hosting one-time purchase
- Restore purchases
- Subscription status display
- Tier-based feature gating
- **Complexity:** High — payment integration is always complex

#### Sharing
- Share items/collections via link
- View shared items (public viewer)
- **Complexity:** Low

#### Backup & Export
- Export inventory data
- Import from file
- Scheduled backup management
- **Complexity:** Medium

#### Reporting
- Insurance report PDF generation
- Bill of materials report
- **Complexity:** Medium

#### Advanced Features
- Bulk operations (edit, move, delete)
- Duplicate detection UI
- Move history timeline
- Consumable tracking with low-stock alerts
- Item condition tracking
- Activity/audit log viewer
- Item templates (create from template)
- **Complexity:** Medium-High

#### Collections/Groups
- Multi-collection management
- Member management with RBAC
- Role assignment
- Collection invitations
- **Complexity:** High

#### Settings & Configuration
- Server URL setting (behind paywall)
- App preferences (theme, language)
- Notification preferences
- API key management
- Custom branding support
- **Complexity:** Medium

### Anti-Features (do NOT build)
- Offline-first sync engine — overkill for v1, add later if demand exists
- Admin panel — separate concern, not for end-user app
- Recipe/Shopping/Floor Plans/Food modules — explicitly deferred
- Real-time WebSocket updates — REST polling sufficient for v1
- Social features (comments, likes) — not in backend, not in scope

## Feature Dependencies
```
Authentication → Everything else
Responsive Layout → All screens
Items Core → Maintenance, Lending, Sharing, QR, Attachments
Locations → Items (location assignment)
Tags → Items (tag filtering)
Subscription → Self-hosting, Feature gating
Payment → Subscription status
Collections → Members, Roles, Invitations
```

---
*Researched: 2026-04-16*
