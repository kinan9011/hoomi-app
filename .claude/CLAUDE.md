# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

**hoomi_app** is a Flutter mobile application (v3.41.5, Dart 3.11.3) that implements a home management system with multi-tenant support, subscriptions, and admin panels. The codebase follows clean architecture with feature-first modular organization.

## Architecture

### Directory Structure
- **`lib/core/`** – Shared infrastructure: API clients (Dio), authentication, routing (GoRouter), theme/colors, logging, WebSocket, Riverpod providers
- **`lib/features/`** – Feature modules: auth, dashboard, items, locations, admin, payments, notifications, and 15+ other domains
- **`lib/l10n/`** – Localization assets (ARB files) for English and Arabic
- **`lib/generated/`** – Code-generated assets

### Feature Layer Pattern
Each feature follows: **models/** (frozen data classes) → **data/** (controllers & repositories) → **ui/** (screens & widgets)
- **models/**: `@freezed` classes with JSON serialization
- **data/**: `StateNotifier` controllers (Riverpod) + repository interfaces
- **ui/**: `ConsumerWidget`/`ConsumerStatefulWidget` screens, theme-aware styling via `HoomiColors`

### Core Infrastructure
- **Routing**: GoRouter with nested shell routes (auth, main app, admin)
- **State Management**: Riverpod with `riverpod_annotation` for code generation
- **Local DB**: Drift (SQLite) for offline-first data
- **HTTP**: Dio with interceptors for auth tokens and error handling
- **Persistence**: `flutter_secure_storage` (tokens) + `shared_preferences` (user prefs)

## Development Commands

```bash
# Code generation (required after model/provider changes)
flutter pub run build_runner build       # One-time build
flutter pub run build_runner watch       # Watch mode (auto-rebuild)

# Running & testing
flutter run                              # Launch app on connected device/emulator
flutter test                             # Run all unit/widget tests
flutter test test/app_smoke_test.dart    # Run single test file

# Code quality
flutter analyze                          # Static analysis + lints
dart format lib/ test/                   # Format code (enforces style)

# Dependencies & maintenance
flutter pub get                          # Install/update packages
flutter pub outdated                     # Check for updates
flutter pub upgrade --major-versions     # Upgrade to latest major versions
```

## Code Generation Workflow

The project uses a three-layer code generation stack:
1. **Freezed** (`freezed: ^2.5.7`) – Generates immutable model classes with JSON serialization
2. **Riverpod Generator** (`riverpod_generator: ^2.6.3`) – Auto-generates provider factories
3. **Build Runner** (`build_runner: ^2.4.13`) – Orchestrates all generation

**Critical**: After editing `@freezed` models or `@riverpod` providers, always run `flutter pub run build_runner build` before testing or running the app. Watch mode (`flutter pub run build_runner watch`) recommended during active development.

## Common Development Tasks

### Adding a New Feature
1. Create `lib/features/feature_name/models/feature_models.dart` with `@freezed` classes
2. Create `lib/features/feature_name/data/feature_controller.dart` (StateNotifier with `@riverpod`)
3. Create `lib/features/feature_name/data/feature_repository.dart` (interface & mock implementation)
4. Create `lib/features/feature_name/ui/feature_screen.dart` (ConsumerWidget)
5. Add route to `lib/core/routing/app_router.dart`
6. Run code generation: `flutter pub run build_runner build`

### Localization
- Add strings to `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb`
- Generated `AppLocalizations` class picks up new keys automatically
- Access via `AppLocalizations.of(context).key`

### Testing
- Place tests in `test/` mirroring `lib/` structure
- Use `_MemoryStorage` and mock repositories (see `test/app_smoke_test.dart`)
- Run specific test: `flutter test test/path/to/test_file_test.dart`

## Architecture Decisions

### Riverpod over GetX/Provider
Riverpod's built-in code generation and immutability-first design reduce boilerplate; `riverpod_annotation` generates provider factories to avoid circular dependencies.

### Freezed for Models
Immutable, copyWith, equality, and JSON serialization out-of-box with single annotation.

### Clean Separation: Core vs. Features
Core Infrastructure (API, auth, routing) is feature-agnostic. Features are isolated and depend on core only, not each other (avoids god modules).

### GoRouter for Type-Safe Navigation
Named routes with typed path/query parameters; nested shells handle auth state + nested navigation without BuildContext.

## Key Files & Patterns

| File | Purpose |
|------|---------|
| `lib/core/app.dart` | App widget setup + Riverpod config |
| `lib/core/routing/app_router.dart` | All route definitions + shell structure |
| `lib/core/theme/hoomi_colors.dart` | Design tokens (colors, shadows, spacing) |
| `lib/core/api/` | Dio client, auth token store, interceptors |
| `lib/features/auth/auth_controller.dart` | Auth state machine (login, register, token refresh) |
| `lib/features/[feature]/models/[feature]_models.dart` | Feature data models (@freezed) |
| `lib/features/[feature]/data/[feature]_controller.dart` | Feature state (StateNotifier @riverpod) |

## Static Analysis Config

`analysis_options.yaml` includes `package:flutter_lints/flutter.yaml` with strict linting. No custom rules are disabled. Violations block merges—run `flutter analyze` before committing.

## Notes for Future Contributors

- **Worktrees**: Phase development uses git worktrees (.claude/worktrees/) for parallel feature branches; merge carefully.
- **Phases**: Project tracked in `.planning/` with phase-based rollout (phases 1–65+); check `STATE.md` for current progress.
- **Admin Panel**: Multi-tenant admin features live in `lib/features/admin/`; requires role-based access control (RBAC) via `features/auth/auth_controller.dart`.
- **Subscriptions**: In-app purchase integration in `lib/features/payments/`; payment state tied to feature feature gates.
- **Tests**: Smoke test in `test/app_smoke_test.dart` validates auth flow + app launch; add unit/widget tests for new controllers and UI.
