# Phase 29: Cross-Cutting — Auth Enhancements - Context

**Gathered:** 2026-05-17
**Status:** Ready for planning

<domain>
## Phase Boundary

Add OIDC social login buttons to the login screen, a dedicated forgot-password flow, and a blocked-user screen with unblock request form. Three new auth screens/flows wired into the existing GoRouter + AuthController infrastructure.

</domain>

<decisions>
## Implementation Decisions

### OIDC Social Login
- OIDC buttons placed BELOW the credentials form, separated by an "Or continue with" divider row
- Providers fetched on screen mount silently — buttons appear when loaded, no loading spinner blocking the form
- OutlinedButton with provider name text only (no custom branding icons — names come from API)
- url_launcher opens the OIDC redirect URL in the external browser (no additional packages)

### Forgot Password Flow
- Separate route `/forgot-password` using AuthFormShell (consistent with two_factor_screen pattern)
- Email field only — server URL is reused from saved server config (no need to re-enter)
- Success state replaces form in-screen with confirmation message (no navigation away)
- "Send again" text button shown below the success message to allow retry

### Blocked User Screen
- New `AuthStatus.blocked` enum value; existing authController state listener in app_router.dart handles redirect when status is blocked
- Uses AuthFormShell layout (consistent with other auth screens)
- Unblock request form: multi-line reason text field (required) + Submit button → `POST /api/v1/users/self/unblock-request`
- After submit: show success message in-screen, disable the Submit button

### Auth Controller and Routing
- New `OidcProvider` freezed model in `auth/models/` (separate from admin `AuthProvider`)
- User-facing OIDC providers fetched from `GET /api/v1/auth/providers` (public endpoint, no admin token needed)
- Blocked redirect triggered via the existing authController state listener in `app_router.dart`
- Both `/forgot-password` and `/blocked` added to `_authOnlyPaths` set

### Claude's Discretion
- Exact ARB key names for new strings
- ForgotPasswordController vs inline state in screen (use inline StateNotifier pattern matching two_factor_screen)
- Exact unblock request body shape (assume `{ "reason": "..." }`)

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `AuthFormShell` — responsive shell (card on ≥720px, plain on mobile), title/subtitle/child
- `AuthErrorBanner` — error banner widget used on login/register/2fa screens
- `AuthProvider` model in admin_models.dart — reference for shaping new `OidcProvider`
- `AdminRepository.fetchAuthProviders` — reference for GET endpoint pattern
- `AuthUser.isBlocked` — already in model, drives the new blocked state
- `AuthUser.oidcIssuer` / `oidcSubject` — OIDC user fields already parsed

### Established Patterns
- `StateNotifier<T>` controllers with copyWith state classes
- `AuthFormShell(title, subtitle, child)` wraps all auth screens
- `_guard()` in repository catches DioException and maps to AppException
- ARB keys for all user-facing strings
- `_authOnlyPaths` set in app_router.dart controls which paths skip session checks

### Integration Points
- `app_router.dart`: add `/forgot-password` and `/blocked` GoRoutes; add to `_authOnlyPaths`; extend state listener for `AuthStatus.blocked`
- `auth_controller.dart`: add `AuthStatus.blocked` enum value; detect `isBlocked` after login/checkSession
- `auth_repository.dart`: add `fetchOidcProviders()` + `forgotPassword(email)` + `submitUnblockRequest(reason)`
- `login_screen.dart`: add OIDC providers section + wire `onResetPassword` callback
- `AppRoutes`: add `forgotPassword = '/forgot-password'` and `blocked = '/blocked'`

</code_context>

<specifics>
## Specific Ideas

No specific UI mockups requested — open to standard approaches matching existing auth screen aesthetic.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>
