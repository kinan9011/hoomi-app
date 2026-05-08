# Architecture Research: Hoomi Flutter App MVP

Source: `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`

## Target Architecture

Use feature-first clean architecture:

- `lib/core/` for shared app, API, auth, cache, routing, theme, and widgets.
- `lib/features/<feature>/models/` for freezed/json models.
- `lib/features/<feature>/data/` for repositories and controllers.
- `lib/features/<feature>/ui/` for screens and widgets.

## Core Areas

- `core/api`: Dio provider, auth interceptor, error interceptor, typed exceptions.
- `core/auth`: secure storage provider and token persistence.
- `core/routing`: GoRouter, AdaptiveShell, module drawer.
- `core/theme`: Hoomi colors, spacing, typography, shadows, breakpoints.
- `core/widgets`: loading, error, empty state, and reusable Hoomi card.

## Feature Areas

- Auth
- Dashboard
- Items
- Locations and tags
- Item detail and CRUD
- Settings/profile
- Payments/subscriptions
- Scanner/barcode
- Analytics placeholder/full tab

## Integration Order

1. Foundation and design system.
2. Networking/auth.
3. Router and shell.
4. Dashboard, items list, locations/tags in parallel.
5. Item detail and CRUD.
6. Settings, payments, scanner in parallel.
7. Cross-phase integration and verification.
