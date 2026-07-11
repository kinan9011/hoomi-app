# Phase 47: Admin & Notifications - Context

**Gathered:** 2026-05-20
**Status:** Ready for planning

<domain>
## Phase Boundary

Add the **Admin Support Links screen** (new), **audit + close gaps in all 10 existing admin screens**, add **notification type filter** to the notification list, and **rebuild notification preferences** as a per-topic model with notifier triggers matching the web frontend.

**In scope:**
- Admin Support Links screen — manage `helpLinks` (docs/bug/feature URLs) + `supportLinks` (dynamic label/url/icon entries)
- Admin screen audit — spot-check each of 10 existing screens against web, close critical functional gaps
- Notification list type filter — client-side filter by `AppNotification.type` field
- Notification preferences rebuild — per-topic model (NotificationPreference) + per-notifier triggers (NotificationTrigger)

**Out of scope (backend-constrained):**
- Mark single notification as read — no `PATCH /notifications/{id}/read` endpoint exists in backend; only mark-all-read + delete

</domain>

<decisions>
## Implementation Decisions

### ADMIN-01: Support Links Admin Screen

- **D-01:** New screen `AdminSupportLinksScreen` at `lib/features/admin/ui/admin_support_links_screen.dart`
- **D-02:** Route: `AppRoutes.adminSupportLinks = '/admin/support-links'`; add GoRoute under admin shell; add NavigationRailDestination (index 10) with link_outlined icon
- **D-03:** New models added to `admin_models.dart` (Freezed + json_serializable):
  ```dart
  @freezed
  class SupportLink with _$SupportLink {
    const factory SupportLink({
      required String label,
      required String url,
      @Default('link') String icon,
    }) = _SupportLink;
    factory SupportLink.fromJson(Map<String, dynamic> json) => _$SupportLinkFromJson(json);
  }

  @freezed
  class HelpLinks with _$HelpLinks {
    const factory HelpLinks({
      @Default('') String documentation,
      @Default('') String reportBug,
      @Default('') String requestFeature,
    }) = _HelpLinks;
    factory HelpLinks.fromJson(Map<String, dynamic> json) => _$HelpLinksFromJson(json);
  }
  ```
  Add `List<SupportLink>? supportLinks` and `HelpLinks? helpLinks` to `BrandingSettings`.
- **D-04:** New repository methods in `AdminRepository`:
  - `updateSupportLinks(List<SupportLink> links)` → `PUT /api/v1/branding/support-links` with `{"links": links}`
  - `updateHelpLinks(HelpLinks links)` → `PUT /api/v1/branding/help-links` with `{documentation, reportBug, requestFeature}`
- **D-05:** Controller `AdminSupportLinksController extends StateNotifier<AdminSupportLinksState>`. State: `isLoading: bool`, `isSaving: bool`, `docsUrl: String`, `bugUrl: String`, `featureUrl: String`, `supportLinks: List<SupportLink>`, `sectionError: String?`. Loads via `fetchBranding()` on init.
- **D-06:** UI — two sections under a `Form`:
  - "Help Links" section: 3 `TextFormField` rows (Documentation URL, Report Bug URL, Request Feature URL)
  - "Support Links" section: dynamic list of rows (label + URL + icon DropdownButton + remove IconButton) + "Add Link" `TextButton` at bottom
  - Single "Save Changes" `ElevatedButton` at bottom of form that calls both `updateSupportLinks` + `updateHelpLinks` in parallel
- **D-07:** Icon options rendered as `DropdownButtonFormField<String>` with 6 entries:
  `'coffee'→'☕ Coffee'`, `'heart'→'❤️ Heart'`, `'star'→'⭐ Star'`, `'github'→'🐙 GitHub'`, `'paypal'→'💳 PayPal'`, `'link'→'🔗 Link'`

### ADMIN-02: Admin Screen Audit & Gap Closure

- **D-08:** Spot-check all 10 existing admin screens against their web page counterparts. For each screen, identify critical functional gaps (missing CRUD actions, missing API calls, missing data fields). Implement gaps found. Skip UI restyling.
- **D-09:** Screens to audit (Flutter path → web path):
  - `admin_users_screen.dart` → web `/admin/users`
  - `admin_unblock_screen.dart` → web `/admin/unblock-requests`
  - `admin_subscriptions_screen.dart` → web `/admin/subscriptions`
  - `admin_collections_screen.dart` → web `/admin/collections`
  - `admin_branding_screen.dart` → web `/admin/branding`
  - `admin_landing_page_screen.dart` → web `/admin/landing`
  - `admin_auth_screen.dart` → web `/admin/auth-providers`
  - `admin_ai_screen.dart` → web `/admin/ai`
  - `admin_backup_screen.dart` → web `/admin/backup`
  - `admin_modules_screen.dart` → web `/admin/modules`
- **D-10:** Research agent discovers specific gaps; executor implements them in the same plan. If no critical gaps found on a screen, note it as verified and move on.

### NOTIF-01: Notification List Type Filter

- **D-11:** Add `String? typeFilter` to `NotificationsState`. Filter is applied client-side on the loaded `notifications` list using the existing `String? type` field on `AppNotification`. No new API call needed.
- **D-12:** Add `setTypeFilter(String? type)` to `NotificationsController`.
- **D-13:** UI: add filter `DropdownButton<String?>` to the AppBar `actions` list (before the done_all and settings icons). Options: `null → 'All'`, plus a static list of common types: `['maintenance', 'warranty', 'lending', 'label']`. Display filtered list in `ListView.builder`.
- **D-14:** Mark single notification as read → SKIP. Backend has no `/notifications/{id}/read` endpoint. Document as backend-constrained.

### NOTIF-02: Notification Preferences Rebuild

- **D-15:** Replace `NotificationPreferences` (3 global fields) with per-topic model. Old model is removed; existing `fetchNotificationPreferences` + `updateNotificationPreferences` in `SettingsRepository` are replaced by new methods in `NotificationsRepository`.
- **D-16:** New Freezed models in `notification_models.dart`:
  ```dart
  @freezed
  class NotificationPreference with _$NotificationPreference {
    const factory NotificationPreference({
      String? id,
      required String eventTopic,
      @Default(true) bool enabled,
      @Default(true) bool externalEnabled,
      @Default(true) bool inAppEnabled,
    }) = _NotificationPreference;
    factory NotificationPreference.fromJson(Map<String, dynamic> json) =>
        _$NotificationPreferenceFromJson(json);
  }

  @freezed
  class NotificationTrigger with _$NotificationTrigger {
    const factory NotificationTrigger({
      String? id,
      required String eventTopic,
      required String notifierId,
      @Default(false) bool enabled,
    }) = _NotificationTrigger;
    factory NotificationTrigger.fromJson(Map<String, dynamic> json) =>
        _$NotificationTriggerFromJson(json);
  }
  ```
- **D-17:** New repository methods in `NotificationsRepository`:
  - `fetchPreferencesList()` → `GET /api/v1/notifications/preferences` → `List<NotificationPreference>`
  - `updatePreferencesList(List<NotificationPreference>)` → `PUT /api/v1/notifications/preferences` body `{"preferences": [...]}`
  - `fetchTriggers()` → `GET /api/v1/notifications/triggers` → `List<NotificationTrigger>`
  - `updateTriggers(List<NotificationTrigger>)` → `PUT /api/v1/notifications/triggers` body `{"triggers": [...]}`
- **D-18:** `NotificationPreferencesController` rebuilt. State: `preferences: AsyncValue<List<NotificationPreference>>`, `notifiers: List<NotifierOut>`, `triggers: Map<String, Map<String, bool>>` (eventTopic → notifierId → enabled), `isSubmitting: bool`. Loads all three in parallel on init.
- **D-19:** Preferences screen rebuilt. Three known topics with labels:
  - `low_stock` → "Low Stock Alert"
  - `warranty_expiration` → "Warranty Expiration Warning"
  - `maintenance_due` → "Maintenance Due Reminder"
  Each topic row: label + three toggle switches (Enabled, External, In-App). Below the topics section: notifier trigger matrix (if notifiers exist) — topic × notifier checkboxes. Single "Save" button at bottom saves preferences + triggers in parallel.
- **D-20:** Remove old `NotificationPreferences` Freezed model from `notification_models.dart`. Update `SettingsRepository` to remove `fetchNotificationPreferences` + `updateNotificationPreferences`. Old controller deleted and replaced.

### Claude's Discretion

- Admin screen audit specific gap list — discovered by researcher; implement what's found
- Notification type filter dropdown values — start with static list; dynamically extend with types seen in loaded notifications if needed
- AdminSupportLinks save: single "Save Changes" ElevatedButton saves both sections together
- BrandingSettings.supportLinks decoded from JSON — the GET /api/v1/branding endpoint returns these if backend stores them; if null, initialize as empty list

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Admin Feature
- `lib/features/admin/models/admin_models.dart` — add SupportLink, HelpLinks, update BrandingSettings
- `lib/features/admin/data/admin_repository.dart` — add updateSupportLinks + updateHelpLinks
- `lib/features/admin/ui/admin_shell.dart` — add Support Links nav destination (index 10)
- `lib/core/routing/app_router.dart` — add adminSupportLinks route constant + GoRoute

### Notifications Feature
- `lib/features/notifications/models/notification_models.dart` — replace NotificationPreferences; add NotificationPreference + NotificationTrigger
- `lib/features/notifications/data/notifications_repository.dart` — add fetchPreferencesList, updatePreferencesList, fetchTriggers, updateTriggers
- `lib/features/notifications/controllers/notifications_controller.dart` — add typeFilter state + setTypeFilter method
- `lib/features/notifications/controllers/notification_preferences_controller.dart` — rebuild for per-topic model
- `lib/features/notifications/ui/notifications_screen.dart` — add type filter dropdown
- `lib/features/notifications/ui/notification_preferences_screen.dart` — rebuild UI

### Settings Feature (affected by notification prefs removal)
- `lib/features/settings/data/settings_repository.dart` — remove fetchNotificationPreferences + updateNotificationPreferences methods

### Backend API
- `Hoomi-Modules/hoomi/backend/app/api/routes.go` — notification routes; branding/support-links + branding/help-links routes
- `Hoomi-Modules/hoomi/backend/app/api/handlers/v1/v1_ctrl_branding.go` — SupportLinksUpdateBody + HelpLinksUpdateBody handlers
- `Hoomi-Modules/hoomi/backend/app/api/handlers/v1/v1_ctrl_notifications.go` — preferences + triggers handlers

### Web Frontend References
- `Hoomi-Test/hoomi/frontend/pages/admin/support-links.vue` — full UI pattern for support links
- `Hoomi-Test/hoomi/frontend/components/Notifications/NotificationPreferences.vue` — full preferences matrix UI
- `Hoomi-Test/hoomi/frontend/lib/api/types/notifications.ts` — canonical type definitions
- `Hoomi-Test/hoomi/frontend/lib/api/classes/notifications-module.ts` — all notification API calls

### Design Patterns
- `lib/features/admin/controllers/branding_controller.dart` — admin controller pattern to follow
- `lib/features/admin/ui/admin_branding_screen.dart` — admin screen pattern with two-section form
- `lib/features/settings/ui/notifiers_screen.dart` — notifier list used in trigger matrix
- `lib/core/widgets/` — EmptyStateView, ErrorView, LoadingView for standard states

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `AdminBrandingController` — load/save pattern to follow for AdminSupportLinksController
- `NotificationsController` — extend state with `typeFilter` field; add `setTypeFilter` method
- `NotifierListTile` widget — reference for trigger matrix row display
- `AdminShell` — extend `selectedIndex` chain with index 10 for support links

### Established Patterns
- `StateNotifierProvider<Controller, State>` — all admin controllers use this
- `fetchBranding()` already in `AdminRepository` — `AdminSupportLinksController` calls this to seed initial values
- Freezed + json_serializable for all API models; run `build_runner` after adding models
- GoRouter sub-route under `/admin` shell — add to existing admin routes section in `app_router.dart`
- Single "Save" form pattern with `ElevatedButton` at bottom — see `admin_branding_screen.dart`

### Integration Points
- `BrandingSettings` model needs `supportLinks` + `helpLinks` fields added (for GET /api/v1/branding response)
- `NotificationsRepository` is the right place for new preferences/triggers methods (not `SettingsRepository`)
- `SettingsRepository.fetchNotificationPreferences` + `updateNotificationPreferences` must be removed when NOTIF-02 is implemented (D-20)
- Admin shell `selectedIndex` chain needs +1 case for support links route

</code_context>

<specifics>
## Specific Ideas

- Support Links form: inline editable list rows (not a dialog per link) — matches web UX; rows are always in edit mode
- Notification preferences matrix: `ListView` of `Card`s (one per topic), each with three `SwitchListTile` rows (enabled, external, in-app) — avoids a complex 2D table that's hard on mobile
- Notifier trigger section: below topics, if notifiers exist, show a separate "Notifier Triggers" section with `CheckboxListTile` rows per topic-notifier pair
- Type filter dropdown: shown as second IconButton in AppBar with Icons.filter_list_outlined; tapping opens DropdownButton or a bottom sheet with topic chips
- BrandingSettings GET response: decode `supportLinks` from JSON array; if key absent, default to empty list

</specifics>

<deferred>
## Deferred Ideas

- **Mark single notification as read** — backend has no `/notifications/{id}/read` endpoint; only mark-all-read + delete exist; defer until backend adds the endpoint
- **Notification filter by date range** — out of scope; backend doesn't support date-range query on notifications list
- **Admin Support Links reorder** — web allows reorder; backend stores as array (order is index order); drag-to-reorder could be added but is minor; defer to future phase

None — discussion stayed within phase scope

</deferred>

---

*Phase: 47-Admin & Notifications*
*Context gathered: 2026-05-20*
