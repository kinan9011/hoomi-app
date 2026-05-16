# Phase 22: Profile — Security and Account Management - Pattern Map

**Mapped:** 2026-05-16
**Files analyzed:** 13 new/modified files
**Analogs found:** 13 / 13

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|---|---|---|---|---|
| `lib/features/profile/models/security_models.dart` | model | transform | `lib/features/settings/models/settings_models.dart` | exact |
| `lib/features/profile/data/security_repository.dart` | service | request-response | `lib/features/settings/data/settings_repository.dart` | exact |
| `lib/features/profile/data/security_controller.dart` | controller | request-response | `lib/features/analytics/data/analytics_controller.dart` | exact |
| `lib/features/profile/ui/security_screen.dart` | component | request-response | `lib/features/reports/ui/reports_screen.dart` | role-match |
| `lib/features/profile/ui/widgets/security_totp_section.dart` | component | request-response | `lib/features/auth/ui/two_factor_screen.dart` | role-match |
| `lib/features/profile/ui/widgets/security_webauthn_section.dart` | component | request-response | `lib/features/profile/ui/profile_screen.dart` | role-match |
| `lib/features/profile/ui/widgets/security_auth_links_section.dart` | component | request-response | `lib/features/profile/ui/profile_screen.dart` | role-match |
| `lib/features/profile/ui/widgets/security_danger_zone.dart` | component | request-response | `lib/features/profile/ui/profile_screen.dart` | role-match |
| `lib/features/profile/ui/profile_screen.dart` | component | request-response | `lib/features/profile/ui/profile_screen.dart` | exact (modify) |
| `lib/core/routing/app_router.dart` | config | request-response | `lib/core/routing/app_router.dart` | exact (modify) |
| `lib/l10n/app_en.arb` | config | transform | existing arb files | exact (modify) |
| `lib/l10n/app_ar.arb` | config | transform | existing arb files | exact (modify) |
| `test/features/profile/security_controller_test.dart` | test | request-response | `test/helpers/mock_settings_repository.dart` | role-match |

---

## Pattern Assignments

### `lib/features/profile/models/security_models.dart` (model, transform)

**Analog:** `lib/features/settings/models/settings_models.dart`

**Imports pattern** (lines 1-6):
```dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'security_models.freezed.dart';
part 'security_models.g.dart';
```

**Core freezed model pattern** (settings_models.dart lines 10-19):
```dart
@freezed
class UserUpdateRequest with _$UserUpdateRequest {
  const factory UserUpdateRequest({
    required String name,
    required String email,
  }) = _UserUpdateRequest;

  factory UserUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$UserUpdateRequestFromJson(json);
}
```

**Apply this pattern for all four models:**
- `TotpSetupResponse` — fields: `required String secret`, `required String qrCodeURI`
- `TwoFactorStatus` — fields: `required bool totpEnabled`, `required int webauthnCount`, `required int recoveryCodesRemaining`
- `AuthLink` — fields: `required String id`, `required String userId`, `required String providerSlug`, `required String providerEmail`, `required DateTime createdAt`, `required DateTime updatedAt`
- `WebAuthnCredential` — fields: `required String id`, `required String attestationType`, `required int signCount`, `required String name`, `DateTime? lastUsedAt`, `required DateTime createdAt`

**Note:** `WebAuthnCredential` is defined but unused in Phase 22 (no GET list endpoint — see RESEARCH.md Pitfall 2).

---

### `lib/features/profile/data/security_repository.dart` (service, request-response)

**Analog:** `lib/features/settings/data/settings_repository.dart`

**Imports + provider pattern** (settings_repository.dart lines 1-11):
```dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../models/security_models.dart';

final securityRepositoryProvider = Provider<SecurityRepository>((ref) {
  return SecurityRepository(ref.read(dioProvider));
});
```

**_guard() pattern** (settings_repository.dart lines 55-65):
```dart
Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (de) {
    // If an interceptor already mapped the error to a typed exception, re-throw it.
    final inner = de.error;
    if (inner is Exception) throw inner;
    // Otherwise map from the raw DioException so the original is never swallowed.
    throw ApiErrorMapper.map(de);
  }
}
```

**Simple GET + parse pattern** (settings_repository.dart lines 19-23):
```dart
Future<AuthUser> fetchProfile() async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>('/api/v1/users/self'),
  );
  return WrappedAuthUser.fromJson(response.data ?? const {}).item;
}
```

**204 No Content pattern** (settings_repository.dart lines 42-52):
```dart
Future<void> changePassword({...}) async {
  await _guard(
    () => _dio.put<void>(
      '/api/v1/users/change-password',
      data: {'current': current, 'new': newPassword},
    ),
  );
  // Returns 204 No Content — no body to parse.
}
```

**Key parsing rules for SecurityRepository** (RESEARCH.md Pitfalls 1/3/4):
```dart
// fetch2FAStatus: TwoFactorStatus.fromJson(r.data ?? const {})
// setupTotp: TotpSetupResponse.fromJson(r.data ?? const {})
// verifyTotp: (r.data?['recoveryCodes'] as List? ?? []).cast<String>()    // key: recoveryCodes
// regenerateRecoveryCodes: (r.data?['codes'] as List? ?? []).cast<String>()  // key: codes (different!)
// fetchAuthLinks: (r.data?['items'] as List? ?? []).map((e) => AuthLink.fromJson(e))
// disableTotp / deleteSelf / deleteAuthLink: _dio.delete<void>(...) — 204 no parse
```

**OIDC initiate link special case** (RESEARCH.md Pitfall 6):
```dart
// POST /users/self/auth-links/{slug} returns 302 redirect.
// Use followRedirects: false, capture Location header, open with url_launcher.
// This is best-effort — do not let Dio follow the redirect in-process.
```

---

### `lib/features/profile/data/security_controller.dart` (controller, request-response)

**Analog:** `lib/features/analytics/data/analytics_controller.dart`

**State class + copyWith pattern** (analytics_controller.dart lines 30-116):
```dart
class AnalyticsState {
  const AnalyticsState({
    required this.tagStats,
    // ...more required fields
    this.isRefreshing = false,
  });

  const AnalyticsState.initial()
    : tagStats = const DashboardSection<List<TagStat>>.initial(),
      // ...
      isRefreshing = false;

  AnalyticsState copyWith({
    DashboardSection<List<TagStat>>? tagStats,
    // ...
    bool? isRefreshing,
  }) {
    return AnalyticsState(
      tagStats: tagStats ?? this.tagStats,
      // ...
    );
  }
}
```

**SecurityState shape to build** (following this pattern):
```dart
enum TotpStep { idle, setup, verify, enabled }

class SecurityState {
  const SecurityState({
    required this.status,          // AsyncValue<TwoFactorStatus>
    required this.authLinks,       // AsyncValue<List<AuthLink>>
    this.totpStep = TotpStep.idle,
    this.pendingSetup,             // TotpSetupResponse?
    this.recoveryCodes,            // List<String>?
    this.isDeleting = false,
    this.sectionError,             // String?
  });

  const SecurityState.initial()
    : status = const AsyncLoading(),
      authLinks = const AsyncLoading(),
      totpStep = TotpStep.idle,
      pendingSetup = null,
      recoveryCodes = null,
      isDeleting = false,
      sectionError = null;

  SecurityState copyWith({...}) => SecurityState(...);
}
```

**Provider declaration pattern** (analytics_controller.dart lines 119-124):
```dart
final analyticsControllerProvider =
    StateNotifierProvider<AnalyticsController, AnalyticsState>((ref) {
      return AnalyticsController(
        repository: ref.read(analyticsRepositoryProvider),
      )..load();
    });
```

**SecurityController provider — add authController dependency** (profile_controller.dart lines 8-16):
```dart
final securityControllerProvider =
    StateNotifierProvider<SecurityController, SecurityState>((ref) {
      return SecurityController(
        repository: ref.read(securityRepositoryProvider),
        authController: ref.read(authControllerProvider.notifier),
      )..load();
    });
```

**Controller class + load() parallel fetch pattern** (analytics_controller.dart lines 126-167):
```dart
class AnalyticsController extends StateNotifier<AnalyticsState> {
  AnalyticsController({required AnalyticsRepository repository})
    : _repository = repository,
      super(const AnalyticsState.initial());

  final AnalyticsRepository _repository;

  Future<void> load() async {
    state = state.copyWith(
      tagStats: DashboardSection<List<TagStat>>.loading(...),
      // ...set each section to loading
    );

    await Future.wait([
      _loadTagStats(),
      _loadLocationStats(),
      // ...
    ]);
  }
```

**Per-section load with isolated error** (analytics_controller.dart lines 251-267):
```dart
Future<void> _loadTagStats() async {
  try {
    final data = await _repository.fetchTagStats();
    state = state.copyWith(
      tagStats: data.isEmpty
          ? DashboardSection<List<TagStat>>.empty(data: data)
          : DashboardSection<List<TagStat>>.loaded(data),
    );
  } catch (error) {
    state = state.copyWith(
      tagStats: DashboardSection<List<TagStat>>.failure(
        error,
        previousData: state.tagStats.data,
      ),
    );
  }
}
```

**SecurityController: simpler AsyncValue pattern** (profile_controller.dart lines 29-37):
```dart
// For SecurityController's _loadStatus() use AsyncValue directly:
Future<void> _loadStatus() async {
  try {
    final data = await _repository.fetch2FAStatus();
    state = state.copyWith(status: AsyncData(data));
  } catch (error, stack) {
    state = state.copyWith(status: AsyncError(error, stack));
  }
}
```

**Post-delete logout pattern** (auth_controller.dart lines 207-216):
```dart
Future<void> logout() async {
  try {
    await _repository.logout();
  } catch (_) {
    // Local logout still wins even if the backend call fails.
  } finally {
    await _clearSession();
    state = const AuthState(status: AuthStatus.unauthenticated);
  }
}
// SecurityController.deleteAccount() calls:
// await _authController.logout();
// Router auto-redirects to /login via GoRouter refreshListenable.
```

---

### `lib/features/profile/ui/security_screen.dart` (component, request-response)

**Analog:** `lib/features/reports/ui/reports_screen.dart`

**ConsumerWidget screen shell pattern** (reports_screen.dart lines 15-64):
```dart
class ReportsScreen extends ConsumerWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.reportsTitle)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(hPad, HoomiSpacing.lg, hPad, HoomiSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // section widgets
            ],
          ),
        ),
      ),
    );
  }
}
```

**SecurityScreen variation — use ConsumerStatefulWidget for pull-to-refresh:**
```dart
// Use ConsumerStatefulWidget (not ConsumerWidget) to support RefreshIndicator.
// Section ordering per CONTEXT.md:
// 1. SecurityTotpSection
// 2. SecurityWebAuthnSection
// 3. SecurityAuthLinksSection
// 4. SecurityDangerZone
```

**Error banner reuse pattern** (two_factor_screen.dart lines 43-46, auth_error_banner.dart):
```dart
// AuthErrorBanner is a simple Container with errorContainer background color.
// Import from lib/features/auth/ui/auth_error_banner.dart.
// Usage:
if (state.sectionError != null)
  AuthErrorBanner(message: state.sectionError!),
```

---

### `lib/features/profile/ui/widgets/security_totp_section.dart` (component, request-response)

**Analog:** `lib/features/auth/ui/two_factor_screen.dart`

**ConsumerStatefulWidget pattern** (two_factor_screen.dart lines 11-28):
```dart
class TwoFactorScreen extends ConsumerStatefulWidget {
  const TwoFactorScreen({super.key});

  @override
  ConsumerState<TwoFactorScreen> createState() => _TwoFactorScreenState();
}

class _TwoFactorScreenState extends ConsumerState<TwoFactorScreen> {
  final _totpController = TextEditingController();

  @override
  void dispose() {
    _totpController.dispose();
    super.dispose();
  }
```

**Pinput widget pattern** (two_factor_screen.dart lines 74-84):
```dart
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(l10n.twoFactorCodeLabel, style: Theme.of(context).textTheme.labelLarge),
    const SizedBox(height: HoomiSpacing.sm),
    Pinput(controller: _totpController, length: 6),
  ],
)
```

**State-driven conditional rendering pattern** (two_factor_screen.dart lines 68-84):
```dart
// Switch view based on state (recovery vs totp) — same approach for TotpStep enum:
if (_useRecoveryCode)
  TextField(controller: _recoveryController, ...)
else
  Column(children: [
    Text(l10n.twoFactorCodeLabel, ...),
    Pinput(controller: _totpController, length: 6),
  ]),
```

**QrImageView pattern** (RESEARCH.md code examples — from label_sheet_card.dart line 304):
```dart
import 'package:qr_flutter/qr_flutter.dart';

QrImageView(
  data: state.pendingSetup!.qrCodeURI,
  version: QrVersions.auto,
  size: 200.0,
)
```

**Section imports block for TOTP section:**
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinput/pinput.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/security_controller.dart';
import '../../../../features/auth/ui/auth_error_banner.dart';
```

---

### `lib/features/profile/ui/widgets/security_webauthn_section.dart` (component, request-response)

**Analog:** `lib/features/profile/ui/profile_screen.dart`

**ListTile section pattern** (profile_screen.dart lines 91-100):
```dart
ListTile(
  leading: const Icon(Icons.person_outline),
  title: Text(l10n.displayNameLabel),
  subtitle: Text(user.name),
),
```

**Note:** Phase 22 shows count from `TwoFactorStatus.webauthnCount` + "coming soon" placeholder card. No delete action wired (backend returns 501). No GET list endpoint exists.

---

### `lib/features/profile/ui/widgets/security_auth_links_section.dart` (component, request-response)

**Analog:** `lib/features/profile/ui/profile_screen.dart`

**Dismissible/trailing action ListTile pattern:**
```dart
// Use ListTile with trailing IconButton for unlink action.
// Add-link button uses url_launcher (OIDC 302 redirect — Pitfall 6).
// Wrap list in state.authLinks.when(data:, loading:, error:).
```

---

### `lib/features/profile/ui/widgets/security_danger_zone.dart` (component, request-response)

**Analog:** `lib/features/auth/ui/two_factor_screen.dart` (AlertDialog with form)

**AlertDialog with TextField + loading pattern:**
```dart
// Show via showDialog<void>(context: context, builder: ...).
// Dialog contains: Text description, TextField for email input,
// FilledButton (disabled while isDeleting), loading spinner overlay.
// On confirm: ref.read(securityControllerProvider.notifier).deleteAccount().
// Controller calls logout() after 204 — GoRouter redirects automatically.
```

**isSubmitting disable pattern** (two_factor_screen.dart lines 87-91):
```dart
FilledButton(
  onPressed: isSubmitting ? null : _submit,
  child: Text(
    isSubmitting ? l10n.twoFactorLoading : l10n.verifyLoginCode,
  ),
),
```

---

### `lib/features/profile/ui/profile_screen.dart` (component, modify)

**Analog:** itself — `lib/features/profile/ui/profile_screen.dart`

**ListTile navigation pattern** (profile_screen.dart lines 91-100, and app_router.dart line 59):
```dart
// Add after the existing email ListTile (line 101 area):
ListTile(
  leading: const Icon(Icons.security_outlined),
  title: Text(l10n.securityTitle),
  trailing: const Icon(Icons.chevron_right),
  onTap: () => context.push(AppRoutes.profileSecurity),
),
```

**context.push pattern** (profile_screen.dart line 59 via settings):
```dart
onPressed: () => context.push('/settings/edit-profile'),
// Pattern: context.push(AppRoutes.profileSecurity)
```

---

### `lib/core/routing/app_router.dart` (config, modify)

**Analog:** itself — `lib/core/routing/app_router.dart`

**GoRoute child with routes: [...] pattern** (app_router.dart lines 133-149 — settings sub-routes):
```dart
GoRoute(
  path: AppRoutes.settings,
  builder: (context, state) => const SettingsScreen(),
  routes: [
    GoRoute(
      path: 'change-password',
      builder: (context, state) => const ChangePasswordScreen(),
    ),
    GoRoute(
      path: 'edit-profile',
      builder: (context, state) => const EditProfileScreen(),
    ),
    GoRoute(
      path: 'about',
      builder: (context, state) => const AboutScreen(),
    ),
  ],
),
```

**Apply to profile branch** (app_router.dart lines 274-281):
```dart
// CURRENT:
GoRoute(
  path: AppRoutes.profile,
  builder: (context, state) => const ProfileScreen(),
),

// CHANGE TO:
GoRoute(
  path: AppRoutes.profile,
  builder: (context, state) => const ProfileScreen(),
  routes: [
    GoRoute(
      path: 'security',   // resolves to /profile/security
      builder: (context, state) => const SecurityScreen(),
    ),
  ],
),
```

**AppRoutes constant pattern** (app_router.dart lines 290-324):
```dart
// Add to AppRoutes abstract class:
static const profileSecurity = '/profile/security';
```

**_protectedPaths addition** (app_router.dart lines 339-364):
```dart
// Add to _protectedPaths set:
AppRoutes.profileSecurity,
```

**_isProtectedPath addition** (app_router.dart lines 380-385):
```dart
bool _isProtectedPath(String path) {
  return _protectedPaths.contains(path) ||
      path.startsWith('${AppRoutes.items}/') ||
      path.startsWith('${AppRoutes.settings}/') ||
      path.startsWith('${AppRoutes.templates}/') ||
      path.startsWith('${AppRoutes.profile}/');   // ADD THIS LINE
}
```

**Import addition** (app_router.dart lines 22-24 area):
```dart
import '../../features/profile/ui/security_screen.dart';
```

---

### `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb` (config, modify)

**Analog:** existing ARB files (same key-value format)

**ARB key groups to add (~38 keys):**
```
Screen/section headers (5): securityTitle, securityTotpSection, securityWebAuthnSection, securityLinkedAccountsSection, securityDangerZone
TOTP flow (10): securityTotpDisabled, securityTotpEnabled, securityTotpSetup, securityTotpScan, securityTotpEnterCode, securityTotpEnable, securityTotpDisable, securityTotpVerifying, securityTotpRecoveryCodesTitle, securityTotpCopyAll
Recovery codes (4): securityRecoveryCodesRemaining, securityRecoveryCodesRegenerate, securityRecoveryCodesRegenerating, securityRecoveryCodesWarning
WebAuthn (4): securityWebAuthnCount, securityWebAuthnComingSoon, securityWebAuthnNoKeys, securityWebAuthnDeleteKey
Auth links (5): securityLinkedAccountsNone, securityLinkedAccountsUnlink, securityLinkedAccountsUnlinking, securityLinkedAccountsAdd, securityLinkedAccountsLastMethodError
Danger zone (7): securityDeleteAccount, securityDeleteAccountTitle, securityDeleteAccountBody, securityDeleteAccountConfirmLabel, securityDeleteAccountConfirmHint, securityDeleteAccountConfirm, securityDeleteAccountDeleting
Shared/errors (3): securityLoadError, securityLoadRetry, securityActionError
```

---

### `test/features/profile/security_controller_test.dart` (test, request-response)

**Analog:** `test/helpers/mock_settings_repository.dart` + `test/core/api/app_exception_test.dart`

**Mock pattern** (mock_settings_repository.dart):
```dart
import 'package:mocktail/mocktail.dart';
import 'package:hoomi_app/features/profile/data/security_repository.dart';

class MockSecurityRepository extends Mock implements SecurityRepository {}
class MockAuthController extends Mock implements AuthController {}
```

**Controller unit test structure:**
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

void main() {
  late MockSecurityRepository mockRepo;
  late MockAuthController mockAuth;
  late ProviderContainer container;

  setUp(() {
    mockRepo = MockSecurityRepository();
    mockAuth = MockAuthController();
    container = ProviderContainer(
      overrides: [
        securityRepositoryProvider.overrideWithValue(mockRepo),
        authControllerProvider.overrideWith((_) => mockAuth),
      ],
    );
  });

  tearDown(() => container.dispose());

  // SEC-01: 2FA status loads on screen open
  test('load() populates status from repository', () async {
    when(() => mockRepo.fetch2FAStatus()).thenAnswer(
      (_) async => const TwoFactorStatus(
        totpEnabled: false, webauthnCount: 0, recoveryCodesRemaining: 8,
      ),
    );
    when(() => mockRepo.fetchAuthLinks()).thenAnswer((_) async => []);

    final controller = container.read(securityControllerProvider.notifier);
    await controller.load();

    final state = container.read(securityControllerProvider);
    expect(state.status, isA<AsyncData<TwoFactorStatus>>());
  });
}
```

**Test coverage targets (SEC-01 through SEC-08):**
```
SEC-01: load() → status is AsyncData<TwoFactorStatus>
SEC-02: setupTotp() → state.totpStep == TotpStep.setup, pendingSetup != null
SEC-03: verifyTotp(code) → state.recoveryCodes != null, totpStep == TotpStep.enabled
SEC-04: disableTotp() → state.totpStep == TotpStep.idle
SEC-05: load() → authLinks is AsyncData with decoded Results wrapper items
SEC-06: deleteAuthLink(id) → item removed from state.authLinks data
SEC-07: deleteAccount() → mockAuth.logout() called after repository.deleteSelf()
SEC-08: regenerateRecoveryCodes() → uses 'codes' key not 'recoveryCodes'
```

---

## Shared Patterns

### Authentication Guard
**Source:** `lib/core/routing/app_router.dart` lines 339-385
**Apply to:** `app_router.dart` modifications only
```dart
// _protectedPaths ensures unauthenticated redirect to /login?from=...
// _isProtectedPath must include path.startsWith('${AppRoutes.profile}/') for sub-routes
const _protectedPaths = <String>{
  // ...existing paths...
  AppRoutes.profileSecurity,   // ADD
};

bool _isProtectedPath(String path) {
  return _protectedPaths.contains(path) ||
      path.startsWith('${AppRoutes.items}/') ||
      path.startsWith('${AppRoutes.settings}/') ||
      path.startsWith('${AppRoutes.templates}/') ||
      path.startsWith('${AppRoutes.profile}/');  // ADD
}
```

### Error Handling (_guard + AuthErrorBanner)
**Source:** `lib/features/settings/data/settings_repository.dart` lines 55-65 + `lib/features/auth/ui/auth_error_banner.dart`
**Apply to:** `security_repository.dart` (all methods), all section widgets (banner display)
```dart
// Repository: wrap every _dio call in _guard().
// Widget: show AuthErrorBanner when state.sectionError != null.
// Import path: '../../../features/auth/ui/auth_error_banner.dart' (from security_screen.dart)
//              '../../../../features/auth/ui/auth_error_banner.dart' (from section widgets)
```

### Riverpod StateNotifier Provider
**Source:** `lib/features/analytics/data/analytics_controller.dart` lines 119-124
**Apply to:** `security_controller.dart`
```dart
final securityControllerProvider =
    StateNotifierProvider<SecurityController, SecurityState>((ref) {
      return SecurityController(
        repository: ref.read(securityRepositoryProvider),
        authController: ref.read(authControllerProvider.notifier),
      )..load();
    });
```

### Localization Access
**Source:** `lib/features/profile/ui/profile_screen.dart` line 19 / `lib/features/auth/ui/two_factor_screen.dart` line 32
**Apply to:** All UI files
```dart
final l10n = AppLocalizations.of(context)!;
```

### HoomiSpacing Constants
**Source:** `lib/features/auth/ui/two_factor_screen.dart` lines 67, 80, 85
**Apply to:** All UI files
```dart
// Use HoomiSpacing.sm (8), .md (16), .lg (24), .xl (32), .xs (4)
import '../../../core/theme/hoomi_spacing.dart';
```

### Post-Action Logout (account delete)
**Source:** `lib/features/auth/auth_controller.dart` lines 207-216
**Apply to:** `security_controller.dart` deleteAccount() method
```dart
// After repository.deleteSelf() succeeds:
await _authController.logout();
// logout() sets AuthStatus.unauthenticated → GoRouter refreshListenable fires → /login redirect.
// No manual context.go() needed in the widget.
```

---

## No Analog Found

All files have analogs. No entries needed here.

---

## Key Anti-Patterns (from RESEARCH.md — copy into plan actions)

| Anti-Pattern | File Affected | Correct Approach |
|---|---|---|
| Parse TOTP verify as TwoFactorStatus | security_repository.dart | Use `r.data?['recoveryCodes'] as List` |
| Use `'codes'` key for verifyTotp | security_repository.dart | `'codes'` is for regenerate; `'recoveryCodes'` is for verify |
| Call GET /webauthn/credentials list | security_repository.dart | Endpoint does not exist — use count from TwoFactorStatus |
| Wire WebAuthn delete button | security_webauthn_section.dart | Backend returns 501 — show placeholder only |
| Let Dio follow OIDC 302 in-process | security_repository.dart | `followRedirects: false`, capture Location, open with url_launcher |
| Skip _protectedPaths for /profile/security | app_router.dart | Add constant + startsWith check |
| Navigate to /login after delete manually | security_danger_zone.dart | Call authController.logout() — router handles redirect |

---

## Metadata

**Analog search scope:** `lib/features/analytics/`, `lib/features/profile/`, `lib/features/settings/`, `lib/features/auth/`, `lib/features/reports/`, `lib/core/routing/`, `test/`
**Files scanned:** 10 source files read directly
**Pattern extraction date:** 2026-05-16
