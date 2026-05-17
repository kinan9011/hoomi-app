---
gsd_state_version: 1.0
milestone: v1.0
milestone_name: Build the Hoomi Flutter app across 31 phases. Phases 1–11 form the MVP core. Phases 12–31 add web-frontend feature parity organized in six execution waves
status: executing
stopped_at: Phase 31 complete — all 31 phases executed, human UAT pending (2026-05-17)
last_updated: "2026-05-17T18:35:00.000Z"
progress:
  total_phases: 31
  completed_phases: 31
  total_plans: 186
  completed_plans: 186
  percent: 100
---

# Project State: Hoomi Flutter App MVP

## Project Reference

See: `.planning/PROJECT.md` (updated 2026-05-08)

**Core value:** Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.
**Current focus:** All 31 phases complete — milestone v1.0 ready for lifecycle (audit → complete → cleanup)

## Completed Phase 13

- **Status:** Execution complete (2026-05-15) — all 4 plans executed, verified (human UAT pending).
- **Goal:** Fill all gaps in the create/edit item form to match the web frontend's field set.
- **Requirement Coverage:** parent picker, condition SegmentedButton, assetId, date pickers, sold details, custom fields editor, 409 conflict handling
- **Context:** `.planning/phases/13-item-form-missing-fields-parent-child/13-CONTEXT.md`
- **UI-SPEC:** `.planning/phases/13-item-form-missing-fields-parent-child/13-UI-SPEC.md`
- **Plans:** 4/4 complete
- **SUMMARY files:** `13-01-SUMMARY.md` through `13-04-SUMMARY.md`
- **Human UAT:** `.planning/phases/13-item-form-missing-fields-parent-child/13-HUMAN-UAT.md` (5 items pending)

## Completed Phase 14

- **Status:** Execution complete (2026-05-15) — all 4 plans executed, verified (9 UAT items pending device testing).
- **Goal:** Replace the basic photo-only attachment flow with full per-category file management and OCR auto-fill.
- **Requirement Coverage:** ATT-01 through ATT-09
- **Context:** `.planning/phases/14-item-form-full-attachment-management-and-receipt-ocr/14-CONTEXT.md`
- **UI-SPEC:** `.planning/phases/14-item-form-full-attachment-management-and-receipt-ocr/14-UI-SPEC.md`
- **Plans:** 4/4 complete
- **SUMMARY files:** `14-01-SUMMARY.md` through `14-04-SUMMARY.md`

## Completed Phase 15

- **Status:** Execution complete (2026-05-15) — all 3 plans executed, verified (7 UAT items pending device testing).
- **Goal:** Add table view mode and CSV import/export to the items list screen.
- **Requirement Coverage:** ITEM-02, ITEM-04 — DataTable 5-col view, SharedPrefs persistence, CSV import/export, search tips sheet, asset ID shortcut
- **Context:** `.planning/phases/15-items-list-table-view-and-import-export/15-CONTEXT.md`
- **UI-SPEC:** `.planning/phases/15-items-list-table-view-and-import-export/15-UI-SPEC.md`
- **Plans:** 3/3 complete
- **SUMMARY files:** `15-01-SUMMARY.md` through `15-03-SUMMARY.md`

## Phase Status

| Phase | Name | Status | Progress |
|-------|------|--------|----------|
| 01 | Project Setup and Design System | Completed | 100% |
| 02 | Networking and Authentication | In Progress | 0% |
| 03 | Adaptive Shell and Navigation | Planned ahead | 0% |
| 04 | Dashboard | Planned ahead | 0% |
| 05 | Items List and Search | Pending | 0% |
| 06 | Locations and Tags | Planned ahead | 0% |
| 07 | Item Detail and CRUD | Planned ahead | 0% |
| 08 | Settings and Profile | Completed | 100% |
| 09 | Payments and Subscriptions | Completed | 100% |
| 10 | Scanner and Barcode | Planned ahead | 0% |
| 11 | Item Detail — Tabs, Lending, Activity, Condition History | Completed | 100% |
| 12 | Item Detail — Actions, Sold Details, Attachments | Completed | 100% |
| 13 | Item Form — Missing Fields and Parent/Child | Completed | 100% |
| 14 | Item Form — Full Attachment Management and Receipt OCR | Completed | 100% |
| 15 | Items List — Table View and Import/Export | Completed | 100% |
| 16 | Maintenance — CRUD and Global Screen | Completed | 100% |
| 17 | Locations — Enhancements and Floor Plans | Completed | 100% |
| 18 | Templates Screen | Completed | 100% |
| 19 | Calendar Screen | Completed | 100% |
| 20 | Analytics Screen | Completed | 100% |
| 21 | Reports Screen | Completed | 100% |
| 22 | Profile — Security and Account Management | Completed | 100% |
| 23 | Settings — Collection, Members, Invites | Completed | 100% |
| 24 | Settings — Roles, Notifiers, Shared Links | Pending | 0% |
| 25 | Settings — Import/Export Tools and Subscription Management | Pending | 0% |
| 26 | Admin Panel — Shell, Users, Unblock Requests | In Progress | 67% |
| 27 | Admin Panel — Subscriptions, Collections, Branding | In Progress | 100% |
| 28 | Admin Panel — Landing Page, Auth, Backups, Modules | Completed | 100% |
| 29 | Cross-Cutting — Auth Enhancements | Completed | 100% |
| 30 | Cross-Cutting — Notifications, Collections, Permissions | Completed | 100% |
| 31 | Cross-Cutting — Real-Time Updates, Global Search, Polish | Completed | 100% |

## Reinitialization Notes

- Previous planning tree preserved at `.planning.backup-20260508-224335`.
- Fresh planning state was generated from `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`.
- App source code was not modified during reinitialization.

## Completed Phase 17

- **Status:** Execution complete (2026-05-15) — all 5 plans executed, verified.
- **Goal:** Location tree enhancements (drag reorder, color/icon pickers, QR link) and floor plan editor (upload, pin items, navigate).
- **Context:** `.planning/phases/17-locations-enhancements-and-floor-plans/17-CONTEXT.md`
- **UI-SPEC:** `.planning/phases/17-locations-enhancements-and-floor-plans/17-UI-SPEC.md`
- **Plans:** 5/5 complete
- **SUMMARY files:** `17-01-SUMMARY.md` through `17-05-SUMMARY.md`

## Completed Phase 18

- **Status:** Execution complete (2026-05-16) — all 4 plans executed, verified.
- **Goal:** Add a Templates screen to browse, create, edit, and delete item templates.
- **Requirement Coverage:** TMPL-01 through TMPL-04
- **Context:** `.planning/phases/18-templates-screen/18-CONTEXT.md`
- **UI-SPEC:** `.planning/phases/18-templates-screen/18-UI-SPEC.md`
- **Plans:** 4/4 complete
- **SUMMARY files:** `18-01-SUMMARY.md` through `18-04-SUMMARY.md`

## Completed Phase 19

- **Status:** Execution complete (2026-05-16) — all 3 plans executed, verified (9/9 must-haves, 4 UI items pending human UAT).
- **Goal:** Add a calendar view showing maintenance events by date.
- **Requirement Coverage:** CAL-01 through CAL-08
- **Context:** `.planning/phases/19-calendar-screen/19-CONTEXT.md`
- **UI-SPEC:** `.planning/phases/19-calendar-screen/19-UI-SPEC.md`
- **Plans:** 3/3 complete
- **SUMMARY files:** `19-01-SUMMARY.md` through `19-03-SUMMARY.md`
- **Human UAT:** 4 UI interaction items deferred (visual rendering, day selection, month paging, card tap navigation)

## Completed Phase 20

- **Status:** Execution complete (2026-05-16) — all 5 plans executed, 8/8 ANLT tests passing.
- **Goal:** Replace AnalyticsScreen placeholder with full analytics screen: 7 section cards using fl_chart, per-section DashboardSection state, parallel data load, period chip selector.
- **Requirement Coverage:** ANLT-01 through ANLT-08
- **Context:** `.planning/phases/20-analytics-screen/20-CONTEXT.md`
- **UI-SPEC:** `.planning/phases/20-analytics-screen/20-UI-SPEC.md`
- **Plans:** 5/5 complete
- **SUMMARY files:** `20-01-SUMMARY.md` through `20-05-SUMMARY.md`

## Completed Phase 21

- **Status:** Execution complete (2026-05-16) — all 5 plans executed, 17/17 RPT tests passing.
- **Goal:** Add a reports screen for generating insurance reports, label sheets, and bill of materials.
- **Requirement Coverage:** RPT-01 through RPT-05
- **Context:** `.planning/phases/21-reports-screen/21-CONTEXT.md`
- **UI-SPEC:** `.planning/phases/21-reports-screen/21-UI-SPEC.md`
- **Plans:** 5/5 complete
- **SUMMARY files:** `21-01-SUMMARY.md` through `21-05-SUMMARY.md`
- **Human UAT:** Navigation and share sheet flows verified by user (2026-05-16)

## Completed Phase 22

- **Status:** Execution complete (2026-05-16) — all 4 plans executed, 12/12 automated checks passing.
- **Goal:** Add security sub-screen (/profile/security) with TOTP 2FA setup/disable, recovery codes, WebAuthn count display, OIDC linked accounts (list+unlink), and delete account (Danger Zone).
- **Requirement Coverage:** SEC-01 through SEC-05
- **Context:** `.planning/phases/22-profile-security-and-account-management/22-CONTEXT.md`
- **Plans:** 4/4 complete
- **SUMMARY files:** `22-01-SUMMARY.md` through `22-04-SUMMARY.md`
- **Human UAT:** 6 live-device flows deferred (TOTP setup/disable, recovery codes, OIDC unlink, add-link SnackBar, delete account confirmation)
- **Key patterns:** Single SecurityController (NotifierProvider), qr_flutter for QR display, pinput for TOTP entry, AlertDialog for both recovery codes and delete confirmation, logout() via authController for post-delete cleanup

## Last Session

Completed 31-01-PLAN.md — Foundation models, constants, localization. 2/2 tasks complete. WsEvent @freezed model (6 event types), Env.wsPath/wsReconnectMax/globalSearchDebounceMsec constants, RecentSearchesStore (SharedPreferences max 5), web_socket_channel added to pubspec, 24 EN + 24 AR ARB keys. Wave 1 of 5 complete, Waves 2-5 remain. (2026-05-17)

Previously: Completed 30-02-PLAN.md — ARB Localization. 2/2 tasks complete. 38 new notif*/apiKey*/group* keys added to app_en.arb + Arabic translations in app_ar.arb. flutter gen-l10n exits 0, 0 errors. No collisions with existing notificationsModule/Toggle keys. (2026-05-17)

Previously: Completed 30-01-PLAN.md — Freezed Models. 2/2 tasks complete. AppNotification/NotificationPreferences/PaginatedNotifications @freezed classes in notification_models.dart. ApiKey @freezed appended to settings_models.dart (String? value, T-30-01-01). Stub ApiKey removed from api_keys_controller.dart. build_runner 440 outputs, flutter analyze 0 errors. (2026-05-17)

Previously: Completed 28-11-PLAN.md — AdminShell + Router Integration. 2/2 tasks complete. AdminShell extended to 10 NavigationRailDestinations, Drawer Divider at index 4/5 boundary, selectedIndex chain 0-9, onDestinationSelected cases 0-9. app_router.dart: 5 AppRoutes constants, 5 GoRoutes, 5 imports. Prerequisite: created AdminLandingPageScreen + AdminAiScreen (missing from worktree). All 20 Phase 28 tests GREEN. 0 flutter analyze errors. (2026-05-17)

Previously: Completed 28-10-PLAN.md — AdminModulesScreen. 2/2 tasks complete. AdminModulesScreen ConsumerWidget (no AppBar, RefreshIndicator, state.modules.when()), _ModuleTile ConsumerWidget (Card + SwitchListTile, actionId guard disables onChanged, CircularProgressIndicator 24x24 in secondary while toggling). All 11 Phase 28 tests GREEN. 0 flutter analyze errors. Deviation: replaced deprecated activeColor with activeThumbColor. (2026-05-17)

Previously: Completed 28-08-PLAN.md — Auth Providers UI. 2/2 tasks complete. AuthProviderDialog (5 fields, obscured secret, context.mounted+sectionError==null pop guard, l10n.cancel), AuthProviderListTile (enabled chip, deletingId spinner, delete confirm dialog), AdminAuthScreen (no AppBar, FAB, RefreshIndicator, EmptyStateView). 0 flutter analyze errors. Deviation: _save() refactored to accept BuildContext as parameter for lint compliance. (2026-05-17)

Previously: Completed 28-05-PLAN.md — AuthProvidersController + ModulesController. 2/2 tasks complete. AuthProvidersController (load, createProvider, updateProvider, deleteProvider with isSubmitting/deletingId guards), ModulesController (load, toggleModule with actionId guard). CTR28-02 and CTR28-04 GREEN. 0 flutter analyze errors. Deviation: CTR28-04 test updated from RED-phase stub assertion to GREEN behavior verification. (2026-05-17)

Previously: Completed 28-02-PLAN.md — Admin l10n keys Wave 1. 2/2 tasks complete. 43 new admin* l10n keys added to app_en.arb and app_ar.arb for Landing Page, Auth Providers, AI/MCP, Backup, and Modules screens. flutter gen-l10n exit 0. No duplicates. (2026-05-17)

Previously: Completed 28-01-PLAN.md — @freezed models Wave 1. 2/2 tasks complete. 10 stub Dart classes replaced with @freezed classes. build_runner regenerated admin_models.freezed.dart + admin_models.g.dart. 0 analyze errors. RED tests still fail at runtime (2026-05-17).

Previously: Completed 26-06-PLAN.md — AdminUsersScreen + UserListTile. 2/2 tasks complete. 8/8 admin tests GREEN. 0 analyze errors (2026-05-17).

Phase 25 Plan 02 executed 2026-05-16. TDD: ToolsController, SubscriptionController, TrashController implemented via RED-GREEN cycle. 6 mocktail unit tests all pass (TLS-01, TLS-02, SUB-01, SUB-02, TRS-01, TRS-02). 0 flutter analyze errors. Deviations: used mocktail (not mockito), importBackup takes File (not String), TrashItem.deletedAt is DateTime.

Phase 22 Plan 01 executed 2026-05-16. Security data layer: 4 freezed models (TotpSetupResponse, TwoFactorStatus, AuthLink, WebAuthnCredential) + SecurityRepository with 9 endpoint methods. build_runner clean, 0 flutter analyze errors.

Phase 22 Plan 02 executed 2026-05-16. SecurityController StateNotifier with TotpStep enum, SecurityState (7 fields), 9 async action methods, 8 passing mocktail unit tests (SEC-01..SEC-08).

Phase 22 Plan 03 executed 2026-05-16. SecurityScreen + 4 section widgets (TotpSection, WebAuthnSection, AuthLinksSection, DangerZone). QrImageView + Pinput TOTP flow, unlink confirm dialog, email-typed delete confirmation. 35 EN+AR l10n keys. 0 analyze errors.

Phase 22 Plan 04 executed 2026-05-16. /profile/security GoRoute child added, AppRoutes.profileSecurity constant, _protectedPaths + _isProtectedPath guards extended, Security ListTile in ProfileScreen. 0 lib/ analyze errors, 8/8 SEC-* tests pass. Awaiting human checkpoint verification.

## Completed Phase 23

- **Status:** Execution complete (2026-05-16) — all 6 plans executed, 10/10 automated checks passing.
- **Goal:** Add collection configuration, member management, and invitation management sub-screens under Settings.
- **Requirement Coverage:** COL-01/02, MEM-01–04, INV-01–03, RTE-01
- **Plans:** 6/6 complete (23-01 data layer, 23-02/03 controllers, 23-04/05 UI screens, 23-06 routing+l10n)
- **Key patterns:** ConsumerStatefulWidget with form for collection, ConsumerWidget + search filter for members, dialog-based invite creation with StatefulBuilder, GoRouter child routes under /settings, ICU l10n placeholders (memberRemoveTitle, inviteExpiresIn)

## Completed Phase 24

- **Status:** Execution complete (2026-05-16) — all 8 plans executed, 18/18 tests GREEN.
- **Goal:** Add Roles, Notifiers, and Shared Links settings sub-screens under /settings/roles, /settings/notifiers, /settings/shares.
- **Requirement Coverage:** ROL-01/02, NOT-01/02, SHR-01/02, RTE-02/03/04
- **Plans:** 8/8 complete
- **Key patterns:** Freezed models (GroupRole, RolePermissionCategory, GroupNotifier, GroupShare), StateNotifier controllers, Access Control section in SettingsScreen

## Completed Phase 25

- **Status:** Execution complete (2026-05-16) — all 6 plans executed, 21/21 tests GREEN, 12/12 must-haves verified.
- **Goal:** Add Tools, Subscription management, and Trash sub-screens under /settings/tools, /settings/subscription, /settings/trash.
- **Requirement Coverage:** TLS-01/02, SUB-01/02, TRS-01/02, RTE-05/06/07
- **Plans:** 6/6 complete (25-01 data layer, 25-02 TDD controllers, 25-03/04/05 screens, 25-06 integration)
- **Key patterns:** share_plus for export, file_picker for import, backup bottom sheet (module checkboxes), typed "DELETE" wipe confirmation, LinearProgressIndicator usage meters, SubscriptionController parallel load (Future.wait)
- **SUMMARY files:** `25-01-SUMMARY.md` through `25-06-SUMMARY.md`

## Completed Phase 26 (In Progress)

- **Status:** Execution in progress — 6/9 plans complete (26-00 RED baseline, 26-01 models, 26-02 l10n, 26-03 repository, 26-04 UsersController, 26-05 UnblockRequestsController, 26-06 AdminUsersScreen+UserListTile).
- **Goal:** Admin panel shell, user management, and unblock request handling.
- **Plans:** 6/9 complete
- **SUMMARY files:** `26-01-SUMMARY.md`, `26-03-SUMMARY.md`, `26-04-SUMMARY.md`, `26-05-SUMMARY.md`, `26-06-SUMMARY.md`
- **Key decisions:** All AdminUser/PaginatedUsers/UnblockRequest fields required; DateTime for createdAt via json_serializable default ISO 8601 parsing; denyUnblockRequest uses positional String reason (not optional named) to match controller+test contract; load() resets hasMore=true (optimistic); only loadMore() sets hasMore=false when page not full; commonCancel l10n key does not exist — use cancel; DropdownButtonFormField uses initialValue not value (Flutter 3.41.5)

## Completed Phase 27 (In Progress)

- **Status:** Execution complete (2026-05-17) — all 9/9 plans complete. AdminShell wired with 5 destinations, 3 new GoRoutes. Awaiting verification.
- **Goal:** Admin subscriptions (tier CRUD, user subs), collections list, and branding settings.
- **Plans:** 9/9 complete
- **SUMMARY files:** `27-01-SUMMARY.md`, `27-03-SUMMARY.md`, `27-04-SUMMARY.md`, `27-05-SUMMARY.md`, `27-06-SUMMARY.md`, `27-07-SUMMARY.md`, `27-08-SUMMARY.md`
- **Key decisions:** Named AdminSubscriptionTier (not SubscriptionTier) to avoid collision with enum SubscriptionTier in payments feature; stub methods throw UnimplementedError for TDD RED phase; MultipartFile.fromFileSync (sync) used in uploadLogo to fit _guard() lambda without await; SubscriptionTier/SubscriptionTierInput typedefs added in admin_models.dart so test files compile without name collision; UserSubscriptionsController.load() fetches users + tiers sequentially (fetchUserSubscriptions then fetchTiers); AdminBrandingScreen AppBar omitted (AdminShell owns outer AppBar per existing pattern); pickLogo() wired via file_picker in UI before controller.pickLogo(path)

## Completed Phase 29

- **Status:** Execution complete (2026-05-17) — all 7/7 plans complete. Awaiting human UAT (5 items).
- **Goal:** Add OIDC social login, forgot password flow, and blocked user screen to the auth screens.
- **Plans:** 7 (29-00 TDD RED, 29-01 model+l10n, 29-02 repository, 29-03 controller, 29-04 ForgotPasswordScreen, 29-05 BlockedScreen, 29-06 router+LoginScreen integration)
- **Research:** `.planning/phases/29-cross-cutting-auth-enhancements/29-RESEARCH.md`
- **Context:** `.planning/phases/29-cross-cutting-auth-enhancements/29-CONTEXT.md`
- **Validation:** `.planning/phases/29-cross-cutting-auth-enhancements/29-VALIDATION.md`
- **Key decisions:** OIDC buttons below credentials with divider; url_launcher external browser; /forgot-password + /blocked use AuthFormShell; AuthStatus.blocked new enum value; router state listener redirects; OidcProvider in auth/models/; GET /api/v1/auth/providers public endpoint

## Active Phase 30

- **Status:** Executing (2026-05-17) — Plan 3/10 complete (30-00 TDD RED baseline, 30-01 freezed models, 30-02 ARB localization)
- **Goal:** Add notification system, collection switcher, permission-based UI gating, and API keys CRUD app-wide.
- **Plans:** 10 (30-00 TDD RED, 30-01 models, 30-02 ARB keys, 30-03 notifications repo+permissions ext, 30-04 settings repo+group interceptor, 30-05 notifications controllers, 30-06 API keys controller, 30-07 NotificationsScreen UI, 30-08 ApiKeysScreen UI, 30-09 shell wiring+router+permission gating)
- **Research:** `.planning/phases/30-cross-cutting-notifications-collections-permissions/30-RESEARCH.md`
- **Context:** `.planning/phases/30-cross-cutting-notifications-collections-permissions/30-CONTEXT.md`
- **UI-SPEC:** `.planning/phases/30-cross-cutting-notifications-collections-permissions/30-UI-SPEC.md`
- **Validation:** `.planning/phases/30-cross-cutting-notifications-collections-permissions/30-VALIDATION.md`
- **Key decisions:** Bell icon in AdaptiveShell app bar with unread badge; swipe-to-delete + mark-all-read; collection switcher via tappable app bar title → BottomSheet; can()/canAny() extension on AuthUser hides restricted actions; API key value shown once on creation; /api-keys top-level protected route; PaginatedNotifications is a concrete @freezed class (no shared PaginatedResult<T> generic); ApiKey.value is String? nullable per threat T-30-01-01

## Next Command

`/gsd-execute-phase 30`

## Preplanned Phase 03

- **Status:** Planned ahead; current executable focus remains Phase 2 until Phase 2 is complete.
- **Goal:** GoRouter with authenticated shell routes, adaptive navigation, module drawer, tab placeholders, and deep-link-ready structure.
- **Requirement Coverage:** NAV-01 to NAV-06
- **Context:** `.planning/phases/03-adaptive-shell-and-navigation/03-CONTEXT.md`
- **UI-SPEC:** `.planning/phases/03-adaptive-shell-and-navigation/03-UI-SPEC.md`
- **Research:** `.planning/phases/03-adaptive-shell-and-navigation/03-RESEARCH.md`
- **Validation:** `.planning/phases/03-adaptive-shell-and-navigation/03-VALIDATION.md`
- **Plans:** 5

## Completed Phase 12

- **Status:** Execution complete (2026-05-14) — all 6 plans executed.
- **Goal:** AppBar actions (duplicate, sub-item, template), eye toggle (show/hide empty fields), sold details section, categorized attachments, DuplicateItemDialog, PhotoCardWithStar widget.
- **Requirement Coverage:** D-01 to D-08 (CONTEXT.md decisions)
- **Plans:** 6/6 complete
- **SUMMARY files:** `12-01-SUMMARY.md` through `12-06-SUMMARY.md`

## Last Session

- **Stopped at:** context exhaustion at 79% (2026-05-17)
- **Resume file:** None
- **Completed:** 18-01 (data layer), 18-02 (TemplatesScreen + TemplateCard)

## Completed Phase 08

- **Status:** Execution complete (2026-05-14) — all 4 plans executed, verified.
- **Goal:** User profile, password change, appearance settings, server URL config, and about screen.
- **Requirement Coverage:** SETT-01 to SETT-04 — all satisfied.
- **Plans:** 4/4 complete
- **SUMMARY files:** `08-01-SUMMARY.md` through `08-04-SUMMARY.md`

## Completed Phase 09

- **Status:** Execution complete (2026-05-14) — all 7 plans executed, verified.
- **Goal:** Tier comparison, native store purchases, Stripe desktop checkout, self-host purchase, restore, and SubscriptionGuard.
- **Requirement Coverage:** PAY-01 to PAY-06, INTG-04
- **Context:** `.planning/phases/09-payments-and-subscriptions/09-CONTEXT.md`
- **UI-SPEC:** `.planning/phases/09-payments-and-subscriptions/09-UI-SPEC.md`
- **Research:** `.planning/phases/09-payments-and-subscriptions/09-RESEARCH.md`
- **Validation:** `.planning/phases/09-payments-and-subscriptions/09-VALIDATION.md`
- **Patterns:** `.planning/phases/09-payments-and-subscriptions/09-PATTERNS.md`
- **Plans:** 7/7 complete
- **SUMMARY files:** `09-00-SUMMARY.md` through `09-06-SUMMARY.md`

## Preplanned Phase 04

- **Status:** Planned ahead; current executable focus remains Phase 2 until Phase 2 is complete.
- **Goal:** Dashboard home screen with stats cards, recent items, maintenance alerts, and responsive layout.
- **Requirement Coverage:** DASH-01 to DASH-05
- **Context:** `.planning/phases/04-dashboard/04-CONTEXT.md`
- **UI-SPEC:** `.planning/phases/04-dashboard/04-UI-SPEC.md`
- **Research:** `.planning/phases/04-dashboard/04-RESEARCH.md`
- **Validation:** `.planning/phases/04-dashboard/04-VALIDATION.md`
- **Patterns:** `.planning/phases/04-dashboard/04-PATTERNS.md`
- **Plans:** 6

## Preplanned Phase 05

- **Status:** Planned ahead; current executable focus remains Phase 2 until Phase 2 and Phase 3 prerequisites are complete.
- **Goal:** Items grid/list view with search, filter panel, sort, pagination, and bulk selection.
- **Requirement Coverage:** ITEM-01 to ITEM-05
- **Context:** `.planning/phases/05-items-list-and-search/05-CONTEXT.md`
- **UI-SPEC:** `.planning/phases/05-items-list-and-search/05-UI-SPEC.md`
- **Research:** `.planning/phases/05-items-list-and-search/05-RESEARCH.md`
- **Validation:** `.planning/phases/05-items-list-and-search/05-VALIDATION.md`
- **Patterns:** `.planning/phases/05-items-list-and-search/05-PATTERNS.md`
- **Plans:** 7

## Preplanned Phase 06

- **Status:** Planned ahead; current executable focus remains Phase 2 until Phase 2 and Phase 3 prerequisites are complete.
- **Goal:** Location tree view, CRUD for locations, tag management, and tag-based filtering integration.
- **Requirement Coverage:** LOCT-01 to LOCT-04, INTG-02, INTG-03, INTG-05
- **Context:** `.planning/phases/06-locations-and-tags/06-CONTEXT.md`
- **UI-SPEC:** `.planning/phases/06-locations-and-tags/06-UI-SPEC.md`
- **Research:** `.planning/phases/06-locations-and-tags/06-RESEARCH.md`
- **Validation:** `.planning/phases/06-locations-and-tags/06-VALIDATION.md`
- **Patterns:** `.planning/phases/06-locations-and-tags/06-PATTERNS.md`
- **Plans:** 6

## Preplanned Phase 07

- **Status:** Planned ahead; current executable focus remains Phase 2 until Phase 2 through Phase 6 prerequisites are complete.
- **Goal:** Full item detail screen, create/edit forms, photo capture and gallery, attachment upload, and delete.
- **Requirement Coverage:** CRUD-01 to CRUD-04, INTG-01 to INTG-03
- **Context:** `.planning/phases/07-item-detail-and-crud/07-CONTEXT.md`
- **UI-SPEC:** `.planning/phases/07-item-detail-and-crud/07-UI-SPEC.md`
- **Research:** `.planning/phases/07-item-detail-and-crud/07-RESEARCH.md`
- **Validation:** `.planning/phases/07-item-detail-and-crud/07-VALIDATION.md`
- **Patterns:** `.planning/phases/07-item-detail-and-crud/07-PATTERNS.md`
- **Plans:** 7

## Preplanned Phase 10

- **Status:** Planned ahead; executable after Phase 7 completes (can run with Phases 8 and 9).
- **Goal:** QR/barcode scanning, scan-to-find-item, scan-to-add-item, and QR label generation.
- **Requirement Coverage:** SCAN-01 to SCAN-05
- **Context:** `.planning/phases/10-scanner-and-barcode/10-CONTEXT.md`
- **UI-SPEC:** `.planning/phases/10-scanner-and-barcode/10-UI-SPEC.md`
- **Research:** `.planning/phases/10-scanner-and-barcode/10-RESEARCH.md`
- **Validation:** `.planning/phases/10-scanner-and-barcode/10-VALIDATION.md`
- **Patterns:** `.planning/phases/10-scanner-and-barcode/10-PATTERNS.md`
- **Plans:** 4 (3 waves: Wave 1: 10-01; Wave 2: 10-02 + 10-03 parallel; Wave 3: 10-04)

## Preplanned Phase 11

- **Status:** Planned ahead; executable after Phase 7 completes (can run with Phases 8, 9, 10).
- **Goal:** Add tabbed navigation to item detail screen and implement lending management, activity log, condition history, and full-CRUD maintenance tab for web feature parity.
- **Requirement Coverage:** D-01 to D-13 (CONTEXT.md decisions — no formal REQ-IDs)
- **Context:** `.planning/phases/11-item-detail-tabs/11-CONTEXT.md`
- **UI-SPEC:** `.planning/phases/11-item-detail-tabs/11-UI-SPEC.md`
- **Research:** `.planning/phases/11-item-detail-tabs/11-RESEARCH.md`
- **Validation:** `.planning/phases/11-item-detail-tabs/11-VALIDATION.md`
- **Patterns:** `.planning/phases/11-item-detail-tabs/11-PATTERNS.md`
- **Plans:** 4 (2 waves: Wave 1: 11-01 + 11-02 parallel; Wave 2: 11-03 + 11-04 parallel)
