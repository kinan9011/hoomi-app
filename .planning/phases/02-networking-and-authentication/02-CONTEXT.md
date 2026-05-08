# Phase 02: Networking and Authentication - Context

**Gathered:** 2026-05-09T00:00:00+02:00
**Status:** Ready for planning

<domain>
## Phase Boundary

Phase 2 delivers the shared networking/authentication foundation for the Hoomi Flutter app: typed API exceptions, Dio base client and interceptors, auth models, auth repository, auth controller/session state, login/register/2FA screens, editable server URL handling, and temporary authenticated app wiring. This phase must not build the full GoRouter authenticated shell, dashboard, module drawer, item flows, settings purchase gates, or OAuth/OIDC provider login; those belong to later phases.

</domain>

<decisions>
## Implementation Decisions

### Session and Token Handling
- **D-01:** The "Keep me signed in" checkbox controls local persistence. When checked, successful login stores the final auth token in secure storage; when unchecked, the token stays in memory only and the user must log in again after app restart.
- **D-02:** Store and send `TokenResponse.token` exactly as returned by the backend, including the `Bearer ` prefix. The auth interceptor should inject that stored value directly into the `Authorization` header and avoid double-prefixing.
- **D-03:** On session check or authenticated API `401`, clear local auth token state and move to unauthenticated. Do not implement token refresh in Phase 2 unless research confirms the existing backend refresh endpoint can be safely added without expanding the phase.
- **D-04:** Persist only the main auth token in Phase 2. Do not store `attachmentToken` until attachment/photo workflows need it in Phase 7.

### Server URL and Connectivity
- **D-05:** The login screen server URL field is editable in Phase 2 for development and self-host readiness, even though final self-host purchase gating is Phase 9.
- **D-06:** Validate server URLs as absolute `http://` or `https://` URLs. Allow `http://` for local/dev use, but show a clear insecure-connection warning; production/default cloud usage should be HTTPS.
- **D-07:** "Connected" means a real unauthenticated reachability check, not a static chip. Prefer `GET /api/v1/status`, which exists in the backend routes.
- **D-08:** Persist custom server URL in non-secure preferences using the existing `Env.customServerUrlKey` concept. Keep credentials/tokens in secure storage only.

### 2FA Flow
- **D-09:** When login returns `twoFactorRequired`, keep the pending 2FA token in memory only. If the app restarts before verification, require the user to log in again.
- **D-10:** The 2FA verify screen should expose both TOTP and recovery-code methods. Use `pinput` for the 6-digit TOTP code path and provide a clear recovery-code toggle/input.
- **D-11:** On successful 2FA verification, replace the pending token with the final token, persist it only if "Keep me signed in" was checked, then immediately load `/users/self`. Auth state becomes authenticated only after the user profile loads.
- **D-12:** Failed 2FA attempts keep the user on the verify screen, show mapped backend errors, and retain the pending token until the backend rejects or expires it.

### Auth Screens and Temporary App Wiring
- **D-13:** Auth screens should match the `screens-auth.jsx` layout and visual language without copying every mockup element. Use Hoomi mark, warm Terracotta styling, server/email/password patterns, and localized copy.
- **D-14:** Omit social login buttons in Phase 2. Backend provider/OIDC routes exist, but provider login is not part of this phase's email/password auth scope.
- **D-15:** After successful authentication, show a localized authenticated placeholder/profile-summary screen with a logout action. Do not build the Phase 3 navigation shell or a dashboard preview.
- **D-16:** Auth forms should use field-level validation plus a localized top-level backend error banner. Preserve user-entered input after errors.

### the agent's Discretion
No decisions were delegated to the agent. The user selected explicit options for all discussed areas.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Planning Scope
- `.planning/ROADMAP.md` — Phase 2 goal, plan outline, dependency position, and verification standard.
- `.planning/REQUIREMENTS.md` — Phase 2 requirement IDs `AUTH-01` through `AUTH-08`.
- `.planning/PROJECT.md` — MVP architecture, backend dependency, design dependency, and out-of-scope boundaries.
- `.planning/STATE.md` — current project state and confirmation that Phase 1 is complete.
- `.planning/phases/01-project-setup-and-design-system/01-CONTEXT.md` — locked Phase 1 decisions to use hand-crafted Dio repositories, Terracotta tokens, localized copy, and minimal product UI before feature phases.

### Source Plan and Design Specification
- `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md` — original Phase 2 task breakdown, endpoint list, and intended files.
- `docs/superpowers/specs/2026-05-08-hoomi-flutter-app-design.md` — feature-first architecture, repository/provider/UI pattern, network layer, and auth-related design constraints.

### Backend References
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/routes.go` — authoritative route registration, including `/api/v1/status`, `/users/login`, `/users/register`, `/users/logout`, `/users/refresh`, `/users/self`, and `/users/self/2fa/verify`.
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_auth.go` — login/logout token response semantics; login returns `TokenResponse.token` as `Bearer ` plus raw token.
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_2fa.go` — login-time 2FA verification payload and final token response.
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/middleware.go` — bearer token extraction and `tfa_pending` gate behavior.

### External Design References
- `/home/kinan/Other/Develope/Design/hoomi app/project/screens-auth.jsx` — auth-screen visual reference; follow layout/visual language but omit social login buttons in Phase 2.
- `/home/kinan/Other/Develope/Design/hoomi app/project/tokens.jsx` — Terracotta tokens and shared visual language inherited from Phase 1.
- `/home/kinan/Other/Develope/Design/hoomi app/project/ui.jsx` — shared primitive styling cues for cards, chips, fields, and buttons.

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/core/env.dart`: contains `defaultBaseUrl`, `customServerUrlKey`, `authTokenKey`, and request timeout constants that should feed Dio/base URL/session storage.
- `lib/core/auth/secure_storage_provider.dart`: existing Riverpod provider for `FlutterSecureStorage`; use for final auth token only.
- `lib/core/theme/*`: Terracotta Material 3 theme, semantic colors, spacing, typography, shadows, and breakpoints to use in auth UI.
- `lib/core/widgets/loading_view.dart`, `error_view.dart`, `empty_state_view.dart`, and `hoomi_card.dart`: foundation widgets available for temporary authenticated placeholder and auth loading/error states.
- `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb`: already seed common auth labels such as sign in, sign up, email, password, keep signed in, server URL, connected, 2FA title/subtitle, and common actions.

### Established Patterns
- Current app root is a `ConsumerWidget` in `lib/core/app.dart` using `MaterialApp`, generated localization delegates, and `AppTheme`; Phase 2 can keep `MaterialApp` and switch home based on auth state without introducing GoRouter yet.
- Project uses feature-first structure under `lib/core/` and `lib/features/`; auth feature files should live under `lib/features/auth/data`, `lib/features/auth/models`, and `lib/features/auth/ui`.
- Dependencies already include Dio, Riverpod codegen, freezed/json_serializable, secure storage, shared preferences-compatible config need, and `pinput`.

### Integration Points
- Create shared API infrastructure under `lib/core/api/`: typed exceptions, Dio provider, auth interceptor, error interceptor, and server URL/reachability support.
- Create auth feature under `lib/features/auth/`: models, repository, controller/session state, login/register/verify UI, and authenticated placeholder.
- Update `lib/core/app.dart` only enough to render auth-driven temporary screens. Full `MaterialApp.router`, auth redirects, and shell navigation are Phase 3.
- Add/update tests around auth state behavior, URL validation/reachability, error mapping, and temporary screen rendering where practical.

</code_context>

<specifics>
## Specific Ideas

- The server field should support local/self-host development now, but purchase-gated self-host unlock remains Phase 9.
- The login "Connected" chip must reflect a real `/api/v1/status` reachability result.
- The 2FA screen should support both authenticator-app TOTP and recovery-code verification, even though the original requirement only named 6-digit code entry.
- The authenticated post-login screen is intentionally a placeholder/profile summary plus logout, not a dashboard or navigation shell.

</specifics>

<deferred>
## Deferred Ideas

- OAuth/OIDC/social provider login — backend routes exist, but this is outside Phase 2's email/password auth scope and should be planned separately if needed.
- Token refresh flow — backend route exists, but Phase 2 discussion locked `401` handling to clear session unless research confirms refresh can be safely included without expanding scope.
- Attachment token persistence — defer until attachment/photo upload work in Phase 7.

</deferred>

---

*Phase: 02-Networking and Authentication*
*Context gathered: 2026-05-09T00:00:00+02:00*
