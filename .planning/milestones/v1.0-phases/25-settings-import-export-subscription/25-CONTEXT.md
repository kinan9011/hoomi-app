# Phase 25: Settings — Import/Export Tools and Subscription Management - Context

**Gathered:** 2026-05-16
**Status:** Ready for planning

<domain>
## Phase Boundary

Add three new settings sub-screens to the existing settings feature:
1. **ToolsScreen** (`/settings/tools`) — CSV import/export, full backup export/import, utility actions, wipe inventory
2. **SubscriptionScreen** (`/settings/subscription`) — current plan, usage meters, billing history, cancel subscription, upgrade link
3. **TrashScreen** (`/settings/trash`) — restore deleted items

Also updates SettingsScreen with a new "Data" section (Tools, Trash tiles) and moves Subscription tile into the Account section.

This phase reuses Phase 15 import/export patterns (share_plus/file_picker) and Phase 9 payments infrastructure (SubscriptionStatus model). New REST calls are handled via new SettingsRepository methods.

</domain>

<decisions>
## Implementation Decisions

### SettingsScreen Integration
- New "Data" section header — concise, covers import/export/backup/trash
- Data section placed after Access Control, before Appearance
- Subscription tile goes in the Account section (after Change Password) — subscription is account-level
- Trash tile always shown (shows "0 items in trash" empty state)

### ToolsScreen Layout
- Grouped sections with `_SectionHeader` — CSV, Backup, Utilities, Danger Zone — matches SettingsScreen pattern
- Backup export module selection via bottom sheet with checkboxes + Export button
- Utility actions (ensure asset IDs, thumbnails, etc.) give snackbar feedback on complete
- Wipe inventory uses AlertDialog with typed "DELETE" confirmation — irreversible action standard

### SubscriptionScreen
- New methods in SettingsRepository for `GET /users/self/subscription`, `GET /users/self/usage`, `GET /users/self/payments`, `POST /subscription/cancel`
- Usage meters displayed as LinearProgressIndicator per resource (items, storage, members)
- Billing history shows last 5 entries with stub "View all" (display-only in MVP)
- Cancel subscription uses AlertDialog confirmation (simple, no separate screen)

### Backup and Import/Export UX
- CSV export via `share_plus` share sheet; CSV import via `file_picker` — consistent with Phase 15
- Backup export delivered via share sheet — cross-platform, no permissions required
- Backup import strategy selection (merge/replace/skip duplicates) via radio list in bottom sheet before upload

### Claude's Discretion
- Exact API request/response field names for backup endpoints — use ROADMAP hints (`POST /backups/export`, `POST /backups/import`) and reasonable JSON shapes
- Trash endpoint — `GET /trash`, `POST /trash/{id}/restore` — reasonable REST convention
- l10n key naming follows existing camelCase pattern

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `SettingsScreen._SectionHeader` widget — exact pattern for section headers in all new screens
- `RolesScreen` / `NotifiersScreen` — ConsumerWidget + Scaffold + AppBar + ListView + FAB pattern
- `PaymentRepository` + `SubscriptionStatus` model — reuse for current plan display
- `subscription_status_notifier.dart` — already tracks subscription tier
- `AuthErrorBanner` widget — reuse for load errors

### Established Patterns
- Controllers: `StateNotifier<PhaseState>` via Riverpod, async load in `build()` via `ref.watch`
- State pattern: `{isLoading, errorMessage, isSubmitting, data}` — from RolesController/NotifiersController
- Models: Freezed + json_serializable
- l10n: `app_en.arb` + `app_ar.arb`, keys generated via `flutter gen-l10n`
- Navigation: `context.push(AppRoutes.xxx)` from SettingsScreen, GoRoute children in app_router.dart
- Destructive confirmations: AlertDialog pattern from existing codebase

### Integration Points
- `lib/features/settings/ui/settings_screen.dart` — add tiles for Tools, Subscription (Account section), Trash
- `lib/features/settings/data/settings_repository.dart` — add 4 subscription + backup + trash methods
- `lib/core/routing/app_router.dart` — add 3 GoRoute children under `/settings`
- `lib/core/routing/app_routes.dart` — add 3 constants: `settingsTools`, `settingsSubscription`, `settingsTrash`
- `lib/l10n/app_en.arb` + `app_ar.arb` — new keys for all 3 screens

</code_context>

<specifics>
## Specific Ideas

- Wipe inventory confirmation: user must type "DELETE" in a text field within the AlertDialog before the confirm button enables
- Backup export bottom sheet: checkboxes for modules (items, locations, maintenance, templates, etc.) with "Select All" toggle
- Subscription usage meters: show current/max with label (e.g., "247 / 500 items")
- Trash screen: standard list with restore icon button per row, "Restore All" FAB

</specifics>

<deferred>
## Deferred Ideas

- Full paginated billing history (show last 5 only in MVP)
- Deep-link from subscription screen to platform-native subscription management (App Store / Play Store)
- Trash bulk-select delete (restore-only in MVP)

</deferred>
