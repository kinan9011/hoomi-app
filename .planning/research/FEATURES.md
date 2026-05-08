# Feature Research: Hoomi Flutter App MVP

Source: `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`

## Feature Set

### Authentication

Email/password login, registration, 2FA verification UI, session check, logout, current user loading, secure token storage.

### Navigation

Authenticated GoRouter shell with Dashboard, Items, Scan, Analytics, and Profile tabs. Adaptive layout switches between bottom navigation, navigation rail, and desktop sidebar. Module drawer lists pinned modules and all modules.

### Inventory

Items list with search, filters, sort, pagination, grid/list cards, and bulk selection. Item detail includes images, location breadcrumb, value/purchase info, custom fields, attachments, maintenance history, edit/duplicate/delete/share actions, and create/edit forms.

### Organization

Locations tree with CRUD and item counts. Tag management with color chips and filtering integration.

### Dashboard

Statistics cards, recent items, maintenance alerts, greeting, pull-to-refresh, and responsive layout.

### Settings and Profile

Profile editing, password changes, theme, language, notification preferences, gated server URL field, about page, version, licenses, and links.

### Payments

Subscription tiers, paywall, native mobile purchases, desktop Stripe checkout, self-hosting unlock, restore purchases, and SubscriptionGuard.

### Scanner

Camera-based barcode/QR scanner, scan-to-find, scan-to-add, QR label generation, save/share flow.
