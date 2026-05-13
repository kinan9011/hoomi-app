# Requirements: Hoomi Flutter App MVP

**Defined:** 2026-05-08
**Core Value:** Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.

## v1 Requirements

### Project Foundation

- [x] **FOUND-01**: The app uses the new `lib/core/` and `lib/features/` feature-first structure.
- [x] **FOUND-02**: Old generated API client, stale features, stale routing, conductor, tools, configs, and prior planning artifacts are removed during Phase 1 execution.
- [x] **FOUND-03**: Dependencies match the MVP stack, including Riverpod codegen, GoRouter, Dio, Drift, freezed/json_serializable, payments, scanner, charts, image handling, QR generation, fonts, and localization.
- [x] **FOUND-04**: Existing theme, env, secure storage, l10n, platform directories, and assets are preserved and moved/refined as needed.
- [x] **FOUND-05**: Foundation widgets exist for loading, error, empty-state, and Hoomi card UI patterns.

### Design System

- [x] **DSGN-01**: Theme tokens include semantic success, warning, danger, and info colors.
- [x] **DSGN-02**: Density presets support compact, comfortable, and cozy layouts.
- [x] **DSGN-03**: Shadow/card tokens support flat, outlined, and elevated card styles.
- [x] **DSGN-04**: UI implementation follows the provided Hoomi design references.

### Localization

- [x] **L10N-01**: English and Arabic ARB files include auth, navigation, settings, common actions, item count, and total value strings.
- [x] **L10N-02**: Flutter localization generation succeeds without errors.

### Networking and Auth

- [ ] **AUTH-01**: Dio client is configured with base URL, timeouts, JSON headers, auth interception, error mapping, and logging for debug.
- [ ] **AUTH-02**: API errors map to typed app exceptions for network, server, auth, session expiry, validation, forbidden, and not found cases.
- [ ] **AUTH-03**: Auth models cover login request, token response, user output, and user registration.
- [ ] **AUTH-04**: Auth repository supports login, register, logout, and current-user retrieval through backend endpoints.
- [ ] **AUTH-05**: Auth controller supports session check, login, registration, logout, authenticated state, unauthenticated state, and 2FA-required state.
- [ ] **AUTH-06**: Login UI supports server field, connected state, email, password visibility toggle, keep-signed-in, forgot link, error handling, and register navigation.
- [ ] **AUTH-07**: Register UI supports name, email, password, optional group token, loading, and error handling.
- [ ] **AUTH-08**: 2FA verification UI supports 6-digit code entry with `pinput`.

### Navigation

- [ ] **NAV-01**: GoRouter defines auth routes and authenticated shell routes.
- [ ] **NAV-02**: Auth redirects unauthenticated users to login.
- [ ] **NAV-03**: Adaptive navigation switches between bottom navigation, navigation rail, and desktop sidebar based on width.
- [ ] **NAV-04**: The five primary tabs are Dashboard, Items, Scan, Analytics, and Profile.
- [ ] **NAV-05**: Module drawer shows pinned modules, all modules, settings, and sign out.
- [ ] **NAV-06**: Placeholder screens exist for all five tab targets before full feature phases replace them.

### Dashboard

- [ ] **DASH-01**: Dashboard models represent group statistics and recent items.
- [ ] **DASH-02**: Dashboard repository calls group statistics, recent items, and maintenance endpoints.
- [ ] **DASH-03**: Dashboard controller loads stats, recent items, and alerts in parallel.
- [ ] **DASH-04**: Dashboard UI shows greeting, responsive stats cards, recent items, and maintenance alerts.
- [ ] **DASH-05**: Dashboard supports pull-to-refresh and responsive card grids.

### Items

- [ ] **ITEM-01**: Item models represent item, item summary, item filters, and paginated results.
- [ ] **ITEM-02**: Items repository calls the backend item listing endpoint with search, locations, labels, order, page, and page size query parameters.
- [ ] **ITEM-03**: Items controller manages list state, search query, active filters, sort order, and pagination.
- [ ] **ITEM-04**: Items screen shows searchable/filterable/sortable grid or list item cards matching the design reference.
- [ ] **ITEM-05**: Items screen supports long-press bulk selection and bulk actions.

### Locations and Tags

- [ ] **LOCT-01**: Location and tag models represent backend location tree and label data.
- [ ] **LOCT-02**: Repositories support location tree CRUD and label CRUD endpoints.
- [ ] **LOCT-03**: Location tree UI supports expansion, item counts, edit/delete actions, and creation.
- [ ] **LOCT-04**: Tag management UI supports color chips, create/edit, delete confirmation, and item filtering integration.

### Item Detail and CRUD

- [ ] **CRUD-01**: Full item model covers custom fields, warranty, purchase info, insurance info, condition, notes, photos, and attachments.
- [ ] **CRUD-02**: Item detail screen shows hero image carousel, item information, location breadcrumb, value/purchase info, custom fields, attachments, maintenance history, and action buttons.
- [ ] **CRUD-03**: Create/edit item form supports item fields, location picker, tag selector, photo capture/gallery, and attachment upload.
- [ ] **CRUD-04**: Item repository supports get, create, update, patch, delete, attachment upload/delete, and full-path endpoints.

### Settings and Profile

- [ ] **SETT-01**: Settings repository supports profile retrieval/update and password change.
- [ ] **SETT-02**: Profile screen replaces placeholder and follows the profile design reference.
- [ ] **SETT-03**: Settings screen supports theme, language, notification preferences, and gated server URL field.
- [ ] **SETT-04**: About screen shows app version, licenses, and links.

### Payments and Subscriptions

- [ ] **PAY-01**: Subscription models represent tier, status, and purchase state.
- [ ] **PAY-02**: Payment repository uses native in-app purchases on mobile and Stripe checkout URL launch on desktop.
- [ ] **PAY-03**: SubscriptionGuard renders gated content or upgrade prompt.
- [ ] **PAY-04**: Paywall screen shows tier comparison, pricing, feature lists, and subscribe actions.
- [ ] **PAY-05**: Self-hosting purchase unlocks server URL settings and health-check validation.
- [ ] **PAY-06**: Restore purchases works through mobile store restoration or desktop subscription status check.

### Scanner and Barcode

- [ ] **SCAN-01**: Scanner screen uses `mobile_scanner` with camera preview and scan overlay.
- [ ] **SCAN-02**: Scan-to-find searches existing items and opens matching item details.
- [ ] **SCAN-03**: Scan-to-add offers creation when no matching item is found.
- [ ] **SCAN-04**: QR labels are generated with `qr_flutter` and can be saved/shared.
- [ ] **SCAN-05**: Scanner placeholder tab is replaced by full scanner implementation.

### Cross-Phase Integration

- [ ] **INTG-01**: Dashboard recent items link to item detail after Phase 7.
- [ ] **INTG-02**: Item filters consume locations and tags after Phase 6.
- [ ] **INTG-03**: Location screens display item counts from items data.
- [ ] **INTG-04**: Settings server URL, module drawer entries, and profile subscription status integrate with SubscriptionGuard.
- [ ] **INTG-05**: Each phase runs code generation, Flutter analysis, and a Linux smoke run when feasible.

## v2 Requirements

### Deferred

- **DEFR-01**: Real-time collaboration or live inventory sync.
- **DEFR-02**: Advanced analytics beyond the MVP dashboard.
- **DEFR-03**: Backend API changes or new backend services.
- **DEFR-04**: Web-specific product support.

## Out of Scope

| Feature | Reason |
|---------|--------|
| Backend implementation | The MVP consumes the existing Hoomi Go backend. |
| Generated `hoomi_api` package | The plan removes it and replaces it with hand-crafted repositories. |
| Real-time collaboration | Not included in the MVP plan. |
| Web-first release | Target platforms are Android, iOS, Linux, Windows, and macOS. |
| Advanced analytics suite | The MVP includes dashboard stats/charts only. |

## Traceability

| Requirement | Phase | Status |
|-------------|-------|--------|
| FOUND-01, FOUND-02, FOUND-03, FOUND-04, FOUND-05 | Phase 1 | Completed |
| DSGN-01, DSGN-02, DSGN-03, DSGN-04 | Phase 1 | Completed |
| L10N-01, L10N-02 | Phase 1 | Completed |
| AUTH-01, AUTH-02, AUTH-03, AUTH-04, AUTH-05, AUTH-06, AUTH-07, AUTH-08 | Phase 2 | Pending |
| NAV-01, NAV-02, NAV-03, NAV-04, NAV-05, NAV-06 | Phase 3 | Pending |
| DASH-01, DASH-02, DASH-03, DASH-04, DASH-05 | Phase 4 | Pending |
| ITEM-01, ITEM-02, ITEM-03, ITEM-04, ITEM-05 | Phase 5 | Pending |
| LOCT-01, LOCT-02, LOCT-03, LOCT-04 | Phase 6 | Pending |
| CRUD-01, CRUD-02, CRUD-03, CRUD-04 | Phase 7 | Pending |
| SETT-01, SETT-02, SETT-03, SETT-04 | Phase 8 | Pending |
| PAY-01, PAY-02, PAY-03, PAY-04, PAY-05, PAY-06 | Phase 9 | Pending |
| SCAN-01, SCAN-02, SCAN-03, SCAN-04, SCAN-05 | Phase 10 | Pending |
| INTG-01, INTG-02, INTG-03 | Phase 7 | Pending |
| INTG-04 | Phase 9 | Pending |
| INTG-05 | Phases 1-10 | Pending |

**Coverage:**
- v1 requirements: 65 total
- Mapped to phases: 65
- Unmapped: 0

---
*Requirements defined: 2026-05-08*
*Last updated: 2026-05-08 after reinitialization from MVP implementation plan*
