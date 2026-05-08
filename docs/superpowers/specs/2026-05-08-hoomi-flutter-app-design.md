# Hoomi Flutter App — Design Specification

## Overview

Cross-platform Flutter app for Hoomi (home inventory management) targeting Android, iOS, and desktop (Linux, Windows, macOS). The app connects to the Hoomi Go backend REST API and supports two business models:

1. **Cloud Subscription** — Monthly/yearly fee for full access to the hosted Hoomi instance at `api.hoomi.app`. Data stored on the server.
2. **Self-Hosted Purchase** — One-time purchase unlocks the ability to change the server URL to the user's own Hoomi instance.

Future E2EE support is planned — architecture is designed to accommodate it without requiring a rewrite.

## Starting Point

The existing Flutter project at `/home/kinan/Other/Develope/hoomi_app` has partial work (phases 1/3/4/5 of a 17-phase roadmap). We keep the working infrastructure (Riverpod, GoRouter, Dio setup, project config, theme foundation) and rebuild all features from scratch following the design mockups at `/home/kinan/Other/Develope/Design/hoomi app/project/`.

The auto-generated OpenAPI client (`packages/hoomi_api/`) is removed and replaced with hand-crafted Dio repositories per feature.

### What to Keep
- Project config: `pubspec.yaml` (update dependencies), `analysis_options.yaml`, platform dirs (`android/`, `ios/`, `linux/`, `macos/`, `windows/`)
- `lib/src/theme/` — refine to match design tokens, don't rewrite from scratch
- `lib/src/env.dart` — centralized environment config
- `lib/src/services/secure_storage_provider.dart` — token persistence foundation
- Assets directory structure
- l10n config (`l10n.yaml`, ARB files — extend with new keys)

### What to Remove
- `packages/hoomi_api/` — replaced by hand-crafted repositories
- All feature code under `lib/src/features/` — rebuilt from design mockups
- `lib/src/routing/` — rebuilt with new navigation structure (5 tabs + drawer)
- `lib/src/services/api_client_provider.dart` and `dio_provider.dart` — rebuilt in `core/api/`
- `.planning/` — replaced by new roadmap in this spec
- `conductor/`, `tools/`, `configs/` — evaluate during Phase 1, remove if unused

## Architecture

### Feature-First Clean Architecture

```
lib/
├── core/                        # Shared infrastructure
│   ├── api/                     # Dio client, interceptors, base repository
│   ├── auth/                    # Token storage, auth state, guards
│   ├── cache/                   # Drift (SQLite) local cache layer
│   ├── theme/                   # Design tokens, colors, typography, spacing
│   ├── routing/                 # GoRouter config, adaptive shell
│   └── widgets/                 # Shared widgets (loading, error, empty)
├── features/
│   ├── dashboard/
│   │   ├── data/                # DashboardRepository
│   │   ├── models/              # DashboardStats, RecentItem
│   │   └── ui/                  # DashboardScreen, widgets/
│   ├── items/
│   │   ├── data/                # ItemsRepository
│   │   ├── models/              # Item, ItemFilter, ItemCreate
│   │   └── ui/                  # ItemsListScreen, ItemDetailScreen, ...
│   ├── locations/               # Same data/models/ui pattern
│   ├── tags/
│   ├── settings/
│   ├── payments/                # Subscription, self-hosting purchase
│   ├── scanner/                 # Barcode/QR scanning
│   ├── analytics/               # Charts and statistics
│   ├── profile/                 # User profile
│   └── [module]/                # Each future module follows same pattern
└── main.dart
```

Each feature is self-contained with its own data/models/ui layers. Cross-feature communication happens through Riverpod providers, never direct imports between feature internals.

### System Layers

```
┌── Presentation ──────────────────────────────────────────────┐
│  5 static tabs: Home, Items, Scan, Analytics, Profile        │
│  Module screens via drawer: Pantry, Shopping, Recipes, ...   │
│  AdaptiveShell: BottomNav (phone) → NavRail (tablet) →       │
│                 Sidebar (desktop)                             │
└──────────────────────────┬───────────────────────────────────┘
                           │ Riverpod Providers
┌── State ─────────────────┴───────────────────────────────────┐
│  Auth Provider (AuthNotifier)                                │
│  Feature Providers (per feature, AsyncNotifier)              │
│  Module Providers (gated by SubscriptionGuard)               │
└──────────────────────────┬───────────────────────────────────┘
                           │
┌── Data ──────────────────┴───────────────────────────────────┐
│  Hand-crafted Repositories (Dio calls)                       │
│  Local Cache (Drift/SQLite — TTL-based)                      │
│  Secure Store (flutter_secure_storage — tokens, keys)        │
└──────────────────────────┬───────────────────────────────────┘
                           │ Dio HTTP Client
┌── Network ───────────────┴───────────────────────────────────┐
│  AuthInterceptor (inject token, handle 401 refresh)          │
│  ErrorInterceptor (map HTTP → typed exceptions)              │
│  CacheInterceptor (read/write local cache)                   │
│  LogInterceptor (debug only)                                 │
│  Base URL: api.hoomi.app (cloud) or user's URL (self-hosted) │
└──────────────────────────┬───────────────────────────────────┘
                           │
                    Hoomi Backend (Go/Chi/Ent REST API v1)
```

## Technology Stack

| Capability | Package | Notes |
|---|---|---|
| State Management | `flutter_riverpod` + `riverpod_annotation` | Code-gen providers, AsyncNotifier |
| Routing | `go_router` | StatefulShellRoute for tab persistence |
| HTTP | `dio` | Interceptor chain, multipart, cancel tokens |
| Local Cache | `drift` | SQLite, typed queries, migrations, all platforms |
| Secure Storage | `flutter_secure_storage` | Auth tokens, server URL, purchase receipts |
| Models | `freezed` + `json_serializable` | Immutable, union types, JSON serialization |
| iOS/Android Payments | `in_app_purchase` | Official Flutter plugin (StoreKit 2 / Google Billing) |
| Desktop Payments | `url_launcher` → Stripe Checkout | Backend webhook confirms purchase |
| Camera/Scanner | `mobile_scanner` | ML Kit barcode, works on desktop webcams |
| Image Picker | `image_picker` | Camera capture + gallery |
| Charts | `fl_chart` | Analytics charts |
| QR Generation | `qr_flutter` | Label generation |
| Localization | `flutter_localizations` + `intl` | ARB files, English + Arabic (RTL) |
| Fonts | `google_fonts` | Custom typography from design tokens |

## Feature Patterns

### Repository Pattern

Every feature follows: **Model → Repository → Provider → UI**

```dart
// 1. MODEL — freezed data class
@freezed
class Item with _$Item {
  factory Item({
    required String id,
    required String name,
    String? description,
    Location? location,
    List<String> labelIds,
    List<Attachment> attachments,
    DateTime createdAt,
  }) = _Item;
  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);
}

// 2. REPOSITORY — hand-crafted Dio calls
class ItemsRepository {
  ItemsRepository(this._dio);
  final Dio _dio;

  Future<PaginatedResult<Item>> getItems({
    int page = 1, int pageSize = 25, ItemFilter? filter,
  }) async {
    final response = await _dio.get('/api/v1/items',
      queryParameters: filter?.toQueryParams());
    return PaginatedResult.fromJson(response.data, Item.fromJson);
  }
}

// 3. PROVIDER — Riverpod annotation
@riverpod
ItemsRepository itemsRepository(Ref ref) {
  return ItemsRepository(ref.watch(dioProvider));
}

// 4. UI — consumes provider
class ItemsListScreen extends ConsumerWidget {
  Widget build(context, ref) {
    final items = ref.watch(itemsControllerProvider);
    return items.when(
      data: (list) => ItemsGrid(items: list),
      loading: () => LoadingView(),
      error: (e, _) => ErrorView(error: e),
    );
  }
}
```

### Subscription Guard

All modules visible in the drawer. Locked modules show an upgrade prompt on tap.

```dart
class SubscriptionGuard extends ConsumerWidget {
  final String requiredModule;
  final Widget child;

  Widget build(context, ref) {
    final sub = ref.watch(subscriptionProvider);
    if (sub.allowsModule(requiredModule)) return child;
    return UpgradePrompt(module: requiredModule);
  }
}
```

### Cache Strategy

Online-first with TTL-based cache fallback:

1. Request → API
2. Success → cache response locally → return data
3. Failure (offline/timeout) → read from Drift cache → show stale indicator
4. TTL invalidation: Dashboard 5min, Item lists 10min, Item detail 30min, Settings 1hr

Cache cleared on: server URL change, logout, manual clear, app version upgrade.

## Business Model

### Cloud Subscription
- User signs up / logs in to `api.hoomi.app`
- Subscription tiers with comparative pricing table
- Mobile: native store purchases via `in_app_purchase` (StoreKit 2 / Google Billing)
- Desktop: Stripe Checkout session opened in browser, backend webhook confirms
- Tiers control: max collections, members, storage, API rate limits, allowed modules
- Cancel flow: redirect to App Store / Google Play / Stripe portal
- Restore purchases button for cross-device scenarios

### Self-Hosted Purchase
- One-time purchase product in iOS/Android stores and Stripe
- After purchase verified, Settings → Server URL becomes unlocked
- User enters their Hoomi instance URL
- URL validated via health check before saving
- All cached data cleared on URL change, re-authentication required
- Restore purchase handles reinstall/cross-device

### Payment Flow
```
Mobile (iOS/Android):
  Subscribe → StoreKit / Google Billing
  Self-host → One-time store purchase
  Receipt → Backend validates → unlocks tier/modules

Desktop (Linux/Win/Mac):
  Subscribe → Stripe Checkout (opens browser)
  Self-host → Stripe one-time (opens browser)
  Webhook → Backend validates → unlocks tier/modules

All platforms:
  App checks /api/v1/users/self for current tier
  SubscriptionGuard gates module access at widget level
```

## Navigation

### Static Tabs (Bottom Nav)
5 permanent tabs always visible:
1. **Home** — Dashboard with stats, recent items, alerts
2. **Items** — Inventory list with search, filters, sort
3. **Scan** — QR/barcode scanner (scan-to-find, scan-to-add)
4. **Analytics** — Charts, statistics, reports
5. **Profile** — User profile, quick settings

### Module Drawer
Hamburger menu opens a drawer with:
- **Pinned modules**: Inventory, Pantry, Shopping, Recipes (with item counts)
- **All modules**: 3D Printing, Subscriptions, Chores, Equipment, etc.
- **Footer**: Settings, Sign out

All modules shown regardless of subscription tier. Locked modules display upgrade prompt on tap.

### Adaptive Layout
- **Phone** (<600px): NavigationBar at bottom
- **Tablet** (600–900px): NavigationRail on left (collapsed icons)
- **Desktop** (>900px): NavigationDrawer as permanent sidebar with labels

State preserved across breakpoint transitions (selected tab, scroll position).

## Design System

Design tokens extracted from the mockup files at `/home/kinan/Other/Develope/Design/hoomi app/project/tokens.jsx`. The app uses Material 3 with custom theme extensions for Hoomi-specific tokens (accent colors, spacing scale, radius scale, typography scale).

- Light and dark mode
- RTL support for Arabic
- Custom color extensions beyond Material's ColorScheme
- Spacing: xs(4), sm(8), md(16), lg(24), xl(32)
- Border radius: xs(4), sm(8), md(12), lg(16), xl(24)

## E2EE Readiness

Architecture designed to accommodate E2EE without rewriting:
- Repositories always return typed model objects (never raw JSON in UI)
- An encryption/decryption layer can be inserted between network response and model parsing
- Key management interface defined but not implemented
- Drift cache stores model data that can later store encrypted blobs
- No crypto code in v1 — structural preparation only

## Conventions

- **File naming**: `feature_name_screen.dart`, `feature_name_repository.dart`, `feature_name_controller.dart`
- **All user-facing strings** go through ARB localization — no hardcoded text
- **Design tokens only** — no raw colors/sizes in widgets, use `theme.colorScheme` + extensions
- **Models are immutable** — freezed classes, no mutable state outside Riverpod
- **Errors are typed** — `AuthException`, `NetworkException`, `ServerException`, `ValidationException`
- **Extract widgets** when they exceed ~150 lines
- **Platform checks** via `defaultTargetPlatform` for payment provider selection

## Phased Roadmap

### MVP — Phases 1–10 (First Store Release)

| Phase | Name | Description | Depends On | Parallel With |
|-------|------|-------------|------------|---------------|
| 1 | Project Setup & Design System | Fresh project, design tokens, Material 3 theme (light+dark), l10n (en+ar), env config, asset pipeline | — | — |
| 2 | Networking & Auth | Dio + interceptors, base repo pattern, auth repo (login, register, token refresh, 2FA), secure storage, auth screens | Phase 1 | — |
| 3 | Adaptive Shell & Navigation | GoRouter + StatefulShellRoute, AdaptiveShell (bottom nav/rail/sidebar), 5 tabs, module drawer, deep linking | Phase 2 | — |
| 4 | Dashboard | Stats cards, recent items, maintenance alerts, responsive layout, pull-to-refresh | Phase 3 | 5, 6 |
| 5 | Items List & Search | Grid/list view, search, filter panel, sort, pagination, bulk selection | Phase 3 | 4, 6 |
| 6 | Locations & Tags | Location tree view, CRUD, tag management, filtering integration | Phase 3 | 4, 5 |
| 7 | Item Detail & CRUD | Full detail screen, create/edit forms, photos, attachments, delete | Phases 4, 5, 6 | — |
| 8 | Settings & Profile | User profile, password change, appearance, server URL (gated), about | Phase 7 | 9, 10 |
| 9 | Payments & Subscriptions | Tier comparison, StoreKit/Google Billing/Stripe, self-host purchase, restore, SubscriptionGuard | Phase 7 | 8, 10 |
| 10 | Scanner & Barcode | QR/barcode scan (camera), scan-to-find, scan-to-add, QR label generation | Phase 7 | 8, 9 |

### Post-MVP — Phases 11–20 (Incremental Releases)

| Phase | Name | Description | Depends On |
|-------|------|-------------|------------|
| 11 | Maintenance & Lending | Schedule maintenance, reminders, history, lending/checkout with due dates | Phase 7 |
| 12 | Sharing & Notifications | Share items/collections via links, notification center, preferences, push (FCM) | Phase 7 |
| 13 | Collections & Groups | Multi-collection, members, roles, RBAC, invitations | Phase 7 |
| 14 | Pantry & Food | Food inventory, expiry tracking, categories, warnings, meal planning | Phase 9 |
| 15 | Shopping Lists | Shopping lists, auto-generate from inventory/pantry, check-off | Phase 14 |
| 16 | Recipes | Browse, create, search recipes, link ingredients to inventory | Phase 14 |
| 17 | 3D Printing & Supplies | Filament/supply tracking, print jobs, material costs | Phase 9 |
| 18 | Backups & Reports | Export/import, scheduled backups, insurance PDF reports | Phase 7 |
| 19 | Desktop Polish | Native window controls, system tray, keyboard shortcuts, drag-and-drop, multi-window | Phase 10 |
| 20 | Advanced Features | Move history, consumables, condition tracking, audit log, API keys, duplicates, templates | Phase 7 |

### Dependency Graph

```
Phase 1 → Phase 2 → Phase 3 → [Phase 4, 5, 6 parallel] → Phase 7 → [Phase 8, 9, 10 parallel]
                                                                    → [Phase 11, 12, 13 parallel]
                                                           Phase 9  → [Phase 14, 17 parallel]
                                                           Phase 14 → [Phase 15, 16 parallel]
                                                           Phase 7  → [Phase 18, 20 parallel]
                                                           Phase 10 → Phase 19
```

## Design Reference

All screen designs are in `/home/kinan/Other/Develope/Design/hoomi app/project/`:
- `Hoomi Mobile App.html` — main design file with all artboards
- `tokens.jsx` — color palette, typography, spacing tokens
- `screens-auth.jsx` — splash, sign-in, onboarding, register, 2FA
- `screens-modules.jsx` — inventory, item detail, scanner, pantry, shopping, recipes
- `screens-more.jsx` — profile, settings, notifications, backups, branding, collections
- `ui.jsx` — shared components (cards, badges, chips, avatars, section headers)
- `data.jsx` — mock data structures
- `uploads/` — 45+ reference screenshots of every screen

## Backend API

The Hoomi backend at `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/` exposes REST API v1 with routes for:
- Authentication (login, register, 2FA, token refresh)
- Items (CRUD, search, filters, attachments, photos)
- Locations (CRUD, tree structure)
- Labels/Tags (CRUD, filtering)
- Groups/Collections (CRUD, members, roles)
- Maintenance entries
- Actions (lending/checkout)
- Sharing (create/manage share links)
- Food/Pantry (food items, categories, warnings, batches)
- Recipes (CRUD, tags, scraper)
- Shopping (lists, items, analytics)
- Supplies/3D Printing (materials, batches, categories)
- Subscriptions tracker
- Meal plans
- Backups (export, import, schedules)
- Notifications (CRUD, preferences)
- Users (profile, settings, roles)
- Dashboard/Statistics
- QR codes

Route files are in `backend/app/api/routes_*.go`.
