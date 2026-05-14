# Roadmap: Hoomi Flutter App MVP

**Created:** 2026-05-08
**Source:** `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`
**Granularity:** Fine

## Milestone v1.0

Build the Hoomi Flutter app MVP across 10 phases. Phases 4, 5, and 6 can run in parallel after navigation is in place. Phases 8, 9, and 10 can run in parallel after item CRUD foundations are complete.

## Phase 1: Project Setup and Design System

**Goal:** Clean project structure, updated dependencies, refined design tokens, and foundation widgets.

**Plans:**

**Wave 1**
- 1.1 Clean up old generated and stale project code. (`01-01-clean-project-structure`)

**Wave 2** *(blocked on Wave 1 completion)*
- 1.2 Update `pubspec.yaml` dependencies and asset directories. (`01-02-update-dependencies-assets`)

**Wave 3** *(blocked on Wave 1 completion; can run in parallel after cleanup)*
- 1.3 Refine design tokens from mockups. (`01-03-refine-theme-tokens`)
- 1.5 Extend localization. (`01-05-extend-localization`)

**Wave 4** *(blocked on theme tokens and localization)*
- 1.4 Add foundation widgets. (`01-04-add-foundation-widgets`)

**Wave 5** *(blocked on all implementation plans)*
- 1.6 Verify Phase 1. (`01-06-verify-phase-1`)

**Cross-cutting constraints:**
- Preserve current `.planning/` even though the older source plan says to remove planning artifacts.
- Keep Phase 1 UI minimal: localized app title plus setup-complete placeholder only.
- Use Terracotta design tokens and localized copy throughout new core app code.

**Requirements:** FOUND-01 to FOUND-05, DSGN-01 to DSGN-04, L10N-01 to L10N-02

## Phase 2: Networking and Authentication

**Goal:** Dio HTTP client, interceptor chain, typed exceptions, base repository pattern, full auth flow, and auth screens.

**Plans:**
**Wave 1**
- 2.1 Add typed exceptions. (`02-01-add-typed-exceptions`)
- 2.3 Add auth models. (`02-03-add-auth-models`)

**Wave 2** *(blocked on typed exceptions)*
- 2.2 Add Dio client and interceptors. (`02-02-add-dio-client-and-interceptors`)

**Wave 3** *(blocked on exceptions, Dio client, and auth models)*
- 2.4 Add auth repository. (`02-04-add-auth-repository`)

**Wave 4** *(blocked on repository and token/network infrastructure)*
- 2.5 Add auth state provider. (`02-05-add-auth-state-provider`)

**Wave 5** *(blocked on auth state provider; can run in parallel)*
- 2.6 Build login screen. (`02-06-build-login-screen`)
- 2.7 Build register screen. (`02-07-build-register-screen`)
- 2.8 Build 2FA verification screen. (`02-08-build-2fa-verification-screen`)

**Wave 6** *(blocked on all auth screens)*
- 2.9 Wire auth into the app and verify. (`02-09-wire-auth-into-app-and-verify`)

**Cross-cutting constraints:**
- Store and send `TokenResponse.token` exactly as returned, including the `Bearer ` prefix; never double-prefix authorization headers.
- Persist only the final auth token in secure storage and only when keep-me-signed-in is checked; pending 2FA token remains memory-only.
- Persist custom server URL in non-secure preferences; credentials and tokens stay in secure storage.
- Keep Phase 2 wiring to `MaterialApp` home switching only; GoRouter shell, dashboard, and module navigation remain Phase 3.
- Localize all new user-facing auth copy in English and Arabic.

**Requirements:** AUTH-01 to AUTH-08

## Phase 3: Adaptive Shell and Navigation

**Goal:** GoRouter with authenticated shell routes, adaptive navigation, module drawer, tab placeholders, and deep-link-ready structure.

**Plans:**
**Wave 1**
- 3.4 Add placeholder screens for all tab targets. (`03-04-add-placeholder-screens-for-all-tab-targets`)
- 3.3 Build module drawer. (`03-03-build-module-drawer`)

**Wave 2** *(blocked on placeholders and destination metadata)*
- 3.1 Configure GoRouter. (`03-01-configure-gorouter`)

**Wave 3** *(blocked on GoRouter and module drawer)*
- 3.2 Build AdaptiveShell. (`03-02-build-adaptive-shell`)

**Wave 4** *(blocked on all routing, shell, drawer, and placeholder plans)*
- 3.5 Wire router into app and verify. (`03-05-wire-router-into-app-and-verify`)

**Cross-cutting constraints:**
- Preserve intended protected locations through login, but never restore auth-only, loading, empty, or malformed locations.
- Do not show protected shell content while session auth is checking or while 2FA is required.
- Keep Phase 3 placeholders route-ready and localized without real dashboard, item, scanner, analytics, profile, settings, subscription, or module feature behavior.
- Use the static destination registry as the shared source of truth for router, shell, drawer, and sidebar destinations.
- Keep module drawer/sidebar free of dynamic counts, badges, subscription tiers, and upgrade prompts until later phases.

**Requirements:** NAV-01 to NAV-06

## Phase 4: Dashboard

**Goal:** Dashboard home screen with stats cards, recent items, maintenance alerts, and responsive layout.

**Plans:**
**Wave 1**
- 4.1 Add dashboard models. (`04-01-add-dashboard-models`)

**Wave 2** *(blocked on dashboard models)*
- 4.2 Add dashboard repository. (`04-02-add-dashboard-repository`)

**Wave 3** *(blocked on dashboard repository)*
- 4.3 Add dashboard controller. (`04-03-add-dashboard-controller`)

**Wave 4** *(blocked on dashboard controller)*
- 4.4 Build dashboard shell and stats. (`04-04-build-dashboard-shell-and-stats`)

**Wave 5** *(blocked on dashboard shell and stats)*
- 4.5 Build recent items and maintenance alert sections. (`04-05-build-recent-and-maintenance-sections`)

**Wave 6** *(blocked on all dashboard sections)*
- 4.6 Add refresh, responsive layout, and verification. (`04-06-add-refresh-responsive-layout-and-verify`)

**Cross-cutting constraints:**
- Use `GET /api/v1/maintenance?status=scheduled` for maintenance due alerts; do not use the unregistered `/groups/statistics/maintenance` path or warranty-expiring statistics.
- Keep recent items and maintenance rows display-only until later item detail and maintenance workflows exist.
- Preserve successful dashboard sections during partial failures and pull-to-refresh.
- Localize all dashboard copy in English and Arabic.

**Requirements:** DASH-01 to DASH-05
**Can run with:** Phases 5 and 6

## Phase 5: Items List and Search

**Goal:** Items grid/list view with search, filter panel, sort, pagination, and bulk selection.

**Plans:**
**Wave 1**
- 5.1 Add item models. (`05-01-add-item-models`)

**Wave 2** *(blocked on Wave 1 completion)*
- 5.2 Add items repository. (`05-02-add-items-repository`)

**Wave 3** *(blocked on items repository)*
- 5.3 Add items controller. (`05-03-add-items-controller`)

**Wave 4** *(blocked on items controller)*
- 5.4 Build items list shell and filters. (`05-04-build-items-list-shell-and-filters`)

**Wave 5** *(blocked on items list shell and filters)*
- 5.5 Build item cards, responsive grid, and pagination. (`05-05-build-item-cards-grid-and-pagination`)

**Wave 6** *(blocked on item cards, grid, and pagination)*
- 5.6 Add bulk selection and actions. (`05-06-add-bulk-selection-and-actions`)

**Wave 7** *(blocked on all items implementation plans)*
- 5.7 Wire localization and verify. (`05-07-wire-localization-and-verify`)

**Cross-cutting constraints:**
- Use `GET /api/v1/items` with backend query parameter names `q`, `locations`, `tags`, `includeArchived`, `onlyWithPhoto`, `onlyWithoutPhoto`, `orderBy`, `page`, and `pageSize`.
- Use `POST /api/v1/items/bulk-edit` only for supported actions: `set_location`, `add_tags`, `remove_tags`, and `set_field`.
- Keep item cards display-only until Phase 7; long-press selection is the only card interaction introduced in Phase 5.
- Preserve loaded results during refresh and append failures.
- Keep location/tag pickers manual tokenized ID inputs until Phase 6.
- Localize all new items copy in English and Arabic.

**Requirements:** ITEM-01 to ITEM-05
**Can run with:** Phases 4 and 6

## Phase 6: Locations and Tags

**Goal:** Location tree view, CRUD for locations, tag management, and tag-based filtering integration.

**Plans:**
**Wave 1**
- 6.1 Add location and tag models. (`06-01-add-location-and-tag-models`)

**Wave 2** *(blocked on Wave 1 completion)*
- 6.2 Add taxonomy repositories and controller. (`06-02-add-taxonomy-repositories-and-controller`)

**Wave 3** *(blocked on taxonomy repositories and controller)*
- 6.3 Build location tree management. (`06-03-build-location-tree-management`)

**Wave 4** *(blocked on taxonomy repositories and location screen shell)*
- 6.4 Build tag board management. (`06-04-build-tag-board-management`)

**Wave 5** *(blocked on taxonomy repositories and controller)*
- 6.5 Add reusable taxonomy pickers. (`06-05-add-reusable-taxonomy-pickers`)

**Wave 6** *(blocked on location tree, tag board, and reusable pickers)*
- 6.6 Integrate item filters, routing, localization, and verification. (`06-06-integrate-items-filters-routing-and-verify`)

**Cross-cutting constraints:**
- Use `/api/v1/tags`, not stale label endpoints.
- Use `/api/v1/locations/tree` with `withItems=true` and compute recursive location item totals client-side.
- Preserve Phase 5 item query semantics: selected location IDs feed `locations`, and selected tag IDs feed `tags`.
- Replace manual Phase 5 taxonomy ID inputs with searchable picker widgets owned by the locations/tags feature.
- After taxonomy mutations, refresh options, preserve expansion state where possible, prune deleted IDs from active item filters, and show a visible localized note.
- Keep floor-plan, labelmaker, QR, scanner, item detail, item create/edit, photo, attachment, subscription, and backend changes out of Phase 6.
- Localize all new Phase 6 copy in English and Arabic.

**Requirements:** LOCT-01 to LOCT-04, INTG-02, INTG-03, INTG-05
**Can run with:** Phases 4 and 5

## Phase 7: Item Detail and CRUD

**Goal:** Full item detail screen, create/edit forms, photo capture and gallery, attachment upload, and delete.

**Plans:**
**Wave 1**
- 7.1 Add full item models and repository. (`07-01-add-full-item-models-and-repository`)

**Wave 2** *(blocked on Wave 1 completion)*
- 7.2 Add item detail and form controllers. (`07-02-add-item-detail-and-form-controllers`)

**Wave 3** *(blocked on controllers; can run in parallel)*
- 7.3 Build item detail screen. (`07-03-build-item-detail-screen`)
- 7.4 Build create/edit item form. (`07-04-build-create-edit-item-form`)

**Wave 4** *(blocked on detail screen and form)*
- 7.5 Add photo and attachment flows. (`07-05-add-photo-and-attachment-flows`)

**Wave 5** *(blocked on detail, form, and media flows)*
- 7.6 Wire routing, entry points, and refresh integration. (`07-06-wire-routing-entrypoints-and-refresh`)

**Wave 6** *(blocked on all implementation plans)*
- 7.7 Add localization and final verification. (`07-07-localization-and-final-verification`)

**Cross-cutting constraints:**
- Use `/api/v1/items/{id}/path`, not stale `/api/v1/items/{id}/full-path`.
- Preserve Phase 5 long-press selection behavior; normal card tap navigates only outside selection mode.
- Reuse Phase 6 taxonomy pickers for create/edit location and tag selection.
- Keep duplicate, QR, move, lend, scanner add/find, floor plan, import/export, subscription gating, backend changes, and maintenance editing out of Phase 7.
- Save items before uploading queued media, then upload against the returned item ID.
- After create, edit, delete, and media mutations, refresh or invalidate item list, dashboard recent items, and taxonomy count surfaces where relevant.

**Requirements:** CRUD-01 to CRUD-04, INTG-01 to INTG-03
**Depends on:** Phases 4, 5, and 6

## Phase 8: Settings and Profile

**Goal:** User profile, password change, appearance settings, server URL config, and about screen.

**Plans:** 4 plans

**Wave 1**
- 8.1 Settings data layer — repository, notifiers, app wiring. (`08-01-PLAN.md`)

**Wave 2** *(blocked on Wave 1; 8.2 and 8.3 run in parallel)*
- 8.2 Profile screen and edit profile. (`08-02-PLAN.md`)
- 8.3 Settings screen, change password, sub-routes, localization. (`08-03-PLAN.md`)

**Wave 3** *(blocked on Wave 2)*
- 8.4 About screen. (`08-04-PLAN.md`)

Plans:
- [x] 08-01-PLAN.md — Settings repository, ThemeModeNotifier, LocaleNotifier, app wiring (2026-05-14)
- [x] 08-02-PLAN.md — ProfileScreen, EditProfileScreen, ProfileAvatar, ProfileController (2026-05-14)
- [x] 08-03-PLAN.md — SettingsScreen, ChangePasswordScreen, GoRouter sub-routes, ARB keys (2026-05-14)
- [x] 08-04-PLAN.md — AboutScreen with Env.appVersion and LicensePage (2026-05-14)

**Requirements:** SETT-01 to SETT-04
**Can run with:** Phases 9 and 10

## Phase 9: Payments and Subscriptions

**Goal:** Tier comparison, native store purchases, Stripe desktop checkout, self-host purchase, restore, and SubscriptionGuard.

**Plans:** 7 plans

**Wave 0** *(test stubs, unblocked)*
- [x] 09-00-PLAN.md — Wave 0 test stubs for all payment features

**Wave 1** *(can run in parallel)*
- [x] 09-01-PLAN.md — Subscription models (SubscriptionTier, SubscriptionStatus, SubscriptionStatusNotifier) + app_links in pubspec
- [x] 09-02-PLAN.md — PaymentRepository (IAP + Stripe + health-check), platform native patches (hoomi:// scheme), deep link listener in app.dart

**Wave 2** *(blocked on Wave 1; 9.3 and 9.4 run in parallel)*
- [x] 09-03-PLAN.md — SubscriptionGuard ConsumerWidget + _UpgradePrompt + guard ARB keys
- [x] 09-04-PLAN.md — PaywallScreen + TierCard + FeatureRow + PurchaseLoadingButton + router wired + paywall ARB keys

**Wave 3** *(blocked on Wave 2; 9.5 and 9.6 run in parallel)*
- [x] 09-05-PLAN.md — SelfHostPurchaseScreen 3-step wizard + SelfHostPurchaseController + WizardStepIndicator + HealthCheckResultView + TierBadge in ProfileScreen
- [x] 09-06-PLAN.md — INTG-04 integrations (ServerUrlStubTile guard, drawer guard) + restore purchases verify + deep link toast ARB key + full phase gate

**Requirements:** PAY-01 to PAY-06, INTG-04
**Can run with:** Phases 8 and 10

## Phase 10: Scanner and Barcode

**Goal:** QR/barcode scanning, scan-to-find-item, scan-to-add-item, and QR label generation.

**Plans:** 4 plans

**Wave 1**
- [ ] 10-01-PLAN.md — Scanner screen foundation: camera preview, overlay, torch, desktop fallback, item model barcode field, ARB keys, Wave 0 test stubs

**Wave 2** *(blocked on Wave 1; 10-02 and 10-03 run in parallel)*
- [ ] 10-02-PLAN.md — Scan-to-find and scan-to-add flows: ScannerController, barcode lookup, ScanNotFoundSheet, ItemFormArgs barcode extension, route wiring
- [ ] 10-03-PLAN.md — QR label generation: QrLabelSheet, QrLabelExporter (gallery save + share), QrLabelButton on ItemDetailScreen

**Wave 3** *(blocked on Wave 2)*
- [ ] 10-04-PLAN.md — Placeholder removal, ARB cleanup, full integration verification, human smoke test

**Requirements:** SCAN-01 to SCAN-05
**Can run with:** Phases 8 and 9

## Phase 11: Item Detail — Tabs, Lending, Activity, Condition History

**Goal:** Add tabbed navigation to the item detail screen and implement lending management, activity log, condition history, and full-CRUD maintenance tab for feature parity with the web frontend.

**Plans:** 4 plans

**Wave 1** *(can run in parallel)*
- [ ] 11-01-PLAN.md — Models and repository layer: new @freezed models (LendingRecord, ActivityLogEntry, ConditionEntry, request models), 9 new repository methods, all Phase 11 ARB strings
- [ ] 11-02-PLAN.md — Tab infrastructure: restructure ItemDetailScreen into DefaultTabController + 5-tab shell, extract DetailsTabView, create 4 stub tab views, remove maintenance from ItemDetailController

**Wave 2** *(blocked on Wave 1; 11-03 and 11-04 run in parallel)*
- [ ] 11-03-PLAN.md — Maintenance tab (full CRUD) and Lending tab (create, mark-returned, delete) with controllers, tile widgets, and bottom sheet forms
- [ ] 11-04-PLAN.md — Activity tab (paginated + filter chips) and Condition History tab (read-only color-coded timeline) with controllers and widgets

**Cross-cutting constraints:**
- Full-wrap tabs: `DefaultTabController` wraps the entire Scaffold body; current detail layout moves into the Details tab. 5 tabs: Details, Maintenance, Lending, Activity, Condition History.
- Horizontal `TabBar` on all screen sizes (compact and expanded alike — no side navigation on desktop).
- Non-Details tabs load lazily — data fetched on first tab switch, not on screen open. Tab resets to Details on every navigation (no persistence).
- Maintenance tab: full CRUD (create, edit, delete, complete) via bottom sheet form. Replaces the existing read-only `ItemMaintenanceTimeline` widget. Phase 16 handles the global maintenance screen only.
- Lending tab: bottom sheet for lend-item form; reload from API after mutations; swipe or action button for mark-returned; confirmed delete.
- Activity tab: load-more pagination (not infinite scroll); filter chips include Moves event type (no separate Moves tab).
- New models: `LendingRecord`, `LendingRecordCreate`, `ActivityLogEntry`, `ConditionEntry`.
- Localize all new copy in English and Arabic.

**Depends on:** Phase 7

## Dependency Graph

| Phase | Depends On | Parallelizable With |
|-------|------------|---------------------|
| 1 | None | None |
| 2 | 1 | None |
| 3 | 2 | None |
| 4 | 3 | 5, 6 |
| 5 | 3 | 4, 6 |
| 6 | 3 | 4, 5 |
| 7 | 4, 5, 6 | None |
| 8 | 7 | 9, 10 |
| 9 | 7 | 8, 10 |
| 10 | 7 | 8, 9 |
| 11 | 7 | None |

## Verification Standard

Each phase should run:

```bash
dart run build_runner build --delete-conflicting-outputs
flutter analyze --no-fatal-infos
flutter run -d linux
```

Use platform-appropriate alternatives when Linux smoke testing is unavailable.

## Next Up

**Execute Phase 2: Networking and Authentication** - run the nine network/auth plans.

`$gsd-execute-phase 2`

---
*Roadmap created: 2026-05-08*
*Last updated: 2026-05-14 after Phase 11 context*
