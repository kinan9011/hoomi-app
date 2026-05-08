# Phase 02: Networking and Authentication - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md — this log preserves the alternatives considered.

**Date:** 2026-05-09T00:00:00+02:00
**Phase:** 02-Networking and Authentication
**Areas discussed:** Session/token handling, Server URL and connectivity, 2FA flow, Auth screen UX and temporary routing

---

## Session/token handling

| Question | Options Presented | User's Choice |
|----------|-------------------|---------------|
| What should “Keep me signed in” mean in Phase 2? | Persist token when checked, memory-only when unchecked; Always persist token; Remove checkbox for now; Other | Persist token when checked, memory-only when unchecked |
| How should Phase 2 treat the backend token string? | Store and send exact backend token string; Normalize to raw token internally; Support both forms defensively; Other | Store and send exact backend token string |
| What should happen when session check or an authenticated API call gets `401`? | Clear local token and move to unauthenticated; Keep token and show retry; Try a refresh flow now; Other | Clear local token and move to unauthenticated |
| What local auth material should Phase 2 store besides the main auth token? | Store auth token only; Store auth token and attachment token; Store token, attachment token, and expiry; Other | Store auth token only |

**Notes:** The backend returns `TokenResponse.token` as an `Authorization`-ready `Bearer ...` string. Phase 2 keeps token handling intentionally narrow and defers attachment-token persistence.

---

## Server URL and connectivity

| Question | Options Presented | User's Choice |
|----------|-------------------|---------------|
| Should the server URL field be editable in Phase 2? | Editable for development and self-host readiness; Read-only hosted cloud only; Hidden for now; Other | Editable for development and self-host readiness |
| What URL validation should Phase 2 enforce before saving/using a custom server? | Require absolute `http://` or `https://`, prefer HTTPS warning only; Require HTTPS always; Accept any text and let Dio fail; Other | Require absolute `http://` or `https://`, prefer HTTPS warning only |
| What should the “Connected” state mean in Phase 2? | Basic health/reachability check only; Only show connected after successful login; Static visual chip for now; Other | Basic health/reachability check only |
| Where should Phase 2 persist the custom server URL? | Store custom server URL in non-secure preferences, token in secure storage; Store server URL in secure storage with the token; Do not persist server URL yet; Other | Store custom server URL in non-secure preferences, token in secure storage |

**Notes:** Backend route scan found `GET /api/v1/status`; this should be preferred for the unauthenticated connectivity check.

---

## 2FA flow

| Question | Options Presented | User's Choice |
|----------|-------------------|---------------|
| What should the app do with the pending 2FA token returned by login? | Keep pending token in memory only; Store pending token in secure storage temporarily; Treat pending token like full token until verify completes; Other | Keep pending token in memory only |
| Which 2FA methods should the Phase 2 verify screen expose? | TOTP code only, with backend-ready model for recovery later; TOTP plus recovery-code toggle; Generic code field with hidden method defaulting to TOTP; Other | TOTP plus recovery-code toggle |
| After successful 2FA verification, what should happen? | Replace pending token with final token and immediately load `/users/self`; Store final token and mark authenticated without loading profile; Navigate optimistically, load profile in background; Other | Replace pending token with final token and immediately load `/users/self` |
| How should failed 2FA attempts behave in Phase 2? | Stay on verify screen, show mapped error, keep pending token until backend rejects/expires it; Clear pending token after any failed attempt; Clear pending token after 3 local failures; Other | Stay on verify screen, show mapped error, keep pending token until backend rejects/expires it |

**Notes:** Backend `POST /api/v1/users/self/2fa/verify` accepts `method` values `totp` and `recovery`, then returns a final token response.

---

## Auth screen UX and temporary routing

| Question | Options Presented | User's Choice |
|----------|-------------------|---------------|
| How closely should Phase 2 auth screens follow `screens-auth.jsx`? | Match layout/visual language, not every element; Literal mockup match; Functional-first Material form; Other | Match layout/visual language, not every element |
| What should happen to social login buttons from the mockup? | Omit social buttons in Phase 2; Show disabled “Coming soon” buttons; Implement provider-login launch now; Other | Omit social buttons in Phase 2 |
| What should Phase 2 show after authentication succeeds, before Phase 3 navigation exists? | Authenticated placeholder screen; Keep login screen visible; Build a mini dashboard shell now; Other | Authenticated placeholder screen |
| How should auth form validation and errors work? | Field-level validation plus top-level backend error banner; Backend-only errors; Disable submit until all fields look valid, no top banner; Other | Field-level validation plus top-level backend error banner |

**Notes:** The temporary authenticated screen should be localized and include logout. Real routing, shell navigation, dashboard, and OAuth/OIDC provider login are outside Phase 2.

---

## the agent's Discretion

None. The user selected explicit options for all discussed questions.

## Deferred Ideas

- OAuth/OIDC/social provider login.
- Token refresh flow, unless research confirms it can be safely included without expanding Phase 2.
- Attachment token persistence until attachment/photo upload flows.
