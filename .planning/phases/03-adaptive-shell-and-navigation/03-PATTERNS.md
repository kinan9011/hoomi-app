# Phase 03 Pattern Map

**Created:** 2026-05-09
**Phase:** 03 - Adaptive Shell and Navigation

## Purpose

Map planned Phase 3 files to existing project patterns so executors can implement routing and shell code without guessing imports, style, or ownership boundaries.

## Existing Analogs

| Planned File | Closest Existing Analog | Reuse Guidance |
|--------------|-------------------------|----------------|
| `lib/core/routing/app_router.dart` | `lib/core/app.dart`, `lib/features/auth/auth_controller.dart` | Keep router provider in core; read auth state from Riverpod; preserve app theme/localization wiring in `HoomiApp`. |
| `lib/core/routing/adaptive_shell.dart` | `lib/core/theme/breakpoints.dart`, `lib/core/widgets/hoomi_card.dart` | Use `HoomiBreakpoints` and Material 3 navigation widgets; avoid a custom breakpoint table. |
| `lib/core/routing/module_drawer.dart` | `lib/features/auth/ui/authenticated_placeholder_screen.dart`, `lib/core/widgets/hoomi_card.dart` | Compose small Material widgets with Hoomi spacing; footer sign out calls auth controller. |
| `lib/core/routing/navigation_destinations.dart` | l10n primary labels and UI-SPEC destination tables | Use a static registry for route, icon, label getter, section, and placeholder metadata. |
| `lib/core/widgets/feature_placeholder_view.dart` | `lib/core/widgets/empty_state_view.dart`, `lib/core/widgets/error_view.dart` | Reuse the same small explicit widget style, but use neutral placeholder icon/color instead of success-only empty state semantics. |
| `lib/features/*/ui/*_screen.dart` | `lib/features/auth/ui/*.dart` | Keep feature UI under each feature folder; wrappers can be thin and pass localized strings to the shared placeholder. |
| `test/core/routing/*.dart` | `test/features/auth/auth_app_flow_test.dart` | Override `authControllerProvider` with a test controller and pump `HoomiApp` under `ProviderScope`. |

## Concrete Current Patterns

### App Root

`lib/core/app.dart` currently:

- is a `ConsumerWidget`;
- wires `AppTheme.lightTheme`, `AppTheme.darkTheme`, localization delegates, and supported locales;
- imports auth screens directly;
- uses `MaterialApp(home: _AuthRoot())`.

Phase 3 should preserve the theme and localization setup but replace `MaterialApp(home:)` with `MaterialApp.router(routerConfig: ref.watch(goRouterProvider))`. Auth screen imports should move out of `app.dart` into router code.

### Auth State

`AuthStatus` currently has the exact states needed for redirects:

- `checkingSession`
- `unauthenticated`
- `authenticating`
- `twoFactorRequired`
- `authenticated`
- `failure`

Treat `authenticating` as staying on the current auth route, not as permission to show protected shell content.

### Breakpoints

`LayoutBreakpointContextX` already provides:

- `isCompact`
- `isMedium`
- `isExpanded`

The shell should use those helpers or the underlying constants:

- compact `<600`
- medium `600-899`
- expanded `>=900`

### Tests

Existing widget tests override providers like this:

```dart
ProviderScope(
  overrides: [
    authControllerProvider.overrideWith((ref) => controller),
    serverConfigControllerProvider.overrideWith(
      (ref) => _TestServerConfigController('http://localhost:7745'),
    ),
  ],
  child: const HoomiApp(),
)
```

Reuse this pattern for router and shell tests.

## Planned File Ownership

| File | Role |
|------|------|
| `lib/core/routing/app_router.dart` | GoRouter provider, redirect logic, route tree. |
| `lib/core/routing/navigation_destinations.dart` | Static primary/module/footer destination metadata. |
| `lib/core/routing/adaptive_shell.dart` | Phone/tablet/desktop authenticated shell. |
| `lib/core/routing/module_drawer.dart` | Temporary module drawer and desktop sidebar sections. |
| `lib/core/widgets/feature_placeholder_view.dart` | Reusable placeholder content view. |
| `lib/features/dashboard/ui/dashboard_screen.dart` | Dashboard placeholder route. |
| `lib/features/items/ui/items_list_screen.dart` | Items placeholder route. |
| `lib/features/scanner/ui/scanner_screen.dart` | Scanner placeholder route. |
| `lib/features/analytics/ui/analytics_screen.dart` | Analytics placeholder route. |
| `lib/features/profile/ui/profile_screen.dart` | Profile placeholder route. |
| `lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb` | All user-facing labels and placeholder copy. |
| `lib/l10n/app_localizations*.dart` | Generated localization outputs. |

## Constraints Extracted

- Do not reintroduce `lib/src` routing or stale generated API code.
- Do not build real dashboard/items/scanner/analytics/profile/settings behavior in Phase 3.
- Do not show subscription gating or upgrade prompts.
- Do not show dynamic module counts or badges.
- Do not bypass `AuthController.logout` for sign out.
- Do not show protected shell content while `AuthStatus.checkingSession`.
- Do not show login while a valid stored session is still checking.

## Pattern Mapping Complete
