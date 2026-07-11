---
phase: 73-input-validation-security
verified: 2026-06-14T00:35:00Z
status: human_needed
score: 13/13 must-haves verified
overrides_applied: 0
human_verification:
  - test: "Register screen — submit password shorter than 8 chars"
    expected: "Inline error 'Password must be at least 8 characters' appears under the password field; form does not submit"
    why_human: "Validator logic exists in code but UI behavior requires live widget interaction"
  - test: "Register screen — submit malformed email (e.g. 'user@')"
    expected: "Inline error 'Please enter a valid email address' appears; form does not submit"
    why_human: "Regex is present but form submission path requires runtime widget test"
  - test: "Login screen — submit malformed email (e.g. 'user' with no @)"
    expected: "Inline error appears; login not attempted"
    why_human: "Same reason — runtime form behavior"
  - test: "Change-password screen — enter new password shorter than 8 chars"
    expected: "Inline error 'Password must be at least 8 characters' appears on new password field only"
    why_human: "Runtime widget behavior"
  - test: "Items CSV import — pick a file over 5 MB"
    expected: "SnackBar shown with 'File too large — maximum 5 MB for CSV imports'; importItems is NOT called"
    why_human: "File picker interaction and SnackBar timing require device/emulator"
  - test: "Items attachment — pick a file over 25 MB"
    expected: "SnackBar shown with 'File too large — maximum 25 MB for attachments'; addQueuedMedia is NOT called"
    why_human: "Requires showAttachmentSourceSheet callback with large file to verify guard fires"
  - test: "Deep link hoomi://subscription/not-a-uuid"
    expected: "SubscriptionTrackerDetailScreen renders in error/not-found state; no crash"
    why_human: "Requires device with deep link handling active"
  - test: "Deep link hoomi://subscription/550e8400-e29b-41d4-a716-446655440000"
    expected: "SubscriptionTrackerDetailScreen renders normally with the given UUID"
    why_human: "Requires device with deep link handling active"
---

# Phase 73: Input Validation & Security Verification Report

**Phase Goal:** The app validates all user inputs before sending them to the backend, deep links are narrowed to prevent hijacking, and certificate pinning protects production API traffic.
**Verified:** 2026-06-14T00:35:00Z
**Status:** human_needed
**Re-verification:** No — initial verification

---

## Goal Achievement

### Observable Truths

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | `android:allowBackup="false"` on `<application>` element | VERIFIED | `android/app/src/main/AndroidManifest.xml` line 11: `android:allowBackup="false"` |
| 2 | Deep link intent filter has `android:host="subscription"` alongside `android:scheme="hoomi"` | VERIFIED | `AndroidManifest.xml` lines 37–38: two sibling `<data>` elements, scheme + host |
| 3 | No broad unscoped `hoomi://` handler remains | VERIFIED | Only the scheme+host pair exists; no standalone `<data android:scheme="hoomi"/>` without host |
| 4 | Register screen rejects passwords < 8 chars with inline error | VERIFIED | `register_screen.dart` line 178: `if (value.length < 8) return l10n.passwordTooShort;` |
| 5 | Change-password screen rejects new passwords < 8 chars | VERIFIED | `change_password_screen.dart` line 130: `if (v.length < 8) return l10n.passwordTooShort;` |
| 6 | Register screen email validator uses full regex | VERIFIED | `register_screen.dart` line 140: `RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(trimmed)` |
| 7 | Login screen email validator uses same regex | VERIFIED | `login_screen.dart` line 258: same `RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')` |
| 8 | Error strings in both `app_en.arb` and `app_ar.arb` | VERIFIED | `passwordTooShort`, `emailInvalidFormat`, `fileTooLargeCsv`, `fileTooLargeAttachment`, `invalidDeepLink` — all present in both ARB files |
| 9 | CSV import rejects files > 5 MB before calling importItems | VERIFIED | `items_list_screen.dart` lines 440–447: `const int maxCsvBytes = 5 * 1024 * 1024;` guard with SnackBar + early return |
| 10 | Attachment queue rejects files > 25 MB with SnackBar | VERIFIED | `item_form_attachment_section.dart` lines 94–104: 25 MB guard in `onDraftReady` callback; SnackBar shown, `widget.onAddQueued` not called |
| 11 | UUID validation guards subscription tracker `:id` route | VERIFIED | `app_router.dart` lines 108–109: `_uuidPattern` defined; lines 500–520: `isValid ? rawId : ''` guard on both detail and edit routes |
| 12 | In release mode, Dio validates SHA-256 certificate fingerprint | VERIFIED | `dio_provider.dart` lines 75–97: `shouldPin = kReleaseMode && pinnedFingerprint.isNotEmpty && pinnedFingerprint != 'REPLACE_WITH_PRODUCTION_CERT_SHA256'`; `IOHttpClientAdapter` with `badCertificateCallback` |
| 13 | Pinning skipped in debug/profile and when placeholder is set | VERIFIED | `kReleaseMode` guard + placeholder string check in `shouldPin` condition; debug builds skip entirely |

**Score:** 13/13 truths verified

---

### Required Artifacts

| Artifact | Expected | Status | Details |
|----------|----------|--------|---------|
| `android/app/src/main/AndroidManifest.xml` | `android:allowBackup="false"` + narrowed deep link | VERIFIED | Both attributes confirmed at correct locations |
| `lib/l10n/app_en.arb` | All 5 new l10n keys | VERIFIED | `passwordTooShort`, `emailInvalidFormat`, `fileTooLargeCsv`, `fileTooLargeAttachment`, `invalidDeepLink` all present with values |
| `lib/l10n/app_ar.arb` | Same 5 keys in Arabic | VERIFIED | All 5 keys present with Arabic translations |
| `lib/features/auth/ui/register_screen.dart` | Upgraded validators | VERIFIED | Email regex + 8-char password check both present |
| `lib/features/auth/ui/login_screen.dart` | Email regex validator | VERIFIED | Full regex replaces `contains('@')` |
| `lib/features/settings/ui/change_password_screen.dart` | 8-char min on new password | VERIFIED | Length check on new password field only |
| `lib/features/items/ui/items_list_screen.dart` | CSV 5 MB guard | VERIFIED | Guard fires before `File()` construction |
| `lib/features/items/ui/widgets/item_form_attachment_section.dart` | Attachment 25 MB guard | VERIFIED | Guard in `onDraftReady` callback, before `widget.onAddQueued` |
| `lib/core/routing/app_router.dart` | UUID validation on `:id` route | VERIFIED | `_uuidPattern` + `isValid` guard on detail and edit routes |
| `lib/core/env.dart` | `PINNED_CERT_SHA256` entry | VERIFIED | `String.fromEnvironment` with placeholder default |
| `lib/core/api/dio_provider.dart` | `IOHttpClientAdapter` with `badCertificateCallback` | VERIFIED | Full pinning block, `_sha256Hex` helper, `NetworkException` on mismatch |

---

### Key Link Verification

| From | To | Via | Status | Details |
|------|----|-----|--------|---------|
| `AndroidManifest.xml <application>` | `android:allowBackup` | attribute | WIRED | Line 11 confirmed |
| `AndroidManifest.xml deep link <data>` | `android:host="subscription"` | sibling `<data>` element | WIRED | Line 38 confirmed |
| `register_screen.dart` password validator | `l10n.passwordTooShort` | `AppLocalizations.of(context)` | WIRED | Line 178 |
| `login_screen.dart` email validator | email regex | `RegExp` | WIRED | Line 258 |
| `items_list_screen.dart _onImportCsv` | 5 MB guard before File construction | `result.files.single.size` | WIRED | Lines 440–447 |
| `item_form_attachment_section.dart onDraftReady` | 25 MB guard before addQueuedMedia | `File(draft.filePath).lengthSync()` | WIRED | Lines 94–105 |
| `app_router.dart GoRoute ':id' builder` | `SubscriptionTrackerDetailScreen` | UUID regex guard | WIRED | Lines 500–505 |
| `dio_provider.dart dioProvider` | `IOHttpClientAdapter.createHttpClient` | `dio.httpClientAdapter = IOHttpClientAdapter(...)` | WIRED | Lines 81–97 |
| `IOHttpClientAdapter badCertificateCallback` | `environment['PINNED_CERT_SHA256']` | SHA-256 hex comparison in `kReleaseMode` block | WIRED | Lines 75–86 |

---

### Data-Flow Trace (Level 4)

Not applicable — this phase delivers validators, guards, and security config (no dynamic data rendering). All artifacts are control-flow gates, not data display components.

---

### Behavioral Spot-Checks

| Behavior | Command | Result | Status |
|----------|---------|--------|--------|
| `allowBackup=false` in manifest | `grep 'android:allowBackup="false"' AndroidManifest.xml` | 1 match | PASS |
| `android:host="subscription"` present | `grep 'android:host="subscription"' AndroidManifest.xml` | 1 match | PASS |
| `passwordTooShort` in register screen | `grep -c 'passwordTooShort' register_screen.dart` | 1 | PASS |
| Email regex in login screen | `grep -c '\[^@' login_screen.dart` | 1 | PASS |
| CSV size constant in items_list | `grep 'maxCsvBytes' items_list_screen.dart` | 1 match | PASS |
| Attachment guard in item_form_attachment_section | `grep '25 \* 1024 \* 1024' item_form_attachment_section.dart` | 1 match | PASS |
| `_uuidPattern` defined in app_router | `grep -c 'uuidPattern' app_router.dart` | 2 matches (def + use) | PASS |
| `badCertificateCallback` in dio_provider | `grep -c 'badCertificateCallback' dio_provider.dart` | 1 | PASS |
| `PINNED_CERT_SHA256` in env.dart | `grep -c 'PINNED_CERT_SHA256' env.dart` | 2 matches | PASS |

---

### Probe Execution

No probe scripts declared or found for this phase. Step 7c: SKIPPED (no probe scripts).

---

### Requirements Coverage

| Requirement | Source Plan | Description | Status | Evidence |
|-------------|------------|-------------|--------|----------|
| SEC-10 | 73-05 | Certificate pinning for production API (SHA-256) | SATISFIED | `dio_provider.dart` — `IOHttpClientAdapter` + `badCertificateCallback` + `kReleaseMode` guard |
| SEC-11 | 73-01 | `android:allowBackup="false"` in manifest | SATISFIED | `AndroidManifest.xml` line 11 |
| SEC-12 | 73-01 | Deep link intent filter narrowed with `android:host="subscription"` | SATISFIED | `AndroidManifest.xml` lines 37–38 |
| SEC-13 | 73-02 | Password validator enforces 8-char minimum | SATISFIED | `register_screen.dart` line 178, `change_password_screen.dart` line 130 |
| SEC-14 | 73-02 | Email validator uses full regex instead of `contains('@')` | SATISFIED | `register_screen.dart` line 140, `login_screen.dart` line 258 |
| SEC-15 | 73-03 | File upload validates size (≤25 MB attachments, ≤5 MB CSV) | SATISFIED | `items_list_screen.dart` + `item_form_attachment_section.dart` |
| SEC-20 | 73-04 | Deep link validates `subscriptionId` as UUID before processing | SATISFIED | `app_router.dart` lines 500–520 — UUID regex guard on detail and edit routes |

All 7 required requirement IDs (SEC-10, SEC-11, SEC-12, SEC-13, SEC-14, SEC-15, SEC-20) are accounted for. No orphaned requirements found for Phase 73.

---

### Anti-Patterns Found

No `TBD`, `FIXME`, or `XXX` markers found in any phase-modified file. No stubs or placeholder return values detected in security-critical paths.

**Notable observation:** The attachment size guard was implemented in `item_form_attachment_section.dart` (UI layer) rather than `item_form_controller.dart` as the plan originally described as the "simpler alternative." The plan explicitly permitted this: "SIMPLER ALTERNATIVE (prefer this): If the addQueuedMedia call site already has a BuildContext available, move the size check to the call site instead." The guard fires correctly before `widget.onAddQueued` is invoked. This is not a defect.

---

### Human Verification Required

All automated checks pass. The following behavioral verifications require a device or emulator:

#### 1. Password Length Enforcement — Register Screen

**Test:** Open register screen; enter email `test@example.com`, password `abc1234` (7 chars); tap Register.
**Expected:** Inline error "Password must be at least 8 characters" appears under the password field; API call is not made.
**Why human:** Form validator lifecycle requires live widget rendering.

#### 2. Password Length Enforcement — Change Password Screen

**Test:** Open Settings > Change Password; enter valid current password; enter `abc1234` (7 chars) as new password; tap Save.
**Expected:** Inline error "Password must be at least 8 characters" on the new password field only; no API call.
**Why human:** Same reason.

#### 3. Email Format Enforcement — Register Screen

**Test:** Enter `user@` or `notanemail` in the email field; tap Register.
**Expected:** Inline error "Please enter a valid email address"; form does not submit.
**Why human:** Runtime form behavior.

#### 4. Email Format Enforcement — Login Screen

**Test:** Enter `user` (no @) in email; tap Login.
**Expected:** Inline error "Please enter a valid email address"; no login attempted.
**Why human:** Runtime form behavior.

#### 5. CSV Import Size Guard

**Test:** Tap CSV import in Items list; select a file larger than 5 MB from device storage.
**Expected:** SnackBar appears with "File too large — maximum 5 MB for CSV imports"; the import does not proceed (no progress indicator, no items added).
**Why human:** Requires file picker interaction on device.

#### 6. Attachment Size Guard

**Test:** On an item form, attempt to attach a file larger than 25 MB.
**Expected:** SnackBar appears with "File too large — maximum 25 MB for attachments"; file is not added to the attachment list.
**Why human:** Requires `showAttachmentSourceSheet` callback with a large file.

#### 7. Deep Link Rejection — Non-UUID ID

**Test:** Trigger deep link `hoomi://subscription/not-a-uuid` or `hoomi://subscription/../evil` on device.
**Expected:** App opens `SubscriptionTrackerDetailScreen` in an error/not-found state; no crash; no path traversal.
**Why human:** Requires device with intent routing active.

#### 8. Deep Link Acceptance — Valid UUID

**Test:** Trigger `hoomi://subscription/550e8400-e29b-41d4-a716-446655440000` on device.
**Expected:** `SubscriptionTrackerDetailScreen` renders normally, attempting to fetch subscription with that ID.
**Why human:** Requires device with intent routing active.

---

### Gaps Summary

No gaps. All 13 observable truths verified against the codebase. All 7 requirement IDs satisfied. No debt markers. No stubs in security-critical paths.

Status is `human_needed` because 8 behavioral verifications (form validator UX, SnackBar display, deep link routing on device) cannot be confirmed programmatically by grep — they require live widget/device execution.

---

_Verified: 2026-06-14T00:35:00Z_
_Verifier: Claude (gsd-verifier)_
