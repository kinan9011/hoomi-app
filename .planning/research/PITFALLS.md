# Pitfalls Research: Hoomi Flutter App MVP

Source: `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`

## Known Risks

- Codegen drift: Riverpod/freezed/json/Drift generated files must be regenerated after model/provider changes.
- Backend shape mismatch: Hand-crafted repositories must be verified against Go route handlers and response bodies, especially wrapper fields like `item`.
- Auth token format: Backend expects `"Bearer " + token` or `hb.auth.token`; repository/interceptor must match actual backend expectations.
- 2FA flow incompleteness: Source plan includes UI and state but does not fully specify verify endpoint behavior. Confirm backend route before implementation.
- Platform permissions: scanner, camera, image picker, secure storage, and desktop networking need platform-specific configuration.
- Payment divergence: mobile IAP and desktop Stripe flows have different lifecycle and restore semantics.
- Self-host gate: server URL settings must remain gated until purchase state is verified.
- Responsive UI regressions: adaptive shell and dense inventory screens need phone/tablet/desktop checks.
- Old code removal: Phase 1 intentionally removes directories with existing code; preserve anything needed before deletion.
- Localization placeholders: ARB placeholders for counts/currency must be valid for Flutter gen-l10n.

## Verification Habits

- Run codegen before analysis.
- Run `flutter analyze --no-fatal-infos` after each phase.
- Smoke run on Linux or another available target.
- Add focused tests when shared routing, auth state, repositories, or parsing logic changes.
