# Phase 01 Pattern Map

**Created:** 2026-05-09
**Phase:** 01 - Project Setup and Design System

## Files and Analogues

| Planned file | Role | Closest current analogue | Pattern to preserve |
|--------------|------|--------------------------|---------------------|
| `lib/core/app.dart` | app root | `lib/src/app.dart` | `ConsumerWidget`, generated localization delegates, light/dark `AppTheme` |
| `lib/main.dart` | entrypoint | `lib/main.dart` | `WidgetsFlutterBinding.ensureInitialized()`, `ProviderScope` |
| `lib/core/theme/app_theme.dart` | theme composition | `lib/src/theme/app_theme.dart` | Material 3 `ThemeData`, custom extensions |
| `lib/core/theme/hoomi_colors.dart` | color extension | `lib/src/theme/hoomi_colors.dart` | immutable `ThemeExtension`, `copyWith`, `lerp`, light/dark constants |
| `lib/core/theme/hoomi_spacing.dart` | spacing/radius tokens | `lib/src/theme/hoomi_spacing.dart` | `abstract final class` static constants |
| `lib/core/theme/hoomi_typography.dart` | text theme | `lib/src/theme/hoomi_typography.dart` | `ThemeExtension`, `GoogleFonts.*TextTheme()` |
| `lib/core/auth/secure_storage_provider.dart` | secure storage provider | `lib/src/services/secure_storage_provider.dart` | simple Riverpod provider returning `FlutterSecureStorage` |
| `lib/core/widgets/loading_view.dart` | loading primitive | `lib/src/common_widgets/loading_view.dart` | centered `Column`, optional message |
| `lib/core/widgets/error_view.dart` | error primitive | `lib/src/common_widgets/error_view.dart` | centered icon/message/action layout |
| `lib/core/widgets/empty_state_view.dart` | empty primitive | `lib/src/common_widgets/empty_state_view.dart` | icon, title, subtitle, action slots |
| `lib/l10n/app_en.arb` | English strings | current ARB file | JSON ARB keys with metadata for placeholders |
| `lib/l10n/app_ar.arb` | Arabic strings | current ARB file | matching key set, Arabic values |

## Concrete Local Patterns

### Theme extension pattern

Existing `HoomiColors` is a `ThemeExtension<HoomiColors>` with:

- required constructor fields
- `static const light`
- `static const dark`
- `copyWith`
- `lerp`

New semantic fields should be added to the same extension rather than creating a second color extension.

### App shell pattern

Existing `HoomiApp` uses generated localization delegates and `AppTheme`. Preserve those mechanics but replace `MaterialApp.router` and `goRouterProvider` with a plain `MaterialApp` home until Phase 3 reintroduces routing.

### Widget pattern

Existing common widgets use `StatelessWidget`, `Theme.of(context)`, and token imports. Preserve that style, but move primitives under `lib/core/widgets/` and avoid raw localized strings inside reusable widgets.

## Files to Remove or Replace

- `packages/hoomi_api/`
- `lib/src/features/`
- `lib/src/routing/`
- `lib/src/services/api_client_provider.dart`
- `lib/src/services/dio_provider.dart`
- `lib/src/common_widgets/`
- `lib/src/app.dart`
- `lib/src/app_init.dart`
- stale tests under `test/features/` and `test/routing/`

## Non-Removable Files

- `.planning/`
- `.planning.backup-20260508-224335/`
- platform directories: `android/`, `ios/`, `linux/`, `macos/`, `windows/`, `web/`
- `analysis_options.yaml`
- `l10n.yaml`
- `assets/`
- `lib/l10n/*.arb`
