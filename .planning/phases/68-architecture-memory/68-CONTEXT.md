# Phase 68: Architecture & Memory - Context

**Gathered:** 2026-06-13
**Status:** Ready for planning
**Mode:** Auto-generated (infrastructure phase — discuss skipped)

<domain>
## Phase Boundary

Eliminate cross-layer architectural violations and provider memory leaks:
- Create abstract EventBus interface in `lib/core/events/`
- Decouple `websocket_provider.dart` from all feature controllers (ARCH-01/ARCH-04)
- Add `.autoDispose` to all 20 family providers (ARCH-02)
- Verify `dioProvider` watches `serverConfigProvider` for URL changes (ARCH-03 — already satisfied)
- Replace `ProviderScope.containerOf` with captured `ref` in router redirects (ARCH-05)

</domain>

<decisions>
## Implementation Decisions

### Event Bus Pattern (ARCH-01/ARCH-04)
- Create `lib/core/events/event_bus.dart` with abstract `EventBus<T>` interface
- `wsEventStreamProvider` already IS the event bus (StreamProvider<WsEvent> in core — no feature imports)
- Remove `wsEventListenerProvider` from `websocket_provider.dart` (this is the provider with 10 feature imports)
- Move `appearance_notifier.dart` from `lib/features/settings/data/` → `lib/core/theme/appearance_notifier.dart`
  - It only imports core files already; move is clean
  - Fixes `app_theme.dart` and `hoomi_card.dart` which import it
- Move `lib/core/app.dart` → `lib/app.dart` (root level)
  - Removes payment/locale feature imports from lib/core/
  - Update `main.dart` import: `import 'core/app.dart'` → `import 'app.dart'`
- Each affected feature controller self-subscribes to `wsEventStreamProvider` via `ref.listen`
  - items_controller, dashboard_controller, taxonomy_controller, maintenance_controller
  - calendar_controller, notifications_controller, food_controller, recipe_list_controller
  - supplies_controller, shopping_lists_controller
- Remove `wsEventListenerProvider` watch from `adaptive_shell.dart`

### AutoDispose Family Providers (ARCH-02)
- 20 providers need `.autoDispose` added (mechanical: `StateNotifierProvider.family` → `StateNotifierProvider.autoDispose.family`)
- Files: shared_item_viewer_controller, maintenance_tab_controller, condition_history_tab_controller,
  item_form_controller, activity_tab_controller, lending_tab_controller, move_history_tab_controller,
  item_detail_controller, item_detail_sections (FutureProvider), template_detail_controller,
  tag_detail_controller, printing_spool_detail_controller, meal_plan_calendar_controller,
  recipe_detail_controller, subscription_tracker_detail_controller, shopping_detail_controller,
  supplies_detail_controller, location_detail_controller, floor_plan_controller, food_detail_controller

### RouterNotifier Pattern (ARCH-05)
- 5 `ProviderScope.containerOf(context, listen: false)` calls in route-level redirects (lines 306, 368, 418, 446, 473)
- All check `subscriptionStatusNotifierProvider` for premium tier access
- Fix: use captured `ref` from outer `Provider<GoRouter>((ref)` closure — `ref.read(subscriptionStatusNotifierProvider)` instead

### ARCH-03 Status
- Already satisfied: `dioProvider` already uses `ref.watch(currentBaseUrlProvider)` which derives from `serverConfigControllerProvider`
- Verify only — no code change needed

### Claude's Discretion
- Order of self-subscription: use `ref.listen(wsEventStreamProvider, ...)` at end of each controller's provider body
- For controllers with `autoDispose`, the listener auto-cancels on dispose — correct behavior
- For non-autoDispose list controllers, listener stays active → real-time invalidation preserved

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `wsEventStreamProvider` (StreamProvider.autoDispose<WsEvent>) — already the event bus, no changes needed
- `WsEvent` freezed union with all event types — use `.mapOrNull` for partial subscriptions
- `_RouterRefreshNotifier` pattern in `app_router.dart` — already a notifier pattern for auth
- `ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (prev, next) { next.whenData(...) })` — pattern for subscribing

### Established Patterns
- `StateNotifierProvider.family<Controller, State, String>` — adding `.autoDispose` makes it `StateNotifierProvider.autoDispose.family<Controller, State, String>`
- `Provider<GoRouter>((ref) {...})` outer closure captures `ref` — valid to use in nested callbacks
- `appearance_notifier.dart` imports: `server_config_provider.dart`, `env.dart`, `logging/logs.dart`, `theme/hoomi_colors.dart`, `theme/hoomi_spacing.dart` — all core, move is clean

### Integration Points
- `lib/core/routing/adaptive_shell.dart:57` — watches `wsEventListenerProvider` (remove this watch)
- `lib/main.dart` — imports `core/app.dart` (update to `app.dart`)
- `lib/features/settings/ui/` — imports appearance_notifier (update path after move)
- `lib/features/settings/data/` — locale_notifier stays in features (app.dart moves out of core)

</code_context>

<specifics>
## Specific Ideas

- For event bus interface: simple abstract class with `Stream<T> get events` is sufficient
- The wsEventListenerProvider is the ONLY file in websocket_provider.dart that imports features — wsEventStreamProvider has no feature imports
- After removing wsEventListenerProvider, websocket_provider.dart will only have wsEventStreamProvider — clean
- The 5 ProviderScope.containerOf replacements are identical: all read subscriptionStatusNotifierProvider

</specifics>

<deferred>
## Deferred Ideas

- Moving locale_notifier.dart to core (not needed since app.dart moves out of core)
- Moving payment providers to core (out of scope — payments stay in features)
- Refactoring dio_provider.dart auth imports (acceptable as auth plumbing)

</deferred>
