---
phase: 136
status: passed
completed: 2026-07-13
---

# Phase 136 Summary: Persist onboarding draft locally + Sign-in CTA

## What shipped

- **`Env.keyOnboardingDraft`** = `'onboarding_prefs_draft'`.
- **`OnboardingDraftStore`** (new) — `save` / `read` / `clear` wrapping
  SharedPreferences; stores `UserPreferences` as JSON. Failures logged, never
  thrown. Exposed via `onboardingDraftStoreProvider`.
- **`DashboardPromptStep._finish`** — no longer PATCHes the backend pre-auth.
  Now saves the draft locally then calls `firstRunProvider.complete()`; the
  existing `authRedirect` routes `/onboarding` → `/login`.
- **Final CTA** — primary is now "Sign In" (`l.signIn`); redundant "Skip"
  secondary removed.

## Verification

- `flutter analyze lib/features/onboarding lib/core/env.dart` — 0 errors (1
  pre-existing info).
- `flutter test test/features/onboarding/` — 15 pass, incl. new
  `onboarding_draft_store_test.dart` (save/read/clear round-trip).

## Notes

- No pre-auth backend call remains in the onboarding finish path.
- Draft flush to backend after sign-in deferred to Phase 137 (reads + clears
  via `OnboardingDraftStore`).
