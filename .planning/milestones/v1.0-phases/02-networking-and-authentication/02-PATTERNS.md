# Phase 02 Pattern Map

**Created:** 2026-05-09
**Phase:** 02 - Networking and Authentication

## Purpose

Map planned Phase 2 files to existing project patterns so executors can implement without guessing style, imports, or ownership boundaries.

## Existing Analogs

| Planned File | Closest Existing Analog | Reuse Guidance |
|--------------|-------------------------|----------------|
| `lib/core/api/app_exception.dart` | none in current core | Keep as small plain Dart classes; match Phase 1's explicit, dependency-light core style |
| `lib/core/api/dio_provider.dart` | `lib/core/auth/secure_storage_provider.dart` | Use simple Riverpod providers for infrastructure dependencies |
| `lib/core/api/server_config_provider.dart` | `lib/core/env.dart`, `lib/core/auth/secure_storage_provider.dart` | Read constants from `Env`; persist custom URL outside secure storage |
| `lib/features/auth/models/auth_models.dart` | no current feature models | Use `freezed`/`json_serializable` conventions from project dependencies |
| `lib/features/auth/data/auth_repository.dart` | source-plan repository pattern | Repository owns endpoint paths and response unwrapping; UI receives typed models |
| `lib/features/auth/auth_controller.dart` | `ConsumerWidget` app root and Riverpod dependencies | Use Riverpod state notifier/async notifier patterns, avoid direct widget-owned session state |
| `lib/features/auth/ui/*.dart` | `lib/core/app.dart`, `lib/core/widgets/*.dart` | Use Material 3, Hoomi tokens, localized strings, max-width centered forms |
| `lib/core/app.dart` | current Phase 1 shell | Keep `MaterialApp`, switch `home` by auth state; do not introduce GoRouter yet |

## Concrete Current Patterns

### App Root

`lib/core/app.dart` currently:

- is a `ConsumerWidget`;
- uses `MaterialApp`, not `MaterialApp.router`;
- wires `AppTheme.lightTheme`, `AppTheme.darkTheme`, localization delegates, and supported locales;
- renders a centered max-width 420 surface.

Phase 2 should keep that root style and replace the placeholder with an auth-state switch.

### Infrastructure Providers

`lib/core/auth/secure_storage_provider.dart` defines infrastructure as a simple Riverpod provider:

```dart
final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage(aOptions: AndroidOptions());
});
```

Use the same direct provider style for Dio, token store, and preferences/server config unless code generation is materially useful.

### Foundation Widgets

Existing widgets are intentionally small and explicit:

- `LoadingView(message:, semanticsLabel:)`
- `ErrorView(message:, onRetry:, retryLabel:)`
- `EmptyStateView(icon:, title:, subtitle:, action:)`
- `HoomiCard(child:, style:, padding:, onTap:)`

Auth UI may compose these but should add auth-specific form widgets under `lib/features/auth/ui/` rather than bloating core widgets prematurely.

### Theme

Use:

- `Theme.of(context).textTheme` for typography;
- `Theme.of(context).extension<HoomiColors>()` for Hoomi status colors;
- `HoomiSpacing` constants for spacing;
- `HoomiCard` only for desktop/authenticated surfaces where the UI-SPEC allows it.

## Planning Constraints Extracted

- Do not import from `lib/src`; Phase 1 removed that architecture.
- Do not restore `packages/hoomi_api`; use hand-crafted repositories.
- Do not introduce full navigation shell in Phase 2.
- Do not store attachment token.
- Do not add OAuth/social UI.
- Do localize all visible copy in both ARB files.

## Pattern Mapping Complete
