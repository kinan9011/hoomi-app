# Phase 46: Settings & Account - Context

**Gathered:** 2026-05-20
**Status:** Ready for planning

<domain>
## Phase Boundary

Add the **Notification Log screen** (new), expand **Notifier types** to all Shoutrrr-supported schemes (Discord, Slack, Gotify, Generic), and complete the **Subscription screen** with a billing-portal link. Profile and Security screens are backend-constrained: the Hoomi backend `UserUpdate` struct only supports `name` + `email`, no avatar/language/currency/dateFormat fields exist in the API. Sessions management has no backend API endpoint. These are deferred.

**In scope:**
- Notification Log screen (new) — filterable list + clear, backed by `GET/DELETE /api/v1/notifications/log`
- Notifiers dialog expansion — add Discord, Slack, Gotify, Generic types alongside existing Telegram
- Subscription screen — add billing-portal "Manage Billing" button if backend returns a portal URL
- Settings screen — add Notification Log link tile in the Notifications section

**Out of scope (backend-constrained):**
- Avatar upload/remove — no `/api/v1/users/self/avatar` endpoint in backend
- Language / currency / date-time format preferences on profile — no backend fields; language already accessible via AppearanceScreen
- Active sessions with revoke — no sessions API endpoint in backend
- ACCT-03 (API Keys) — already fully implemented

</domain>

<decisions>
## Implementation Decisions

### SET-01: Notification Log Screen

- **D-01:** New screen `NotificationLogScreen` at `lib/features/settings/ui/notification_log_screen.dart`
- **D-02:** Route: `AppRoutes.settingsNotificationLog = '/settings/notification-log'`; add GoRoute under `/settings` shell
- **D-03:** Model `NotificationLogEntry` (Freezed + json_serializable) in `settings_models.dart`:
  ```dart
  @freezed
  class NotificationLogEntry with _$NotificationLogEntry {
    const factory NotificationLogEntry({
      required String id,
      required String eventTopic,
      required String moduleId,
      required String notifierId,
      required String status,        // 'sent' | 'failed'
      String? errorMessage,
      required String sentAt,
    }) = _NotificationLogEntry;
    factory NotificationLogEntry.fromJson(Map<String, dynamic> json) =>
        _$NotificationLogEntryFromJson(json);
  }

  @freezed
  class NotificationLogQuery with _$NotificationLogQuery {
    const factory NotificationLogQuery({
      String? topic,
      String? status,
      int? limit,
    }) = _NotificationLogQuery;
  }
  ```
- **D-04:** Repository methods added to `SettingsRepository`:
  - `fetchNotificationLog({String? topic, String? status, int? limit})` → `GET /api/v1/notifications/log`
  - `clearNotificationLog()` → `DELETE /api/v1/notifications/log`
  - API route is group-scoped but the backend handler uses `auth.GID` internally — send to `/api/v1/notifications/log` (no group ID in path)
- **D-05:** Controller `NotificationLogController extends StateNotifier<NotificationLogState>` in `settings/controllers/notification_log_controller.dart`. State has: `entries: AsyncValue<List<NotificationLogEntry>>`, `topicFilter: String?`, `statusFilter: String?`, `isClearing: bool`
- **D-06:** UI — filter bar at top (two `DropdownButton` widgets for topic and status, side by side in a Row); list below using `ListView.builder`; AppBar trailing "Clear" `IconButton` (with confirmation AlertDialog); empty state using `EmptyStateView` pattern
- **D-07:** Settings screen: add `ListTile` in the Notifications section linking to notification log (`settingsNotificationLog` route)
- **D-08:** Topic dropdown values: common topics the backend dispatches (item-created, item-updated, maintenance-alert, etc.) — use free-text String, not enum, since backend topics are open-ended. Topic dropdown shows preset values + "All topics" default.
- **D-09:** Status dropdown: `['All', 'sent', 'failed']` → filter values `[null, 'sent', 'failed']`

### SET-02: Notifier Types Expansion

- **D-10:** Expand `_showNotifierDialog` in `NotifiersScreen` from 2-type binary (Webhook/Telegram) to 5-type. Use `DropdownButtonFormField<NotifierType>` enum selector instead of `SegmentedButton<bool>` since 5 options don't fit a segmented button cleanly.
- **D-11:** Add `enum NotifierType { generic, discord, slack, telegram, gotify }` in `settings_models.dart`
- **D-12:** URL building per type:
  - `generic` → user pastes the full `generic://https://...` URL directly in a single field
  - `discord` → two fields: Token + Channel ID → build `discord://token@id`
  - `slack` → one field: Slack webhook URL → parse and build `slack://token@workspace/channel`; alternatively let user paste the full shoutrrr URL
  - `telegram` → existing fields (token + chatId) → `telegram://token@telegram/?chats=chatId`
  - `gotify` → two fields: Host + Token → build `gotify://token@host`
- **D-13:** For Discord, Slack, Gotify — show labeled fields specific to the type. For Generic — show a single URL field with hint text explaining the `generic://https://` prefix format. For Slack — single webhook URL field (paste discord-shoutrrr format or raw slack URL).
- **D-14:** Existing notifiers with `telegram://` URLs correctly detected via `url.startsWith('telegram://')` for type inference on edit. Add similar detection for all types in a `NotifierType _inferType(String url)` helper.

### SET-03: Subscription Billing Portal

- **D-15:** Check if `GET /api/v1/users/self/subscription` returns a `billingPortalUrl` field. If not, the backend doesn't expose it via this endpoint. The subscription model currently lacks this field.
- **D-16:** Add `String? billingPortalUrl` to `UserSubscriptionDetail` model. If the API doesn't return it, the field stays null and no portal button is shown.
- **D-17:** If `billingPortalUrl` is non-null, show a `TextButton` "Manage Billing" below the plan card that opens the URL via `url_launcher` (already available as a Flutter dep or add it). Check if `url_launcher` is in pubspec.yaml first.
- **D-18:** Billing cycle info: `renewsAt` and `expiresAt` already shown. No new billing cycle field needed.

### ACCT-01: Profile Screen (backend-constrained)

- **D-19:** `EditProfileScreen` currently has `name` (writable) and `email` (read-only). Backend `UserUpdate` supports only `{name, email}`.
- **D-20:** Add email edit field: make email writable via the same `updateProfile` call (backend `UserUpdate` accepts `email`). The field is currently read-only — remove `enabled: false` and let users update email.
- **D-21:** Avatar — no backend endpoint → skip. Show a static avatar display (existing `ProfileAvatar` widget) with no upload button.
- **D-22:** Language — already in `AppearanceScreen`. Add a "Language" `ListTile` in `SettingsScreen` Appearance section linking to `AppearanceScreen` if not already there. Do NOT duplicate in profile.
- **D-23:** Currency — collection-level setting via `CollectionScreen` (group currency). Not user-level. No action needed.
- **D-24:** Date/time format — no backend field, no local preference store → skip for this phase.

### ACCT-02: Security Sessions (backend-constrained)

- **D-25:** No backend sessions API endpoint found in routes.go. Sessions section deferred. SecurityScreen stays as-is (TOTP, WebAuthn, auth links, danger zone). **No new code needed.**

### Claude's Discretion

- Exact topic values in the filter dropdown — infer from backend event topics (item-created, item-updated, maintenance-alert, warranty-alert, lending-reminder, label-reminder, etc.) or fetch dynamically; use static list as starting point
- `url_launcher` package check — if not in pubspec, add; if already present, use directly
- Loading limit for notification log — default 100 entries; no pagination needed (same pattern as other list screens)
- Run `flutter pub run build_runner build --delete-conflicting-outputs` after adding new Freezed models

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Settings Feature
- `lib/features/settings/models/settings_models.dart` — existing Freezed models; add NotificationLogEntry + NotifierType enum here
- `lib/features/settings/data/settings_repository.dart` — existing repo; add fetchNotificationLog + clearNotificationLog methods
- `lib/features/settings/controllers/notifiers_controller.dart` — existing notifier controller pattern to follow
- `lib/features/settings/ui/notifiers_screen.dart` — existing notifiers screen with dialog to expand
- `lib/features/settings/ui/settings_screen.dart` — add notification-log link tile here
- `lib/features/settings/ui/subscription_screen.dart` — add billing portal button here

### Routing
- `lib/core/routing/app_router.dart` — add `settingsNotificationLog` route constant + GoRoute under settings shell

### Design Patterns
- `lib/features/settings/controllers/api_keys_controller.dart` — StateNotifier pattern to follow for new controller
- `lib/features/settings/ui/shares_screen.dart` — list screen with load + error + empty patterns
- `lib/core/widgets/` — EmptyStateView, ErrorView, LoadingView for standard states

### Backend API
- `Hoomi-Modules/hoomi/backend/app/api/handlers/v1/v1_ctrl_notifications.go` — HandleNotificationLogGet (GET /api/v1/notifications/log) + HandleNotificationLogClear (DELETE /api/v1/notifications/log)
- `Hoomi-Modules/hoomi/backend/internal/data/repo/repo_notification_log.go` — NotificationLogOut model fields: id, eventTopic, moduleId, notifierId, status, errorMessage?, sentAt
- `Hoomi-Modules/hoomi/backend/internal/sys/validate/notifier_url.go` — Shoutrrr URL schemes supported
- `Hoomi-Modules/hoomi/backend/internal/sys/validate/notifier_url_test.go` — notifier URL format examples (discord://, generic://, etc.)

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `NotifiersController` — load/create/update/delete/test pattern; new `NotificationLogController` follows same shape
- `ApiKeysController` — one-time-reveal pattern; ignore for this phase
- `NotifierListTile` widget — can be referenced for `NotificationLogTile` widget styling
- `AuthErrorBanner` — reused for sectionError display
- `EmptyStateView` / `ErrorView` / `LoadingView` — standard async state widgets
- `SegmentedButton<bool>` in `notifiers_screen.dart` → replace with `DropdownButtonFormField<NotifierType>`

### Established Patterns
- `StateNotifierProvider<Controller, State>` — all settings controllers use this
- `ConsumerWidget.build` with `ref.watch(provider)` + `.when(loading, error, data)` — screens follow this
- `showDialog<void>` with `StatefulBuilder` for editable dialogs (see `notifiers_screen.dart` `_showNotifierDialog`)
- AppBar + `ListView.builder` with `RefreshIndicator` + `AlwaysScrollableScrollPhysics` — list screens
- Freezed + json_serializable for all API models; run `build_runner` after adding models
- GoRouter sub-route under `/settings` shell — see existing settings routes in `app_router.dart`

### Integration Points
- `SettingsRepository` accepts `Dio` via `dioProvider` — add new methods inline (no new file)
- `AppRoutes` class in `app_router.dart` — add `settingsNotificationLog` constant + GoRoute
- Settings screen Notifications section — insert `ListTile` for log access between existing tiles
- `NotifiersScreen._showNotifierDialog` — expand in-place (don't create new screen; dialog is the established pattern)
- `url_launcher` — check `pubspec.yaml`; if absent, add `url_launcher: ^6.x.x`

</code_context>

<specifics>
## Specific Ideas

- Notification log entries should show: event topic (chip), status (sent=green / failed=red badge), notifier name, error message (if failed), sentAt timestamp — card-based list item similar to `NotificationTile` in admin feature
- Notifier type expansion uses the shoutrrr URL scheme as the source of truth — the URL stored in backend IS the shoutrrr URL, and type is inferred from URL prefix on edit
- For Generic notifier: show a hint text explaining the `generic://https://your-endpoint` format to help users
- Subscription billing portal: use `launchUrl(Uri.parse(billingPortalUrl), mode: LaunchMode.externalApplication)` pattern

</specifics>

<deferred>
## Deferred Ideas

- **Active Sessions** — no backend API endpoint for user sessions; defer to future phase or backend enhancement
- **Avatar upload/remove** — no backend endpoint; defer pending backend support
- **Date/time format preference** — no backend field; could be app-local but deprioritized
- **Currency preference** — collection-level (group settings), not user-level; already in CollectionScreen
- **Subscription upgrade/downgrade** — upgrade already links to `/subscriptions` paywall; downgrade not needed (no backend endpoint for plan downgrade)

None — discussion stayed within phase scope

</deferred>

---

*Phase: 46-Settings & Account*
*Context gathered: 2026-05-20*
