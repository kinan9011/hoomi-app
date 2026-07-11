# Phase 77: Long-Term Polish — Validation Strategy

**Phase:** 77
**Requirements:** SEC-16, SEC-17, SEC-18, SEC-19, PROD-07, PROD-09
**Nyquist Mode:** Wave 0 (all test files new — create during execution)

---

## Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| SEC-16 | Timeout fires after 15 min elapsed | unit | `flutter test test/core/session/session_timeout_test.dart` | ❌ Wave 0 |
| SEC-16 | No timeout if user not authenticated | unit | same file | ❌ Wave 0 |
| SEC-17 | `BiometricGate` shows child when `_unavailable=true` | widget | `flutter test test/core/biometric/biometric_gate_test.dart` | ❌ Wave 0 |
| SEC-19 | Cooldown timer fires for 3/5/10 failures | unit | `flutter test test/features/auth/login_rate_limit_test.dart` | ❌ Wave 0 |
| SEC-19 | Submit button disabled during countdown | widget | same file | ❌ Wave 0 |
| PROD-07 | `callbackDispatcher` returns `true` | unit | `flutter test test/background/background_tasks_test.dart` | ❌ Wave 0 |
| PROD-09 | `_handleDeepLink` routes `hoomi://items/123` correctly | unit | `flutter test test/core/deep_link/deep_link_handler_test.dart` | ❌ Wave 0 |
| SEC-18 | `docs/sqlite-encryption-plan.md` exists and contains required sections | manual | file existence check | ❌ Wave 0 |

---

## Wave 0 Gaps (tests to create during execution)

- [ ] `test/core/session/session_timeout_test.dart` — SEC-16 timer logic
- [ ] `test/core/biometric/biometric_gate_test.dart` — SEC-17 graceful degradation
- [ ] `test/features/auth/login_rate_limit_test.dart` — SEC-19 thresholds + countdown
- [ ] `test/background/background_tasks_test.dart` — PROD-07 callback scaffold
- [ ] `test/core/deep_link/deep_link_handler_test.dart` — PROD-09 routing

---

## Sampling Rate

- **Per task commit:** `flutter test` (relevant test file only)
- **Per wave merge:** `flutter test`
- **Phase gate:** Full suite green before `/gsd:verify-work`

---

## Manual Verification

- SEC-18: `test -f docs/sqlite-encryption-plan.md && grep -c "sqlcipher_flutter_libs" docs/sqlite-encryption-plan.md`
- PROD-09 Android: `grep -c "android:host=\"items\"" android/app/src/main/AndroidManifest.xml`
- PROD-09 iOS: `test -f ios/Runner/apple-app-site-association`
- PROD-09 Android App Links: `test -f android/app/src/main/res/raw/assetlinks.json`
