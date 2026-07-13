# Phase 136: Persist onboarding draft locally + Sign-in CTA - Context

**Gathered:** 2026-07-13
**Status:** Ready for planning
**Mode:** Interactive discuss

<domain>
## Phase Boundary

Stop the pre-auth backend PATCH at the end of onboarding. Instead, persist the
collected `UserPreferences` draft to local storage and end the wizard with a
"Sign In" CTA that routes to `/login` (via the existing redirect).

In scope:
- Local draft store for the onboarding `UserPreferences`
- Final wizard step: replace backend PATCH with local save + onboarding-complete
- Final CTA labeled "Sign In", routing to /login

Out of scope:
- Flushing the draft to the backend after sign-in (Phase 137)
- Wizard step config (Phase 135, done)
</domain>

<decisions>
## Implementation Decisions

### Persist at finish only
The draft is written to local storage only when the user taps the final
Sign-in CTA — not incrementally per step. Matches the "end wizard" framing;
draft is complete before /login.

### Sign In CTA saves draft → /login
The final step's primary CTA becomes "Sign In" (reuses existing `l.signIn`).
Tapping it: (1) saves the draft locally, (2) marks onboarding complete via
`firstRunProvider.complete()`. The existing `authRedirect` then routes the
now-unauthenticated user from `/onboarding` → `/login`. No backend PATCH occurs
during onboarding. The redundant secondary "Skip" CTA is removed.

### JSON in SharedPreferences via OnboardingDraftStore
`UserPreferences` is serialized as a JSON string under a new
`Env.keyOnboardingDraft`. A small testable `OnboardingDraftStore`
(save / read / clear) wraps SharedPreferences. Phase 137 reads then clears it
after a successful sign-in.
</decisions>

<code_context>
## Existing Code Insights

- `dashboard_prompt_step.dart` — `_finish()` currently calls
  `preferencesControllerProvider.notifier.patch(flow.finishSnapshot())` then
  `firstRunProvider.complete()`. This is the pre-auth PATCH to remove.
- `onboarding_notifier.dart` — `firstRunProvider.complete()` persists
  `onboarding_complete` and flips `isFirstRun` → redirect fires.
- `auth_redirect.dart` — when unauthenticated + onboarding complete + at
  `/onboarding`, redirects to `/login`. So "Sign In → /login" needs no explicit
  navigation, just `complete()`.
- `UserPreferences` (freezed) has `toJson()` / `fromJson()` (snake_case keys).
- `Env` holds SharedPreferences key constants (`keyOnboardingComplete`, etc.).
- `l.signIn` l10n key exists ("Sign In" / "تسجيل الدخول").
</code_context>

<specifics>
## Specific Ideas

- Draft store key: `Env.keyOnboardingDraft = 'onboarding_prefs_draft'`.
- Provide `OnboardingDraftStore` via a Riverpod provider for testability and so
  Phase 137 can inject it.
- Draft save failure must not block onboarding completion — log and continue.
</specifics>

<deferred>
## Deferred Ideas

- Post-login flush of the draft to backend → Phase 137
- Ship-gate tests/e2e → Phase 138
</deferred>
