# Roadmap: Hoomi Flutter App MVP

**Created:** 2026-05-08
**Source:** `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`
**Granularity:** Fine

## Milestone v1.0

Build the Hoomi Flutter app across 31 phases. Phases 1–11 form the MVP core. Phases 12–31 add web-frontend feature parity organized in six execution waves (A–F). Wave A (12–15): item screen parity. Wave B (16–19): new standalone pages. Wave C (20–21): analytics and reports. Wave D (22–25): profile and settings parity. Wave E (26–28): admin panel. Wave F (29–31): cross-cutting features and polish.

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

---

## Wave A — Item Screens Parity (Phases 12–15)

*Prerequisite: Phases 2–7 complete*

## Phase 12: Item Detail — Actions, Sold Details, Attachments

**Goal:** Extend the item detail screen with contextual action buttons and missing data fields for full web parity.

**Features:**
- **Duplicate item** action with options dialog (copy maintenance, attachments, custom fields) — `POST /items/{id}/duplicate`
- **Create sub-item** action: navigate to form with parentId pre-filled
- **Save as template** action — `POST /templates`
- **Sold details section:** soldTo, soldPrice, soldDate, soldNotes display
- **Insurance dates** display (startDate, endDate)
- **Purchase date** display (purchaseTime)
- **Attachment categorization:** Group by type (photo, warranty, manual, receipt, attachment) with section headers
- **Primary photo** flag: star icon, tap to set — `PUT /items/{id}/attachments/{aid}`
- **Show/hide empty fields** toggle (local preference)

**Depends on:** Phases 7 and 11

## Phase 13: Item Form — Missing Fields and Parent/Child

**Goal:** Fill all gaps in the create/edit item form to match the web frontend's field set.

**Features:**
- **Parent item selector:** Search picker for sub-item relationship (parentId)
- **Sync child items locations** toggle
- **Condition dropdown:** Replace free text with New/Good/Fair/Poor segmented button
- **Archived** checkbox toggle
- **Asset ID** editable field
- **Purchase date** picker (purchaseTime)
- **Sold details section:** soldTo, soldPrice, soldDate, soldNotes editable fields
- **Insurance start/end dates** pickers
- **Custom fields editing:** Add/remove/edit key-value pairs with type selector — replace "coming soon" stub
- **Duplicate warning** on 409 conflict response

**Depends on:** Phase 7

**Plans:** 4 plans

**Wave 1** *(can run in parallel)*
- [ ] 13-01-PLAN.md — Extend ItemFormState + ItemFormArgs with missing fields; add all Phase 13 ARB strings
- [ ] 13-02-PLAN.md — ItemFormFields: assetId field, condition SegmentedButton, ItemParentPicker, locked banner, sync toggle

**Wave 2** *(blocked on Wave 1)*
- [ ] 13-03-PLAN.md — ItemFormAdvancedSections: Status section, date pickers, Sold Details, ItemCustomFieldsEditor

**Wave 3** *(blocked on Waves 1 and 2)*
- [ ] 13-04-PLAN.md — Wire all new fields in ItemFormScreen; 409 conflict handling and snackbar

## Phase 14: Item Form — Full Attachment Management and Receipt OCR

**Goal:** Replace the basic photo-only attachment flow with full per-category file management and OCR auto-fill.

**Features:**
- **Attachment category picker** per upload: photo, warranty, manual, attachment, receipt
- **Camera capture** per category (not just photos)
- **Attachment list per category** with delete and edit title
- **Receipt OCR:** Upload receipt → `POST /ocr/receipt` → auto-fill purchase price, vendor, date
- **Drag-and-drop reorder** on desktop
- New models: `OcrReceiptResult`

**Depends on:** Phases 7 and 13

**Requirements:** ATT-01 to ATT-09

**Plans:** 4 plans

**Wave 1**
- [x] 14-01-PLAN.md — Models (draftId, OcrReceiptResult), ocrReceipt repository method, file_picker dep, ARB strings, controller test stubs

**Wave 2** *(blocked on Wave 1; 14-02 and 14-03 run in parallel)*
- [x] 14-02-PLAN.md — ItemFormState restructure (queuedMediaByCategory, savedAttachments, uploadingDraftIds, OCR snapshots) and all new controller methods
- [x] 14-03-PLAN.md — New attachment widgets (AttachmentCategorySheet, AttachmentSourceSheet, AttachmentQueuedRow, AttachmentSavedRow, ItemFormAttachmentSection)

**Wave 3** *(blocked on Waves 1 and 2)*
- [x] 14-04-PLAN.md — Wire ItemFormAttachmentSection into item_form_screen.dart, OCR banner, delete item_form_media_preview.dart, human verification

## Phase 15: Items List — Table View and Import/Export

**Goal:** Add table view mode and CSV import/export to the items list screen.

**Features:**
- **Table view toggle:** Card grid ↔ DataTable with sortable columns
- **CSV import:** File picker → `POST /items/import` (multipart)
- **CSV export:** `GET /items/export` → share file
- **Search tips:** Info icon with syntax help
- **Asset ID search:** Detect `#` prefix, route to asset lookup
- View preference persistence

**Depends on:** Phase 5

**Plans:** 3 plans

**Wave 1**
- [x] 15-01-PLAN.md — Data layer: importItems, exportItems, getItemByAssetId repo methods; ItemsViewMode enum + viewMode state field; SharedPreferences persistence; 17 ARB keys

**Wave 2** *(blocked on Wave 1)*
- [x] 15-02-PLAN.md — New widgets: ItemsTableView (DataTable), ItemsSearchTipsSheet, extended ItemsSearchField (onInfoTap + onSubmitted)

**Wave 3** *(blocked on Waves 1 and 2)*
- [x] 15-03-PLAN.md — Screen wiring: AppBar overflow menu, _ItemsHeader view toggle, grid/table conditional, import/export flows, asset ID handler, tips sheet

**Requirements:** ITEM-02, ITEM-04

---

## Wave B — New Standalone Pages (Phases 16–19)

*Prerequisite: Wave A core complete*

## Phase 16: Maintenance — CRUD and Global Screen

**Goal:** Add a global maintenance screen to the app navigation and ensure full maintenance CRUD is reachable outside item detail.

**Features:**
- Global maintenance screen: `GET /maintenance?status=scheduled|completed`
- Filter by status tabs (Scheduled / Completed)
- Link to parent item from each entry
- Route: add `/maintenance` to router and module drawer
- Models: `MaintenanceEntryCreate`, `MaintenanceEntryUpdate`

**Depends on:** Phase 11

**Plans:** 3 plans

**Wave 1**
- [x] 16-01-PLAN.md — Data layer: MaintenancePage model, MaintenanceRepository, MaintenanceController, ARB strings, test stubs

**Wave 2** *(blocked on Wave 1)*
- [x] 16-02-PLAN.md — UI: MaintenanceEntryCard widget, MaintenanceScreen (TabBar + TabBarView), widget test stubs

**Wave 3** *(blocked on Waves 1 and 2)*
- [x] 16-03-PLAN.md — Wiring: GoRoute in branch 0, AppRoutes.maintenance, _protectedPaths, pinnedModuleDestinations, human verification

## Phase 17: Locations — Enhancements and Floor Plans

**Goal:** Add missing location tree controls and a floor plan editor with marker placement.

**Features:**
- **Expand all / Collapse all** buttons
- **Show items** under locations toggle (withItems=true API param already supported)
- **Location description** in form and display
- **Floor plan editor:**
  - Upload image → `POST /locations/{id}/floor-plan`
  - Display plan from `GET /locations/{id}/floor-plan`
  - Place/manage markers (items) → `PUT /locations/{id}/floor-plan/markers`
  - Delete plan → `DELETE /locations/{id}/floor-plan`
- Models: `FloorPlan`, `FloorPlanMarker`

**Depends on:** Phase 6

**Plans:** 5 plans

**Wave 1** *(can run in parallel)*
- [ ] 17-01-PLAN.md — Models + codegen: description + ItemTreeNode + FloorPlan/FloorPlanMarker + Env.showItemsKey + build_runner
- [ ] 17-02-PLAN.md — Repository + controller: floor plan CRUD methods + expandAll/collapseAll/toggleShowItems + SharedPreferences

**Wave 2** *(blocked on Wave 1; parallel)*
- [ ] 17-03-PLAN.md — Tree enhancements: AppBar overflow menu, description subtitle, floor plan button, _ItemTreeRow, form maxLines fix, tree ARB strings
- [ ] 17-04-PLAN.md — Floor plan screen: FloorPlanController + FloorPlanScreen + FloorPlanCanvas + ItemSearchSheet + floor plan ARB strings

**Wave 3** *(blocked on Waves 1 and 2)*
- [ ] 17-05-PLAN.md — Routing + verification: AppRoutes.floorPlan, nested GoRoute, _isProtectedPath fix, full analyze, human verification

## Phase 18: Templates Screen

**Goal:** Add a standalone templates screen for creating and reusing item templates.

**Features:**
- Template list grid: `GET /templates`
- Create template form: `POST /templates`
- Edit template: `PUT /templates/{id}`
- Delete template: `DELETE /templates/{id}`
- Duplicate template
- Create item from template: `POST /templates/{id}/create-item` with location picker
- Route: add `/templates` to router and module drawer
- Models: `ItemTemplateSummary`, `ItemTemplateOut`, `ItemTemplateCreate`

**Depends on:** Phases 7 and 13

## Phase 19: Calendar Screen

**Goal:** Add a calendar view showing maintenance events by date.

**Plans:** 3 plans

Plans:
- [ ] 19-01-PLAN.md — Data layer: CalendarRepository, CalendarController, CalendarState
- [ ] 19-02-PLAN.md — CalendarScreen UI: TableCalendar, event dots, day list, all states
- [ ] 19-03-PLAN.md — Routing, navigation destination, ARB keys, widget tests

**Wave 1:** 19-01-PLAN.md
**Wave 2:** 19-02-PLAN.md
**Wave 3:** 19-03-PLAN.md

**Requirements:** CAL-01 to CAL-08

**Depends on:** Phase 16

---

## Wave C — Analytics and Reports (Phases 20–21)

*Prerequisite: Phase 4 complete (analytics); Phase 10 complete (reports QR patterns)*

## Phase 20: Analytics Screen

**Goal:** Replace the analytics placeholder with real charts using the existing fl_chart dependency.

**Plans:** 5 plans

Plans:
- [x] 20-01-PLAN.md — Test stubs: 8 failing tests (ANLT-01..08) for controller and screen
- [x] 20-02-PLAN.md — Models (7 freezed), repository (7 fetch methods, _guard()), 25 ARB keys
- [x] 20-03-PLAN.md — AnalyticsController: parallel load, per-section isolation, setPeriod, refresh
- [x] 20-04-PLAN.md — UI widgets: section shell, donut/line/bar charts, list card, lent card, item row
- [x] 20-05-PLAN.md — Screen wiring: ConsumerWidget, 7 sections assembled, all 8 tests pass

**Wave 1:** 20-01-PLAN.md
**Wave 2:** 20-02-PLAN.md
**Wave 3:** 20-03-PLAN.md
**Wave 4:** 20-04-PLAN.md
**Wave 5:** 20-05-PLAN.md

**Requirements:** ANLT-01 to ANLT-08

**Features:**
- **Value by Category** pie/donut chart — `GET /groups/statistics/tags`
- **Value by Location** pie/donut chart — `GET /groups/statistics/locations`
- **Most expensive items** list — `GET /groups/statistics/most-expensive`
- **Warranty expiring** list — `GET /groups/statistics/warranty-expiring`
- **Lent items** count — `GET /lending/active-count`
- **Maintenance costs** chart — `GET /groups/statistics/maintenance-costs`
- **Total value over time** line chart — `GET /groups/statistics/purchase-price`
- New: `analytics_repository.dart`, `analytics_controller.dart`

**Depends on:** Phase 4

## Phase 21: Reports Screen

**Goal:** Add a reports screen for generating insurance reports, label sheets, and bill of materials.

**Features:**
- **Insurance report:** Filter form (location, tag, insured only) → table preview → PDF download — `GET /reporting/insurance`
- **Label generator:** Asset range, skip labels, dimensions, padding, columns, bordered, location row → QR label sheets (client-side with `qr_flutter` + render to image)
- **Bill of materials:** `GET /reporting/bill-of-materials`
- Route: add `/reports` to router and module drawer
- Download/share generated files

**Plans:** 5 plans

**Wave 1:** 21-01-PLAN.md
**Wave 2:** 21-02-PLAN.md
**Wave 3:** 21-03-PLAN.md
**Wave 4:** 21-04-PLAN.md
**Wave 5:** 21-05-PLAN.md

Plans:
- [x] 21-01-PLAN.md — RED test stubs for RPT-01..05 + stub source files
- [x] 21-02-PLAN.md — ReportsRepository (HTTP bytes), 28 ARB keys
- [x] 21-03-PLAN.md — InsuranceReportController, BomReportController, LabelSheetController
- [x] 21-04-PLAN.md — ReportsScreen UI + 3 card widgets + MultiSelectChipField
- [x] 21-05-PLAN.md — Route /reports, drawer entry, RPT-05 GREEN, human verified

**Requirements:** RPT-01 to RPT-05
**Depends on:** Phase 10

---

## Wave D — Profile and Settings Parity (Phases 22–25)

*Prerequisite: Phase 8 complete*

## Phase 22: Profile — Security and Account Management

**Goal:** Add security sub-screen (2FA, WebAuthn, OIDC links) and delete account to the profile.

**Features:**
- **Delete account:** Danger zone with typed confirmation → `DELETE /users/self`
- **Security sub-screen:**
  - TOTP 2FA setup: `POST /users/self/totp/setup` → QR display → verify → enable
  - TOTP disable: `DELETE /users/self/totp`
  - 2FA status: `GET /users/self/2fa/status`
  - Recovery codes: view + `POST /users/self/2fa/recovery-codes/regenerate`
  - WebAuthn key management: register/remove hardware keys
  - Linked accounts (OIDC): `GET/POST/DELETE /users/self/auth-links`
- Route: add `/profile/security`
- Models: `TotpSetupResponse`, `TwoFactorStatus`, `AuthLink`, `WebAuthnCredential`

**Depends on:** Phase 8

**Plans:** 4 plans

**Wave 1** (foundational data layer)
- [x] 22-01-PLAN.md — security_models.dart (4 freezed models) + security_repository.dart (9 endpoints)

**Wave 2** (blocked on Wave 1)
- [x] 22-02-PLAN.md — security_controller.dart (SecurityState + TotpStep + SecurityController) + 8 passing unit tests

**Wave 3** (blocked on Wave 2)
- [x] 22-03-PLAN.md — SecurityScreen + 4 section widgets (TOTP, WebAuthn, AuthLinks, DangerZone)

**Wave 4** (blocked on Wave 3)
- [x] 22-04-PLAN.md — ProfileScreen Security tile + GoRoute child + ~38 ARB keys + human verification

**Requirements:** SEC-01 to SEC-05

## Phase 23: Settings — Collection, Members, Invites

**Goal:** Add collection configuration, member management, and invite management sub-screens to settings.

**Features:**
- **Collection settings:** Name, currency selector, warranty alert days → `PUT /groups`
- **Members sub-screen:** List with search, role assignment, remove member — `GET/DELETE /groups/members`, `PUT /groups/members/{id}/role`
- **Invites sub-screen:** Create invitation, list invites, copy link, delete — `POST/GET/DELETE /groups/invitations`
- Routes: `/settings/collection`, `/settings/members`, `/settings/invites`
- Models: `GroupMember`, `GroupInvitation`, `GroupInfo`

**Plans:** 6 plans

**Wave 1**
- [x] 23-01-PLAN.md — Models (GroupInfo, GroupMember, GroupInvitation) + 8 repository methods + 4 RED test stubs

**Wave 2** *(blocked on Wave 1; 23-02 and 23-03 run in parallel)*
- [x] 23-02-PLAN.md — CollectionController + MembersController + COL/MEM tests GREEN
- [x] 23-03-PLAN.md — InvitesController + INV tests GREEN

**Wave 3** *(blocked on Wave 2; 23-04 and 23-05 run in parallel)*
- [x] 23-04-PLAN.md — CollectionScreen + MembersScreen + MemberListTile widget
- [x] 23-05-PLAN.md — InvitesScreen + InvitationListTile widget

**Wave 4** *(blocked on Wave 3)*
- [x] 23-06-PLAN.md — GoRouter children + SettingsScreen tiles + ARB l10n + 10/10 tests GREEN + human verify

**Depends on:** Phase 8

## Phase 24: Settings — Roles, Notifiers, Shared Links

**Goal:** Add roles, webhook notifiers, and shared link management to settings.

**Features:**
- **Roles sub-screen:** CRUD roles with permission toggles — `GET/POST/PUT/DELETE /roles`, `GET /permissions`
- **Notifiers sub-screen:** Webhook CRUD + test — `GET/POST/PUT/DELETE /notifiers`, `POST /notifiers/test`
- **Shared links sub-screen:** Create share (location filter, expiry), list, copy, revoke — `POST/GET/DELETE /shares`
- Routes: `/settings/roles`, `/settings/notifiers`, `/settings/shares`

**Depends on:** Phase 23

**Status:** ✅ Complete (2026-05-16) — 8/8 plans, 18/18 tests GREEN

## Phase 25: Settings — Import/Export Tools and Subscription Management

**Goal:** Add tools, backup, subscription management, and trash sub-screens to settings.

**Features:**
- **Tools sub-screen:**
  - CSV import/export (reuses Phase 15 flows)
  - Full backup export (module selection) → `POST /backups/export`
  - Full backup import (strategy selection) → `POST /backups/import`
  - Utility actions: ensure asset IDs, set primary photos, create thumbnails, zero datetimes
  - Wipe inventory (destructive confirmation)
- **Subscription management sub-screen:**
  - Current plan + usage meters — `GET /users/self/subscription`, `GET /users/self/usage`
  - Billing history — `GET /users/self/payments`
  - Cancel subscription — `POST /subscription/cancel`
  - Upgrade link to paywall
- **Trash sub-screen:** Restore deleted items
- Routes: `/settings/tools`, `/settings/subscription`, `/settings/trash`

**Depends on:** Phases 24 and 9

**Status:** ✅ Complete (2026-05-16) — 6/6 plans, 21/21 tests GREEN, 12/12 must-haves verified

---

## Wave E — Admin Panel (Phases 26–28)

*Prerequisite: Phases 3 and 8 complete*

## Phase 26: Admin Panel — Shell, Users, Unblock Requests

**Goal:** Build the admin panel shell with superuser guard and the users and unblock requests management screens.

**Features:**
- Admin shell layout with sidebar/drawer navigation
- Superuser guard (check role, redirect non-admins)
- **Users screen:** Search, list, block/unblock, delete, role assignment — `GET/DELETE /admin/users`, `PUT /admin/users/{id}/block`
- **Unblock requests screen:** List, approve, deny — `GET /admin/unblock-requests`, `PUT .../approve|deny`
- Routes: `/admin`, `/admin/users`, `/admin/unblock-requests`
- Add admin entry to module drawer (superuser only)

**Plans:** 9 plans

**Wave 0** (unblocked — RED test stubs)
- [ ] 26-00-PLAN.md — RED test stubs: 8 failing tests USR-01..05 + UBR-01..03 + stub source files

**Wave 1** (blocked on Wave 0; 26-01 and 26-02 run in parallel)
- [ ] 26-01-PLAN.md — Freezed models: AdminUser, PaginatedUsers, UnblockRequest + build_runner
- [ ] 26-02-PLAN.md — L10n: 23 admin* keys in app_en.arb + app_ar.arb

**Wave 2** (blocked on Wave 1)
- [ ] 26-03-PLAN.md — AdminRepository: 8 Dio methods + _guard() + adminRepositoryProvider

**Wave 3** (blocked on Wave 2; 26-04 and 26-05 run in parallel)
- [ ] 26-04-PLAN.md — UsersController: pagination + search + block/delete + USR tests GREEN
- [ ] 26-05-PLAN.md — UnblockRequestsController: load/approve/deny + UBR tests GREEN

**Wave 4** (blocked on Wave 3; 26-06 and 26-07 run in parallel)
- [ ] 26-06-PLAN.md — AdminUsersScreen + UserListTile (search bar, scroll pagination, PopupMenuButton)
- [ ] 26-07-PLAN.md — AdminUnblockScreen + UnblockRequestCard (Approve/Deny inline buttons)

**Wave 5** (blocked on Wave 4)
- [ ] 26-08-PLAN.md — AdminShell + GoRouter ShellRoute + superuser guard + module drawer + human verify

**Requirements:** ADM-01 to ADM-10
**Depends on:** Phases 3 and 8

## Phase 27: Admin Panel — Subscriptions, Collections, Branding

**Goal:** Add subscription tier management, user subscription assignment, collections list, and branding settings to the admin panel.

**Features:**
- **Subscription tiers:** Full CRUD (name, limits, pricing, Stripe link) — `GET/POST/PUT/DELETE /admin/subscription/tiers`
- **User subscriptions:** Assign tiers, bulk assign — `GET/PUT /admin/subscription/users`
- **Collections:** List, delete — `GET/DELETE /admin/collections`
- **Branding:** App name, logo upload/delete, support links — `PUT /branding`, `POST/DELETE /branding/logo`
- Routes: `/admin/subscriptions`, `/admin/collections`, `/admin/branding`

**Plans:** 9 plans

**Wave 0** (unblocked — RED test stubs)
- [ ] 27-00-PLAN.md — RED test stubs: 12-15 failing tests for 4 controllers + repository phase 27 methods

**Wave 1** (blocked on Wave 0; 27-01 and 27-02 run in parallel)
- [ ] 27-01-PLAN.md — @freezed models: AdminSubscriptionTier, AdminSubscriptionTierInput, PaginatedSubscriptionTiers, UserSubscription, PaginatedUserSubscriptions, AdminCollection, BrandingSettings, BrandingInput + build_runner
- [ ] 27-02-PLAN.md — L10n: 33 admin* keys in app_en.arb + app_ar.arb

**Wave 2** (blocked on Wave 1)
- [ ] 27-03-PLAN.md — Extend AdminRepository with 13 new Dio methods (tiers, user subs, collections, branding)

**Wave 3** (blocked on Wave 2; 27-04 and 27-05 run in parallel)
- [ ] 27-04-PLAN.md — SubscriptionTiersController + UserSubscriptionsController (8 tests GREEN)
- [ ] 27-05-PLAN.md — CollectionsController + BrandingController (6 tests GREEN)

**Wave 4** (blocked on Wave 3; 27-06 and 27-07 run in parallel)
- [ ] 27-06-PLAN.md — AdminSubscriptionsScreen (DefaultTabController + Tiers tab + Users tab + TierListTile + UserTierListTile)
- [ ] 27-07-PLAN.md — AdminCollectionsScreen + CollectionListTile + AdminBrandingScreen

**Wave 5** (blocked on Wave 4)
- [ ] 27-08-PLAN.md — AdminShell update (5 destinations) + 3 new GoRoutes + human checkpoint

**Requirements:** ADM-01 to ADM-10
**Depends on:** Phase 26

## Phase 28: Admin Panel — Landing Page, Auth, Backups, Modules

**Goal:** Add landing page editor, OIDC auth providers, AI config, backup management, and module toggles to the admin panel.

**Features:**
- **Landing page editor:** Visual sections or HTML code mode — `GET/PUT /admin/landing-page`
- **Auth providers:** OIDC CRUD — `GET/POST/PUT/DELETE /admin/auth/providers`
- **AI access settings** — `GET/PUT /admin/mcp/config`
- **Backup & restore:**
  - Export with module selection, import with strategy, job progress polling
  - Scheduled backups CRUD: `GET/POST/PUT/DELETE /backups/schedules`
  - Backup files list, download, delete
- **Module management:** Enable/disable toggles — `GET /modules/status`, `PUT /admin/modules/{id}`
- Routes: `/admin/landing-page`, `/admin/auth`, `/admin/ai`, `/admin/backup`, `/admin/modules`

**Plans:** 12 plans

Plans:
- [ ] 28-00-PLAN.md — RED baseline: failing tests + stub controllers/models
- [ ] 28-01-PLAN.md — @freezed models (10 new) + build_runner codegen
- [ ] 28-02-PLAN.md — L10n: 43 new admin* keys (EN + AR)
- [ ] 28-03-PLAN.md — AdminRepository: 16 new methods for all Phase 28 endpoints
- [ ] 28-04-PLAN.md — LandingPageController + AiConfigController (request-response pattern)
- [ ] 28-05-PLAN.md — AuthProvidersController (CRUD + deletingId) + ModulesController (actionId toggle)
- [ ] 28-06-PLAN.md — BackupController (Timer.periodic polling + schedule CRUD)
- [ ] 28-07-PLAN.md — AdminLandingPageScreen (PopScope HTML editor) + AdminAiScreen (Card form)
- [ ] 28-08-PLAN.md — AdminAuthScreen + AuthProviderDialog + AuthProviderListTile
- [ ] 28-09-PLAN.md — AdminBackupScreen (2-tab) + ScheduleDialog
- [ ] 28-10-PLAN.md — AdminModulesScreen (SwitchListTile cards)
- [ ] 28-11-PLAN.md — AdminShell 5→10 destinations + Drawer Divider + 5 GoRoutes

**Requirements:** ADM-11 to ADM-20

**Depends on:** Phase 27

---

## Wave F — Cross-Cutting Features and Polish (Phases 29–31)

*Prerequisite: Phases 2–3 complete + Wave D complete*

## Phase 29: Cross-Cutting — Auth Enhancements

**Goal:** Add OIDC social login, forgot password flow, and blocked user screen to the auth screens.

**Features:**
- **OIDC/social login buttons** on login: Fetch providers → display buttons → handle redirect flow
- **Forgot password flow:** Email form → `POST /users/forgot-password` → success message
- **Blocked user screen:** Display reason, unblock request form → `POST /users/self/unblock-request`
- Routes: `/blocked`, `/forgot-password`

**Plans:** 7 plans

**Wave 1** (parallel, foundational)
- [x] 29-0- [x] 29-00-PLAN.md — TDD RED baseline: auth_controller_blocked_test + auth_repository_oidc_test (7 failing tests + stubs)
- [x] 29-0- [x] 29-01-PLAN.md — OidcProvider @freezed model + build_runner + 18 l10n keys (EN+AR)

**Wave 2** (blocked on Wave 1; parallel)
- [x] 29-0- [x] 29-02-PLAN.md — AuthRepository: fetchOidcProviders, forgotPassword, submitUnblockRequest
- [x] 29-0- [x] 29-03-PLAN.md — AuthController: AuthStatus.blocked + isBlocked detection in checkSession + _completeAuthenticatedSession

**Wave 3** (blocked on Wave 2; parallel)
- [x] 29-0- [x] 29-04-PLAN.md — ForgotPasswordScreen (AuthFormShell, inline state, success message, Send again)
- [x] 29-0- [x] 29-05-PLAN.md — BlockedScreen (AuthFormShell, reason field, inline success, disabled submit)

**Wave 4** (blocked on Waves 2-3)
- [x] 29-0- [x] 29-06-PLAN.md — Router wiring: AppRoutes constants, GoRoutes, _authOnlyPaths, blocked redirect, onResetPassword; LoginScreen OIDC section; flutter analyze

**Depends on:** Phase 2

## Phase 30: Cross-Cutting — Notifications, Collections, Permissions

**Goal:** Add notification system, collection switcher, permission-based UI gating, and API key management app-wide.

**Features:**
- **Notification bell** in app bar with unread count — `GET /notifications/unread-count`
- **Notification list screen:** Paginated list, mark all read, delete — `GET/POST/DELETE /notifications`
- **Notification preferences** — `GET/PUT /notifications/preferences`
- **Collection switcher:** Fetch groups → switch active group → update API headers
- **Permission-based UI gating:** `can`/`canAny` checks on actions throughout the app
- **API keys screen:** CRUD — `GET/POST/PUT/DELETE /api-keys`
- Routes: `/notifications`, `/api-keys`

**Depends on:** Phases 3 and 23

**Plans:** 10 plans

**Wave 0** (unblocked — RED test stubs)
- [ ] 30-00-PLAN.md — RED test stubs: 14 failing tests (NOT-01..05, COL-SW-01..02, PERM-01..02, KEY-01..03, RTE-30..31) + stub source files

**Wave 1** (blocked on Wave 0; parallel)
- [ ] 30-01-PLAN.md — @freezed models: AppNotification, NotificationPreferences, PaginatedNotifications, ApiKey + build_runner
- [ ] 30-02-PLAN.md — L10n: 42 new notif*/group*/apiKey* keys in app_en.arb + app_ar.arb

**Wave 2** (blocked on Wave 1; parallel)
- [ ] 30-03-PLAN.md — NotificationsRepository (6 Dio methods) + AuthUserPermissions extension (can/canAny)
- [ ] 30-04-PLAN.md — SettingsRepository: 5 new methods (notif prefs + api keys CRUD) + ActiveGroupNotifier + GroupHeaderInterceptor + dioProvider wiring

**Wave 3** (blocked on Wave 2; parallel)
- [ ] 30-05-PLAN.md — NotificationsController (paginated + unread count) + NotificationPreferencesController
- [ ] 30-06-PLAN.md — ApiKeysController (load/createKey/deleteKey)

**Wave 4** (blocked on Wave 3; parallel)
- [ ] 30-07-PLAN.md — NotificationsScreen + NotificationTile + NotificationPreferencesScreen
- [ ] 30-08-PLAN.md — ApiKeysScreen + ApiKeyTile + create/delete dialogs

**Wave 5** (blocked on Wave 4)
- [ ] 30-09-PLAN.md — AdaptiveShell (bell + group title) + GroupSwitcherSheet + router wiring + SettingsScreen tile + human verify

**Requirements:** NOT-01..05, COL-SW-01..02, PERM-01..02, KEY-01..03, RTE-30..31

## Phase 31: Cross-Cutting — Real-Time Updates, Global Search, Polish

**Goal:** Add WebSocket live updates, global inventory search, quick-create shortcuts, and desktop keyboard bindings.

**Features:**
- **WebSocket real-time updates:** Tag/location/item mutation events → auto-refresh affected screens
- **Global search** in app bar (search items across inventory from anywhere)
- **Quick create menu** (FAB or app bar with item/location/tag shortcuts)
- **Desktop keyboard shortcuts** (Cmd+S save, Ctrl+N new) via Shortcuts/Actions widgets

**Depends on:** All prior phases

**Plans:** 7 plans

**Wave 1** (unblocked)
- [ ] 31-01-PLAN.md — Models + Env constants + pubspec dep + ARB keys + RecentSearchesStore

**Wave 2** (blocked on Wave 1)
- [ ] 31-02-PLAN.md — WebSocketService + WebSocketProvider (connection, reconnect, event dispatch)

**Wave 3** (blocked on Wave 1; 31-03 and 31-04 run in parallel)
- [ ] 31-03-PLAN.md — GlobalSearchOverlay + SearchResultTile + search tests
- [ ] 31-04-PLAN.md — QuickCreateFab + QuickCreateSheet + KeyboardShortcutsDialog + FAB tests

**Wave 4** (blocked on Waves 2-3; 31-05 and 31-06 run in parallel)
- [ ] 31-05-PLAN.md — AdaptiveShell integration (search icon, shortcuts wrapper, WS banner)
- [ ] 31-06-PLAN.md — DashboardScreen + ItemsListScreen FAB + ItemFormScreen Ctrl+S

**Wave 5** (blocked on Wave 4)
- [ ] 31-07-PLAN.md — Full verification + human checkpoint

**Requirements:** RT-01..04, SRCH-01..03, QC-01..03, KB-01..04

---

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
| 11 | 7 | 12, 13, 15, 16, 17 |
| 12 | 7, 11 | 13, 15 |
| 13 | 7 | 12, 15, 16, 17 |
| 14 | 7, 13 | 15, 16, 17 |
| 15 | 5 | 11, 12, 13, 16, 17 |
| 16 | 11 | 13, 14, 15, 17 |
| 17 | 6 | 11, 12, 13, 14, 15, 16 |
| 18 | 7, 13 | 16, 17, 19, 20, 21 |
| 19 | 16 | 17, 18, 20, 21 |
| 20 | 4 | 19, 21 |
| 21 | 10 | 19, 20 |
| 22 | 8 | 23, 26, 27, 28 |
| 23 | 8 | 22, 26, 27, 28 |
| 24 | 23 | 22, 26, 27, 28 |
| 25 | 24, 9 | 22, 26, 27, 28 |
| 26 | 3, 8 | 22, 23, 24, 25 |
| 27 | 26 | 22, 23, 24, 25 |
| 28 | 27 | 22, 23, 24, 25 |
| 29 | 2 | 12-28 (independent auth layer) |
| 30 | 3, 23 | 25, 26, 27, 28, 29 |
| 31 | All prior | None |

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
