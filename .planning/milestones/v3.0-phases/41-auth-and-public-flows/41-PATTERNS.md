# Phase 41: Auth & Public Flows - Pattern Map

**Mapped:** 2026-05-20
**Files analyzed:** 9
**Analogs found:** 9 / 9

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|---|---|---|---|---|
| `lib/features/auth/ui/login_screen.dart` | screen | request-response | self (modify) | exact |
| `lib/features/auth/ui/register_screen.dart` | screen | request-response | self (modify) | exact |
| `lib/features/auth/ui/forgot_password_screen.dart` | screen | request-response | `login_screen.dart` | exact |
| `lib/features/auth/ui/two_factor_screen.dart` | screen | request-response | `login_screen.dart` | exact |
| `lib/features/auth/ui/blocked_screen.dart` | screen | request-response + API init | `login_screen.dart` (init) + self (form) | exact |
| `lib/features/auth/data/auth_repository.dart` | repository | request-response | self (modify) | exact |
| `lib/features/auth/models/auth_models.dart` | model | CRUD | self (modify) | exact |
| `lib/features/payments/ui/screens/paywall_screen.dart` | screen | request-response | self (modify) | exact |
| `lib/l10n/app_en.arb` | localization | — | self (extend) | exact |

---

## Pattern Assignments

### Pattern 1: Field-Level Validation with Proper Error Messages

**Problem:** Current validators return field *label* as error (e.g. `l10n.email` = "Email"). Must return
descriptive error string.

**Bug to fix** (`login_screen.dart` lines 253–259 and 288–291, `register_screen.dart` lines 115–119,
133–139, 172–174):
```dart
// WRONG — current pattern in all auth screens
validator: (value) => (value == null || value.trim().isEmpty) ? l10n.email : null,

// CORRECT — Phase 41 pattern (use new l10n keys, D-01)
validator: (value) {
  final trimmed = value?.trim() ?? '';
  if (trimmed.isEmpty) return l10n.loginEmailRequired;
  if (!trimmed.contains('@')) return l10n.loginEmailInvalid;
  return null;
},
```

**Working example** already in `login_screen.dart` lines 173–179 (server URL field):
```dart
validator: (value) {
  final result = validateServerUrl(value ?? '');
  if (!result.isValid) {
    return l10n.invalidServerUrlError;  // descriptive key, not label
  }
  return null;
},
```

**Existing l10n pattern** (`app_en.arb` lines 27, 542, 546, 1454) — copy the naming convention:
```json
"invalidServerUrlError": "Enter a valid server URL starting with http:// or https://.",
"passwordMismatchError": "New password and confirmation do not match.",
"requiredCurrentPasswordError": "Enter your current password.",
"blockedReasonRequired": "Enter a reason before submitting."
```

---

### Pattern 2: Cross-Field Validation (confirm-password)

**Analog:** `register_screen.dart` — add after the password field block.

**Controller declaration** (`register_screen.dart` line 25-26 pattern, add):
```dart
final _confirmPasswordController = TextEditingController();
```

**Dispose** (`register_screen.dart` lines 31-37 pattern):
```dart
_confirmPasswordController.dispose();
```

**Cross-field validator** — reference `_passwordController` from the confirm field's closure:
```dart
validator: (value) {
  if (value == null || value.isEmpty) return l10n.registerConfirmPasswordRequired;
  if (value != _passwordController.text) return l10n.registerPasswordMismatch;
  return null;
},
```

**Form submission unchanged** — `_passwordController.text` is sent; confirm-password is client-only
(`RegisterRequest` model not modified, per D-04).

---

### Pattern 3: Terms/Consent Checkbox with Form Validation

**Analog for checkbox state:** `login_screen.dart` lines 305–315 (`_keepSignedIn` Checkbox).

**Existing Checkbox pattern** (`login_screen.dart` lines 305-315):
```dart
bool _keepSignedIn = false;

Checkbox(
  value: _keepSignedIn,
  onChanged: isSubmitting
      ? null
      : (v) => setState(() => _keepSignedIn = v ?? false),
  fillColor: WidgetStateProperty.resolveWith(
    (states) => states.contains(WidgetState.selected)
        ? colors.accent
        : null,
  ),
),
```

**Terms checkbox with validator** (new pattern for `register_screen.dart`, per D-06):
```dart
bool _termsAccepted = false;

// In Form column, above submit button:
FormField<bool>(
  validator: (_) => _termsAccepted ? null : l10n.registerTermsRequired,
  builder: (field) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      CheckboxListTile(
        value: _termsAccepted,
        onChanged: isSubmitting
            ? null
            : (v) => setState(() => _termsAccepted = v ?? false),
        title: RichText(/* terms link — see Pattern 4 */),
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: EdgeInsets.zero,
      ),
      if (field.errorText != null)
        Padding(
          padding: const EdgeInsets.only(left: 12, top: 4),
          child: Text(
            field.errorText!,
            style: TextStyle(fontSize: 12, color: colors.danger),
          ),
        ),
    ],
  ),
),
```

**Terms link pattern** — copy from `login_screen.dart` lines 355–377 (`TapGestureRecognizer` + `RichText`):
```dart
// Already used for OIDC and "Create Account" links
import 'package:flutter/gestures.dart';
import 'package:url_launcher/url_launcher.dart';

RichText(
  text: TextSpan(
    style: TextStyle(fontSize: 14, color: colors.inkSoft),
    children: [
      TextSpan(text: '${l10n.registerTermsPrefix} '),
      TextSpan(
        text: l10n.termsOfServiceLabel,
        style: TextStyle(fontWeight: FontWeight.w700, color: colors.accent),
        recognizer: TapGestureRecognizer()
          ..onTap = () => launchUrl(
                Uri.parse(kTermsOfServiceUrl),
                mode: LaunchMode.externalApplication,
              ),
      ),
    ],
  ),
),
```

---

### Pattern 4: API-Driven State Loading on Screen Init

**Best analog:** `login_screen.dart` lines 47–59 — `_loadOidcProviders()` called from `initState`,
silent failure, `if (mounted) setState(...)`.

```dart
// login_screen.dart lines 47-59
@override
void initState() {
  super.initState();
  _loadOidcProviders();
}

Future<void> _loadOidcProviders() async {
  try {
    final providers =
        await ref.read(authRepositoryProvider).fetchOidcProviders();
    if (mounted) setState(() => _oidcProviders = providers);
  } catch (_) {
    // Silent failure — OIDC section simply won't appear
  }
}
```

**Apply to `blocked_screen.dart`** — add `_loadUnblockRequest()` following this exact structure.
State variable: `UnblockRequest? _unblockRequest` (null = no request or fetch failed).
Per D-08 and D-09: silent failure shows form (same as null state).

```dart
// New pattern for blocked_screen.dart
UnblockRequest? _unblockRequest;
bool _isLoadingRequest = true;

@override
void initState() {
  super.initState();
  _loadUnblockRequest();
}

Future<void> _loadUnblockRequest() async {
  try {
    final request =
        await ref.read(authRepositoryProvider).fetchUnblockRequest();
    if (mounted) setState(() {
      _unblockRequest = request;
      _isLoadingRequest = false;
    });
  } catch (_) {
    // Silent — treat as no request (show form)
    if (mounted) setState(() => _isLoadingRequest = false);
  }
}
```

**Secondary analog:** `global_search_overlay.dart` lines 66–77 — same `initState` → async method →
`if (mounted) setState(...)` pattern.

---

### Pattern 5: Freezed Model with Enum Field

**Analog:** `lib/features/items/models/item_models.dart` lines 280–301 — `BulkEditAction` enum with
`@JsonValue` + `BulkEditRequest` Freezed model using that enum as a required field.

```dart
// item_models.dart lines 280-301
enum BulkEditAction {
  @JsonValue('set_location')
  setLocation,
  @JsonValue('add_tags')
  addTags,
  @JsonValue('remove_tags')
  removeTags,
  @JsonValue('set_field')
  setField,
}

@freezed
class BulkEditRequest with _$BulkEditRequest {
  const factory BulkEditRequest({
    required List<String> itemIds,
    required BulkEditAction action,
    required String value,
  }) = _BulkEditRequest;

  factory BulkEditRequest.fromJson(Map<String, dynamic> json) =>
      _$BulkEditRequestFromJson(json);
}
```

**Apply to `auth_models.dart`** — add `UnblockStatus` enum with `@JsonValue` annotations and
`UnblockRequest` Freezed class (per D-10):

```dart
// New in auth_models.dart (after existing models)
enum UnblockStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('denied')
  denied,
}

@freezed
class UnblockRequest with _$UnblockRequest {
  const factory UnblockRequest({
    required UnblockStatus status,
    String? reason,
  }) = _UnblockRequest;

  factory UnblockRequest.fromJson(Map<String, dynamic> json) =>
      _$UnblockRequestFromJson(json);
}
```

After adding: run `flutter pub run build_runner build --delete-conflicting-outputs`.

---

### Pattern 6: Loading/Processing Overlay on a Screen

**Best analog:** `global_search_overlay.dart` lines 63, 104, 115, 200–203 — `_isLoading` bool drives
inline `LinearProgressIndicator` at top of content area.

```dart
// global_search_overlay.dart lines 200-203
if (_isLoading) {
  const LinearProgressIndicator(minHeight: 2),
},
```

**Secondary analog:** `dashboard_screen.dart` lines 113–116 — `LinearProgressIndicator` + `SizedBox`
gap conditionally rendered in column:
```dart
if (state.isRefreshing) ...[
  const LinearProgressIndicator(),
  const SizedBox(height: HoomiSpacing.md),
],
```

**Apply to `paywall_screen.dart`** — add `_isPurchasing` bool state (per D-12/D-13). After tier cards,
before restore button:
```dart
bool _isPurchasing = false;

// In Scaffold body Column, above tier cards:
if (_isPurchasing) ...[
  const LinearProgressIndicator(),
  const SizedBox(height: HoomiSpacing.sm),
  Center(child: Text(l10n.payActivating,
      style: TextStyle(fontSize: 13, color: colors.inkSoft))),
  const SizedBox(height: HoomiSpacing.md),
],
```

Set `_isPurchasing = true` after `_purchasePremium()` succeeds (no exception thrown). Clear when
`ref.watch(subscriptionStatusNotifierProvider)` resolves to premium tier — watch the provider in
`build()` already present at line 37; add tier-change check via `ref.listen`.

---

### Pattern 7: Repository Method — GET returning nullable model

**Analog:** `auth_repository.dart` lines 77–94 (`fetchOidcProviders`) — try/catch returning empty list
on error. For `fetchUnblockRequest` returning `UnblockRequest?`, follow the same guard pattern but
return null on 404:

```dart
// auth_repository.dart lines 77-94 — silent-failure pattern
Future<List<OidcProvider>> fetchOidcProviders() async {
  try {
    final r = await _guard(
      () => _dio.get<dynamic>('/api/v1/auth/providers'),
    );
    // ... parse ...
  } catch (_) {
    return [];
  }
}
```

**New method for `auth_repository.dart`:**
```dart
Future<UnblockRequest?> fetchUnblockRequest() async {
  try {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        '/api/v1/users/self/unblock-request',
      ),
    );
    return UnblockRequest.fromJson(r.data ?? const {});
  } catch (_) {
    return null;
  }
}
```

---

## Shared Patterns

### Field Decoration
**Source:** `login_screen.dart` lines 75–102 (`_fieldDecoration` method)
**Apply to:** All new/modified TextFormField blocks in all auth screens
- `borderRadius: BorderRadius.circular(16)`
- `fillColor: colors.surfaceAlt`
- `errorBorder` uses `colors.danger`
- `focusedBorder` uses `colors.accent, width: 1.5`

### Label + Field Column Structure
**Source:** `login_screen.dart` lines 230–262, `register_screen.dart` lines 106–121
**Apply to:** All new fields (confirm-password, terms label)
```dart
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(l10n.someLabel.toUpperCase(), style: labelStyle),
    const SizedBox(height: 4),
    TextFormField(...),
  ],
),
```

### Error Banner
**Source:** `blocked_screen.dart` lines 112–115
**Apply to:** All screens showing backend errors
```dart
if (_error != null) ...[
  AuthErrorBanner(message: _error!),
  const SizedBox(height: HoomiSpacing.md),
],
```

### Submit Guard Pattern
**Source:** `login_screen.dart` lines 480–482, `blocked_screen.dart` lines 33–35
**Apply to:** All `_submit()` methods
```dart
Future<void> _submit() async {
  if (!_formKey.currentState!.validate()) return;
  // ...
}
```

### l10n ARB — Validation Error Keys (no placeholders)
**Source:** `app_en.arb` lines 27, 542, 546, 1454
```json
"loginEmailRequired": "Enter your email address.",
"loginEmailInvalid": "Enter a valid email address.",
"loginPasswordRequired": "Enter your password."
```

### l10n ARB — ICU Placeholder Key
**Source:** `app_en.arb` lines 972–979
```json
"blockedDeniedBody": "Your request was denied: {reason}",
"@blockedDeniedBody": {
  "placeholders": {
    "reason": { "type": "String" }
  }
}
```

---

## No Analog Found

All patterns have existing analogs in the codebase.

---

## Metadata

**Analog search scope:** `lib/features/auth/`, `lib/features/payments/`, `lib/features/search/`,
`lib/features/dashboard/`, `lib/features/notifications/`, `lib/features/items/models/`
**Files scanned:** ~15
**Pattern extraction date:** 2026-05-20
