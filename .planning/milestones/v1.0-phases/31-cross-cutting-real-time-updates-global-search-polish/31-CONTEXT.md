# Phase 31: Cross-Cutting — Real-Time Updates, Global Search, Polish - Context

**Gathered:** 2026-05-17
**Status:** Ready for planning

<domain>
## Phase Boundary

Add WebSocket live updates for auto-refreshing mutable-data screens, a global inventory search accessible from the app bar, a quick-create FAB menu for rapid item/location/tag creation, and desktop keyboard shortcuts for power users. Final cross-cutting polish phase completing the v1.0 milestone.

</domain>

<decisions>
## Implementation Decisions

### WebSocket Real-Time Architecture
- Use `web_socket_channel` package — standard Dart/Flutter, minimal footprint, works on all platforms
- Connect on login, disconnect on logout, auto-reconnect with exponential backoff (1s→2s→4s→max 30s)
- `StreamProvider` wrapping WebSocket stream → typed event classes → invalidate affected Riverpod providers on mutation events
- Auto-refresh screens showing mutable data: items list, item detail, locations, tags, dashboard, notifications. Refresh = invalidate provider, not full reload

### Global Search UX
- Search icon in AdaptiveShell app bar (next to notification bell) → tapping opens full-screen search overlay (Material 3 pattern)
- Server-side search via existing `GET /api/v1/items?search=` with `ItemsQuery` API — reuse items repository
- Results displayed as `ItemListTile`-style cards in overlay, tap navigates to item detail. Recent searches stored in SharedPreferences (max 5) shown when query is empty
- 300ms debounce on typing, minimum 2 characters. Empty state: "Search your inventory" with search icon. No results: "No items found"

### Quick Create Menu
- FAB with `+` icon on dashboard/items screens only — tapping opens bottom sheet menu with create options. No FAB on screens that already have their own FAB
- 3 options: "New Item", "New Location", "New Tag" — each navigates to respective create/edit screen
- Respect `can()` extension from Phase 30 — hide options user lacks permission for. If all hidden, hide entire FAB
- Same FAB on desktop — Ctrl+N also opens the quick create menu

### Desktop Keyboard Shortcuts
- `Shortcuts` + `Actions` widgets wrapping AdaptiveShell — single registration point, `LogicalKeyboardKey` for cross-platform
- Key bindings: Ctrl+N (quick create menu), Ctrl+S (save on form screens), Ctrl+F (focus search), Ctrl+/ (show shortcuts help dialog)
- Auto-swap Ctrl→Cmd on macOS via `Platform.isMacOS` check in shortcut definitions
- Ctrl+/ opens simple dialog listing all shortcuts. Tooltip hints on hovering buttons that have shortcuts

### Claude's Discretion
- WebSocket message format and event type enum design
- Reconnection UI indicator (subtle banner or none)
- Search overlay animation and transition style
- Quick create bottom sheet visual layout
- Keyboard shortcuts help dialog layout and content

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `AdaptiveShell` at `lib/core/routing/adaptive_shell.dart` — already has notification bell + collection switcher from Phase 30
- `ItemsSearchField` widget at `lib/features/items/ui/widgets/items_search_field.dart` — search field patterns
- `ItemsQuery.search` in `item_models.dart` — existing server-side search parameter
- `ItemsRepository.fetchItems(ItemsQuery)` — existing search API integration
- `NotificationBell` + `CollectionSwitcher` widgets in `lib/features/shell/widgets/`
- `can()`/`canAny()` permission extensions on `AuthUser` from Phase 30
- `SharedPreferences` already used for persistent state
- FAB pattern used across many screens (templates, admin, settings)

### Established Patterns
- `StateNotifier<T>` controllers with `copyWith` state classes
- `StreamProvider` not yet used — new pattern for WebSocket, but standard Riverpod
- freezed + json_serializable for all models
- GoRouter under StatefulShellRoute branches
- EN + AR ARB localization for all user-facing strings
- `_guard()` pattern in all repositories

### Integration Points
- `AdaptiveShell` app bar: add search icon, wrap with `Shortcuts`+`Actions`
- `app_router.dart`: add `/search` overlay route (or use Navigator push)
- `pubspec.yaml`: add `web_socket_channel` dependency
- `Dio` client: reuse auth token for WebSocket connection header
- Dashboard and items list screens: add quick-create FAB
- Form screens (item edit, location edit): register Ctrl+S save shortcut

</code_context>

<specifics>
## Specific Ideas

- WebSocket URL derived from existing server URL config (same base, `/ws` path)
- Search overlay should feel snappy — preload recent searches, start searching on 2nd character
- Quick create FAB should not conflict with screen-specific FABs (only show on dashboard/items list)
- Keyboard shortcuts are desktop-only — no mobile equivalent needed (already touch-optimized)

</specifics>

<deferred>
## Deferred Ideas

- Push notifications (FCM/APNs) — separate infrastructure phase
- Multi-entity global search (items + locations + tags) — API expansion needed
- Customizable keyboard shortcut bindings — v2 feature
- Offline-first with WebSocket sync queue — separate architecture phase

</deferred>
