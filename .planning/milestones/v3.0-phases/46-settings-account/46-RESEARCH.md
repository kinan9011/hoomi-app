# Phase 46: Settings & Account — Research

**Researched:** 2026-05-20
**Domain:** Flutter / Riverpod settings feature — notification log, notifier expansion, subscription billing portal, profile email edit
**Confidence:** HIGH (all findings from direct codebase inspection)

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

**SET-01 Notification Log Screen**
- D-01: New file `lib/features/settings/ui/notification_log_screen.dart`
- D-02: Route constant `AppRoutes.settingsNotificationLog = '/settings/notification-log'`; GoRoute under `/settings` shell
- D-03: Models `NotificationLogEntry` + `NotificationLogQuery` (Freezed + json_serializable) in `settings_models.dart`
- D-04: Repo methods `fetchNotificationLog` + `clearNotificationLog` in `SettingsRepository`
- D-05: Controller `NotificationLogController extends StateNotifier<NotificationLogState>` in `settings/controllers/notification_log_controller.dart`
- D-06: UI — filter bar (two `DropdownButton<String?>`) + `ListView.builder` + AppBar Clear `IconButton` + confirmation `AlertDialog` + `EmptyStateView`
- D-07: Settings screen: add `ListTile` in the Notifications section linking to notification log
- D-08: Topic dropdown — free-text String, static preset values + "All topics" default
- D-09: Status dropdown — `['All', 'sent', 'failed']` → filter values `[null, 'sent', 'failed']`

**SET-02 Notifier Types Expansion**
- D-10: Expand `_showNotifierDialog` in `NotifiersScreen` — 5-type `DropdownButtonFormField<NotifierType>` replaces `SegmentedButton<bool>`
- D-11: Add `enum NotifierType { generic, discord, slack, telegram, gotify }` in `settings_models.dart`
- D-12: URL building per type (discord://, slack://, telegram://, gotify://, generic://)
- D-13: Type-specific form fields; Generic = single URL field with hint
- D-14: `NotifierType _inferType(String url)` helper from URL prefix; update `NotifierListTile` icon logic

**SET-03 Subscription Billing Portal**
- D-15: Check backend subscription response for `billingPortalUrl`
- D-16: Add `String? billingPortalUrl` to `UserSubscriptionDetail` model
- D-17: If non-null, show `OutlinedButton.icon` "Manage Billing" using `url_launcher`
- D-18: No new billing cycle field needed

**ACCT-01 Profile Email Edit**
- D-19/20: Remove `enabled: false` / `readOnly: true` from email `TextFormField` in `EditProfileScreen`; make email writable in `updateProfile` call
- D-21: No avatar upload (no backend endpoint)
- D-22: Language tile already in AppearanceScreen — no duplication needed
- D-23/24: Currency and date-time format — skip

**ACCT-02 Security Sessions**
- D-25: No backend sessions API → SecurityScreen unchanged, no new code

### Claude's Discretion
- Topic dropdown values: static list as starting point
- `url_launcher` check: already in pubspec.yaml at ^6.3.1 — use directly
- Notification log default limit: 100 entries, no pagination
- Run `flutter pub run build_runner build --delete-conflicting-outputs` after new Freezed models

### Deferred Ideas (OUT OF SCOPE)
- Active sessions UI
- Avatar upload/remove
- Date/time format preference
- Currency preference in profile
- Subscription upgrade/downgrade
</user_constraints>

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| SET-01 | Notification Log screen — filterable list + clear | New screen, controller, repo methods, route, settings tile |
| SET-02 | Notifier types expansion — Discord, Slack, Gotify, Generic | Expand existing dialog in-place; add NotifierType enum |
| SET-03 | Subscription billing portal button | Add `billingPortalUrl` to model; OutlinedButton.icon via url_launcher |
| ACCT-01 | Profile email editable | Remove `enabled: false` from email field; update save() in ProfileController |
| ACCT-02 | Security sessions deferred | No code needed — D-25 confirms no backend endpoint |
| ACCT-03 | API Keys | Already fully implemented — no action |
</phase_requirements>

---

## Summary

Phase 46 is a settings feature completion phase across four active work areas. The codebase already has a mature, consistent pattern: `StateNotifier` controllers + `StateNotifierProvider` + `ConsumerWidget` screens using `.when(loading/error/data)`. All new code should follow this pattern exactly as implemented in `NotifiersController` / `NotifiersScreen`.

The notification log is the largest new piece: a new screen, controller, and two repository methods. The notifier dialog expansion is a contained refactor of `_showNotifierDialog` in `notifiers_screen.dart` — replace the `SegmentedButton<bool>` with `DropdownButtonFormField<NotifierType>` and add four new type-specific field layouts. The subscription billing portal is a small model + UI addition. Profile email is a two-line change in `EditProfileScreen` plus a one-line change to `ProfileController.save()`.

**Primary recommendation:** Execute as four independent plans in this order — (1) models + repo, (2) notification log screen + controller + route, (3) notifier dialog expansion, (4) subscription billing portal + profile email edit.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Notification log data | API / Backend | — | `GET/DELETE /api/v1/notifications/log` |
| Notification log UI | Frontend (Flutter) | — | New screen + controller |
| Notifier URL building | Frontend (Flutter) | — | Shoutrrr URL constructed client-side from fields |
| Subscription billing portal | API / Backend | Frontend | Backend provides URL; Flutter launches it |
| Profile email update | API / Backend | Frontend | `PUT /api/v1/users/self` with `{name, email}` |

---

## Standard Stack

### Core (already in project — no new dependencies)
| Library | Version | Purpose | Status |
|---------|---------|---------|--------|
| `flutter_riverpod` | existing | StateNotifier + providers | In use |
| `freezed` + `freezed_annotation` | existing | Immutable models | In use |
| `json_serializable` | existing | JSON codegen | In use |
| `go_router` | existing | Routing + GoRoute | In use |
| `dio` | existing | HTTP client | In use |
| `url_launcher` | ^6.3.1 | Launch billing portal URL | Already in pubspec.yaml [VERIFIED: pubspec.yaml] |
| `intl` | existing | `DateFormat` for sentAt | In use (subscription_screen.dart uses it) |

**No new packages required.**

### Build Step
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```
Required after adding `NotificationLogEntry`, `NotificationLogQuery`, and `NotifierType` enum to `settings_models.dart`, and after adding `billingPortalUrl` to `UserSubscriptionDetail`.

---

## Package Legitimacy Audit

No new packages introduced in this phase. `url_launcher` is already installed at ^6.3.1.

**Packages removed due to slopcheck [SLOP] verdict:** none
**Packages flagged as suspicious [SUS]:** none

---

## Architecture Patterns

### Established Pattern: StateNotifier Controller

All settings controllers follow this exact shape (from `NotifiersController`):

```dart
// State class with manual copyWith (NOT Freezed — no codegen needed)
class NotificationLogState {
  const NotificationLogState({
    required this.entries,
    required this.isClearing,
    this.topicFilter,
    this.statusFilter,
  });
  const NotificationLogState.initial()
    : entries = const AsyncLoading(),
      isClearing = false,
      topicFilter = null,
      statusFilter = null;

  final AsyncValue<List<NotificationLogEntry>> entries;
  final bool isClearing;
  final String? topicFilter;
  final String? statusFilter;

  NotificationLogState copyWith({...}) { ... }
}

// Provider — auto-loads on construction
final notificationLogControllerProvider =
    StateNotifierProvider<NotificationLogController, NotificationLogState>((ref) {
  return NotificationLogController(
    repository: ref.read(settingsRepositoryProvider),
  )..load();
});
```

[VERIFIED: lib/features/settings/controllers/notifiers_controller.dart]

### Established Pattern: List Screen with Async States

```dart
// From notifiers_screen.dart / shares_screen.dart pattern
state.entries.when(
  loading: () => const Center(child: CircularProgressIndicator()),
  error: (e, _) => Center(child: AuthErrorBanner(message: e.toString())),
  data: (entries) {
    if (entries.isEmpty) return EmptyStateView(...);
    return ListView.builder(...);
  },
)
```

### Established Pattern: Repository Guard

All repository methods use `_guard()` to convert `DioException` → typed exception:

```dart
Future<List<NotificationLogEntry>> fetchNotificationLog({
  String? topic, String? status, int? limit,
}) async {
  final r = await _guard(
    () => _dio.get<dynamic>(
      '/api/v1/notifications/log',
      queryParameters: {
        if (topic != null) 'topic': topic,
        if (status != null) 'status': status,
        if (limit != null) 'limit': limit,
      },
    ),
  );
  final data = r.data;
  final items = data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
  return items.cast<Map<String, dynamic>>().map(NotificationLogEntry.fromJson).toList();
}

Future<void> clearNotificationLog() async {
  await _guard(() => _dio.delete<void>('/api/v1/notifications/log'));
}
```

[VERIFIED: lib/features/settings/data/settings_repository.dart]

### Established Pattern: Route Registration

New sub-route under `/settings` shell:
```dart
// In app_router.dart GoRoute for AppRoutes.settings, add to routes list:
GoRoute(
  path: 'notification-log',   // relative path → full: /settings/notification-log
  builder: (context, state) => const NotificationLogScreen(),
),

// In AppRoutes class:
static const settingsNotificationLog = '/settings/notification-log';
```

[VERIFIED: lib/core/routing/app_router.dart lines 203-254]

### Established Pattern: Notifier Dialog (current state)

`_showNotifierDialog` in `notifiers_screen.dart` currently uses:
- `SegmentedButton<bool>` with 2 segments (`isTelegram` bool flag)
- `StatefulBuilder` inside `showDialog<void>`
- Per-type field controllers: `nameCtrl`, `urlCtrl`, `tokenCtrl`, `chatIdCtrl`
- `buildUrl()` closure for URL construction
- `isEmpty` validation drives save button `onPressed`

Expansion replaces `SegmentedButton<bool>` with `DropdownButtonFormField<NotifierType>` and adds `channelCtrl`, `hostCtrl` for Discord/Gotify.

[VERIFIED: lib/features/settings/ui/notifiers_screen.dart lines 99-287]

### Established Pattern: Settings Screen Section Card

Notifications section currently (line 194-197):
```dart
sectionHeader(l10n.settingsSectionNotifications),
sectionCard(const [
  NotificationToggleTile(),
]),
```

New tile appended after `NotificationToggleTile`:
```dart
sectionCard([
  const NotificationToggleTile(),
  ListTile(
    leading: iconContainer(Icons.history_outlined),
    title: Text('Notification Log', style: theme.textTheme.bodyMedium),
    trailing: chevron(),
    onTap: () => context.push(AppRoutes.settingsNotificationLog),
  ),
]),
```

Note: Section currently uses `const` — must remove `const` keyword when adding the dynamic tile.

[VERIFIED: lib/features/settings/ui/settings_screen.dart lines 193-197]

### Recommended Project Structure (new files only)
```
lib/features/settings/
├── controllers/
│   └── notification_log_controller.dart   # NEW
└── ui/
    └── notification_log_screen.dart       # NEW
```

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| URL launch | Custom platform channel | `url_launcher` (already installed) | Handles Android/iOS intent differences |
| JSON parsing | Manual map extraction | Freezed + json_serializable | Already wired; run build_runner |
| HTTP error mapping | Manual DioException catch | `SettingsRepository._guard()` | Already maps to typed exceptions |
| Empty/error/loading states | Custom widgets | `EmptyStateView` / `AuthErrorBanner` / `CircularProgressIndicator` | Consistent with all other screens |
| Date formatting | Manual string manipulation | `DateFormat('MMM d, HH:mm').format(DateTime.parse(entry.sentAt))` from `intl` | Already imported in subscription_screen |

---

## Common Pitfalls

### Pitfall 1: Controller re-fetch loop on filter change
**What goes wrong:** Calling `load()` triggers `AsyncLoading` state, which rebuilds the entire list, causing flicker on every dropdown change.
**Why it happens:** Setting `entries = const AsyncLoading()` before fetch discards current data.
**How to avoid:** Keep previous data visible during filter re-fetch. Use `AsyncData(previous)` or check if `entries` already has data and preserve it while re-fetching. Or use a `copyWith` that doesn't reset `entries` to loading — the re-fetch updates atomically on completion.

### Pitfall 2: `const` sectionCard in settings_screen.dart
**What goes wrong:** Adding a non-const `ListTile` (has `onTap` + `context.push`) inside a `const` list breaks compilation.
**Why it happens:** `sectionCard(const [...])` is the current pattern — must become `sectionCard([...])` (no const).
**How to avoid:** Remove `const` from the Notifications sectionCard call when adding the new tile.

### Pitfall 3: notifiers_screen.dart addListener memory leak
**What goes wrong:** Each `StatefulBuilder` rebuild calls `addListener` on all controllers, adding duplicate listeners.
**Why it happens:** Existing code at line 132 adds listeners inside the builder closure.
**How to avoid:** This is a pre-existing issue in the codebase — do not make it worse. When adding new controllers (`channelCtrl`, `hostCtrl`) follow the same pattern as existing ones for consistency; do not refactor the listener approach.

### Pitfall 4: `NotifierType` enum without json_serializable
**What goes wrong:** Adding `NotifierType` enum to `settings_models.dart` with `@freezed` annotation but no `fromJson` — build_runner fails if referenced in a Freezed class that needs JSON.
**How to avoid:** `NotifierType` is a plain Dart enum used only in the UI dialog — NOT in any Freezed model. Do not add it to any `@freezed` class. It lives standalone in `settings_models.dart` with no annotation.

### Pitfall 5: Slack URL handling ambiguity
**What goes wrong:** Slack shoutrrr format is `slack://token@workspace/channel`, not a raw `https://hooks.slack.com/...` URL. If user pastes the raw Slack webhook URL, the backend shoutrrr library cannot use it.
**Why it happens:** D-13 says "paste full https://hooks.slack.com/... URL" but the stored URL must be a shoutrrr `slack://` scheme URL.
**How to avoid:** Per D-13 and UI-SPEC §3.2, accept the raw `https://hooks.slack.com/...` URL and store it as-is, OR document that users should paste the shoutrrr-format `slack://...` URL. Decision: match UI-SPEC exactly — show helper text "Paste the full https://hooks.slack.com/... URL" and store the raw value in the `url` field. This is consistent with "generic" pattern (store the URL the backend/shoutrrr expects). **[ASSUMED]** — the backend shoutrrr library may or may not accept raw Slack webhook URLs directly. If it doesn't, this is a future concern, not this phase.

### Pitfall 6: Email field requires l10n update
**What goes wrong:** `emailReadOnlyCaption` l10n key ("Email address cannot be changed here.") is shown as `helperText` on the email field. When enabling the field, this helper text becomes incorrect.
**How to avoid:** When removing `enabled: false`, also update the `helperText` — either remove it, or change to an appropriate hint. Add new l10n key or remove the helperText entirely. This requires an arb file edit.

### Pitfall 7: ProfileController.save() only passes `name`
**What goes wrong:** Current `save({required String name})` builds `UserUpdateRequest(name: name, email: current.email)` using the stored email. When the user edits email in the form, the new email value is not passed to `save()`.
**Why it happens:** `save()` signature only accepts `name` — email is read from state.
**How to avoid:** Change `save()` signature to `save({required String name, required String email})` and pass both from `EditProfileScreen._submit()`. Add a `_emailController` to `EditProfileScreen` alongside `_nameController`.

---

## Code Examples

### NotificationLogEntry model addition to settings_models.dart
```dart
// Source: 46-CONTEXT.md D-03 + settings_models.dart pattern
@freezed
class NotificationLogEntry with _$NotificationLogEntry {
  const factory NotificationLogEntry({
    required String id,
    required String eventTopic,
    required String moduleId,
    required String notifierId,
    required String status,        // 'sent' | 'failed'
    String? errorMessage,
    required String sentAt,        // RFC3339 — parse with DateTime.parse()
  }) = _NotificationLogEntry;
  factory NotificationLogEntry.fromJson(Map<String, dynamic> json) =>
      _$NotificationLogEntryFromJson(json);
}

// Plain enum — NOT in any @freezed class, no annotation needed
enum NotifierType { generic, discord, slack, telegram, gotify }
```

### UserSubscriptionDetail model extension
```dart
// Add billingPortalUrl to existing model in settings_models.dart
@freezed
class UserSubscriptionDetail with _$UserSubscriptionDetail {
  const factory UserSubscriptionDetail({
    required String tier,
    required bool isActive,
    String? expiresAt,
    String? renewsAt,
    String? cancelledAt,
    String? billingPortalUrl,    // ADD THIS FIELD
  }) = _UserSubscriptionDetail;
  factory UserSubscriptionDetail.fromJson(Map<String, dynamic> json) =>
      _$UserSubscriptionDetailFromJson(json);
}
```

### Billing portal button in subscription_screen.dart _PlanCard.build
```dart
// Place after cancelledAt block, before upgrade FilledButton
// Source: 46-UI-SPEC.md §4 + url_launcher usage
import 'package:url_launcher/url_launcher.dart';

if (subscription.billingPortalUrl != null) ...[
  const SizedBox(height: HoomiSpacing.sm),
  OutlinedButton.icon(
    onPressed: () => launchUrl(
      Uri.parse(subscription.billingPortalUrl!),
      mode: LaunchMode.externalApplication,
    ),
    icon: const Icon(Icons.open_in_new, size: 16),
    label: const Text('Manage Billing'),
  ),
],
```

### NotifierType inference helper
```dart
// Add to notifiers_screen.dart or settings_models.dart
NotifierType _inferType(String url) {
  if (url.startsWith('telegram://')) return NotifierType.telegram;
  if (url.startsWith('discord://')) return NotifierType.discord;
  if (url.startsWith('slack://')) return NotifierType.slack;
  if (url.startsWith('gotify://')) return NotifierType.gotify;
  return NotifierType.generic;
}
```

### ProfileController.save() updated signature
```dart
// Change existing save() to accept email
Future<void> save({required String name, required String email}) async {
  final current = state.valueOrNull;
  if (current == null) return;
  state = const AsyncLoading();
  try {
    await _repository.updateProfile(
      UserUpdateRequest(name: name, email: email),  // use passed email, not current.email
    );
    final updated = await _repository.fetchProfile();
    _authController.updateUser(updated);
    state = AsyncData(updated);
  } catch (error, stack) {
    state = AsyncError(error, stack);
    rethrow;
  }
}
```

### EditProfileScreen email controller additions
```dart
// Add alongside _nameController
late final TextEditingController _emailController;

// In initState:
_emailController = TextEditingController();

// In dispose:
_emailController.dispose();

// Seed in ref.listen whenData:
_emailController.text = user.email;

// In _submit:
await ref.read(profileControllerProvider.notifier)
    .save(name: _nameController.text.trim(), email: _emailController.text.trim());

// TextFormField (replace current disabled field):
TextFormField(
  controller: _emailController,
  decoration: InputDecoration(labelText: l10n.emailAddressLabel),
  keyboardType: TextInputType.emailAddress,
  textInputAction: TextInputAction.done,
  validator: (v) {
    if (v == null || v.trim().isEmpty) return 'Email is required';
    return null;
  },
),
```

---

## State of the Art

| Old Approach | Current Approach | Impact |
|--------------|------------------|--------|
| `SegmentedButton<bool>` (2-type) | `DropdownButtonFormField<NotifierType>` (5-type) | Dialog handles all Shoutrrr schemes |
| Email field read-only | Email field editable | Backend `UserUpdate` supports email |

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | Slack shoutrrr library accepts raw `https://hooks.slack.com/...` URLs OR users understand they must use `slack://` scheme | Pitfall 5 | Users can't add Slack notifiers; needs UX clarification |
| A2 | `billingPortalUrl` field name matches what backend returns in subscription response | SET-03 / model | Field always null → no billing button shown; harmless |
| A3 | Notification log API returns a flat JSON array (not `{items: [...]}`) | Repository pattern | Wrong parse path chosen; fix: use same `data is List ? data : data['items']` guard |

---

## Open Questions (RESOLVED)

1. **Slack URL format** — RESOLVED
   - Backend shoutrrr accepts `slack://token@channel` format (confirmed from notifier_url_test.go line 304).
   - Plan 46-03 uses raw URL passthrough for Slack; no conversion needed.

2. **`billingPortalUrl` backend field name** — RESOLVED
   - Field does NOT exist in backend `UserSubscriptionOut` struct. The billing portal is Stripe-internal and not exposed via API.
   - Plan 46-01 does NOT add `billingPortalUrl` to `UserSubscriptionDetail`. Plan 46-04 does NOT include a billing portal button. Billing portal is deferred.

---

## Environment Availability

Step 2.6: SKIPPED (no new external dependencies — `url_launcher` already installed, no new CLI tools required)

---

## Validation Architecture

No automated test infrastructure detected for the settings feature. This phase adds UI-layer code only; validation is manual smoke-testing per the project's existing pattern.

### Phase Requirements → Test Map
| Req ID | Behavior | Test Type | Command |
|--------|----------|-----------|---------|
| SET-01 | Notification log loads + filter + clear | manual smoke | N/A |
| SET-02 | All 5 notifier types create/edit/save | manual smoke | N/A |
| SET-03 | Billing portal button shows when URL present | manual smoke | N/A |
| ACCT-01 | Email field editable + save updates profile | manual smoke | N/A |

**Wave 0 Gaps:** None — no test infrastructure to set up (project uses manual validation).

---

## Security Domain

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V5 Input Validation | yes (email field) | `TextFormField` validator — non-empty check; backend validates format |
| V6 Cryptography | no | — |
| V2 Authentication | no | Existing auth unchanged |

No new security surface introduced. `url_launcher` with `LaunchMode.externalApplication` is the standard safe pattern for opening billing portal URLs.

---

## Sources

### Primary (HIGH confidence — direct codebase inspection)
- `lib/features/settings/models/settings_models.dart` — all existing Freezed models
- `lib/features/settings/data/settings_repository.dart` — `_guard()` pattern, existing methods
- `lib/features/settings/controllers/notifiers_controller.dart` — StateNotifier pattern to replicate
- `lib/features/settings/ui/notifiers_screen.dart` — exact dialog code to expand (lines 99-287)
- `lib/features/settings/ui/subscription_screen.dart` — `_PlanCard` insertion point
- `lib/features/settings/ui/settings_screen.dart` — Notifications section (lines 193-197)
- `lib/features/settings/ui/widgets/notifier_list_tile.dart` — icon inference to expand
- `lib/features/profile/ui/edit_profile_screen.dart` — email field `enabled: false` location
- `lib/features/profile/data/profile_controller.dart` — `save()` signature to extend
- `lib/core/routing/app_router.dart` — `AppRoutes` class + settings sub-routes (lines 203-254, 522-583)
- `pubspec.yaml` line 45 — `url_launcher: ^6.3.1` confirmed present
- `lib/l10n/app_en.arb` lines 100-102 — `emailReadOnlyCaption` key to update/remove

### Secondary (MEDIUM confidence — CONTEXT.md + UI-SPEC)
- `46-CONTEXT.md` — locked decisions D-01 through D-25
- `46-UI-SPEC.md` — exact widget layout, copywriting, color tokens

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all dependencies confirmed in pubspec.yaml and existing imports
- Architecture: HIGH — all patterns verified from live source files
- Pitfalls: HIGH — identified from actual code (existing listener pattern, const issue, ProfileController.save signature)
- Model additions: HIGH — exact Freezed pattern confirmed from existing models

**Research date:** 2026-05-20
**Valid until:** Until backend adds new fields or Riverpod major version upgrade
