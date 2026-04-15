# Hoomi App

## What This Is

Hoomi App is a cross-platform Flutter application (mobile, tablet, desktop) that serves as the official client for the Hoomi home management backend. It provides a premium, responsive UI for managing household inventory — items, locations, tags, maintenance, lending, and more — with a dual deployment model: cloud-hosted (subscription-based) or self-hosted (one-time purchase to unlock custom server URL). The app targets Android, iOS, web, macOS, Linux, and Windows with adaptive layouts that make full use of available screen real estate.

## Core Value

Users can manage their home inventory from any device with a fast, beautiful, responsive interface that connects to either the Hoomi cloud or their own self-hosted instance.

## Requirements

### Validated

- ✓ Flutter project scaffold with Riverpod, GoRouter, Dio — existing
- ✓ Auto-generated `hoomi_api` package from OpenAPI spec — existing
- ✓ Basic login screen and app routing — existing
- ✓ Shared preferences for local storage — existing
- ✓ Light/dark theme support — existing

### Active

- [ ] Authentication flow (login, registration, session management, logout)
- [ ] Two-factor authentication (TOTP setup, verification, recovery codes)
- [ ] Dashboard with inventory statistics and analytics charts
- [ ] Items management (CRUD, search, filters, bulk edit, barcode scanning)
- [ ] Locations management (CRUD, tree view, nested locations)
- [ ] Tags management (CRUD, tag-based filtering)
- [ ] Item detail view (custom fields, photos, attachments, documents)
- [ ] Item maintenance tracking (schedule, reminders, history)
- [ ] Item lending & checkout (track loans, due dates, returns)
- [ ] Sharing (share items/collections via secure links)
- [ ] Collections/Groups management (CRUD, members, roles, RBAC)
- [ ] Notifications center (in-app, preferences, push notification integration)
- [ ] User profile management (edit profile, change password)
- [ ] Subscription management (view tiers, subscribe, cancel, portal access)
- [ ] Payment integration (Stripe for web, Google Play/Apple Pay for stores, restore purchase)
- [ ] Self-hosting plan purchase (one-time fee, unlocks custom server URL)
- [ ] Settings screen (server URL config behind self-hoster paywall, app preferences)
- [ ] Responsive/adaptive layout (phone → tablet → desktop, use space efficiently)
- [ ] Backups management (export, import, scheduled backups)
- [ ] Insurance reporting (generate PDF reports)
- [ ] QR code / barcode label generation and scanning
- [ ] Item templates (create items from templates)
- [ ] Search (full-text search across all entities)
- [ ] Duplicate detection UI
- [ ] Move history tracking
- [ ] Consumable tracking with quantity and low-stock alerts
- [ ] Item condition tracking
- [ ] Activity & audit logging view
- [ ] Custom branding support
- [ ] API keys management

### Out of Scope

- Recipes module — backend module not in v1, will be added later
- Shopping module — backend module not in v1, will be added later
- Floor Plans module — backend module not in v1, will be added later
- Food module — backend module not in v1, will be added later
- Admin panel (admin endpoints) — separate admin UI, not user-facing app
- SSO/OAuth provider setup — admin-only configuration
- Webhook management — backend-only concern

## Context

### Backend

The Hoomi backend is a Go application with SQLite/PostgreSQL storage, serving 194 REST API endpoints across 31 tag groups. The API is fully documented via OpenAPI 3.0 spec. A Dart client package (`hoomi_api`) is auto-generated from this spec and included as a local package dependency.

### Existing Code

The Flutter app has a basic scaffold:
- `lib/main.dart` → entry point with Riverpod ProviderScope
- `lib/src/app.dart` → MaterialApp.router with GoRouter, light/dark themes
- `lib/src/features/authentication/` → login screen, auth repository
- `lib/src/features/settings/` → custom server screen, paywall screen, settings repo
- `lib/src/routing/app_router.dart` → GoRouter with basic routes
- `lib/src/services/` → API client provider, shared preferences
- `lib/src/theme/app_theme.dart` → Material 3 theme
- `packages/hoomi_api/` → auto-generated API client

### Deployment Model

1. **Cloud-hosted (default)**: App opens with login screen pointing to Hoomi cloud instance. Users subscribe via Stripe-managed subscription tiers (monthly/yearly). Tiers control: max collections, members, storage, API rate limits, AI calls, allowed modules.

2. **Self-hosted**: Users purchase a one-time "Self-Hosters Plan" via the appropriate store payment mechanism (Stripe on web, Google Play on Android, Apple Pay on iOS). After purchase, they can set their own server URL in settings. A "Restore Purchase" button handles cross-device/reinstall scenarios.

### Subscription Tiers (from backend)

Each tier includes: name, description, price (cents), billing interval, max collections, max members per collection, max guests, storage limit (MB), API rate limits, AI calls per month, allowed modules, Stripe integration fields.

### Modular Architecture

The backend supports pluggable modules (e.g., Pantry module). The app architecture must be designed so new feature modules can be added without restructuring the core app. The subscription tier's `allowedModules` field controls which modules a user can access.

## Constraints

- **Tech stack**: Flutter 3.x with Dart 3.11+, Riverpod for state management, GoRouter for routing, Dio for HTTP, auto-generated API client from OpenAPI spec
- **Platform**: Must run on Android, iOS, web, macOS, Linux, Windows with adaptive responsive layouts
- **API**: Must consume the existing Hoomi backend REST API (194 endpoints, OpenAPI 3.0)
- **Payments**: Stripe for web, Google Play Billing for Android, StoreKit/Apple Pay for iOS — with restore purchase support
- **Modularity**: Architecture must support adding new backend modules (Recipes, Shopping, etc.) without core refactoring
- **Existing code**: Build on the existing scaffold — don't discard what's already working

## Key Decisions

| Decision | Rationale | Outcome |
|----------|-----------|---------|
| Riverpod for state management | Already in scaffold, excellent for dependency injection and reactive state | — Pending |
| GoRouter for navigation | Already in scaffold, supports deep linking and responsive navigation | — Pending |
| Auto-generated API client | Direct from OpenAPI spec ensures 100% API compatibility | — Pending |
| Default to cloud instance | Reduces friction for new users, self-hosting is power-user feature | — Pending |
| Store-native payments for IAP | App store policies require using their payment systems for in-app purchases | — Pending |
| Module-aware architecture | Backend is modular, app must mirror this to support future Feature modules | — Pending |
| Adaptive/responsive layout | Single codebase must feel native on phone, tablet, and desktop | — Pending |

## Evolution

This document evolves at phase transitions and milestone boundaries.

**After each phase transition** (via `/gsd-transition`):
1. Requirements invalidated? → Move to Out of Scope with reason
2. Requirements validated? → Move to Validated with phase reference
3. New requirements emerged? → Add to Active
4. Decisions to log? → Add to Key Decisions
5. "What This Is" still accurate? → Update if drifted

**After each milestone** (via `/gsd-complete-milestone`):
1. Full review of all sections
2. Core Value check — still the right priority?
3. Audit Out of Scope — reasons still valid?
4. Update Context with current state

---
*Last updated: 2026-04-16 after initialization*
