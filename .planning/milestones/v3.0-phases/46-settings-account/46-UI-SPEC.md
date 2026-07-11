# UI-SPEC — Phase 46: Settings & Account

**Status:** draft
**Generated:** 2026-05-20
**Design system:** HoomiColors v2 + HoomiSpacing (Flutter, no shadcn)

---

## 0. Design System Baseline

All values reference existing tokens. No new tokens introduced.

| Category | Token | Value |
|----------|-------|-------|
| Spacing xs | `HoomiSpacing.xs` | 4dp |
| Spacing sm | `HoomiSpacing.sm` | 8dp |
| Spacing md | `HoomiSpacing.md` | 16dp |
| Spacing lg | `HoomiSpacing.lg` | 24dp |
| Spacing xl | `HoomiSpacing.xl` | 32dp |
| Spacing xl3 | `HoomiSpacing.xl3` | 64dp |
| Radius small | `HoomiSpacing.radiusXs` | 4dp |
| Radius card | `HoomiSpacing.radiusMd` | 8dp |
| Radius dialog | `HoomiSpacing.radiusLg` | 12dp |

**Color access:** `Theme.of(context).extension<HoomiColors>()!`

Typography: `Theme.of(context).textTheme.*` — `bodyMedium` body, `bodySmall` secondary, `titleMedium` section headings, `displayLarge` screen title.

---

## 1. Settings Screen — Notification Log Tile (SET-01, D-07)

**Change:** Insert one `ListTile` into the existing Notifications section card, below `NotificationToggleTile`.

```
Notifications section card
  ├── NotificationToggleTile  (existing)
  └── [NEW] Notification Log tile
        leading : iconContainer(Icons.history_outlined)  → 40×40, colors.accentSoft bg, colors.accent icon
        title   : "Notification Log"  → theme.textTheme.bodyMedium
        trailing: chevron()  → Icons.chevron_right, colors.inkSoft, size 20
        onTap   : context.push(AppRoutes.settingsNotificationLog)
```

No other changes to `settings_screen.dart`.

---

## 2. NotificationLogScreen (SET-01, D-01 – D-09)

**File:** `lib/features/settings/ui/notification_log_screen.dart`
**Route:** `/settings/notification-log`

### 2.1 Scaffold Structure

```
Scaffold
  AppBar
    title : "Notification Log"  → theme.textTheme.displayLarge
    actions:
      IconButton(Icons.delete_sweep_outlined)
        tooltip : "Clear history"
        color   : colors.danger
        onPressed: _onClearHistory()   ← shows confirmation dialog
  body:
    Column
      ├── FilterBar (fixed, not scrollable)
      └── Expanded → AsyncValue content
```

### 2.2 Filter Bar

Horizontal `Row` pinned below AppBar. Background: `colors.surfaceAlt`. Padding: `EdgeInsets.symmetric(horizontal: HoomiSpacing.md, vertical: HoomiSpacing.sm)`. Bottom border: 1dp `colors.hairline`.

```
Row(children: [
  Expanded(
    child: DropdownButton<String?>          // topic filter
      value: state.topicFilter              // null = "All topics"
      items: [null, 'item-created', 'item-updated', 'maintenance-alert',
               'warranty-alert', 'lending-reminder', 'label-reminder']
      displayText: null → "All topics", else raw topic string
      style: theme.textTheme.bodySmall, color: colors.ink
      underline: SizedBox.shrink()          // no underline
  ),
  SizedBox(width: HoomiSpacing.sm),
  Expanded(
    child: DropdownButton<String?>          // status filter
      value: state.statusFilter             // null = "All"
      items: [null, 'sent', 'failed']
      displayText: null → "All", 'sent' → 'Sent', 'failed' → 'Failed'
      style: theme.textTheme.bodySmall, color: colors.ink
      underline: SizedBox.shrink()
  ),
])
```

Both dropdowns call `controller.setTopicFilter(v)` / `controller.setStatusFilter(v)` which re-fetch.

### 2.3 List Item — NotificationLogTile

`ListView.builder` with `AlwaysScrollableScrollPhysics`. Item padding: `EdgeInsets.symmetric(horizontal: HoomiSpacing.md, vertical: HoomiSpacing.sm)`. Separator: 1dp `colors.hairlineSoft` divider.

**Layout per entry (no ListTile — use custom Row+Column):**

```
Row
  ├── Left: StatusDot  (8dp circle)
  │     sent   → colors.success
  │     failed → colors.danger
  │     top-aligned, mt: 4dp
  ├── SizedBox(width: HoomiSpacing.sm)
  └── Expanded Column
        Row
          ├── TopicChip  (FilterChip, no onSelected)
          │     label    : entry.eventTopic
          │     textStyle: theme.textTheme.bodySmall
          │     bg       : colors.accentSoft
          │     labelColor: colors.accent
          │     padding  : EdgeInsets.symmetric(horizontal: HoomiSpacing.xs, vertical: 0)
          │     shape    : RoundedRectangleBorder(radius: HoomiSpacing.radiusXs)
          └── Spacer
              Text(formattedSentAt)   // "MMM d, HH:mm"
                style: theme.textTheme.bodySmall, color: colors.inkMuted
        SizedBox(height: HoomiSpacing.xs)
        Text(entry.notifierId — resolved to notifier name if available, else raw ID)
          style: theme.textTheme.bodyMedium, color: colors.ink
        if entry.errorMessage != null:
          SizedBox(height: HoomiSpacing.xs)
          Text(entry.errorMessage!)
            style: theme.textTheme.bodySmall, color: colors.danger
            maxLines: 2, overflow: TextOverflow.ellipsis
```

### 2.4 Async States

| State | Widget |
|-------|--------|
| Loading | `Center(child: CircularProgressIndicator())` |
| Error | `Center(child: AuthErrorBanner(message: e.toString()))` |
| Empty (no filter) | `EmptyStateView` — icon: `Icons.notifications_none_outlined`, title: "No notification history", subtitle: "Notifications sent to your notifiers will appear here" |
| Empty (filter active) | `EmptyStateView` — icon: `Icons.filter_list_off`, title: "No matching entries", subtitle: "Try a different topic or status filter" |

`EmptyStateView` centered with `HoomiSpacing.xl3` top inset.

### 2.5 Clear History Confirmation Dialog

```
AlertDialog
  title  : "Clear notification history"
  content: "This will permanently delete all log entries. This cannot be undone."
  actions:
    TextButton("Cancel")  → Navigator.pop
    FilledButton("Clear all")
      style: FilledButton.styleFrom(backgroundColor: colors.danger)
      onPressed: controller.clearLog() → then Navigator.pop
```

During `isClearing`: replace "Clear all" button content with 16×16 `CircularProgressIndicator(strokeWidth: 2, color: Colors.white)`.

---

## 3. Notifier Dialog Expansion (SET-02)

**File:** `lib/features/settings/ui/notifiers_screen.dart` — expand `_showNotifierDialog` in-place.

### 3.1 Type Selector — Replace SegmentedButton

Remove `SegmentedButton<bool>`. Replace with:

```dart
DropdownButtonFormField<NotifierType>(
  value: selectedType,
  decoration: const InputDecoration(labelText: 'Type'),
  items: [
    DropdownMenuItem(value: NotifierType.generic,  child: _TypeLabel(Icons.webhook_outlined, 'Generic')),
    DropdownMenuItem(value: NotifierType.discord,  child: _TypeLabel(Icons.discord /* or Icons.chat_outlined */, 'Discord')),
    DropdownMenuItem(value: NotifierType.slack,    child: _TypeLabel(Icons.tag_outlined, 'Slack')),
    DropdownMenuItem(value: NotifierType.telegram, child: _TypeLabel(Icons.telegram, 'Telegram')),
    DropdownMenuItem(value: NotifierType.gotify,   child: _TypeLabel(Icons.notifications_active_outlined, 'Gotify')),
  ],
  onChanged: (t) => setStateLocal(() { selectedType = t!; _clearTypeFields(); }),
)
```

`_TypeLabel` is a `Row(children: [Icon(icon, size:16), SizedBox(width: HoomiSpacing.xs), Text(label)])`.

Icons to use (Material, no custom assets):
- Generic: `Icons.webhook_outlined`
- Discord: `Icons.forum_outlined`
- Slack: `Icons.tag_outlined`
- Telegram: `Icons.telegram`
- Gotify: `Icons.notifications_active_outlined`

### 3.2 Type-Specific Form Fields

All fields use standard `TextField` with `InputDecoration`. Gap between fields: `HoomiSpacing.sm`.

**generic:**
```
TextField(
  controller: urlCtrl,
  labelText : 'Shoutrrr URL',
  helperText: 'Format: generic://https://your-endpoint?template=...',
  helperMaxLines: 2,
  keyboardType: TextInputType.url,
)
```

**discord:**
```
TextField(controller: tokenCtrl,   labelText: 'Webhook Token',  helperText: 'From Discord webhook URL')
TextField(controller: channelCtrl, labelText: 'Channel ID',     keyboardType: TextInputType.number)
// builds: discord://token@channelId
```

**slack:**
```
TextField(
  controller: urlCtrl,
  labelText : 'Slack Webhook URL',
  helperText: 'Paste the full https://hooks.slack.com/... URL',
  helperMaxLines: 2,
  keyboardType: TextInputType.url,
)
// store raw slack URL or let user provide full shoutrrr slack:// form
```

**telegram:**
```
TextField(controller: tokenCtrl,  labelText: 'Bot Token',  helperText: 'From @BotFather')
TextField(controller: chatIdCtrl, labelText: 'Chat ID',    helperText: 'User, group, or @channel', keyboardType: TextInputType.number)
// builds: telegram://token@telegram/?chats=chatId
```

**gotify:**
```
TextField(controller: hostCtrl,  labelText: 'Host',  helperText: 'e.g. gotify.example.com', keyboardType: TextInputType.url)
TextField(controller: tokenCtrl, labelText: 'App Token')
// builds: gotify://token@host
```

### 3.3 isEmpty Validation per Type

| Type | Required fields |
|------|----------------|
| generic | urlCtrl non-empty |
| discord | tokenCtrl + channelCtrl non-empty |
| slack | urlCtrl non-empty |
| telegram | tokenCtrl + chatIdCtrl non-empty |
| gotify | hostCtrl + tokenCtrl non-empty |

All types: `nameCtrl` non-empty (unchanged).

### 3.4 NotifierListTile — Type Icon Update

Update `notifier_list_tile.dart` icon inference from URL prefix:

| URL prefix | Icon |
|-----------|------|
| `telegram://` | `Icons.telegram` |
| `discord://` | `Icons.forum_outlined` |
| `slack://` | `Icons.tag_outlined` |
| `gotify://` | `Icons.notifications_active_outlined` |
| anything else (generic) | `Icons.webhook_outlined` |

`urlPreview` label: use type name string ("Telegram Bot", "Discord", "Slack", "Gotify", truncated URL for generic).

---

## 4. Subscription Screen — Billing Portal Button (SET-03)

**File:** `lib/features/settings/ui/subscription_screen.dart`

**Model change:** Add `String? billingPortalUrl` to `UserSubscriptionDetail`.

**Placement:** Inside `_PlanCard.build`, after the existing `renewsAt`/`expiresAt`/`cancelledAt` rows and before the Upgrade `FilledButton`. Only rendered when `subscription.billingPortalUrl != null`.

```dart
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

Style: default `OutlinedButton` (theme-colored, not danger). No custom color override.

---

## 5. Profile Screen — Email Edit (ACCT-01, D-20)

**File:** `lib/features/settings/ui/edit_profile_screen.dart` (or equivalent)

**Change only:** Remove `enabled: false` from the email `TextField`. No structural layout change. Email field becomes writable and included in `updateProfile(name, email)` call.

No visual spec change — field adopts default enabled `InputDecoration` styling.

---

## 6. Color Contract for This Phase

| Use | Token |
|-----|-------|
| Screen / list background | `colors.bg` |
| Section cards | `colors.surfaceAlt` |
| Filter bar background | `colors.surfaceAlt` |
| Primary text | `colors.ink` |
| Secondary / helper text | `colors.inkSoft` |
| Muted timestamps | `colors.inkMuted` |
| Accent icon container bg | `colors.accentSoft` |
| Accent icons | `colors.accent` |
| Topic chip bg | `colors.accentSoft` |
| Topic chip text | `colors.accent` |
| Sent status dot | `colors.success` |
| Failed status dot | `colors.danger` |
| Danger button / clear action | `colors.danger` |
| Dividers | `colors.hairlineSoft` |
| Filter bar border | `colors.hairline` |

---

## 7. Copywriting Contract

| Element | Copy |
|---------|------|
| Settings tile title | "Notification Log" |
| Screen AppBar title | "Notification Log" |
| Clear history tooltip | "Clear history" |
| Clear dialog title | "Clear notification history" |
| Clear dialog body | "This will permanently delete all log entries. This cannot be undone." |
| Clear dialog cancel | "Cancel" |
| Clear dialog confirm | "Clear all" |
| Empty state (no data) title | "No notification history" |
| Empty state (no data) subtitle | "Notifications sent to your notifiers will appear here" |
| Empty state (filtered) title | "No matching entries" |
| Empty state (filtered) subtitle | "Try a different topic or status filter" |
| Topic dropdown default | "All topics" |
| Status dropdown default | "All" |
| Status sent label | "Sent" |
| Status failed label | "Failed" |
| Notifier dialog type label | "Type" |
| Billing portal button | "Manage Billing" |
| Generic URL helper | "Format: generic://https://your-endpoint?template=..." |
| Slack URL helper | "Paste the full https://hooks.slack.com/... URL" |
| Discord token helper | "From Discord webhook URL" |
| Gotify host helper | "e.g. gotify.example.com" |
| Telegram token helper | "From @BotFather" |

---

## 8. Interaction Contracts

| Interaction | Behavior |
|------------|---------|
| Topic filter change | `controller.setTopicFilter(v)` → re-fetch; list rebuilds immediately |
| Status filter change | `controller.setStatusFilter(v)` → re-fetch; list rebuilds immediately |
| Clear history tap | Show confirmation dialog; on confirm → `controller.clearLog()` → pop dialog → list shows empty state |
| Clear during loading | AppBar clear IconButton disabled while `isClearing == true` |
| Notifier type change | Clear type-specific field controllers; render new fields; re-evaluate isEmpty |
| Billing portal tap | `launchUrl` in external browser; no loading state needed |
| Pull-to-refresh (log screen) | `RefreshIndicator` → `controller.load()` |

---

## 9. Out of Scope (do not implement)

- Avatar upload widget
- Sessions list / revoke UI
- Date/time format preference UI
- Currency preference in profile
- Pagination / infinite scroll for notification log (100-entry limit, single fetch)
