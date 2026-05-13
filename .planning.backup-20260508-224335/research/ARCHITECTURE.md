# Architecture Research — Hoomi App

## System Overview

```
┌─────────────────────────────────────────────────────────────┐
│                     Hoomi Flutter App                       │
├─────────────────────────────────────────────────────────────┤
│  Presentation Layer                                         │
│  ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌──────────────────┐ │
│  │ Screens  │ │ Widgets │ │ Layouts │ │ Adaptive Shell   │ │
│  └─────────┘ └─────────┘ └─────────┘ └──────────────────┘ │
├─────────────────────────────────────────────────────────────┤
│  State Layer (Riverpod)                                     │
│  ┌───────────────┐ ┌────────────────┐ ┌──────────────────┐ │
│  │ Providers      │ │ AsyncNotifiers │ │ StateNotifiers   │ │
│  └───────────────┘ └────────────────┘ └──────────────────┘ │
├─────────────────────────────────────────────────────────────┤
│  Domain Layer                                               │
│  ┌───────────────┐ ┌────────────────┐ ┌──────────────────┐ │
│  │ Repositories   │ │ Models/Entities│ │ Business Logic   │ │
│  └───────────────┘ └────────────────┘ └──────────────────┘ │
├─────────────────────────────────────────────────────────────┤
│  Data Layer                                                 │
│  ┌───────────────┐ ┌────────────────┐ ┌──────────────────┐ │
│  │ hoomi_api pkg │ │ Local Storage  │ │ RevenueCat SDK   │ │
│  │ (OpenAPI gen) │ │ (SharedPrefs)  │ │ (IAP)            │ │
│  └───────┬───────┘ └────────────────┘ └──────────────────┘ │
│          │                                                   │
│          ▼                                                   │
│  ┌───────────────┐                                          │
│  │ Dio HTTP      │ ← Interceptors (Auth, Error, Logging)    │
│  └───────┬───────┘                                          │
└──────────┼──────────────────────────────────────────────────┘
           │
           ▼
┌──────────────────────┐
│  Hoomi Backend       │
│  (Go + SQLite/PG)    │
│  194 REST endpoints  │
│  OpenAPI 3.0 spec    │
└──────────────────────┘
```

## Directory Structure (Feature-First)

```
lib/
├── main.dart                          # Entry point
├── src/
│   ├── app.dart                       # MaterialApp.router
│   ├── core/                          # Shared foundation
│   │   ├── constants/                 # App constants, API URLs
│   │   ├── extensions/                # Dart/Flutter extensions
│   │   ├── error/                     # Error types, failure handling
│   │   ├── network/                   # Dio config, interceptors
│   │   └── utils/                     # Utilities (formatting, validation)
│   ├── routing/                       # GoRouter config, guards
│   │   ├── app_router.dart
│   │   └── route_names.dart
│   ├── services/                      # App-level services
│   │   ├── api_client_provider.dart
│   │   ├── auth_service.dart
│   │   ├── purchase_service.dart      # RevenueCat / Stripe abstraction
│   │   └── shared_preferences_provider.dart
│   ├── theme/                         # Design system
│   │   ├── app_theme.dart
│   │   ├── app_colors.dart
│   │   ├── app_typography.dart
│   │   └── responsive.dart            # Breakpoints, layout helpers
│   ├── shared/                        # Reusable UI components
│   │   ├── widgets/                   # Common widgets
│   │   ├── layouts/                   # Adaptive scaffold, shell
│   │   └── dialogs/                   # Common dialogs, modals
│   └── features/                      # Feature modules
│       ├── authentication/
│       │   ├── data/                  # auth_repository.dart
│       │   ├── domain/                # auth models, token entity
│       │   └── presentation/          # login_screen, register_screen
│       ├── dashboard/
│       │   ├── data/
│       │   ├── domain/
│       │   └── presentation/
│       ├── items/
│       │   ├── data/
│       │   ├── domain/
│       │   └── presentation/
│       ├── locations/
│       │   ├── data/
│       │   ├── domain/
│       │   └── presentation/
│       ├── tags/
│       ├── maintenance/
│       ├── lending/
│       ├── sharing/
│       ├── notifications/
│       ├── collections/
│       ├── subscription/
│       ├── settings/
│       ├── profile/
│       ├── backups/
│       ├── reports/
│       ├── search/
│       └── [future_modules]/          # Recipes, Shopping, etc.
│
packages/
└── hoomi_api/                         # Auto-generated from OpenAPI spec
    ├── lib/
    │   ├── api/                       # API client classes per tag
    │   └── model/                     # Data models
    └── pubspec.yaml
```

## Key Architecture Patterns

### 1. Adaptive Shell (Responsive Navigation)
```
┌──────────────────────────────────────────────┐
│  AdaptiveShell                               │
│                                              │
│  Compact (<600px):                           │
│  ┌────────────────────────────┐              │
│  │         Content            │              │
│  ├────────────────────────────┤              │
│  │    BottomNavigationBar     │              │
│  └────────────────────────────┘              │
│                                              │
│  Medium (600-900px):                         │
│  ┌──────┬─────────────────────┐              │
│  │ Rail │      Content        │              │
│  └──────┴─────────────────────┘              │
│                                              │
│  Expanded (>900px):                          │
│  ┌──────────┬─────────────────┐              │
│  │ Sidebar  │    Content      │              │
│  │ (Drawer) │                 │              │
│  └──────────┴─────────────────┘              │
└──────────────────────────────────────────────┘
```

### 2. Auth Flow
```
App Start
  ├── Check stored token
  │     ├── Valid → Main Shell
  │     └── Expired → Refresh token
  │           ├── Success → Main Shell
  │           └── Failure → Login Screen
  └── No token → Login Screen
           ├── Login → API call → Store token → Main Shell
           ├── Register → API call → Store token → Main Shell
           └── Settings gear → Self-hosting / Server URL config
```

### 3. Deployment Mode Architecture
```
┌─────────────────────────────────────────┐
│  Server Configuration                   │
│                                         │
│  Default: api.hoomi.cloud               │
│                                         │
│  Self-hosted (after purchase):          │
│  ┌─────────────────────────────────┐    │
│  │ Check purchase status            │    │
│  │   ├── Not purchased → Paywall   │    │
│  │   └── Purchased → URL input     │    │
│  │         ├── Validate URL        │    │
│  │         ├── Test connection      │    │
│  │         └── Save & restart       │    │
│  └─────────────────────────────────┘    │
└─────────────────────────────────────────┘
```

### 4. Module System
Each feature module follows the same structure, making it easy to add new ones:

```dart
// Each feature module exposes:
// 1. Routes (GoRoute objects)
// 2. Navigation destination (icon + label)
// 3. Providers (state management)
// 4. Repositories (data access)
```

The subscription tier's `allowedModules` field controls access:
```dart
// Module visibility check
bool isModuleEnabled(String moduleId) {
  return subscriptionContext.allowedModules.contains(moduleId);
}
```

## Build Order (Dependencies)

1. **Core infrastructure** — theme, responsive layout, Dio interceptors, error handling
2. **Auth** — login, register, token management, secure storage
3. **Adaptive shell** — responsive navigation scaffold
4. **Dashboard** — statistics, overview
5. **Items** — CRUD, search, detail view (largest feature)
6. **Locations & Tags** — organization features
7. **Item features** — attachments, maintenance, lending, sharing
8. **Subscription & Payment** — tiers, checkout, self-hosting
9. **Collections/Groups** — multi-tenant features
10. **Advanced features** — notifications, backups, reports, bulk ops, templates
11. **Polish** — barcode scanning, QR labels, branding, i18n

## Data Flow

```
User Action → Widget → ref.read(provider) → Repository → API Client → Backend
                                                ↓
Backend Response → API Client → Repository → Provider update → Widget rebuild
```

---
*Researched: 2026-04-16*
