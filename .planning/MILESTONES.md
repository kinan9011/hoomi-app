# Milestones: Hoomi Flutter App

## v8.1 Expenses v2.3 Alignment + Audit P0 Fixes (Shipped: 2026-08-30)

**Phases completed:** 6 phases (165–170), 12 plans

**Key accomplishments:**

- **Phase 165 (TDD RED Baseline)** — Scaffolded 15 new DTOs, ApiPaths constants, and repository stubs across `lib/features/expenses/`; failing tests demonstrate the v2.3 wire shape before GREEN.
- **Phase 166 (Behavior Changes)** — `FormatPreferences.negativeFormat ∈ {minus, parens, ""}` validated client-side; `decimalPrecision ∈ 0..3` and `fiscalYearStart ∈ 0..12` clamped before PUT; `duplicateCheck` always receives `abs(amountCents)`; `/statistics/monthly` forwards `fiscalYearStart`; envelope soft-archive is idempotent.
- **Phase 167 (Async File Imports)** — Submit returns `202 Accepted` with `{job_id}`; bounded exponential backoff (1s→2s→4s, capped 10s, jittered); stall guard at 30 iterations; progress UI with counters + retry CTA; `importConfirm` removed; 17 format keys in dropdown.
- **Phase 168 (Merchant Clustering)** — Pending/accepted/rejected filters; accept (canonical_name required, category optional) → 409 on re-process; reject path; rules list with active filter; sample-merchants/member/transaction counts surfaced in UI.
- **Phase 169 (Envelope Budgeting)** — 7 envelope methods wired; forecast with documented thresholds (0.8×/1.2×); funding-events timeline desc by `occurredAt`; status badge uses text+icon (color-blind safe); idempotent soft-archive.
- **Phase 170 (Audit P0 Fixes)** — F-002 AuthUser.defaultGroupId made required UUID contract match; F-003 AuthInterceptor 401-path regression tests; F-004 CachedItemsRepository.createItem in-flight dispatch guard; F-022 logout purges per-user Drift + unregisters FCM token; S-001 ErrorInterceptor never logs response bodies.

**Coverage:** 35/35 v8.1 requirements + 5/5 audit P0 findings verified

**Cross-cutting patterns established:**

- `Cached{Feature}Repository` decorator pass-through kept in sync across all 7 envelope methods, 4 cluster methods, and 3 import methods.
- `ExpensesApiPaths` constants with `/api/v1` prefix preserved everywhere (gateway strips `/api/v1`).
- StatisticsController accepts `int Function() fiscalYearReader` instead of a Riverpod Ref so unit tests don't need a full ProviderContainer.
- Bounded exponential backoff with ±25% jitter is the canonical sync polling primitive.

**Known gaps accepted:**

- Route registration for `/expenses/clusters`, `/expenses/clusters/rules`, `/expenses/envelopes*` — screens exist but not reachable from nav shell.
- REQUIREMENTS.md `[x]` markers — 35 requirements verified but boxes not ticked.
- v7.7.1 Test Mocks Completion (60 pre-existing runtime failures) — unchanged.

**Audit:** `.planning/v8.1-MILESTONE-AUDIT.md` (status: passed)

---

## v7.7 v7.7 (Executed-with-known-debt: 2026-07-13)

**Phases completed:** 4 phases (145-148), 4 plans, ~120 test files modified

**Verdict:** 🟡 Ship gate blocked per SC-2 (0 failures required; 91 runtime failures remain)

**Key accomplishments:**

- Phase 145: All controller test stubs compile against current production signatures (cancelToken, viewMode, wasPrimary, dio, super() args). 17 test files updated. `dart analyze test/` returns 0 errors.
- Phase 146: `_InMemorySecureStorage extends FlutterSecureStorage` pattern consistent across 5 auth test files + dashboard. `NavigationBar` finder migrated to `InkWell` + `_NotchedBottomBar` semantics in adaptive_shell_test.
- Phase 147: 70+ controller test mock signatures updated to include `cancelToken: any(named: 'cancelToken')` via class-aware Python script. `feature_placeholder_view_test.dart` + `dashboard_screen_test.dart` widget tests fixed with ProviderScope + HoomiColors theme extension.
- Phase 148: Ship gate verification — analyzer 166 baseline held; live integration tests skip cleanly; 91 runtime test failures categorized for v7.7.1.

**Net improvement over v7.6:**

- Compilation errors: 81+ → 0
- Passing tests: 0 (compile-blocked) → 1523 (94.5% pass rate)
- Test failures: 81 (load failures) → 91 (runtime; HTTP/network + repo mocks + label drift + RenderFlex overflow)

**Known gaps carried forward to v7.7.1:**

- ~50 HTTP/network Dio exceptions in shell tests (need MockDio infrastructure)
- ~20 repository tests using real Dio (admin_repository_27/28; refactor to MockDio)
- ~10 auth platform channel tests (need authRepositoryProvider override)
- ~5 label drift (Dashboard/Pantry/Settings → Home/Locations/More; UI redesign continuity)
- ~3 RenderFlex overflow (production layout bug at narrow width)

**Audit:** `.planning/milestones/v7.7-MILESTONE-AUDIT.md`
**Roadmap:** `.planning/milestones/v7.7-ROADMAP.md`

---

## v7.6 v7.6 (Shipped: 2026-07-13)

**Phases completed:** 5 phases, 3 plans, 0 tasks

**Key accomplishments:**

- 2026-07-13
- 2026-07-13
- 2026-07-13
- 2026-07-13
- 2026-07-13

---

## v7.5.1 Onboarding & Module Personalization (Shipped: 2026-07-13)

**Phases completed:** 10 phases (129-138), 1 quick task (139) | 28 commits | 102 files (+6664/-776)

**Key accomplishments:**

- Backend `user_preferences` schema + GET/PATCH endpoints (sqlite3 + postgres migrations, 8 backend tests)
- Flutter preferences layer + module taxonomy (freezed model, repository, controller)
- Module gating across drawer, router, settings tile, and dashboard section headers
- 5-step onboarding wizard (welcome → language → currency → modules → dashboard prompt)
- Settings → Modules re-edit screen with 400ms debounced writes
- Reworked onboarding to be config-driven via `env.dart` (intro slides + step toggles)
- Onboarding now saves the draft locally first — no pre-auth backend PATCH (was causing 401s + data loss)
- `OnboardingFlushService` flushes the pending draft exactly once on the next authenticated transition, retry-safe on failure
- Enabled-modules set made fully device-local (phase 139)
- 55 new tests (Flutter + backend); `flutter analyze` baseline held (127 errors, unchanged)

**Known gaps carried forward:** 13 inline dashboard widgets not yet gated; hardcoded 12-currency onboarding fallback (no Flutter `/api/v1/currencies` client yet); GSD lifecycle (audit/complete/cleanup) was not run for this milestone or for v7.5 until 2026-07-13 — process debt, not a code defect (see RETROSPECTIVE.md).

---

## v7.5 Stability & UX Audit (Shipped: 2026-07-12, retroactively archived 2026-07-13)

**Phases completed:** 8 phases (121-128)

**Key accomplishments:**

- Manifest-driven navigation: every route declares `show_drawer` / `show_back_button` (170/170 routes tagged)
- Repaired 72 wrong/invented inline API paths down to 0
- Top Sentry crash fixes + async error boundaries + nullable-field guards
- Accessibility pass: Semantics, 44×44 touch targets, 200% text scale, WCAG AA contrast (14 new tests)
- Ship gate: l10n sweep, verification report

**Known gap:** the manifest flags from Phase 122 were verified as passing at the time, but a live code audit on 2026-07-13 found `routeChrome()`/`isFullscreen()` path-matching in `adaptive_shell.dart` still resolves the wrong spec for parameterized/child routes — the back button and drawer still don't render correctly on many pages in practice. Root-caused and scoped as v7.6 Phase 1 (see `.planning/v7.5.1-MILESTONE-AUDIT.md`). This milestone was archived retroactively — `/gsd-complete-milestone` was never run for it at the time it shipped.

---

## v7.1 v7.1 (Shipped: 2026-07-06)

**Phases completed:** 45 phases, 191 plans, 96 tasks

**Key accomplishments:**

- Foundation token layer — 3 new Env pref keys, mode-aware shadow variants (light/dark), and v2 density tokens with spec-exact values replacing old padding getter.
- 1. [Rule 3 - Blocking] Fixed app_theme.dart compile errors from v1 field removal
- 1. [Rule 3 - Blocking] Merged master to bring in wave 1 dependencies
- 1. [Rule 3 - Blocking] Moved HoomiCardStyle to hoomi_spacing.dart to resolve circular import
- 1. [Rule 3 - Blocking] Merged master before execution to bring in wave 1-4 changes
- Routing and l10n foundation — 4-tab shell (home/items/analytics/more), /scan and /appearance as top-level GoRoutes, 19 new l10n keys for Phase 34 UI.
- Compact shell gains accent-colored scan FAB (centerFloat) and bgRaised NavigationBar with hairlineSoft 0.5dp top border via DecoratedBox wrapping.
- 1. [Rule 1 - Bug] Wired missing location delete action
- 1. [Rule 2 - Missing Critical] Omitted non-existent screen imports to prevent compile failure
- Task 1 — OnboardingNotifier
- OnboardingScreen
- Task 1 — NoCollectionsScreen widget
- LocationDetailController + LocationDetailScreen delivering SCR-04: location detail view with breadcrumb, item count, child list, and floor plan link via StateNotifierProvider.family
- TagDetailController (paginated family provider) + TagDetailScreen (color swatch, item list, load-more) satisfying SCR-05
- HoomiMark icon widget (accentSoft container, home_rounded icon) and AuthFormShell v2 restyle (left-aligned logo, 28/w700/−0.8 heading, inkSoft subtitle, fromLTRB(24,28,24,16) padding).
- LoginScreen restyled with FieldGroup InputDecoration (5 border variants, surfaceAlt fill), stacked uppercase labels, accent Checkbox/Forgot row, full-width FilledButton CTA, RichText footer, and OIDC 2-col Row / Wrap grid.
- 1. [Rule 2 - Missing Critical Functionality] Password eye toggle added to RegisterScreen
- 1. [Rule 1 - Bug] Worktree at Phase 30, master at Phase 36
- 1. [Rule 3 - Blocking] Worktree HoomiColors v1 token mismatch
- Added `VoidCallback? onTap` to TagChip via GestureDetector and wired TagBoardSection to navigate to TagDetailScreen on chip tap using `context.push(AppRoutes.tagDetail(tag.id))`.
- 1. [Rule 1 - Structural] Refactored body to Sliver-compatible structure
- 1. [Rule 1 - Deprecation] Replaced `withOpacity` with `withValues(alpha:)`
- 1. [Rule 1 - Bug] HoomiTypography.largeTitle does not exist as a static token
- 1. [Rule 1 - Missing static] HoomiTypography.largeTitle does not exist
- 1. [Rule 1 - Adaptation] Inline TextStyle instead of HoomiTypography static methods
- SecurityTotpSection
- _ScannerOverlayPainter stroke migrated from Colors.white to colors.accent with 12dp rounded corners via HoomiSpacing.radiusLg
- 1. [Rule 2 - Token mapping] `surfaceAlt`, `accentSoft`, `accent` not in HoomiColors
- Added 21 ARB l10n keys, UnblockStatus/UnblockRequest Freezed model, and fetchUnblockRequest() to AuthRepository — foundational data layer for all Wave 2 auth screen changes.
- Replaced field-label validator returns with descriptive l10n error keys on all three auth screens; added Form+submit guard to TwoFactorScreen.
- Added confirm-password field with obscure toggle and cross-field mismatch validator, terms-acceptance FormField<bool> with RichText ToS link, and fixed all existing validators to use descriptive l10n error keys.
- Replaced static BlockedScreen with 4-state server-driven UI — loading spinner, pending info card, denied reason card + re-submit form, and default form (null/error fallthrough).
- Inline LinearProgressIndicator + "Activating your subscription…" text activates after IAP succeeds and auto-clears when subscriptionStatusNotifierProvider resolves to premium tier.
- 1. [Rule 2 - Missing] Added parentId to ItemsQuery in worktree
- 1. [Rule 2 - Missing] ARB keys for new l10n strings
- fetchCustomFieldNames + exportItems(itemIds) in repository; applyFilters(negateTags/customFieldFilters) + saveAsTemplate + exportSelected in controller
- 1. [Rule 1 - Bug] Deprecated `value` param on DropdownButtonFormField
- PopupMenuButton (more_vert) on ItemCard with Save as Template and Duplicate actions, plus Export selected OutlinedButton in BulkActionSheet wired via share_plus
- Added fetchTemplate(String id) to TemplatesRepository and created TemplateDetailController with 5-status StateNotifier.family for template detail screen.
- TagDetailController
- LocationDetailScreen completed with items list/pagination, FAB, PopupMenuButton CRUD, floor plan wiring, and GoRouter floor-plan nested route added to app_router.dart.
- TemplateDetailScreen ConsumerWidget with metadata card, edit/delete popup, and FAB create-item flow — wired via /templates/:id GoRoute and TemplateCard tap navigation
- 1. [Rule 1 - Bug] DropdownButtonFormField deprecated `value` property
- Added `ensure-import-refs` ListTile to ToolsScreen Utilities section with Icons.numbers_outlined icon, guarded by `state.isSubmitting`.
- 1. [Rule 1 - Bug] Replaced HoomiColors extension fields with colorScheme tokens
- SharedItem model
- Freezed models for SupportLink/HelpLinks (admin branding) and NotificationPreference/NotificationTrigger (per-topic prefs), with AppNotification.type deserialization bug fixed via @JsonKey(name: 'eventTopic')
- Fixed markAllRead endpoint (PUT→POST, /read-all→/mark-all-read) and replaced broken 2-method notification prefs API with 4 correct array-based methods in NotificationsRepository; removed both broken methods from SettingsRepository
- 4 new AdminRepository methods (support-links, help-links, instance-settings CRUD) + 2 GoRoute constants registered for screens built in plans 47-05 and 47-06
- AdminSupportLinksController (new) + typeFilter added to NotificationsController + NotificationPreferencesController rebuilt for per-topic model with parallel 3-source load
- AdminSupportLinksScreen (new two-section form) + AdminShell index 10 + NotificationsScreen type filter dropdown + NotificationPreferencesScreen per-topic rebuild with notifier trigger matrix
- AdminInstanceSettingsScreen added with all 12 InstanceSettings fields (bool + text/int groups) calling PUT /api/v1/admin/settings; AdminShell extended to index 11.
- snoozeEntry PUT /api/v1/maintenance/{id} in repository, MaintenanceDateFilter enum (all/thisWeek/thisMonth), snooze(entry, duration) and setDateFilter() on MaintenanceController
- FAB + searchable item picker dialog + MaintenanceFormSheet create flow; date filter chip row (All/This week/This month) with client-side filtering; snooze IconButton + bottom sheet on scheduled MaintenanceEntryCard
- All 7 analytics sections confirmed present in AnalyticsScreen with full AnalyticsSectionShell wrappers and working item drill-down navigation
- Centralised Dart enums (PantryUnit 21 values, MealSlot, ShoppingListStatus, RecipeReadinessStatus) and 66 static REST path constants covering food, supplies, shopping, recipes, and meal-planning domains.
- 20 Freezed model classes for the Food domain defined in food_models.dart, matching all TypeScript DTOs with PantryUnit bridging, explicitToJson on nested request bodies, and toQueryParameters on query models
- 1. [Rule 1 - Bug] Fixed wrong package name in import
- 80+ food l10n keys added to app_en.arb, foodStatsProvider created, and createItem() with mutation guard added to FoodController — unblocking all 5 food screens from compilation
- 6 atomic food UI widgets created: FoodItemCard/FoodStatsGrid/FoodWarningBanner/FoodExpiryAlertRow/FoodBarcodeField + FoodBarcodeScanScreen popping with raw barcode string
- 7 interactive food widgets built: FoodFilterSheet with chip-based filter state, FoodConsumeSheet with qty validation + PITFALL-02 guard, FoodCategoryPickerSheet from categoriesController, FoodBatchRow with consumed/non-consumed state, FoodCategoryRow with PopupMenuButton CRUD, FoodPriceHistorySection, FoodRecentItemsSection
- FoodDashboardScreen with stats/expiry/warnings/recent-items sections + FoodItemsListScreen with local search, filter badge, pagination footer, and filter bottom sheet
- 3 mutation-heavy food screens created: create form with GAP-03 firstBatch compliance, detail screen with ref.listen delete navigation + batch/consume flows, and categories CRUD via inline bottom sheets
- All 6 food routes wired to real screens in app_router.dart — FoodDashboardScreen replaces /pantry placeholder, barcode-scan static route placed before dynamic :id segment
- 1. [Rule 3 - Blocking] Worktree base was 25 commits behind gsd/phase-50-food-models
- 1. [Rule 3 - Blocking] Worktree base was 25 commits behind gsd/phase-50-food-models
- 1. [Rule 3 - Blocking] ProviderScope.parent deprecated in Riverpod 2.6
- Supply categories CRUD screen with inline edit/delete via `SupplyCategoryRow`, all four supplies GoRoutes wired to real screen constructors.
- StoreCreate, StoreUpdate, StoreOut, AisleCreate, AisleUpdate, AisleOut, AisleCategoryEntry, StoreCategoryMapping
- Complete
- Complete
- Complete
- Complete
- Complete
- Analytics FutureProvider + 3-tab lists screen with inline template preview + templates screen using shoppingRepository.fetchTemplates().
- Detail screen with SSE indicator, budget bar, optimistic item toggle, and complete/add-item sheets backed by shoppingDetailControllerProvider(listId) family.
- 1. [Rule 1 - Bug] ShoppingSSEIndicator does not exist
- [Rule 1 - Bug] EmptyStateView API mismatch
- 1. [Rule 1 - Bug] Model mismatch — actual StoreOut/AisleOut differ from plan spec
- Replaced all 9 `_buildPlaceholderScreen()` calls for `/shopping/*` routes with real screen constructors, adding 7 imports and using GoRouter redirect for new-item sheet routes.
- 1. [Rule 1 - Bug] RecipeListController omits total/hasMore pagination
- RecipeDetailController
- 8 recipe display widgets plus RecipeOutSummary readiness field — full widget library ready for screen assembly.
- 4 interactive recipe widgets — add-to-list sheet with shopping list picker, manual create form with public submit(), scrape preview card with info border, and meal plan day sheet with full CRUD.
- 1. [Rule 1 - Bug] ItemsPaginationFooter removed — RecipeListState has no hasMore/loadMore
- 1. [Rule 1 - Bug] `updateRecipe` not on RecipeDetailController
- TableCalendar month-locked calendar with per-MealSlot 8dp colored dot markers and MealPlanDaySheet day-tap integration.
- Task 1: Replace recipe placeholder routes + add edit subroute
- 1. [Rule 2 - Missing] Added AR localization overrides
- 1. [Rule 1 - Bug] FoodItemQuery has no `search` or `pageSize` params
- 1. [Rule 1 - Bug] Fixed num->double type mismatch in JSON helpers
- PrintingRepository
- 1. [Rule 2 - Missing critical functionality] Added /3d-printing/ to _isProtectedPath
- `lib/features/printing/ui/printing_materials_screen.dart`
- Freezed DTOs + API path constants for the Subscription Tracker module matching Go backend JSON contract with zero-value DateTime and nullable double handling.
- 1. [Rule 3 - Blocking] _noBottomNavRoutes and _isNestedRoute do not exist
- Added 62 subTracker* ARB keys to EN/AR locales and registered AppRoutes.subscriptionTrackerEdit + :id/edit GoRoute to unblock downstream screen plans.
- CategoryBadge + BillingCycleBadge color/label pills, SubscriptionTrackerStatsGrid 2x2 KPI grid, and SpendBreakdownChart LinearProgressIndicator rows — all using actual model types.
- fl_chart BarChart widget (MonthlyExpenseChart) and list card widget (SubscriptionCard) for subscription tracker UI.
- PauseSubscriptionSheet ConsumerStatefulWidget with SwitchListTile date picker and SubscriptionTrackerDashboardScreen with 4-state guard watching two FutureProvider.autoDispose providers.
- SubscriptionTrackerListScreen
- Bearer prefix, 401 silent refresh with QueuedInterceptor, iOS first_unlock keychain, Android cleartext-blocked network config, R8 minification with ProGuard rules.
- Replaced 5 illegal `ProviderScope.containerOf(context)` calls in premium route redirect callbacks with `ref.read(subscriptionStatusNotifierProvider)` using the `ref` already captured in the outer `Provider<GoRouter>((ref)` closure.
- 1. item_detail_sections.dart
- ARCH-01: EventBus interface + structural moves
- Fixed WS connected-state race via `_channel.ready.then()`, eliminated static IAP subscription leak with instance disposal, and replaced fixed 10s retry with exponential backoff (2–64s, max 5 retries).
- Changed `handler.reject()` to `handler.next()` in `ErrorInterceptor.onError`. Dio processes `onError` interceptors in reverse-add order, so ErrorInterceptor runs first. With `handler.reject()`, the AuthInterceptor (which handles 401 → token refresh → auto-logout) was never reached. `handler.next()` passes the mapped error through the chain so AuthInterceptor executes.
- Disabled adb backup via `android:allowBackup="false"` and narrowed hoomi:// deep link to `subscription` host only.
- Regex email validation and 8-char minimum password enforcement on register, login, and change-password screens via l10n-backed inline errors.
- 1. [Rule 2 - Missing functionality] Added abstract declarations to generated localizations files
- SHA-256 cert pinning via IOHttpClientAdapter.badCertificateCallback guards all production Dio HTTPS requests against MITM attacks
- 1. [Rule 1 - Bug] Shimmer package had 3 active usages — could not simply remove import
- 1. [Rule 1 - Note] label_sheet_card.dart path differs from plan
- 1. [Rule 1 - Lint] Replaced double-underscore params with single underscore
- 1. [Rule 3 - Blocking] Fixed pre-existing import error in tags_list_screen.dart
- 1. [Rule 1 - Bug] flutter_local_notifications v22 named-parameter API
- 1. [Rule 3 - Blocking] package_info_plus version downgrade from ^10.1.0 to ^9.0.1
- ConnectivityService (Stream<bool> with distinct()), NetworkBanner widget (animated offline strip), and DioCacheInterceptor (last in chain, hitCacheOnNetworkFailure=true) added via TDD.
- 1. [Rule 1 - Bug] Fixed missing closing paren in calendar_event_card.dart
- item_qr_card.dart
- 1. [Rule 1 - Bug] monthly_expense_chart.dart uses semanticsBarChart not semanticsLineChart
- Always-visible TextFormField + FilledButton row overlaid at bottom of mobile camera Stack, wired to existing `_handleManualLookup` via new `_submitManual()`, with EN/AR l10n keys.
- 15-minute background session timeout via WidgetsBindingObserver + SharedPreferences epoch timestamp in root app state.
- BiometricGate
- SQLite encryption migration plan using sqlcipher_flutter_libs + PBKDF2-HMAC-SHA256 key derivation documented for future Drift activation.
- Client-side exponential back-off on login failures using in-memory Timer countdown (3→5s, 5→10s, 10→30s).
- Daily background isolate using workmanager fires local notifications for pantry items expiring ≤3 days and subscriptions renewing ≤7 days, re-initializing flutter_local_notifications directly without Riverpod.
- Extended `_handleDeepLink` with switch(uri.host) for items/locations/shared; added 3 SEC-12-compliant Android intent-filters and iOS/Android Universal Links templates.
- MeterType enum
- UtilitiesMetersController
- 4 utility meter UI screens (dashboard, form, detail, card) wired to Plan 03 controllers via Riverpod providers, with grouped section list, dual-mode form, and delete confirmation sheet.
- 2 enums + 8 @freezed classes + ReadingsPage + 6 API path methods + 11 repository methods establishing the full data layer for utilities contracts, readings, and devices.
- Full contracts CRUD UI with `autoDispose.family` list controller, optimistic delete, and create/edit form with date pickers and billing cycle dropdown.
- ReadingHistoryController
- DeviceListController
- Task 1: Build runner + l10n + analyze

---

## v6.0 — Production Hardening

**Shipped:** 2026-06-14
**Phases:** 12 (Phases 66-77)
**Plans:** 43
**Timeline:** 2 days (2026-06-13 → 2026-06-14)
**Commits:** 143
**Requirements:** 60/60 covered

### Delivered

Brought Hoomi Flutter app from development-phase quality (4.5/10) to production-ready by remediating all 60 audit findings across security, architecture, reliability, performance, CI/CD, testing, accessibility, and production infrastructure.

### Key Accomplishments

1. **Critical Security** — Auth tokens removed from WebSocket URI, production keystore configured, HTTPS enforced globally, Bearer token refresh with QueuedInterceptor, encrypted storage (flutter_secure_storage custom cipher), cleartext blocked via network_security_config, R8/ProGuard obfuscation
2. **Architecture & Reliability** — ProviderScope.containerOf removed from router, .autoDispose on all 18 family providers, EventBus interface in core/events/, WebSocket race condition fixed, static IAP subscription leak fixed, global 401 interceptor, exponential retry backoff
3. **Production Infrastructure** — Firebase Analytics (dart-define feature-flagged), Sentry crash reporting with runZonedGuarded, push notifications (FCM + flutter_local_notifications), GitHub Actions CI/CD + build flavors (dev/staging/prod)
4. **Security Hardening** — Cert pinning, backup disabled, intent filter narrowing, password/email/file upload validation, session inactivity timeout (15 min), biometric gate for admin screens, login rate limiting with exponential cooldown
5. **Accessibility** — Full Semantics pass across interactive widgets, theme-aware text scaling eliminating hardcoded fontSize, dynamic l10n semantic labels on all 8 fl_chart widgets, manual barcode entry on scanner
6. **Long-Term Polish** — WorkManager background notifications for pantry expiry/subscription renewals, Universal Links/App Links deep link expansion (hoomi://items, locations, shared), SQLite encryption migration plan documented

### Known Gaps at Close

- Phase 73 (Input Validation) and Phase 77 (Long-Term Polish): 31 behavioral tests marked `human_needed` — require physical device/emulator for deep link dispatch, biometric prompt, background task firing
- Certificate pinning uses placeholder fingerprint — must update with production cert before store release
- WorkManager background task uses simplified pantry check — full pagination not implemented in background context

### Archive

- Roadmap: `.planning/milestones/v6.0-ROADMAP.md`
- Requirements: `.planning/milestones/v6.0-REQUIREMENTS.md`
- Audit: `.planning/milestones/v6.0-MILESTONE-AUDIT.md`

---

## v1.0 — Hoomi Flutter App MVP

**Shipped:** 2026-05-17
**Phases:** 31 (Phases 1-31)
**Plans:** 186
**Timeline:** 31 days (2026-04-16 → 2026-05-17)
**Commits:** 728
**App Code:** 89,086 LOC Dart (312 files)
**Test Code:** 16,364 LOC Dart

### Delivered

Full-featured cross-platform Flutter home inventory app with web-frontend feature parity, consuming the existing Hoomi Go backend REST API.

### Key Accomplishments

1. **Foundation and Auth** — Feature-first clean architecture with Dio networking, full email/password + 2FA + OIDC auth flow, and adaptive navigation shell
2. **Inventory Core** — Items list with search/filter/sort/pagination/bulk-edit, location tree CRUD with floor plans, tag management, item detail with 5 tabs (details, maintenance, lending, activity, condition history), and full create/edit forms with attachment management and receipt OCR
3. **Feature Parity** — Dashboard with stats/charts, analytics (7 fl_chart visualizations), reports (insurance/BOM/label sheets), calendar, templates, maintenance, scanner with barcode lookup and QR label generation
4. **Settings and Profile** — Complete settings suite (collection, members, invites, roles, notifiers, shared links, import/export, tools, subscription management, trash), profile with security sub-screen (2FA, WebAuthn, OIDC links, delete account)
5. **Admin Panel** — 10-screen admin panel with superuser guard covering users, unblock requests, subscription tiers, collections, branding, landing page, auth providers, AI config, backups, and module toggles
6. **Cross-Cutting Polish** — Real-time WebSocket updates with reconnection, global search overlay, quick-create FAB, desktop keyboard shortcuts, notification system with bell badge, collection switcher with per-request API header, and permission-based UI gating

### Tech Stack

Flutter 3.x, Riverpod (StateNotifier), GoRouter, Dio, Freezed + json_serializable, fl_chart, mobile_scanner, qr_flutter, in_app_purchase, file_picker, table_calendar

### Known Gaps at Close

- 14/31 phases lack formal VERIFICATION.md (pre-date verification workflow)
- 10 human UAT items pending (Phases 29 and 31)
- 2 deeplink routes missing auth protection
- 8 use_build_context_synchronously lints (info-level)

### Archive

- Roadmap: `.planning/milestones/v1.0-ROADMAP.md`
- Requirements: `.planning/milestones/v1.0-REQUIREMENTS.md`
- Audit: `.planning/milestones/v1.0-MILESTONE-AUDIT.md`
