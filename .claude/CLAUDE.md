# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

**hoomi_app** is a Flutter mobile application (v3.41.5, Dart 3.11.3) for home inventory management with multi-tenant support, subscriptions, admin panels, and 20+ features (items, pantry, recipes, expenses, payments, calendar, reporting, etc.). Clean architecture with feature-first modular organization.

## Architecture

### Directory Structure
- **`lib/core/`** – Shared infrastructure: API clients (Dio), auth, routing (GoRouter + manifest-based), theme, logging, WebSocket, Riverpod providers, notifications, biometric auth, background tasks
- **`lib/core/widgets/glass/`** – The glass design-system primitives (`GlassScreen`, `GlassCard`, buttons, chips, inputs, rows, sheets, toast, background). Import `glass.dart`; read tokens with `context.glass` (`HoomiGlass` theme extension in `lib/core/theme/hoomi_glass.dart`)
- **`lib/features/`** – 20+ feature modules (auth, dashboard, items, expenses, payments, calendar, printing, admin, etc.) each with models/ → data/ → ui/ pattern
- **`lib/l10n/`** – Localization (ARB files): English, Arabic, German; generates AppLocalizations
- **`lib/generated/`** – Build-time generated code (freezed, riverpod, localization)
- **`lib/core/routing/generated/`** – Manifest-based route definitions (YAML → code)
- **`.planning/`** – Phase-based roadmap and requirement tracking

### Feature Layer Pattern
Each feature: **models/** (`@freezed` immutable data) → **data/** (`StateNotifier` @riverpod providers + repos) → **ui/** (ConsumerWidget screens + widgets)

### Core Infrastructure
- **Routing**: GoRouter + manifest-driven navigation. Manifest defines 170+ routes with module, screen, chrome flags (show_drawer, show_back_button, show_in_drawer)
- **Code Generation**: Custom route_generator.dart builder (YAML → manifest.dart) + Freezed + Riverpod
- **State**: Riverpod with `@riverpod` code generation; no circular dependencies via generated factories
- **API**: Dio + interceptors (auth tokens, error mapping, cache, pinned certs)
- **Local DB**: Drift (SQLite) optional; most features use Riverpod providers + secure storage
- **Persistence**: `flutter_secure_storage` (auth tokens), `shared_preferences` (user prefs)
- **Auth**: Email/password + biometric unlock (local_auth)
- **Background**: Workmanager for periodic tasks (e.g., 24h notification sync)
- **Real-time**: WebSocket with auto-reconnect + backoff
- **Analytics/Crash**: Firebase Analytics + Sentry (configurable via --dart-define)
- **Payments**: In-app purchase integration (IAP) with subscription gating

## Build & Environment Configuration

### Build-Time Variables (--dart-define)
App config is set at build time, not runtime:
```bash
flutter run \
  --dart-define=DEFAULT_BASE_URL=https://backend-url \
  --dart-define=SENTRY_DSN=https://... \
  --dart-define=APP_ENV=dev  # dev|staging|prod
```

Key flags defined in `lib/core/env.dart`:
- `DEFAULT_BASE_URL` – Backend API endpoint (default: https://hoomi-backend.kinan.me)
- `SENTRY_DSN` – Crash reporting (empty = disabled locally)
- `APP_ENV` – Environment tag (dev, staging, prod)
- `PINNED_CERT_SHA256` – SSL certificate pinning (production)
- `APP_STORE_ID_IOS` – iOS App Store ID

## Development Commands

```bash
# Code generation (required after @freezed/@riverpod/@riverpod_routes changes)
flutter pub run build_runner build       # One-time
flutter pub run build_runner watch       # Watch mode (recommended)
flutter pub run build_runner clean       # Clean generated files (rare)

# Running & testing
flutter run                              # Debug on default device
flutter test                             # All unit/widget tests
flutter test test/app_smoke_test.dart    # Single test file
flutter test test/integration/          # Integration tests only

# Code quality
flutter analyze                          # Lint + strict checks (blocks PRs)
dart format lib/ test/                   # Auto-format

# Dependencies
flutter pub get                          # Install/update (needed after manifest changes)
flutter pub outdated                     # Check upgrades
flutter pub upgrade --major-versions     # Major version bump
```

## Code Generation Workflow

**Three-layer generation pipeline:**
1. **Manifest Route Builder** (`route_generator.dart`) – Reads YAML → outputs manifest.dart with route metadata
2. **Freezed** – Immutable @freezed models → copyWith, equality, JSON serialization
3. **Riverpod Generator** – @riverpod providers → generated provider factories (avoids circular deps)
4. **Localization** – ARB files → AppLocalizations class (code generated, not just asset)

**Critical**: After editing:
- `lib/core/routing/generated/manifest.yaml` → Run `flutter pub get` first (triggers route codegen)
- `@freezed` models → Always run `flutter pub run build_runner build`
- `@riverpod` providers → Always run `flutter pub run build_runner build`
- ARB files → Run `flutter pub run build_runner build` to regenerate localizations

**Watch mode recommended during feature development**: `flutter pub run build_runner watch` auto-rebuilds on file changes.

## Common Development Tasks

### Adding a New Feature
1. Create `lib/features/feature_name/models/feature_models.dart` with `@freezed` classes
2. Create `lib/features/feature_name/data/feature_controller.dart` using `@riverpod` (replaces manual StateNotifier)
3. Create `lib/features/feature_name/ui/feature_screen.dart` (ConsumerWidget)
4. Register route in `lib/core/routing/generated/manifest.yaml` (YAML, not Dart)
5. Run `flutter pub get` (triggers route codegen) then `flutter pub run build_runner build` (freezed, riverpod)
6. Test with `flutter test` before committing

**Route registration in manifest.yaml:**
```yaml
routes:
  - id: featureScreen
    path: /feature
    module: feature  # must exist in modules section
    screen: FeatureScreen
    show_in_drawer: true
    show_drawer: true
    show_back_button: false
```

### Localization
1. Add key to `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb` (and app_de.arb if German support needed)
2. Run `flutter pub run build_runner build` to regenerate `AppLocalizations`
3. Access: `AppLocalizations.of(context)!.myKey` (null-coalesced because of context type)

### Testing Patterns
- **Unit tests**: Test controllers/repos in isolation, mock Riverpod providers with `ProviderContainer` + `override`
- **Widget tests**: Use `testWidgets()`, wrap in `ProviderScope` with mock providers
- **Integration tests**: See `test/integration/live_round_trip_test.dart` for server round-trip testing
- **Smoke test**: `test/app_smoke_test.dart` validates auth flow + app launch; use as template for feature sanity checks
- **Perf benchmarks**: `test/perf/` for performance profiling
- Run tests: `flutter test` (all) or `flutter test test/path/test_name_test.dart` (single file)

### Routing & Navigation
- **Navigate by name**: `GoRouter.of(context).pushNamed('itemsDetail', pathParameters: {'id': itemId})`
- **Deep linking**: App Links auto-route URIs via manifest; test with `adb shell am start -a android.intent.action.VIEW -d "hoomi://items/123"`
- **Chrome flags** (manifest.yaml). The shell chrome is the glass top bar (`GlassTopBar`, `lib/features/shell/widgets/glass_top_bar.dart`), not a Material `AppBar`:
  - `show_in_drawer: true` – Route appears in module drawer menu
  - `show_drawer: true` – The **shell** draws a `GlassTopBar` with the menu button. Only for branch roots whose screen has **no** top bar of its own
  - `show_back_button: true` – The **shell** draws a `GlassTopBar` with a Back button. Only for deeper pages whose screen has **no** top bar of its own
  - Screen draws its own top bar → set both to `false`, or you get two bars. Use `shellTopBar(context, title: ..., actions: ...)` (from `glass_top_bar.dart`): it picks menu at a branch root and Back below it. A screen that still builds a Material `AppBar` at a branch root gives it `leading: shellLeading(context)` (from `adaptive_shell.dart`) so the menu button shows. Keep a top bar in loading/error/empty states too, or the user is stuck
  - **Forms and selection modes** use `GlassFormTopBar` (close + title + Save) or `shellTopBar(leading: TopBarLeading.close)`. A close-leading bar drops the shell actions (phone search button, desktop search pill, bell, Add) by default; pass `showShellActions: true/false` to override
  - **Bottom bar** (`GlassBottomBar`, decision D2): Home + up to 3 user shortcuts (`kMaxBarSlots`) + More, plus the Scan button. Shown at tab roots on compact windows only (`atBranchRoot` in `adaptive_shell.dart`); hidden on `/scan` and `/notifications` (`_noBarRoutes`) and on every page below a root. Medium uses a collapsed `DeskSidebar` (76 px rail), wide an expanded one
  - `primary: true` – Route is its own shell branch (module root). Every screen route must be under a primary root or registered in `standalone_routes.dart`. `test/routing/shell_navigation_test.dart` fails otherwise

### Background Tasks
- Workmanager periodic tasks run even when app closed (Android/iOS, not web/desktop)
- Register in `main.dart` (already done for 24h notification sync)
- Add new task: edit `lib/background/background_tasks.dart`, register in `main()`, dispatch from provider

### WebSocket Real-Time Updates
- Defined in `lib/core/websocket/` with auto-reconnect logic
- Use WebSocket controller (Riverpod provider) to subscribe to events
- Handles network interruption + backoff automatically

### Glass UI, Shell Customization & Blur Budget
- **Primitives**: `lib/core/widgets/glass/` (barrel `glass.dart`). Screens are built on `GlassScreen` + glass rows/cards/sheets, never raw Material cards. Theme tokens come from `context.glass` (`HoomiGlass`); appearance axes (accent hue, background, card style glass/solid/outline, blur 0-40, card cover, tint, radius, text size, bar style floating/docked, density) live in `appearance_notifier.dart`
- **Customization model**: `ShellLayout` (`lib/features/shell/models/shell_layout.dart`) is the per-user layout: bottom-bar shortcuts (max 3), sidebar/drawer pins, order and hidden apps, Home blocks. It is persisted device-local in SharedPreferences under `shell_layout_v1` (`Env.keyShellLayout`) and mirrored best-effort to the server at `preferences.dashboard_layout['shell_v1']` (D5): the newer copy wins (server newer: adopt it; local newer: push it; a fresh install with a server copy takes the server's). It is per user, not per collection; rendering filters by the collection's enabled modules. The legacy `dashboard_*` keys are removed once `shell_layout_v1` exists (`legacy_dashboard_prefs.dart`); `accent_palette` is removed after the palette-to-hue migration
- **Blur budget**: every blurring glass surface is a `BackdropFilter`, so wrap long lists/grids of glass cards in `GlassBlurBudget(itemCount: ...)`. Over `kGlassBlurBudget` (24) cards, `GlassCard` drops the per-card blur and keeps the tinted fill and rim. Group blurs with `BackdropGroup` (see `GlassScreen`). Blur 0 or solid/outline card style also skip the filter

## Architecture Decisions

### Manifest-Driven Routing (not GoRouter raw)
Custom YAML → code-generated Dart manifest provides single source of truth for route metadata, chrome flags, and module organization. Avoids duplication across GoRouter setup + shell configuration.

### Riverpod Code Generation
`@riverpod` generates provider factories; eliminates circular dependencies and manual StateNotifier boilerplate. Generated code in `.g.dart` files.

### Freezed Models
Immutable data classes with JSON serialization, copyWith, and equality out-of-box. All models must be @freezed.

### Feature Isolation
Features depend on core only, never on each other. Admin feature depends on auth/user roles (via core). Payment feature is gated by subscription state (core provider).

## Key Files & Patterns

| File | Purpose |
|------|---------|
| `lib/main.dart` | App entry, Sentry/Firebase init, background tasks, env config |
| `lib/app.dart` | HoomiApp widget, deep linking, payment init, Riverpod ProviderScope |
| `lib/core/routing/app_router.dart` | GoRouter config + shell definitions; reads generated manifest |
| `lib/core/routing/generated/manifest.yaml` | Route YAML (edit this, not manifest.dart) |
| `lib/core/routing/generated/manifest.dart` | Generated route metadata (auto-generated, read-only) |
| `lib/core/routing/route_generator.dart` | Custom builder: manifest.yaml → manifest.dart |
| `lib/core/env.dart` | All app-wide constants + --dart-define config |
| `lib/core/api/` | Dio client, auth interceptors, error mapping, API paths |
| `lib/core/theme/app_theme.dart` | Material theme + dark mode toggle |
| `lib/core/theme/hoomi_glass.dart` | `HoomiGlass` theme extension (`context.glass`): accent, blur, card cover, radius, text scale |
| `lib/core/widgets/glass/` | Glass primitives (`GlassScreen`, `GlassCard`, `HButton`, sheets, toast, background) |
| `lib/features/shell/models/shell_layout.dart` | `ShellLayout` (bottom-bar shortcuts, sidebar pins/order/hidden, Home blocks) |
| `lib/features/shell/data/shell_layout_controller.dart` | Loads/saves the layout (`shell_layout_v1`) and mirrors it to the server |
| `lib/features/shell/widgets/glass_top_bar.dart` | `GlassTopBar`, `shellTopBar`, `GlassFormTopBar` |
| `lib/core/theme/hoomi_colors.dart` | Design tokens (colors, shadows, radius, spacing) |
| `lib/features/auth/auth_controller.dart` | Auth state machine + token/user store |
| `lib/features/payments/` | IAP + subscription gating; gates other premium features |
| `lib/features/[feature]/models/[feature]_models.dart` | @freezed data classes |
| `lib/features/[feature]/data/[feature]_controller.dart` | @riverpod provider (replaces manual StateNotifier) |

## Static Analysis

`analysis_options.yaml` enforces `package:flutter_lints` (strict). Violations block PRs. Run `flutter analyze` before committing—CI will reject non-compliant code.

## Gotchas & Patterns

1. **Manifest editing**: Edit `lib/core/routing/generated/manifest.yaml` (YAML), never manifest.dart. Changes require `flutter pub get`.
2. **Code generation**: Always run `flutter pub run build_runner build` after model/provider/localization changes. Watch mode recommended during development.
3. **Deep linking**: Test on device with `adb shell am start -a android.intent.action.VIEW -d "hoomi://..."` (URL scheme defined in AndroidManifest + platform config).
4. **IAP/Payments**: Subscription state drives feature flags; premium features check `subscriptionStatusProvider` before rendering.
5. **Background tasks**: Scheduled by WorkManager; must not use UI-layer code. Data persistence via secure storage or shared prefs only.
6. **Biometric auth**: Uses local_auth; graceful fallback if device doesn't support (returns false, user uses password instead).

## Phase-Based Development

- Project tracked in `.planning/` with requirements, roadmap, phase checkpoints
- Git worktrees isolate phase branches (`.claude/worktrees/`)
- Check `STATE.md` for current progress and active milestone
- Phase archives in `.planning/milestones/` after completion
