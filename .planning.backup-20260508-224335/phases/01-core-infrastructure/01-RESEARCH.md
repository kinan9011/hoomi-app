# Phase 01: Core Infrastructure - Technical Research

**Target:** Provide all the technical details needed to plan the `Core Infrastructure` phase accurately.

## 1. Current State & Dependencies
- `pubspec.yaml` currently includes `flutter_riverpod`, `go_router`, `dio`, `shared_preferences`, and `hoomi_api`.
- `flutter_secure_storage` is completely **missing** from `pubspec.yaml`, although it's required for this phase. The planner must add this dependency.
- **REST Client Conflict**: `ROADMAP.md` explicitly asks to "Configure Dio" with interceptors. However, the auto-generated `hoomi_api` package relies on the standard `http` package, and `lib/src/services/api_client_provider.dart` currently implements auth intercepting via an `http.BaseClient` wrapper (`AuthClient`).
  - **Recommendation to Planner**: You can either implement the error mapping and logging interceptors directly inside the `AuthClient` wrapper (`http.BaseClient` extension), *or* if Dio is strictly required, wrap Dio over the API or replace `http` usage. Adapting the existing `http.BaseClient` is strongly advised to maintain compatibility with `hoomi_api` without breaking generation patterns.

## 2. Design Tokens Strategy (Context Requirements)
- As directed by `01-CONTEXT.md`, we must not simply rely on `ThemeData`. We need a custom `ThemeExtension` implementation.
- This will require creating model classes such as `HoomiColors` and `HoomiSpacing` that extend `ThemeExtension<T>`.
- These extensions should be attached to the `lightTheme` and `darkTheme` methods currently stubbed in `lib/src/theme/app_theme.dart`.

## 3. UI State Views
- `LoadingView`: Must be a skeletal loading implementation, avoiding standard circular spinners. `shimmer` package from pub.dev could be considered, or basic animated containers.
- `ErrorView` / Global Errors: `01-CONTEXT.md` explicitly calls for "Bottom Snackbars/Toasts" for global transient errors. We may need a global ScaffoldMessenger key or a Riverpod listener on an error state provider to trigger these snackbars globally. Local `ErrorView` widgets can still exist for component-level failures.
- `EmptyStateView`: Needs a minimalist text-driven layout, optionally with a faded icon.

## 4. Typed Error Classes
- An architecture is needed to map raw HTTP responses (from `http` or `Dio`) into domain-level exceptions: `AuthError`, `NetworkError`, `ServerError`, `ValidationError`.
- A dedicated error handler or `Exception` subclasses should be created under `lib/src/utils/exceptions.dart` or similar.

## 5. Responsive Breakpoints
- We need the `LayoutBreakpoint` helper.
- Suggested implementation: Create `lib/src/utils/breakpoints.dart`.
- Constants:
  - Compact: < 600px
  - Medium: 600px - 900px
  - Expanded: > 900px

## 6. Token Persistence Foundation
- Implement a `SecureStorageProvider` (similar to the existing `shared_preferences_provider.dart`) using the `flutter_secure_storage` package.
- It will hold the `authTokenProvider` state, reading and writing tokens securely.

## 7. Next Steps for Planner
- Ensure `flutter_secure_storage` is added to pubspec.
- Expand `app_theme.dart` with `ThemeExtension`.
- Provide the `LayoutBreakpoint` utility.
- Build the `LoadingView`, `EmptyStateView`, and global Snackbar error logic.
- Decide the networking path: upgrade `AuthClient` with error handling / logging, and create typed exception classes.

## Validation Architecture (Required for Testing)
- Test themes switch correctly between dark and light modes.
- Verify `AuthClient` interceptor correctly catches and re-throws the custom typed Exceptions (401 -> AuthError, etc.).
- Validate `LayoutBreakpoint` provides correct sizing logic.
- Verify `flutter_secure_storage` correctly persists strings across app restarts.
