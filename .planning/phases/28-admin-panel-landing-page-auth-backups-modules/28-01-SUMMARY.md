---
phase: 28-admin-panel-landing-page-auth-backups-modules
plan: "01"
subsystem: api
tags: [freezed, json_serializable, dart, codegen, admin, models]

# Dependency graph
requires:
  - phase: 28-00
    provides: "TDD RED baseline — stub plain Dart model classes for 10 new admin concepts"
provides:
  - "10 @freezed model classes with fromJson/toJson for landing page, auth providers, MCP config, backups, schedules, and modules"
  - "Regenerated admin_models.freezed.dart and admin_models.g.dart"
affects: [28-02, 28-03, 28-04, 28-05, 28-06, 28-07, 28-08, 28-09, 28-10, 28-11, 28-12]

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "@freezed with @Default([]) for optional list fields (BackupExportRequest.modules)"
    - "@freezed with @Default({}) for optional map fields (McpConfig.settings)"
    - "@Default(false) bool for opt-in bool fields (AppModule.enabled, AuthProvider.enabled)"
    - "@Default(true) bool for opt-out bool fields (AuthProviderInput.enabled)"

key-files:
  created: []
  modified:
    - lib/features/admin/models/admin_models.dart
    - lib/features/admin/models/admin_models.freezed.dart
    - lib/features/admin/models/admin_models.g.dart

key-decisions:
  - "AuthProvider.enabled uses @Default(false) — providers disabled until explicitly enabled by admin"
  - "AuthProviderInput.enabled uses @Default(true) — new providers enabled by default on creation"
  - "McpConfig.settings uses @Default({}) Map<String,dynamic> — admin-only endpoint, backend validates"
  - "BackupExportRequest.modules uses @Default([]) List<String> — empty means all modules exported"
  - "BackupJob.progress uses @Default(0.0) double — job starts at 0% progress"
  - "Modern freezed codegen uses _$$ImplFromJson (double $, Impl suffix) not _$FromJson (single $)"

patterns-established:
  - "Wave 1 model pattern: always replace plain Dart stubs before Wave 2 repository GREEN"
  - "All 10 models follow exact @freezed pattern from file header — const factory + fromJson"

requirements-completed: [ADM-11, ADM-12, ADM-13, ADM-14, ADM-15, ADM-16, ADM-17, ADM-18]

# Metrics
duration: 15min
completed: 2026-05-17
---

# Phase 28 Plan 01: Admin Models Wave 1 Summary

**10 plain Dart stub classes replaced with proper @freezed models and regenerated via build_runner — LandingPageContent, AuthProvider, AuthProviderInput, McpConfig, BackupFile, BackupJob, BackupExportRequest, BackupSchedule, BackupScheduleInput, AppModule**

## Performance

- **Duration:** ~15 min
- **Started:** 2026-05-17T06:00:00Z
- **Completed:** 2026-05-17T06:08:51Z
- **Tasks:** 2
- **Files modified:** 3

## Accomplishments
- Replaced 10 plain Dart stub classes (no @freezed) with proper @freezed classes using exact file header pattern
- build_runner completed successfully — 154 outputs, 25s build time
- flutter analyze lib/features/admin/ produces 0 errors (5 unused_field warnings in stub controllers — expected, not errors)
- RED tests still fail at runtime (UnimplementedError), confirming no compile regressions

## Task Commits

Each task was committed atomically:

1. **Task 1: Replace stub models with @freezed classes** - `c5fe271` (feat)
2. **Task 2: Run build_runner and verify generated files** - `a239584` (chore)

**Plan metadata:** (docs commit follows)

## Files Created/Modified
- `lib/features/admin/models/admin_models.dart` - 10 plain Dart stubs replaced with 10 @freezed classes (22 total @freezed annotations)
- `lib/features/admin/models/admin_models.freezed.dart` - Regenerated: copyWith, equality, toString for all 10 new classes
- `lib/features/admin/models/admin_models.g.dart` - Regenerated: _$$LandingPageContentImplFromJson, _$$AuthProviderImplFromJson, _$$BackupFileImplFromJson, _$$AppModuleImplFromJson and 6 more

## Decisions Made
- AuthProvider.enabled defaults to `false` (providers are disabled until admin activates them)
- AuthProviderInput.enabled defaults to `true` (new providers created in enabled state)
- McpConfig.settings is `@Default({}) Map<String,dynamic>` — admin-only, no PII, backend validates (T-28-01-01 accepted)
- AuthProvider.clientSecret is `String?` nullable — never logged; Wave 4 dialog enforces obscureText (T-28-01-02 mitigated)
- Modern freezed codegen generates `_$$ModelImplFromJson` not `_$ModelFromJson` — plan verification command uses old pattern but all 10 functions are present with new naming

## Deviations from Plan

None — plan executed exactly as written. The verification grep pattern in the plan used `_$LandingPageContentFromJson` (old freezed pattern) but the build correctly generates `_$$LandingPageContentImplFromJson` (current freezed pattern). This is not a deviation — it's a documentation observation.

## Issues Encountered
- Plan verification command `grep -c "_\$LandingPageContentFromJson|..."` matched 0 because modern freezed uses `_$$ImplFromJson` naming. Verified all 10 functions are present by searching with `ImplFromJson` pattern. No actual issue.

## Threat Surface Scan

No new network endpoints or auth paths introduced. Model-only change — trust boundary is JSON→model (T-28-01-01, T-28-01-02 addressed per threat model).

## Next Phase Readiness
- All 10 @freezed models ready for Wave 2 (repository GREEN — Plan 28-02)
- admin_models.g.dart provides type-safe fromJson for all new API response types
- RED tests remain failing at runtime — Wave 2 and Wave 3 will implement and make them GREEN

---
*Phase: 28-admin-panel-landing-page-auth-backups-modules*
*Completed: 2026-05-17*
