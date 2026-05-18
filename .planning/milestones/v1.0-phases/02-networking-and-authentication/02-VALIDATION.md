# Phase 02 Validation Strategy

**Created:** 2026-05-09
**Phase:** 02 - Networking and Authentication
**Status:** draft
**Nyquist:** applicable

## Validation Scope

Validate that Phase 2 creates a working network/auth foundation with deterministic error mapping, correct backend payloads, secure token persistence behavior, full auth state transitions, localized auth screens, and a temporary authenticated placeholder.

## Critical Checks

| Area | Check | Expected |
|------|-------|----------|
| Exceptions | `grep -q "class SessionExpiredException" lib/core/api/app_exception.dart` | session expiry maps explicitly |
| Error mapping | `grep -q "DioExceptionType.connectionTimeout" lib/core/api/api_error_mapper.dart` | network failures map to typed exceptions |
| Server URL | `grep -q "Env.customServerUrlKey" lib/core/api/server_config_provider.dart` | custom server URL persists in preferences |
| Auth header | `grep -q "Authorization" lib/core/api/interceptors/auth_interceptor.dart` | token is injected into requests |
| Token policy | `! grep -R "attachmentTokenKey" lib/core lib/features` | attachment token is not persisted in Phase 2 |
| Login payload | `grep -q "'username'" lib/features/auth/data/auth_repository.dart` | login sends backend key `username` |
| Current user | `grep -q "response.data\\['item'\\]" lib/features/auth/data/auth_repository.dart` | `/users/self` unwraps `item` |
| 2FA payload | `grep -q "method.*totp" lib/features/auth/data/auth_repository.dart` | authenticator method supported |
| 2FA payload | `grep -q "method.*recovery" lib/features/auth/data/auth_repository.dart` | recovery method supported |
| App wiring | `grep -q "authControllerProvider" lib/core/app.dart` | app switches by auth state |
| UI copy | `grep -q "loginHeading" lib/l10n/app_en.arb && grep -q "loginHeading" lib/l10n/app_ar.arb` | localized auth copy exists |

## Command Validation

Run these commands during Phase 2 verification:

```bash
flutter pub get
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
flutter analyze --no-fatal-infos
flutter test
flutter build linux --debug
```

If Linux build or run is unavailable because of host system packages, record the exact blocker and complete all other checks.

## Per-Plan Validation Map

| Plan | Requirements | Automated Focus |
|------|--------------|-----------------|
| 02-01 | AUTH-02 | exception class and mapper tests |
| 02-02 | AUTH-01, AUTH-02 | Dio configuration, auth/error interceptors, URL validation tests |
| 02-03 | AUTH-03 | generated auth models and JSON parse tests |
| 02-04 | AUTH-04 | repository endpoint/payload tests |
| 02-05 | AUTH-05 | controller/session/token persistence tests |
| 02-06 | AUTH-06 | login widget validation, status, error, and navigation tests |
| 02-07 | AUTH-07 | register widget validation and success/error tests |
| 02-08 | AUTH-08 | 2FA widget authenticator/recovery tests |
| 02-09 | AUTH-01 to AUTH-08 | app wiring, l10n generation, analysis, full test suite |

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| Real server reachability | AUTH-01, AUTH-06 | Requires a running Hoomi backend or reachable dev server | Start backend, enter server URL, run connection check, verify status chip changes from checking to connected |
| Linux smoke run | AUTH-01 to AUTH-08 | Host GUI/runtime may be unavailable in CI-like sessions | Run `flutter run -d linux` after automated checks and verify login screen appears |

## Validation Sign-Off

- [ ] All plans include automated acceptance checks.
- [ ] No more than two consecutive implementation tasks lack a test or grep check.
- [ ] 2FA pending token is never persisted.
- [ ] Stored auth token keeps backend `Bearer ` prefix exactly.
- [ ] All Phase 2 UI copy has English and Arabic localization.

**Approval:** pending
