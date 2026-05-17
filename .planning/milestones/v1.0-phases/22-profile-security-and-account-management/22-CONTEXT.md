# Phase 22: Profile — Security and Account Management - Context

**Gathered:** 2026-05-16
**Status:** Ready for planning

<domain>
## Phase Boundary

Phase 22 adds a security sub-screen (`/profile/security`) and delete account to the existing profile feature. Delivers: TOTP 2FA setup/disable flow, 2FA status display, recovery codes regeneration dialog, WebAuthn key management section, OIDC linked accounts section, and a Danger Zone with typed email confirmation for account deletion. All new functionality is in `lib/features/profile/` extending Phase 8 deliverables.

</domain>

<decisions>
## Implementation Decisions

### Security Screen Architecture
- SecurityScreen lives at sub-route `/profile/security` as a GoRoute child of `/profile`
- TOTP setup is multi-step within SecurityScreen: status card → QR display → pin verify → enabled state
- WebAuthn section shown on all platforms; display "not available on this device" message if platform_authenticator fails
- OIDC linked accounts: list current links with unlink button + add-link button (POST /users/self/auth-links/{slug})

### Delete Account UX
- Danger zone section at bottom of SecurityScreen — one consistent security hub
- User types their email address to confirm deletion (prevents accidental taps)
- Post-delete: clear tokens + navigate to login screen
- Controller calls DELETE /users/self → on 200/204 sign out

### 2FA State Management
- Single `SecurityController` (NotifierProvider) with combined 2FA + WebAuthn + AuthLinks state — mirrors AnalyticsController pattern from Phase 20
- Use `qr_flutter` (already in pubspec) to render TOTP provisioning URI as a scannable QR code
- Recovery codes shown in AlertDialog after regeneration with copy-all + per-code copy; dismiss returns to SecurityScreen
- 2FA status fetched once on screen open; pull-to-refresh for manual refresh

### Error and Loading States
- Error display: reuse banner widget pattern (same as AuthErrorBanner) for section-level errors
- Delete confirmation: AlertDialog with email TextField → loading spinner inside dialog → close on success → sign out
- TOTP pin input: reuse `pinput` widget (consistent with TwoFactorScreen login flow)
- Localization: 30-35 new ARB keys in English and Arabic (same bilingual standard)

### Claude's Discretion
- Models structure: TotpSetupResponse, TwoFactorStatus, AuthLink, WebAuthnCredential — use freezed + json_serializable
- SecurityRepository pattern: hand-crafted Dio repository in `lib/features/profile/data/`
- Section ordering in SecurityScreen: Two-Factor Authentication → WebAuthn Keys → Linked Accounts → Danger Zone
- Phase does not implement WebAuthn platform authenticator native calls — show "coming soon" placeholder for the registration flow but fully implement list + delete of existing credentials

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/features/profile/ui/profile_screen.dart` — existing ProfileScreen; SecurityScreen links from here
- `lib/features/profile/data/profile_controller.dart` — existing ProfileController pattern to follow
- `lib/features/auth/ui/two_factor_screen.dart` — pinput usage, SegmentedButton pattern for TOTP/recovery toggle
- `lib/features/auth/ui/auth_error_banner.dart` — reusable error banner
- `qr_flutter` package — already in pubspec, used by scanner feature for QR generation
- `pinput` package — already in pubspec, used by TwoFactorScreen

### Established Patterns
- Feature code under `lib/features/profile/models`, `data`, `ui`
- Hand-crafted Dio repositories (no OpenAPI generated code)
- Riverpod NotifierProvider for controllers with combined state
- freezed + json_serializable for all models (build_runner generated)
- GoRouter sub-routes as children of parent routes
- All user-facing copy in EN + AR ARB files

### Integration Points
- `lib/core/routing/app_router.dart` — add `/profile/security` as GoRoute child under `/profile`
- `AppRoutes` constants — add `profileSecurity = '/profile/security'`
- `lib/features/profile/ui/profile_screen.dart` — add Security menu item/button linking to `/profile/security`
- `_protectedPaths` list in router — add the new route
- `lib/l10n/` — add EN + AR ARB entries

</code_context>

<specifics>
## Specific Ideas

No specific UI references beyond standard Material 3 with Hoomi theme — open to standard list-tile based security screen layout with section headers.

</specifics>

<deferred>
## Deferred Ideas

- Native WebAuthn registration via platform_authenticator — show placeholder in Phase 22, implement in Phase 29 (Auth Enhancements)
- Group-level 2FA enforcement (PUT /groups/settings/require-2fa) — belongs in Phase 23 (Settings — Collection, Members, Invites)

</deferred>
