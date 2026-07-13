# Phase 137: Flush pending onboarding prefs on sign-in - Context

**Gathered:** 2026-07-13
**Status:** Ready for planning
**Mode:** Interactive discuss

<domain>
## Phase Boundary

When the user becomes authenticated, flush the locally-persisted onboarding
draft (Phase 136) to the backend via PATCH, then clear it. Works whether
sign-in happens in the same session as onboarding or a later session.

In scope:
- Detect authenticated transitions and trigger a flush
- PATCH the draft to `/preferences`, refresh in-memory prefs, clear draft on
  success
- Retry-safe: keep draft on failure

Out of scope:
- Onboarding wizard / draft creation (Phases 135–136, done)
- Ship-gate verification (Phase 138)
</domain>

<decisions>
## Implementation Decisions

### Trigger on any authenticated transition
Flush fires whenever `AuthController` reaches `AuthStatus.authenticated` —
fresh login, 2FA verify, and restored-session (`checkSession`) paths. This makes
a failed PATCH self-heal on the next authenticated event / next app launch.

### Keep draft on failure, clear only on success
The draft is removed only after a confirmed successful PATCH. On any error the
draft is kept (logged, not thrown) so the next authenticated transition retries.

### Refresh PreferencesController after flush
The flush routes through `PreferencesController.patch(draft)`, which PATCHes and
sets in-memory state from the response — so module gating / UI reflect the
onboarding choices immediately this session.
</decisions>

<code_context>
## Existing Code Insights

- `auth_controller.dart` — `_completeAuthenticatedSession` (login + 2FA) and
  `checkSession` (restored token) are the two success paths that set
  `AuthStatus.authenticated`. `read<T>(provider)` lets the controller read other
  providers.
- `OnboardingDraftStore` (Phase 136) — `read()` / `clear()`.
- `PreferencesController.patch(UserPreferences)` — PATCHes and sets state from
  response; throws on failure (reusable as the flush primitive).
- `preferencesRepositoryProvider` / `preferencesControllerProvider` — DI points.
</code_context>

<specifics>
## Specific Ideas

- `OnboardingFlushService.flushIfPending()` — read draft; if present, call
  `PreferencesController.patch`; on success `clear()`. Guarded by an in-flight
  flag to avoid concurrent double-flush.
- AuthController calls `unawaited(read(onboardingFlushServiceProvider).flushIfPending())`
  after entering the authenticated state (both success paths). Fire-and-forget;
  never blocks the auth flow.
</specifics>

<deferred>
## Deferred Ideas

- Ship-gate tests + e2e → Phase 138
</deferred>
