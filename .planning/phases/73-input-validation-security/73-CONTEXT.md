# Phase 73: Input Validation & Security - Context

**Gathered:** 2026-06-14
**Status:** Ready for planning
**Mode:** Auto-generated (--auto, smart discuss)

<domain>
## Phase Boundary

The app validates all user inputs before sending them to the backend, deep links are narrowed to prevent hijacking, and certificate pinning protects production API traffic.

Requirements: SEC-10, SEC-11, SEC-12, SEC-13, SEC-14, SEC-15, SEC-20

</domain>

<decisions>
## Implementation Decisions

### Certificate Pinning (SEC-10)
- Implement via custom `HttpClient.badCertificateCallback` in Dio's `HttpClientAdapter` — no new package dependency
- Store pinned SHA-256 fingerprint in `Env` class (consistent with existing env config pattern)
- Pinning active in release mode only (`kReleaseMode`); debug builds bypass (aligns with existing `network_security_config.xml` debug-overrides)
- Pinning failure throws `AppException` with code `'certificate_pinning_failed'`

### Input Validation Patterns (SEC-13, SEC-14)
- Validators stay inline in widget (consistent with `register_screen.dart` existing pattern)
- Password min-length (8 chars) and proper email regex errors added to l10n ARB files
- Both register screen AND login screen email validators upgraded to full regex
- Change-password flow: check `settings` / `profile` screens; add 8-char validation wherever password change UI exists

### File Size Validation (SEC-15)
- Validate file size in `item_form_controller.dart` before queuing media/attachment (controller-layer, consistent with `ItemFormValidationErrors`)
- Limits: 25 MB for attachments, 5 MB for CSV imports
- Rejection feedback via SnackBar (consistent with other upload error handling in the codebase)
- Validation happens before `MultipartFile` / `FormData` construction

### UUID Deep Link Validation (SEC-20)
- Validate `subscriptionId` path parameter in GoRouter builder callback (fail fast before constructing screen)
- UUID pattern: `[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}`
- Invalid UUID → render `SubscriptionTrackerDetailScreen` with an error state (consistent with how other detail screens handle bad IDs)

### Android Manifest & Backup (SEC-11, SEC-12)
- Add `android:allowBackup="false"` to `<application>` in `AndroidManifest.xml`
- Narrow deep link intent filter: add `android:host="subscription"` to existing `<data android:scheme="hoomi"/>` element

### Claude's Discretion
- Exact SHA-256 fingerprint value in Env will be a placeholder string (`"REPLACE_WITH_PRODUCTION_CERT_SHA256"`) — actual fingerprint set at build time via CI env var
- If no change-password screen exists, add a TODO comment in the relevant settings screen noting SEC-13 applies there

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/core/api/dio_provider.dart` — Dio provider with interceptors; cert pinning added here via `(dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient`
- `lib/core/env.dart` — Env class with static constants; add `pinnedCertFingerprint`
- `lib/features/auth/ui/register_screen.dart` — has inline `validator:` callbacks on `TextFormField`; upgrade email regex and add password length check
- `lib/core/routing/app_router.dart` — subscription detail route at line ~496 uses `s.pathParameters['id']!`; add UUID validation here
- `android/app/src/main/AndroidManifest.xml` — add allowBackup + narrow deep link host
- `lib/features/items/data/item_form_controller.dart` — file queuing logic; add size guard before `ItemMediaUploadDraft` construction

### Established Patterns
- `ItemFormValidationErrors` pattern for controller-layer validation
- `AppException` class for error codes
- `l10n/app_en.arb` + `l10n/app_ar.arb` for all user-visible strings
- `kReleaseMode` used elsewhere for prod-only behavior guards
- Inline `validator:` functions on `TextFormField` (not a shared utility class)

### Integration Points
- `dio_provider.dart` → `lib/core/api/` — cert pinning wired here
- `app_router.dart` → subscription tracker route builder — UUID check
- `register_screen.dart` → auth UI — validation upgrade
- `AndroidManifest.xml` → android config — backup + deep link
- `item_form_controller.dart` → items feature — file size guard

</code_context>

<specifics>
## Specific Ideas

No specific UI designs requested — all changes are validation/error messages or config tweaks. Error messages follow existing inline error pattern.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>
