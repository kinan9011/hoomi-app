---
phase: 137
status: passed
completed: 2026-07-13
---

# Phase 137 Summary: Flush pending onboarding prefs on sign-in

## What shipped

- **`OnboardingFlushService`** (new) + `onboardingFlushServiceProvider` —
  `flushIfPending()` reads the local draft; if present, PATCHes it via
  `PreferencesController.patch` (which also refreshes in-memory prefs) and
  clears the draft only on success. In-flight guard prevents double-flush; never
  throws.
- **`AuthController`** — calls `_flushOnboardingDraft()` (fire-and-forget) on
  both authenticated success paths: `_completeAuthenticatedSession` (fresh
  login + 2FA) and `checkSession` (restored session). Covers same-session and
  later-session sign-in.

## Verification

- `flutter analyze lib/features/onboarding lib/features/auth lib/features/preferences`
  — 0 new errors (3 pre-existing infos/warnings in unrelated files).
- `flutter test test/features/onboarding/onboarding_flush_service_test.dart` —
  3 pass: success (patch+clear+refresh), no-draft (no-op), failed-patch
  (draft kept for retry).
- Onboarding suite green.

## Notes

- Failed PATCH keeps the draft → self-heals on next authenticated transition.
- Pre-existing stale auth tests (`auth_controller_test.dart` etc. using a
  removed `repository:` constructor param) still fail — unrelated to this phase,
  part of the known 14-failure baseline.
