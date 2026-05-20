# Phase 47: Admin & Notifications - Research

**Researched:** 2026-05-20
**Domain:** Flutter admin panel screens + notification preferences rebuild
**Confidence:** HIGH (all findings verified against backend Go source + existing Flutter source)

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

#### ADMIN-01: Support Links Admin Screen
- D-01: `AdminSupportLinksScreen` at `lib/features/admin/ui/admin_support_links_screen.dart`
- D-02: Route `AppRoutes.adminSupportLinks = '/admin/support-links'`; GoRoute under admin shell; NavigationRailDestination index 10 with `link_outlined` icon
- D-03: New Freezed models `SupportLink` + `HelpLinks` added to `admin_models.dart`; add `List<SupportLink>? supportLinks` and `HelpLinks? helpLinks` to `BrandingSettings`
- D-04: `updateSupportLinks(List<SupportLink>)` → `PUT /api/v1/branding/support-links {"links": links}`; `updateHelpLinks(HelpLinks)` → `PUT /api/v1/branding/help-links {documentation, reportBug, requestFeature}`
- D-05: `AdminSupportLinksController extends StateNotifier<AdminSupportLinksState>`; loads via `fetchBranding()` on init
- D-06: Two-section `Form`: "Help Links" (3 TextFormField) + "Support Links" (dynamic list rows) + single "Save Changes" `ElevatedButton`
- D-07: Icon dropdown with 6 entries: `coffee/heart/star/github/paypal/link`

#### ADMIN-02: Admin Screen Audit & Gap Closure
- D-08: Spot-check all 10 existing admin screens vs web; implement critical functional gaps; skip UI restyling
- D-09: Screens list — `admin_users_screen.dart` → `/admin/users`, `admin_unblock_screen.dart` → `/admin/unblock-requests`, `admin_subscriptions_screen.dart` → `/admin/subscriptions`, `admin_collections_screen.dart` → `/admin/collections`, `admin_branding_screen.dart` → `/admin/branding`, `admin_landing_page_screen.dart` → `/admin/landing`, `admin_auth_screen.dart` → `/admin/auth-providers`, `admin_ai_screen.dart` → `/admin/ai`, `admin_backup_screen.dart` → `/admin/backup`, `admin_modules_screen.dart` → `/admin/modules`
- D-10: Research agent discovers specific gaps; executor implements them in same plan

#### NOTIF-01: Notification List Type Filter
- D-11: Add `String? typeFilter` to `NotificationsState`; client-side filter by `AppNotification.type`
- D-12: Add `setTypeFilter(String? type)` to `NotificationsController`
- D-13: Filter `DropdownButton<String?>` in AppBar actions before done_all/settings icons; options: `null→'All'` + static list `['maintenance','warranty','lending','label']`
- D-14: Mark single notification as read → SKIP (no backend endpoint)

#### NOTIF-02: Notification Preferences Rebuild
- D-15: Replace `NotificationPreferences` with per-topic model; move from `SettingsRepository` to `NotificationsRepository`
- D-16: New Freezed models `NotificationPreference` + `NotificationTrigger` in `notification_models.dart`
- D-17: New repo methods: `fetchPreferencesList()`, `updatePreferencesList()`, `fetchTriggers()`, `updateTriggers()`
- D-18: `NotificationPreferencesController` rebuilt with `preferences: AsyncValue<List<NotificationPreference>>`, `notifiers: List<NotifierOut>`, `triggers: Map<String,Map<String,bool>>`, `isSubmitting: bool`
- D-19: Three topics with labels: `low_stock`→"Low Stock Alert", `warranty_expiration`→"Warranty Expiration Warning", `maintenance_due`→"Maintenance Due Reminder"; topic rows + notifier trigger matrix
- D-20: Remove old `NotificationPreferences` model; remove `fetchNotificationPreferences` + `updateNotificationPreferences` from `SettingsRepository`

### Claude's Discretion
- Admin screen audit specific gap list — discovered by researcher; implement what is found
- Notification type filter dropdown values — start with static list; extend dynamically with types seen in loaded notifications if needed
- AdminSupportLinks save: single "Save Changes" ElevatedButton saves both sections together
- BrandingSettings.supportLinks decoded from JSON — if null, initialize as empty list

### Deferred Ideas (OUT OF SCOPE)
- Mark single notification as read — no `/notifications/{id}/read` endpoint
- Notification filter by date range — backend does not support date-range query
- Admin Support Links reorder — defer drag-to-reorder to future phase
</user_constraints>

---

## Summary

Phase 47 covers four discrete work streams: (1) a new Admin Support Links screen backed by two existing PUT endpoints, (2) an audit and gap-closure pass over all 10 existing admin screens, (3) a client-side type filter on the notification list, and (4) a full rebuild of notification preferences from a 3-toggle global model to a per-topic (3 topics) + per-notifier trigger matrix.

The backend is fully implemented for all four streams. The critical research findings are:
- `GET /api/v1/branding` **does** return `supportLinks` (array) and `helpLinks` (object) — they are already in `BrandingInfo`. The current Flutter `BrandingSettings` model is missing these two fields.
- `GET /api/v1/notifications/preferences` returns `[]NotificationPreferenceOut` (an array, not a single object). The current Flutter model `NotificationPreferences` is shaped completely wrong (3 global booleans vs per-topic rows).
- `GET /api/v1/notifications/triggers` returns `[]NotificationTriggerOut` — an array with `eventTopic`, `notifierId`, `enabled`.
- The Flutter `NotificationsRepository.markAllRead()` calls `PUT /api/v1/notifications/read-all` — **this URL does not exist**. The correct backend endpoint is `POST /api/v1/notifications/mark-all-read`.
- The web admin has a `/admin/settings` page (Instance Settings: registration, 2FA, currency, timezone, storage limits, subscriptions toggle) that has no Flutter counterpart. This is an ADMIN-02 gap.
- `AppNotification.type` field in Flutter maps to `eventTopic` in the backend `UserNotificationOut` struct — the field is named differently but semantically equivalent.

**Primary recommendation:** Fix the `markAllRead` URL bug in the same plan wave that touches `NotificationsRepository`. All other changes follow the locked CONTEXT.md decisions with no revision needed.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Admin Support Links form | Flutter UI | AdminRepository | UI owns form state; repository owns HTTP PUT |
| Admin shell navigation | Flutter UI | app_router | Shell owns index→route mapping; router owns GoRoute registration |
| Branding GET (seed data) | AdminRepository | — | fetchBranding() already exists; model needs 2 new fields |
| Notification type filter | Flutter UI | NotificationsController | Client-side filter; no API change needed |
| Notification preferences (per-topic) | NotificationsRepository | NotificationsController | Repository owns HTTP; controller owns state machine |
| Notification triggers (per-notifier) | NotificationsRepository | NotificationsController | Same pattern as preferences |
| Mark-all-read | NotificationsRepository | — | Bug fix needed: wrong HTTP method + wrong URL |
| Admin Instance Settings screen | Flutter UI (new) | AdminRepository (new) | ADMIN-02 gap — see below |

---

## Research Question Answers

### Q1: Does GET /api/v1/branding return `supportLinks` and `helpLinks`?

**YES. Confirmed.**

`BrandingInfo` struct (controller.go:139–157):
```go
BrandingInfo struct {
    AppName       string        `json:"appName"`
    LogoURL       string        `json:"logoUrl"`
    HasCustomLogo bool          `json:"hasCustomLogo"`
    SupportLinks  []SupportLink `json:"supportLinks,omitempty"`
    HelpLinks     HelpLinks     `json:"helpLinks"`
}

SupportLink struct {
    Label string `json:"label"`
    URL   string `json:"url"`
    Icon  string `json:"icon,omitempty"`
}

HelpLinks struct {
    Documentation  string `json:"documentation"`
    ReportBug      string `json:"reportBug"`
    RequestFeature string `json:"requestFeature"`
}
```

`getBranding()` reads from `AppSettings` keys `branding.support_links` (JSON array) and `branding.help_links` (JSON object) — both decoded lazily from stored JSON. If never set, `SupportLinks` is nil (omitempty → absent from response) and `HelpLinks` is zero-value (all empty strings).

**Implication:** `BrandingSettings` Freezed model must add:
- `@Default([]) List<SupportLink> supportLinks` — handles `omitempty` (absent = empty list)
- `@Default(HelpLinks()) HelpLinks? helpLinks` — or just `HelpLinks` with nested defaults

The `supportLinks` field uses `omitempty` in Go, so it may be absent from the JSON when empty. The Dart model must use `@Default([])` to handle the absent-key case.

---

### Q2: Exact request/response shapes for PUT /api/v1/branding/support-links and PUT /api/v1/branding/help-links?

**Confirmed from `v1_ctrl_branding.go`:**

**PUT /api/v1/branding/support-links**
- Request body: `{"links": [{"label": "...", "url": "...", "icon": "..."}]}`
- Response: full `BrandingInfo` (200 OK)
- Backend validates: each URL must be http or https scheme; empty links array is accepted (clears links)
- Web saves only valid links (`filter(l => l.label.trim() && l.url.trim())`)

**PUT /api/v1/branding/help-links**
- Request body: `{"documentation": "...", "reportBug": "...", "requestFeature": "..."}`
- Response: full `BrandingInfo` (200 OK)
- Backend validates: each URL (if non-empty) must be http or https

Both return the full updated `BrandingInfo`, so the controller can reload from the response directly rather than calling `fetchBranding()` again. However, calling `fetchBranding()` after save is also correct (matches existing `BrandingController.save()` pattern).

---

### Q3: Admin screen functional gaps (Flutter vs web)

**Web admin pages found:** `ai-access.vue`, `auth.vue`, `backup.vue`, `branding.vue`, `collections.vue`, `index.vue`, `landing-page.vue`, `modules.vue`, `roles.vue`, `settings.vue`, `subscriptions.vue`, `support-links.vue`, `unblock-requests.vue`, `users.vue`

**Web pages not in Flutter admin shell:**
1. `/admin/settings` (Instance Settings) — **Gap. Backend exists** (`GET/PUT /api/v1/admin/settings`). Fields: `registrationEnabled`, `inviteOnly`, `require2fa`, `defaultCurrency`, `defaultTimezone`, `maxCollectionsPerUser`, `maxMembersPerCollection`, `defaultStorageLimit`, `subscriptionsEnabled`, `subscriptionGracePeriodHours`, `ownerRoleManagementEnabled`, `selfSelectFreeTierEnabled`, `landingPageEnabled`
2. `/admin/roles` — redirects to `/settings/roles` (not a real admin page — just a redirect). Not a gap.

**ADMIN-02 critical gap: Admin Instance Settings screen is missing from Flutter.**

This is a significant functional gap — admin cannot configure registration policies, 2FA enforcement, storage limits, or subscription features from the mobile admin panel.

**Existing 10 screens status (based on code review + web comparison):**
The 10 screens listed in D-09 appear to be present and functional. The gap is the **11th** functional admin page (`/admin/settings`) which is not in the D-09 audit list. ADMIN-02 should include auditing this gap.

---

### Q4: Does NotificationsRepository.fetchNotifications support type filter? Does backend GET /notifications accept type filter?

**No type filter on either side.**

Flutter `fetchNotifications()` sends only `page` + `pageSize` query params.

Backend `UserNotificationQuery` struct:
```go
UserNotificationQuery struct {
    Page  int `json:"page"  schema:"page"`
    Limit int `json:"limit" schema:"limit"`
}
```

No `type` or `eventTopic` filter field exists in the query. The backend stores `eventTopic` on `UserNotificationOut` but does not expose it as a filter param.

**Confirmed: type filter must be client-side** (D-11 is correct — no API change needed).

**Note:** The backend field is `eventTopic` (string), while the Flutter `AppNotification` model has `String? type`. The field mapping in `fromJson` must map `eventTopic` → `type`. Currently `AppNotification` has `String? type` with no `@JsonKey` annotation, meaning it tries to read `"type"` from JSON. The backend sends `"eventTopic"` — this means **`AppNotification.type` is always null** because the JSON key doesn't match.

**Fix required in AppNotification:** Add `@JsonKey(name: 'eventTopic') String? type` to correctly deserialize the field.

---

### Q5: Exact shape of GET /api/v1/notifications/preferences response?

**Array of objects. Confirmed from backend.**

`HandleNotificationPreferencesGet` returns `[]repo.NotificationPreferenceOut`:
```go
NotificationPreferenceOut struct {
    ID              uuid.UUID `json:"id"`
    EventTopic      string    `json:"eventTopic"`
    Enabled         bool      `json:"enabled"`
    ExternalEnabled bool      `json:"externalEnabled"`
    InAppEnabled    bool      `json:"inAppEnabled"`
    CreatedAt       time.Time `json:"createdAt"`
    UpdatedAt       time.Time `json:"updatedAt"`
}
```

**The current Flutter code is completely wrong.** `NotificationsRepository.fetchNotificationPreferences()` and `SettingsRepository.fetchNotificationPreferences()` both try to decode the response as a single `Map<String, dynamic>` into the old `NotificationPreferences` (3 global booleans). The backend returns a JSON array `[...]`. This always fails or returns corrupt data.

**The new `NotificationPreference` Freezed model from D-16 is correct.**

---

### Q6: Exact shape of GET /api/v1/notifications/triggers response?

**Array of objects. Confirmed from backend.**

`HandleNotificationTriggersGet` returns `[]repo.NotificationTriggerOut`:
```go
NotificationTriggerOut struct {
    ID         uuid.UUID `json:"id"`
    EventTopic string    `json:"eventTopic"`
    NotifierID uuid.UUID `json:"notifierId"`
    Enabled    bool      `json:"enabled"`
    CreatedAt  time.Time `json:"createdAt"`
    UpdatedAt  time.Time `json:"updatedAt"`
}
```

**PUT /api/v1/notifications/triggers** request body:
```json
{"triggers": [{"eventTopic": "...", "notifierId": "...", "enabled": true}]}
```

Note: `notifierId` in `NotificationTriggerIn` is `uuid.UUID` type. The Dart model should use `String` for `notifierId` and it will serialize/deserialize correctly as a UUID string.

**PUT /api/v1/notifications/preferences** request body:
```json
{"preferences": [{"eventTopic": "...", "enabled": true, "externalEnabled": true, "inAppEnabled": true}]}
```

UpsertBulk creates or updates preferences per `eventTopic`. Sending only 3 topics is correct — topics not in the request body are left as-is.

---

### Q7: Does SettingsRepository reference notification preferences (methods to remove)?

**YES. Two methods exist in both repositories.**

`SettingsRepository` (`settings_repository.dart`, lines 418–436) has:
- `fetchNotificationPreferences()` → calls `GET /api/v1/notifications/preferences` and tries to decode as `NotificationPreferences` (wrong shape)
- `updateNotificationPreferences(NotificationPreferences)` → calls `PUT /api/v1/notifications/preferences` with old format

`NotificationsRepository` (`notifications_repository.dart`, lines 55–74) also has:
- `fetchNotificationPreferences()` → same issue
- `updateNotificationPreferences(NotificationPreferences)` → same issue

`NotificationPreferencesController` currently uses `SettingsRepository` (not `NotificationsRepository`) for notification prefs.

**D-20 tasks:**
1. Remove `fetchNotificationPreferences` + `updateNotificationPreferences` from `SettingsRepository`
2. Remove `fetchNotificationPreferences` + `updateNotificationPreferences` from `NotificationsRepository`
3. Remove old `NotificationPreferences` Freezed model from `notification_models.dart`
4. Add new `fetchPreferencesList`, `updatePreferencesList`, `fetchTriggers`, `updateTriggers` to `NotificationsRepository`

---

### Q8: AppNotification types visible in notification data?

Backend `UserNotificationOut.EventTopic` carries the topic string. Known topics from the preferences system:
- `low_stock`
- `warranty_expiration`
- `maintenance_due`

These are the 3 topics the web uses. The CONTEXT.md static filter list `['maintenance', 'warranty', 'lending', 'label']` does not exactly match — `maintenance` and `warranty` are substrings but not exact. The client-side filter should use `contains`/`startsWith` or the exact eventTopic values.

**Recommendation:** The filter dropdown should use the known eventTopic values: `['low_stock', 'warranty_expiration', 'maintenance_due']` plus `null` (All). The CONTEXT.md list appears to be draft values — use the exact backend topic strings for correct filtering.

**However:** Since D-13 is a locked decision, use the static list as specified and note that if eventTopic values don't match, nothing will be filtered (safe degradation). The planner may want to surface this discrepancy.

---

### Q9: Correct Riverpod pattern for loading multiple data sources in parallel?

The web component `NotificationPreferences.vue` uses `Promise.all([prefs, notifiers, triggers])` for parallel loading on mount. The Flutter equivalent is `Future.wait([...])`.

**Pattern already used in this codebase:**

```dart
// Load three sources in parallel
Future<void> load() async {
  state = state.copyWith(preferences: const AsyncLoading());
  try {
    final results = await Future.wait([
      _notifRepo.fetchPreferencesList(),
      _settingsRepo.fetchNotifiers(),
      _notifRepo.fetchTriggers(),
    ]);
    final prefs = results[0] as List<NotificationPreference>;
    final notifiers = results[1] as List<GroupNotifier>;
    final triggers = results[2] as List<NotificationTrigger>;
    // Build trigger map
    final triggerMap = <String, Map<String, bool>>{};
    for (final t in triggers) {
      triggerMap.putIfAbsent(t.eventTopic, () => {})[t.notifierId] = t.enabled;
    }
    state = state.copyWith(
      preferences: AsyncData(prefs),
      notifiers: notifiers,
      triggers: triggerMap,
    );
  } catch (e, st) {
    state = state.copyWith(preferences: AsyncError(e, st));
  }
}
```

The `NotificationPreferencesController` (D-18) needs **two** repository dependencies: `NotificationsRepository` (for prefs + triggers) and `SettingsRepository` (for notifiers via `fetchNotifiers()`). The provider factory must accept both.

---

### Q10: Other admin screens with notable ADMIN-02 gaps?

**Confirmed gap: Admin Instance Settings screen** (`/admin/settings`)
- Backend: `GET/PUT /api/v1/admin/settings` → `repo.InstanceSettings`
- Fields: `registrationEnabled`, `inviteOnly`, `require2fa`, `defaultCurrency`, `defaultTimezone`, `maxCollectionsPerUser`, `maxMembersPerCollection`, `defaultStorageLimit`, `subscriptionsEnabled`, `subscriptionGracePeriodHours`, `ownerRoleManagementEnabled`, `selfSelectFreeTierEnabled`, `landingPageEnabled`
- This is a 12th admin screen not in the current D-09 list
- Recommendation: Add to ADMIN-02 scope as `AdminInstanceSettingsScreen` at `/admin/settings` (index 11 in the rail)

**Remaining 10 screens (D-09) — likely OK or minor gaps only** based on code structure. The executor should spot-check each for missing CRUD or missing API fields, but no blocking gaps are known from this research pass.

---

## Critical Bug: markAllRead Wrong Endpoint

**File:** `lib/features/notifications/data/notifications_repository.dart` line 48–51

```dart
// WRONG — this URL does not exist in backend
Future<void> markAllRead() async {
  await _guard(
    () => _dio.put<void>('/api/v1/notifications/read-all', data: {}),
  );
}
```

**Correct endpoint (from routes.go:371):**
```
POST /api/v1/notifications/mark-all-read
```

**Fix:**
```dart
Future<void> markAllRead() async {
  await _guard(
    () => _dio.post<void>('/api/v1/notifications/mark-all-read', data: {}),
  );
}
```

This bug means "Mark All Read" currently fails silently (404 or 405 from the backend). Fix in the same plan that touches `NotificationsRepository`.

---

## Critical Bug: AppNotification.type Field Not Deserializing

**File:** `lib/features/notifications/models/notification_models.dart` line 16

```dart
// Current — reads JSON key "type" but backend sends "eventTopic"
String? type,
```

Backend `UserNotificationOut` JSON: `{"id":"...","eventTopic":"low_stock","title":"...",...}`

**Fix:**
```dart
@JsonKey(name: 'eventTopic') String? type,
```

Without this fix, the type filter (NOTIF-01) will always show "All" as active because all notifications have `type == null`.

---

## Standard Models to Add/Modify

### admin_models.dart — additions
```dart
@freezed
class SupportLink with _$SupportLink {
  const factory SupportLink({
    required String label,
    required String url,
    @Default('link') String icon,
  }) = _SupportLink;
  factory SupportLink.fromJson(Map<String, dynamic> json) =>
      _$SupportLinkFromJson(json);
}

@freezed
class HelpLinks with _$HelpLinks {
  const factory HelpLinks({
    @Default('') String documentation,
    @Default('') String reportBug,
    @Default('') String requestFeature,
  }) = _HelpLinks;
  factory HelpLinks.fromJson(Map<String, dynamic> json) =>
      _$HelpLinksFromJson(json);
}
```

**BrandingSettings** — add two fields:
```dart
@Default([]) List<SupportLink> supportLinks,
HelpLinks? helpLinks,
```

Use `@Default([])` for `supportLinks` because backend uses `omitempty` — key is absent when empty, not `null`. Use nullable `HelpLinks?` for `helpLinks` because it could be a zero-value object (all empty strings) which should be treated as "not configured".

### notification_models.dart — additions + removal

Remove `NotificationPreferences` class.

Add `NotificationPreference` + `NotificationTrigger` per D-16.

Fix `AppNotification.type` with `@JsonKey(name: 'eventTopic')`.

---

## Implementation Order (for planner)

Recommended wave structure based on dependencies:

**Wave 0 (foundation — must be first):**
- Add new Freezed models: `SupportLink`, `HelpLinks` to `admin_models.dart`; update `BrandingSettings`
- Add `NotificationPreference`, `NotificationTrigger` to `notification_models.dart`; fix `AppNotification.type`; remove `NotificationPreferences`
- Run `build_runner` once after all model changes

**Wave 1 (repositories):**
- Add `updateSupportLinks` + `updateHelpLinks` to `AdminRepository`
- Add `fetchPreferencesList`, `updatePreferencesList`, `fetchTriggers`, `updateTriggers` to `NotificationsRepository`
- Fix `markAllRead` bug in `NotificationsRepository`
- Remove old `fetchNotificationPreferences` + `updateNotificationPreferences` from both `SettingsRepository` and `NotificationsRepository`

**Wave 2 (controllers):**
- New `AdminSupportLinksController`
- Rebuilt `NotificationPreferencesController`
- Add `typeFilter` state + `setTypeFilter` to `NotificationsController`

**Wave 3 (UI):**
- New `AdminSupportLinksScreen`
- Update `AdminShell` (add index 10) + `app_router` (add route constant + GoRoute)
- Rebuilt `NotificationPreferencesScreen`
- Update `NotificationsScreen` (add filter dropdown)

**Wave 4 (ADMIN-02 gaps):**
- New `AdminInstanceSettingsScreen` at `/admin/settings`
- Update `AdminShell` again (add index 11 for settings) + `app_router`
- Spot-check remaining 10 D-09 screens; implement any gaps found

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Parallel async loads | Sequential awaits | `Future.wait([...])` | Reduces load time from ~3s to ~1s; already used in codebase |
| JSON serialization | Manual toJson | Freezed + json_serializable | Already in use; build_runner generates correctly |
| Map<String,Map<String,bool>> trigger state | Manual nested map init | Initialize from `triggers` array in load() | Same pattern as web `triggerMap.value` |

---

## Common Pitfalls

### Pitfall 1: omitempty causes absent key vs null key
**What goes wrong:** `BrandingSettings.fromJson` receives JSON without `"supportLinks"` key (because backend uses `omitempty`). Freezed `@Default([])` handles absent key correctly, but `@nullable` or no default would throw.
**How to avoid:** Use `@Default([]) List<SupportLink> supportLinks` not `List<SupportLink>? supportLinks`.

### Pitfall 2: Trigger notifierId is UUID, must be String in Dart
**What goes wrong:** `NotificationTriggerIn.notifierId` in Go is `uuid.UUID`. If Dart model uses non-String type, JSON serialization fails.
**How to avoid:** Use `String notifierId` in `NotificationTrigger` — Freezed serializes it as a plain string matching UUID format.

### Pitfall 3: UpsertBulk for preferences only updates topics in request
**What goes wrong:** Sending only 3 topics leaves any other stored topics unchanged. This is correct behavior — the 3-topic list is exhaustive for now.
**How to avoid:** Always send all 3 topics in the preferences payload even if user only changed one.

### Pitfall 4: build_runner must run after every model change
**What goes wrong:** Modifying `@freezed` classes without running `build_runner` leaves stale `.freezed.dart` + `.g.dart` files; compile errors at runtime.
**How to avoid:** Run `flutter pub run build_runner build --delete-conflicting-outputs` after all model additions in Wave 0 before proceeding to Wave 1.

### Pitfall 5: NotificationPreferencesController needs two repositories
**What goes wrong:** Controller currently uses `SettingsRepository` only. New controller needs `NotificationsRepository` (prefs + triggers) AND `SettingsRepository` (notifiers via `fetchNotifiers()`).
**How to avoid:** Provider must accept both:
```dart
final notificationPreferencesControllerProvider =
    StateNotifierProvider<NotificationPreferencesController, NotificationPreferencesState>((ref) {
  return NotificationPreferencesController(
    notifRepo: ref.read(notificationsRepositoryProvider),
    settingsRepo: ref.read(settingsRepositoryProvider),
  )..load();
});
```

### Pitfall 6: AdminShell selectedIndex updated twice for ADMIN-02
**What goes wrong:** ADMIN-01 adds index 10 (support links). If ADMIN-02 also adds index 11 (instance settings), both the `selectedIndex` chain and `onDestinationSelected` switch and both destination lists (rail + drawer) must be updated consistently in both waves.
**How to avoid:** Make both changes in a single plan step per wave, or do all shell changes in one plan.

---

## Environment Availability

Step 2.6: SKIPPED — this phase is pure code/model changes using existing Flutter toolchain. No new external dependencies.

---

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | flutter_test (built-in) |
| Config file | none (standard Flutter test runner) |
| Quick run command | `flutter test test/features/notifications/ --no-pub` |
| Full suite command | `flutter test --no-pub` |

### Phase Requirements → Test Map
| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| ADMIN-01 | AdminSupportLinksController loads + saves | unit | `flutter test test/features/admin/ --no-pub` | ❌ Wave 0 |
| ADMIN-02 | Admin instance settings screen renders | smoke | manual | ❌ |
| NOTIF-01 | Type filter hides non-matching notifications | unit | `flutter test test/features/notifications/ --no-pub` | ❌ Wave 0 |
| NOTIF-02 | PreferencesController loads 3 sources in parallel | unit | `flutter test test/features/notifications/ --no-pub` | ❌ Wave 0 |

### Wave 0 Gaps
- [ ] `test/features/admin/admin_support_links_controller_test.dart` — covers ADMIN-01
- [ ] `test/features/notifications/notifications_controller_test.dart` — covers NOTIF-01 (type filter)
- [ ] `test/features/notifications/notification_preferences_controller_test.dart` — covers NOTIF-02

---

## Sources

### Primary (HIGH confidence — verified from source)
- `Hoomi-Test/hoomi/backend/app/api/handlers/v1/controller.go` lines 139–226 — BrandingInfo struct, getBranding() function
- `Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_branding.go` — SupportLinksUpdateBody, HelpLinksUpdateBody
- `Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_notifications.go` — HandleNotificationPreferencesGet, HandleNotificationTriggersGet, HandleNotificationsMarkAllRead
- `Hoomi-Test/hoomi/backend/internal/data/repo/repo_notification_preferences.go` — NotificationPreferenceOut fields
- `Hoomi-Test/hoomi/backend/internal/data/repo/repo_notification_triggers.go` — NotificationTriggerOut fields
- `Hoomi-Test/hoomi/backend/internal/data/repo/repo_user_notifications.go` — UserNotificationOut.EventTopic field
- `Hoomi-Test/hoomi/backend/app/api/routes.go` line 371 — POST /notifications/mark-all-read (not PUT /read-all)
- `lib/features/notifications/models/notification_models.dart` — AppNotification.type missing @JsonKey
- `lib/features/notifications/data/notifications_repository.dart` — markAllRead() wrong endpoint
- `lib/features/settings/data/settings_repository.dart` — duplicate notification pref methods to remove
- `Hoomi-Test/hoomi/frontend/components/Notifications/NotificationPreferences.vue` — 3 topics, parallel load pattern
- `Hoomi-Test/hoomi/frontend/lib/api/types/notifications.ts` — canonical type shapes
- `Hoomi-Test/hoomi/frontend/pages/admin/support-links.vue` — UI pattern + icon options
- `Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_admin_settings.go` — InstanceSettings GET/PUT

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | The 10 existing admin screens (D-09) have no other critical functional gaps beyond the Instance Settings screen | ADMIN-02 Gaps | Executor may find additional gaps; they should implement them per D-10 |
| A2 | Static type filter list `['maintenance','warranty','lending','label']` from D-13 will not match backend `eventTopic` values (`low_stock`, `warranty_expiration`, `maintenance_due`) — filter will always show empty results for those options | NOTIF-01 | Filter appears to work but shows no results; user sees "All" as only useful option |

---

## Open Questions

1. **Instance Settings screen scope for ADMIN-02**
   - What we know: Backend has full GET/PUT `/api/v1/admin/settings` for 12-field instance config; web has a complete `/admin/settings` page; Flutter has nothing
   - What's unclear: Is this in scope for ADMIN-02 D-08/D-10? The current D-09 list does not include it
   - Recommendation: Add `AdminInstanceSettingsScreen` to ADMIN-02 scope; it is a clear functional gap that fits the "critical" bar from D-08

2. **Type filter static list mismatch**
   - What we know: D-13 specifies `['maintenance','warranty','lending','label']` but actual eventTopics are `low_stock`, `warranty_expiration`, `maintenance_due`
   - What's unclear: Whether the locked list is intentional (future topics) or a drafting oversight
   - Recommendation: Implement as locked per D-13 (do not revise CONTEXT.md); add a note in code that the list should be updated when eventTopics are confirmed

---

## Metadata

**Confidence breakdown:**
- API shapes (branding + notifications): HIGH — verified from Go source
- Bug findings (markAllRead, AppNotification.type): HIGH — confirmed by reading both Flutter code and backend routes
- Admin-02 gap (Instance Settings): HIGH — confirmed web page exists, backend exists, Flutter screen missing
- Type filter topic mismatch: MEDIUM — backend topics inferred from preferences system; actual notification payloads may use different strings

**Research date:** 2026-05-20
**Valid until:** 2026-06-20 (stable — backend API not changing)
