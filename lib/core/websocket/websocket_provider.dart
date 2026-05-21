import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/calendar/data/calendar_controller.dart';
import '../../features/food/data/food_controller.dart';
import '../../features/recipes/data/recipe_list_controller.dart';
import '../../features/shopping/data/shopping_lists_controller.dart';
import '../../features/supplies/data/supplies_controller.dart';
import '../../features/dashboard/data/dashboard_controller.dart';
import '../../features/items/data/items_controller.dart';
import '../../features/locations/data/taxonomy_controller.dart';
import '../../features/maintenance/data/maintenance_controller.dart';
import '../../features/notifications/controllers/notifications_controller.dart';
import 'websocket_event.dart';
import 'websocket_service.dart';

/// Exposes the [WebSocketService.events] stream as a Riverpod
/// [StreamProvider] so that other providers can react to incoming
/// real-time events.
final wsEventStreamProvider = StreamProvider.autoDispose<WsEvent>((ref) {
  final service = ref.watch(webSocketServiceProvider);
  return service.events;
});

/// Listens to [wsEventStreamProvider] and dispatches invalidations to
/// the correct downstream providers based on the event type.
///
/// **IMPORTANT:** This provider must be watched by the shell widget (or
/// another long-lived widget) to stay alive. If nothing watches it,
/// `autoDispose` will clean it up and events will stop being dispatched.
///
/// Event -> Provider mapping:
/// - Item events (created/updated/deleted) -> [itemsControllerProvider],
///   [dashboardControllerProvider]
/// - Location mutated -> [taxonomyControllerProvider]
/// - Tag mutated -> [taxonomyControllerProvider]
/// - Maintenance mutated -> [maintenanceControllerProvider],
///   [calendarControllerProvider]
/// - Notification received -> calls `fetchUnreadCount()` on
///   [notificationsControllerProvider]
/// - Food mutated -> [foodControllerProvider], [recipeListControllerProvider]
/// - Supplies mutated -> [suppliesControllerProvider]
/// - Recipe mutated -> [recipeListControllerProvider]
final wsEventListenerProvider = Provider.autoDispose<void>((ref) {
  ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (previous, next) {
    next.whenData((event) {
      event.map(
        itemCreated: (_) {
          ref.invalidate(itemsControllerProvider);
          ref.invalidate(dashboardControllerProvider);
        },
        itemUpdated: (_) {
          ref.invalidate(itemsControllerProvider);
          ref.invalidate(dashboardControllerProvider);
        },
        itemDeleted: (_) {
          ref.invalidate(itemsControllerProvider);
          ref.invalidate(dashboardControllerProvider);
        },
        locationMutated: (_) {
          ref.invalidate(taxonomyControllerProvider);
        },
        tagMutated: (_) {
          ref.invalidate(taxonomyControllerProvider);
        },
        maintenanceMutated: (_) {
          ref.invalidate(maintenanceControllerProvider);
          ref.invalidate(calendarControllerProvider);
        },
        notificationReceived: (_) {
          ref
              .read(notificationsControllerProvider.notifier)
              .fetchUnreadCount();
        },
        foodMutated: (_) {
          ref.invalidate(foodControllerProvider);
          ref.invalidate(recipeListControllerProvider);
        },
        suppliesMutated: (_) {
          ref.invalidate(suppliesControllerProvider);
        },
        shoppingMutated: (_) {
          ref.invalidate(shoppingListsControllerProvider);
        },
        recipeMutated: (_) {
          ref.invalidate(recipeListControllerProvider);
        },
      );
    });
  });
});
