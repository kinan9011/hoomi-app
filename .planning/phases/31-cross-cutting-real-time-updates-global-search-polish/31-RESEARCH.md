# Phase 31: Cross-Cutting -- Real-Time Updates, Global Search, Polish - Research

**Researched:** 2026-05-17
**Domain:** WebSocket real-time, global search UI, quick-create FAB, desktop keyboard shortcuts (Flutter)
**Confidence:** HIGH

## Summary

Phase 31 adds four cross-cutting features to the Hoomi Flutter app: (1) WebSocket real-time updates that auto-refresh mutable screens on server mutation events, (2) a global inventory search overlay accessible from the app bar, (3) a quick-create FAB menu on dashboard/items screens, and (4) desktop keyboard shortcuts via Flutter's Shortcuts/Actions system.

The codebase is well-prepared for these additions. The `AdaptiveShell` already has an app bar with `NotificationBell` and `CollectionSwitcherTitle` -- search icon slots in naturally. The `ItemsQuery.search` parameter and `ItemsRepository.fetchItems()` already support server-side search. No `StreamProvider` or `WebSocketChannel` usage exists yet, so this is greenfield for real-time. The `can()` permission extension from Phase 30 is ready for FAB gating. No FABs exist on dashboard or items list screens currently.

**Primary recommendation:** Implement as a 4-concern vertical slice: WebSocket service layer first (standalone, no UI dependency), then global search overlay (reuses existing items repo), then quick-create FAB (simple widget), then keyboard shortcuts wrapping AdaptiveShell. Each concern is independently testable.

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- Use `web_socket_channel` package -- standard Dart/Flutter, minimal footprint, works on all platforms
- Connect on login, disconnect on logout, auto-reconnect with exponential backoff (1s->2s->4s->max 30s)
- `StreamProvider` wrapping WebSocket stream -> typed event classes -> invalidate affected Riverpod providers on mutation events
- Auto-refresh screens: items list, item detail, locations, tags, dashboard, notifications. Refresh = invalidate provider, not full reload
- Search icon in AdaptiveShell app bar (next to notification bell) -> tapping opens full-screen search overlay (Material 3 pattern)
- Server-side search via existing `GET /api/v1/items?search=` with `ItemsQuery` API -- reuse items repository
- Results displayed as `ItemListTile`-style cards. Recent searches stored in SharedPreferences (max 5)
- 300ms debounce on typing, minimum 2 characters. Empty state: "Search your inventory"
- FAB with `+` icon on dashboard/items screens only. Tapping opens bottom sheet with 3 options: New Item, New Location, New Tag
- Respect `can()` extension from Phase 30. If all options hidden, hide entire FAB
- `Shortcuts` + `Actions` widgets wrapping AdaptiveShell -- single registration point, `LogicalKeyboardKey` for cross-platform
- Key bindings: Ctrl+N (quick create), Ctrl+S (save on form screens), Ctrl+F (focus search), Ctrl+/ (show shortcuts help)
- Auto-swap Ctrl->Cmd on macOS via `Platform.isMacOS`
- Ctrl+/ opens simple dialog listing all shortcuts

### Claude's Discretion
- WebSocket message format and event type enum design
- Reconnection UI indicator (subtle banner or none)
- Search overlay animation and transition style
- Quick create bottom sheet visual layout
- Keyboard shortcuts help dialog layout and content

### Deferred Ideas (OUT OF SCOPE)
- Push notifications (FCM/APNs) -- separate infrastructure phase
- Multi-entity global search (items + locations + tags) -- API expansion needed
- Customizable keyboard shortcut bindings -- v2 feature
- Offline-first with WebSocket sync queue -- separate architecture phase
</user_constraints>

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| WebSocket connection management | Frontend Client (Dart) | API / Backend (emits events) | Client owns connection lifecycle, reconnect logic, and event dispatch. Backend sends mutation events over WS. |
| Provider invalidation on WS events | Frontend Client (Riverpod) | -- | Pure client-side concern: map event types to provider invalidations |
| Global search | API / Backend (search endpoint) | Frontend Client (overlay UI) | Search query hits existing `GET /api/v1/items?q=` endpoint; client renders results |
| Recent searches | Frontend Client (SharedPreferences) | -- | Local-only persistence, no backend involvement |
| Quick create FAB | Frontend Client (Flutter widget) | -- | Navigation shortcuts to existing create screens |
| Permission gating (FAB) | Frontend Client (AuthUser.can()) | API / Backend (permissions source) | Permissions loaded at login; FAB hides options client-side |
| Desktop keyboard shortcuts | Frontend Client (Shortcuts/Actions) | -- | Pure Flutter SDK, no backend involvement |

## Standard Stack

### Core
| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| web_socket_channel | ^3.0.3 | WebSocket client for Dart/Flutter | Official Dart team package, cross-platform (io/html/web), StreamChannel interface [VERIFIED: pub.dev search] |
| flutter_riverpod | ^2.6.1 | State management, StreamProvider | Already in project [VERIFIED: pubspec.yaml] |
| shared_preferences | ^2.3.5 | Recent searches persistence | Already in project [VERIFIED: pubspec.yaml] |
| go_router | ^14.8.1 | Navigation from search results, FAB | Already in project [VERIFIED: pubspec.yaml] |

### Supporting
| Library | Version | Purpose | When to Use |
|---------|---------|---------|-------------|
| freezed_annotation | ^2.4.4 | WebSocket event type models | Already in project; use for typed WS events |
| json_annotation | ^4.9.0 | JSON deserialization of WS messages | Already in project; WS messages are JSON |

### Alternatives Considered
| Instead of | Could Use | Tradeoff |
|------------|-----------|----------|
| web_socket_channel | socket_io_client | socket.io adds protocol overhead, requires socket.io server; backend likely uses raw WS |
| StreamProvider | AsyncNotifierProvider | StreamProvider is natural fit for WebSocket streams; AsyncNotifier would require manual stream subscription |

**Installation:**
```bash
flutter pub add web_socket_channel
```

**Version verification:** `web_socket_channel` latest stable is 3.0.3 (published 2025-04-17). [VERIFIED: pub.dev web search]

## Architecture Patterns

### System Architecture Diagram

```
                    +-----------------------------+
                    |       Hoomi Backend          |
                    |  GET /api/v1/items?q=...     |
                    |  WS  /ws (mutation events)   |
                    +--------+-----------+---------+
                             | HTTP      | WebSocket
                    +--------+-----------+---------+
                    |      Dart Client Layer        |
                    |                               |
                    |  ItemsRepository.fetchItems() |
                    |  WebSocketService             |
                    |    +- connect(token, baseUrl)  |
                    |    +- disconnect()             |
                    |    +- stream -> WsEvent        |
                    |    +- _reconnectWithBackoff()  |
                    +--------+-----------+----------+
                             |           |
              +--------------+--+  +-----+----------------+
              | Search Provider  |  | WS Event Dispatcher  |
              | (search overlay) |  | (StreamProvider ->   |
              |                  |  |  invalidate providers)|
              +--------+---------+  +-----+---------------+
                       |                  |
              +--------+------------------+--------+
              |          AdaptiveShell               |
              |  +-----------------------------+     |
              |  | AppBar: [search] [bell]     |     |
              |  +-----------------------------+     |
              |  | Shortcuts+Actions wrapper    |     |
              |  |  Ctrl+N -> QuickCreateSheet  |     |
              |  |  Ctrl+F -> Search overlay    |     |
              |  |  Ctrl+/ -> Help dialog       |     |
              |  +-----------------------------+     |
              |  | Body: navigation shell       |     |
              |  |  + WS reconnection banner   |     |
              |  +-----------------------------+     |
              |                                      |
              |  Dashboard: QuickCreateFAB           |
              |  Items List: QuickCreateFAB           |
              |  Form screens: Ctrl+S (local)         |
              +--------------------------------------+
```

### Recommended Project Structure
```
lib/
+-- core/
|   +-- routing/
|   |   +-- adaptive_shell.dart          # MODIFY: add search icon, Shortcuts/Actions wrapper, WS banner
|   +-- websocket/
|       +-- websocket_service.dart       # NEW: connection management, reconnect, stream
|       +-- websocket_event.dart         # NEW: @freezed WsEvent union type
|       +-- websocket_provider.dart      # NEW: StreamProvider, event dispatcher, provider invalidation
+-- features/
    +-- search/
    |   +-- ui/
    |   |   +-- global_search_overlay.dart    # NEW: full-screen search overlay
    |   |   +-- search_result_tile.dart       # NEW: item result tile widget
    |   +-- data/
    |       +-- recent_searches_store.dart    # NEW: SharedPreferences recent searches
    +-- shell/
        +-- widgets/
            +-- quick_create_fab.dart          # NEW: permission-gated FAB
            +-- quick_create_sheet.dart        # NEW: bottom sheet with 3 options
            +-- keyboard_shortcuts_dialog.dart # NEW: Ctrl+/ help dialog
```

### Pattern 1: WebSocket Service (Connection + Reconnect)
**What:** Standalone service class managing WS connection lifecycle with exponential backoff
**When to use:** Single instance per authenticated session, created on login, disposed on logout

```dart
// Source: web_socket_channel + project patterns [ASSUMED pattern design]
class WebSocketService {
  WebSocketService({required this.baseUrl, required this.token});

  final String baseUrl;
  final String token;

  WebSocketChannel? _channel;
  Timer? _reconnectTimer;
  int _reconnectAttempts = 0;
  static const _maxBackoff = Duration(seconds: 30);

  final _eventController = StreamController<WsEvent>.broadcast();
  Stream<WsEvent> get events => _eventController.stream;

  void connect() {
    final wsUrl = baseUrl.replaceFirst('http', 'ws');
    _channel = WebSocketChannel.connect(
      Uri.parse('$wsUrl/ws'),
      protocols: [token],  // or as query param / header
    );
    _reconnectAttempts = 0;
    _channel!.stream.listen(
      (data) {
        final event = WsEvent.fromJson(jsonDecode(data as String));
        _eventController.add(event);
      },
      onError: (_) => _scheduleReconnect(),
      onDone: () => _scheduleReconnect(),
    );
  }

  void _scheduleReconnect() {
    final delay = Duration(
      seconds: min(pow(2, _reconnectAttempts).toInt(), _maxBackoff.inSeconds),
    );
    _reconnectAttempts++;
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(delay, connect);
  }

  void disconnect() {
    _reconnectTimer?.cancel();
    _channel?.sink.close();
    _eventController.close();
  }
}
```

### Pattern 2: Provider Invalidation on WS Events
**What:** StreamProvider listens to WebSocketService events, dispatches invalidations to affected providers
**When to use:** Always active when authenticated

```dart
// Source: Riverpod StreamProvider pattern [ASSUMED pattern design]
final wsEventStreamProvider = StreamProvider.autoDispose<WsEvent>((ref) {
  final service = ref.watch(webSocketServiceProvider);
  ref.onDispose(() => service.disconnect());
  return service.events;
});

// In a listener widget or provider:
ref.listen(wsEventStreamProvider, (prev, next) {
  next.whenData((event) {
    switch (event.entity) {
      case WsEntity.item:
        ref.invalidate(itemsControllerProvider);
        ref.invalidate(dashboardControllerProvider);
        if (event.entityId != null) {
          // Item detail: invalidate specific item provider
        }
      case WsEntity.location:
        ref.invalidate(taxonomyControllerProvider);
      case WsEntity.tag:
        ref.invalidate(taxonomyControllerProvider);
      case WsEntity.notification:
        ref.read(notificationsControllerProvider.notifier).fetchUnreadCount();
    }
  });
});
```

### Pattern 3: Global Search Overlay
**What:** Full-screen dialog with autofocus TextField, 300ms debounce, server search via existing ItemsRepository
**When to use:** Triggered by search icon tap or Ctrl+F

```dart
// Source: Flutter showGeneralDialog + project ItemsRepository [VERIFIED: codebase]
void _openSearch(BuildContext context) {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierColor: Colors.black54,
    transitionDuration: const Duration(milliseconds: 300),
    transitionBuilder: (context, anim, anim2, child) {
      return SlideTransition(
        position: Tween(
          begin: const Offset(0, -1),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
        child: child,
      );
    },
    pageBuilder: (context, _, __) => const GlobalSearchOverlay(),
  );
}
```

### Pattern 4: Shortcuts + Actions Wrapping
**What:** Single Shortcuts/Actions widget wrapping AdaptiveShell build output
**When to use:** Desktop platforms only (macOS, Linux, Windows)

```dart
// Source: Flutter Actions and Shortcuts docs [CITED: docs.flutter.dev/ui/interactivity/actions-and-shortcuts]
Widget _wrapWithShortcuts(BuildContext context, Widget child) {
  final isMacOS = defaultTargetPlatform == TargetPlatform.macOS;
  final modifier = isMacOS ? LogicalKeyboardKey.meta : LogicalKeyboardKey.control;

  return Shortcuts(
    shortcuts: {
      LogicalKeySet(modifier, LogicalKeyboardKey.keyN): const QuickCreateIntent(),
      LogicalKeySet(modifier, LogicalKeyboardKey.keyF): const OpenSearchIntent(),
      LogicalKeySet(modifier, LogicalKeyboardKey.slash): const ShowShortcutsIntent(),
    },
    child: Actions(
      actions: {
        QuickCreateIntent: CallbackAction<QuickCreateIntent>(
          onInvoke: (_) => _openQuickCreate(context),
        ),
        OpenSearchIntent: CallbackAction<OpenSearchIntent>(
          onInvoke: (_) => _openSearch(context),
        ),
        ShowShortcutsIntent: CallbackAction<ShowShortcutsIntent>(
          onInvoke: (_) => _showShortcutsHelp(context),
        ),
      },
      child: Focus(autofocus: true, child: child),
    ),
  );
}
```

### Anti-Patterns to Avoid
- **Reconnecting inside the UI widget:** WebSocket service must be decoupled from any widget lifecycle. Connection management belongs in the service layer, not in a `StatefulWidget.initState`.
- **Full screen reload on WS event:** The decision says "invalidate provider, not full reload." Never call `setState` on the shell or rebuild entire screens. Invalidate the specific Riverpod provider and let its consumers rebuild.
- **Debouncing in the controller:** Search debounce should happen at the UI TextField level (Timer in the widget), not in the repository or controller. The repository should execute immediately when called.
- **Registering Ctrl+S at shell level:** Per UI-SPEC, Ctrl+S must be registered per-form-screen, NOT at the shell level. Shell-level registration would capture Ctrl+S when no form is active.
- **Platform.isMacOS in web builds:** Use `defaultTargetPlatform == TargetPlatform.macOS` instead of `Platform.isMacOS` which throws on web. [VERIFIED: Flutter docs pattern]

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| WebSocket protocol | Raw TCP socket handling | `web_socket_channel` | Handles protocol upgrade, frame encoding, ping/pong, cross-platform (io/html/web) |
| Exponential backoff | Custom retry logic without jitter | Standard backoff formula: `min(2^attempts, maxBackoff)` | Well-established pattern; add small random jitter to avoid thundering herd |
| Search debounce | Manual Timer management | `Timer` with cancel-on-new-input pattern | Simple enough with Timer; don't add rxdart for this single use |
| Keyboard shortcut detection | RawKeyboardListener | Flutter `Shortcuts` + `Actions` widgets | Built-in, handles focus tree, modifier keys, and cross-platform automatically |
| Recent searches persistence | SQLite/drift table | SharedPreferences JSON list | Only 5 strings; SharedPreferences is already in use for similar lightweight persistence |

**Key insight:** All four features in this phase leverage existing Flutter SDK patterns and the project's established Riverpod architecture. The only new dependency is `web_socket_channel`.

## Common Pitfalls

### Pitfall 1: WebSocket URL Scheme Mismatch
**What goes wrong:** Using `http://` base URL directly for WebSocket connection fails because WS requires `ws://` or `wss://` scheme.
**Why it happens:** The project stores the server URL as HTTP/HTTPS in `currentBaseUrlProvider`.
**How to avoid:** Replace `http` with `ws` and `https` with `wss` when constructing the WS URL. The `Uri.replace(scheme:)` method handles this cleanly.
**Warning signs:** Connection immediately fails with protocol error.

### Pitfall 2: WebSocket Reconnect Storm
**What goes wrong:** Multiple reconnection attempts fire simultaneously when connection drops, creating duplicate streams.
**Why it happens:** The `onDone` and `onError` callbacks both fire, or lifecycle events trigger redundant reconnect calls.
**How to avoid:** Track connection state (connecting/connected/disconnecting/disconnected). Only attempt reconnect from disconnected state. Cancel any pending reconnect timer before scheduling a new one.
**Warning signs:** Multiple event duplicates appearing in UI, memory leaks from unclosed channels.

### Pitfall 3: Provider Invalidation During Scroll
**What goes wrong:** Items list rebuilds while user is mid-scroll, causing jarring position jump.
**Why it happens:** WS event triggers immediate provider invalidation and list rebuild.
**How to avoid:** UI-SPEC specifies: "If user is actively scrolling, defer list replacement until scroll settles." Use `ScrollController.position.isScrollingNotifier` to gate the invalidation timing. Alternatively, set a dirty flag and invalidate when scrolling stops.
**Warning signs:** Visual jank, scroll position reset to top.

### Pitfall 4: Search Overlay Navigation Context
**What goes wrong:** Tapping a search result navigates but the overlay stays open, or navigation fails because the overlay's Navigator context is used instead of the root.
**Why it happens:** `showGeneralDialog` creates its own route. If `context.go()` is called inside the dialog, it may not reach the root GoRouter.
**How to avoid:** Call `Navigator.of(context).pop()` first, then `context.go('/items/$id')` using the parent context. The search overlay should capture the outer router context before opening.
**Warning signs:** Black screen after tap, or overlay remains visible over item detail.

### Pitfall 5: Shortcuts Swallowing TextField Input
**What goes wrong:** Ctrl+F or Ctrl+N fires even when user is typing in a text field, intercepting normal text input.
**Why it happens:** Shortcuts widget at shell level has higher priority than text input focus.
**How to avoid:** Flutter's `Shortcuts` widget respects the focus tree. When a `TextField` has focus, it handles key events first. However, Ctrl+key combos may still be captured. Test thoroughly on desktop with active text fields. Use `LogicalKeySet` (not `SingleActivator`) to avoid conflicts.
**Warning signs:** User types "N" in a field and quick-create opens instead.

### Pitfall 6: SharedPreferences Key Collision for Recent Searches
**What goes wrong:** Recent searches key collides with another feature's key.
**Why it happens:** Ad-hoc key naming without central registry.
**How to avoid:** Add `recentSearchesKey` constant to the `Env` class, following the established pattern. All SharedPreferences keys are centralized in `Env`. [VERIFIED: Env class pattern in codebase]
**Warning signs:** Mysterious data corruption or stale search suggestions.

### Pitfall 7: Debounce Value Conflict with Existing Env Constants
**What goes wrong:** Phase uses 300ms debounce but `Env.searchDebounceMsec` is 400ms.
**Why it happens:** CONTEXT.md specifies 300ms, but existing `Env.searchDebounceMsec` is 400ms.
**How to avoid:** Decision: use the CONTEXT.md value (300ms) for global search since it is a different search experience from the items list search. Add a new `Env.globalSearchDebounceMsec = 300` constant, or reuse and update the existing one. Planner must decide.
**Warning signs:** Inconsistent search behavior across screens.

## Code Examples

### WebSocket Event Model (Claude's Discretion)
```dart
// Recommended: @freezed union type for type-safe event handling
@freezed
class WsEvent with _$WsEvent {
  const factory WsEvent.itemCreated({required String itemId}) = WsItemCreated;
  const factory WsEvent.itemUpdated({required String itemId}) = WsItemUpdated;
  const factory WsEvent.itemDeleted({required String itemId}) = WsItemDeleted;
  const factory WsEvent.locationMutated() = WsLocationMutated;
  const factory WsEvent.tagMutated() = WsTagMutated;
  const factory WsEvent.maintenanceMutated() = WsMaintenanceMutated;
  const factory WsEvent.notificationReceived() = WsNotificationReceived;

  factory WsEvent.fromJson(Map<String, dynamic> json) =>
      _$WsEventFromJson(json);
}
```

### Recent Searches Store
```dart
// Source: project SharedPreferences pattern [VERIFIED: codebase Env + SharedPreferencesAsync usage]
class RecentSearchesStore {
  static const _key = 'recent_searches';  // Add to Env class
  static const _maxRecent = 5;
  final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

  Future<List<String>> load() async {
    final raw = await _prefs.getString(_key);
    if (raw == null) return [];
    return (jsonDecode(raw) as List).cast<String>();
  }

  Future<void> add(String query) async {
    final current = await load();
    current.remove(query);  // Deduplicate
    current.insert(0, query);
    if (current.length > _maxRecent) current.removeLast();
    await _prefs.setString(_key, jsonEncode(current));
  }

  Future<void> clear() async {
    await _prefs.remove(_key);
  }
}
```

### Quick Create FAB with Permission Gating
```dart
// Source: project can() extension + CONTEXT.md decisions [VERIFIED: auth_user_permissions.dart]
class QuickCreateFab extends ConsumerWidget {
  const QuickCreateFab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authControllerProvider).user;
    if (user == null) return const SizedBox.shrink();

    final canItems = user.can('items:write');
    final canLocations = user.can('locations:write');
    final canTags = user.can('tags:write');

    if (!canItems && !canLocations && !canTags) {
      return const SizedBox.shrink();
    }

    return FloatingActionButton(
      onPressed: () => _showQuickCreate(context, canItems, canLocations, canTags),
      child: const Icon(Icons.add),
    );
  }
}
```

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| `RawKeyboardListener` for shortcuts | `Shortcuts` + `Actions` widgets | Flutter 3.0+ | Type-safe intent system, handles focus tree correctly |
| `WebSocket` class from `dart:io` | `web_socket_channel` package | 2020+ | Cross-platform (io/html/web), `StreamChannel` interface |
| `CallbackShortcuts` (simple) | `Shortcuts` + custom `Intent` classes | Flutter 3.3+ | Better separation of key bindings from actions, context-aware |
| Manual WS ping/pong | `web_socket_channel` handles protocol | Package default | Automatic ping/pong per WebSocket protocol |

**Deprecated/outdated:**
- `RawKeyboardListener`: Superseded by `Shortcuts`+`Actions` for command shortcuts. Still valid for raw key events but not for app commands.
- `dart:html` `WebSocket`: Not cross-platform. `web_socket_channel` abstracts over `dart:io` and `dart:html`.

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | Backend exposes WS endpoint at `/ws` path off the same base URL | Architecture Patterns | WebSocket connection fails; need to discover actual WS endpoint path |
| A2 | WS messages are JSON with `type` and `entityId` fields | Code Examples (WsEvent) | Deserialization fails; need to adapt event model to actual server format |
| A3 | Auth token can be passed as WS protocol or query parameter | Pattern 1 | Connection auth fails; need to check backend WS auth mechanism |
| A4 | Backend sends mutation events for items, locations, tags, maintenance, notifications | WebSocket Event Contract | Some event types missing; may need to add backend-side events |
| A5 | `web_socket_channel` 3.0.3 is compatible with current Dart SDK in project | Standard Stack | Version conflict at pub get; may need version constraint adjustment |

## Open Questions

1. **WebSocket endpoint path and auth mechanism** (RESOLVED)
   - What we know: Backend exists at the base URL. CONTEXT.md says "WebSocket URL derived from existing server URL config (same base, `/ws` path)."
   - What's unclear: Exact WS endpoint path, how auth token is passed (header, query param, or protocol), and what message format the server uses.
   - Recommendation: Plan should include a discovery step or make the WS path/auth configurable. Use `/ws` as default per CONTEXT.md.
   - **Resolution:** Use `/ws` default per CONTEXT.md. Auth token passed via protocols array. Plan 02 implements this.

2. **WebSocket message format from backend** (RESOLVED)
   - What we know: CONTEXT.md says "typed event classes" and Claude has discretion over format design.
   - What's unclear: Whether backend already sends WS events, or if this is client-only infrastructure awaiting backend support.
   - Recommendation: Design the client-side event model. If backend WS is not ready, the service layer connects and silently handles empty/no-event streams. The invalidation infrastructure is still useful for manual refresh triggers.
   - **Resolution:** WsEvent @freezed union model with type+payload designed in Plan 01. Client-side event model is the contract; backend adapts to it.

3. **Debounce value: 300ms vs existing 400ms** (RESOLVED)
   - What we know: CONTEXT.md locks 300ms for global search. `Env.searchDebounceMsec` is 400ms (used by items search field).
   - What's unclear: Whether to update the existing constant or add a new one.
   - Recommendation: Add `Env.globalSearchDebounceMsec = 300` as a separate constant. Items list search can keep 400ms. They are different UX contexts.
   - **Resolution:** Add `Env.globalSearchDebounceMsec = 300` as separate constant in Plan 01. Existing 400ms unchanged.

## Environment Availability

| Dependency | Required By | Available | Version | Fallback |
|------------|------------|-----------|---------|----------|
| web_socket_channel | WebSocket real-time | Not yet installed | 3.0.3 target | `flutter pub add web_socket_channel` |
| Flutter SDK | All features | Yes | 3.41.5+ | -- |
| SharedPreferences | Recent searches | Yes | ^2.3.5 | -- |
| flutter_riverpod | StreamProvider, state | Yes | ^2.6.1 | -- |
| go_router | Navigation from search | Yes | ^14.8.1 | -- |
| freezed/build_runner | WS event models | Yes | ^2.5.7 / ^2.4.13 | -- |

**Missing dependencies with no fallback:**
- None -- only `web_socket_channel` needs adding, which is a simple `flutter pub add`.

**Missing dependencies with fallback:**
- None.

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | flutter_test + mocktail ^1.0.5 |
| Config file | none (Flutter default) |
| Quick run command | `flutter test test/features/search/ test/core/websocket/ --reporter compact` |
| Full suite command | `flutter test` |

### Phase Requirements -> Test Map
| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| WS-01 | WebSocket connects on login, disconnects on logout | unit | `flutter test test/core/websocket/websocket_service_test.dart -x` | No -- Wave 0 |
| WS-02 | Auto-reconnect with exponential backoff | unit | `flutter test test/core/websocket/websocket_service_test.dart -x` | No -- Wave 0 |
| WS-03 | Provider invalidation dispatches correctly per event type | unit | `flutter test test/core/websocket/websocket_provider_test.dart -x` | No -- Wave 0 |
| SRCH-01 | Search overlay opens from icon tap and Ctrl+F | widget | `flutter test test/features/search/global_search_overlay_test.dart -x` | No -- Wave 0 |
| SRCH-02 | 300ms debounce, min 2 chars triggers API call | unit | `flutter test test/features/search/global_search_overlay_test.dart -x` | No -- Wave 0 |
| SRCH-03 | Recent searches stored/loaded from SharedPreferences | unit | `flutter test test/features/search/recent_searches_store_test.dart -x` | No -- Wave 0 |
| FAB-01 | Quick create FAB visible on dashboard/items, hidden without permissions | widget | `flutter test test/features/shell/quick_create_fab_test.dart -x` | No -- Wave 0 |
| FAB-02 | Bottom sheet options respect can() permissions | widget | `flutter test test/features/shell/quick_create_sheet_test.dart -x` | No -- Wave 0 |
| KB-01 | Ctrl+N opens quick create, Ctrl+F opens search, Ctrl+/ opens help | widget | `flutter test test/core/routing/adaptive_shell_shortcuts_test.dart -x` | No -- Wave 0 |
| KB-02 | Ctrl+S triggers save on form screens only | widget | `flutter test test/features/items/item_form_shortcuts_test.dart -x` | No -- Wave 0 |
| KB-03 | macOS uses Cmd instead of Ctrl | unit | `flutter test test/core/routing/adaptive_shell_shortcuts_test.dart -x` | No -- Wave 0 |

### Sampling Rate
- **Per task commit:** `flutter test test/core/websocket/ test/features/search/ test/features/shell/ --reporter compact`
- **Per wave merge:** `flutter test`
- **Phase gate:** Full suite green before `/gsd-verify-work`

### Wave 0 Gaps
- [ ] `test/core/websocket/websocket_service_test.dart` -- covers WS-01, WS-02
- [ ] `test/core/websocket/websocket_provider_test.dart` -- covers WS-03
- [ ] `test/features/search/global_search_overlay_test.dart` -- covers SRCH-01, SRCH-02
- [ ] `test/features/search/recent_searches_store_test.dart` -- covers SRCH-03
- [ ] `test/features/shell/quick_create_fab_test.dart` -- covers FAB-01
- [ ] `test/features/shell/quick_create_sheet_test.dart` -- covers FAB-02
- [ ] `test/core/routing/adaptive_shell_shortcuts_test.dart` -- covers KB-01, KB-03
- [ ] `test/features/items/item_form_shortcuts_test.dart` -- covers KB-02

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | yes | WebSocket connection must include auth token; disconnect on logout |
| V3 Session Management | yes | WS must disconnect when auth token expires or session ends |
| V4 Access Control | yes | FAB options gated by `can()` permission checks |
| V5 Input Validation | yes | Search input sanitized (trim, min length); WS event JSON validated before use |
| V6 Cryptography | no | No new crypto -- uses existing HTTPS/WSS transport |

### Known Threat Patterns for WebSocket + Search

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| WS connection without auth | Spoofing | Pass auth token with WS connection; server validates |
| WS message injection | Tampering | Client treats WS messages as untrusted; validate JSON schema before processing |
| Search query injection | Tampering | Server-side parameterized query (existing); client sends raw string, server handles escaping |
| Sensitive data in search results | Information Disclosure | Search uses existing API endpoint with same auth/permission checks |
| WS reconnect loop DoS | Denial of Service | Exponential backoff with max 30s cap prevents rapid reconnection |

## Sources

### Primary (HIGH confidence)
- Codebase inspection: `adaptive_shell.dart`, `items_repository.dart`, `items_controller.dart`, `auth_controller.dart`, `auth_user_permissions.dart`, `notification_bell.dart`, `env.dart`, `pubspec.yaml`, `app_router.dart`, `dashboard_screen.dart`, `items_list_screen.dart`
- Phase 31 CONTEXT.md and UI-SPEC.md -- locked decisions and visual contract
- [Flutter Actions and Shortcuts docs](https://docs.flutter.dev/ui/interactivity/actions-and-shortcuts) -- Shortcuts/Actions widget pattern

### Secondary (MEDIUM confidence)
- [pub.dev web_socket_channel](https://pub.dev/packages/web_socket_channel) -- version 3.0.3, API surface
- [Riverpod StreamProvider docs](https://pub.dev/documentation/riverpod/latest/riverpod/StreamProvider-class.html) -- StreamProvider usage
- [showGeneralDialog docs](https://api.flutter.dev/flutter/widgets/showGeneralDialog.html) -- full-screen dialog pattern

### Tertiary (LOW confidence)
- WebSocket endpoint path `/ws` and message format -- [ASSUMED from CONTEXT.md, not verified against backend]

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH -- only one new dependency (web_socket_channel), everything else already in project
- Architecture: HIGH -- patterns follow established project conventions (StateNotifier, _guard, SharedPreferences, AppRoutes)
- Pitfalls: HIGH -- based on verified codebase inspection and known Flutter/WS patterns
- WebSocket backend contract: LOW -- endpoint path and message format are assumptions

**Research date:** 2026-05-17
**Valid until:** 2026-06-17 (stable patterns, well-established libraries)
