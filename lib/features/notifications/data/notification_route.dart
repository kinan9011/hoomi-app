import '../../../core/routing/generated/manifest.dart';
import '../models/notification_models.dart';

/// Payload id key → detail route. First match wins.
// ponytail: backend payloads are per-module domain events with no shared
// link field; add keys here as modules start publishing them.
final _payloadRoutes = <String, String Function(String id)>{
  'item_id': (id) => Routes.itemsDetail_(id: id),
  'food_id': (id) => Routes.pantryFoodDetail_(id: id),
  'food_item_id': (id) => Routes.pantryFoodDetail_(id: id),
  'supply_id': (id) => Routes.pantrySuppliesDetail_(id: id),
  'supply_item_id': (id) => Routes.pantrySuppliesDetail_(id: id),
  'recipe_id': (id) => Routes.recipesDetail_(id: id),
  'shopping_list_id': (id) => Routes.shoppingListDetail_(id: id),
  'subscription_id': (id) => Routes.subscriptionTrackerDetail_(id: id),
  'spool_id': (id) => Routes.printingSpoolDetail_(id: id),
  'meter_id': (id) => Routes.meterDetail_(id: id),
  'wardrobe_item_id': (id) => Routes.wardrobeItemDetail_(id: id),
  'location_id': (id) => Routes.locationDetail_(id: id),
};

/// Topic prefix → module root, used when the payload carries no known id.
/// Checked in order, so a longer prefix must come before a shorter one that
/// it starts with.
const _topicRoots = <String, String>{
  'inventory': Routes.items_,
  'item': Routes.items_,
  'warranty': Routes.items_,
  'low_stock': Routes.items_, // core item low stock (backend route.go)
  'maintenance': Routes.maintenance_,
  'location': Routes.locations_,
  'pantry': Routes.pantryRoot_,
  'food': Routes.pantryRoot_,
  'supplies': Routes.pantrySupplies_,
  'supply': Routes.pantrySupplies_,
  'shopping': Routes.shoppingRoot_,
  'recipe': Routes.recipesRoot_,
  'subscription': Routes.subscriptionTrackerRoot_,
  // Before the bare 'printing' prefix: usage that needs the user's review.
  'printing.usage.review': Routes.printingAttention_,
  'printing': Routes.printingRoot_,
  'utilities': Routes.utilitiesRoot_,
  'utility': Routes.utilitiesRoot_,
  'meter': Routes.utilitiesRoot_,
  'expense': Routes.expensesRoot_,
  'wardrobe': Routes.wardrobeRoot_,
};

/// Where tapping [n] should navigate, or null when there is no target.
String? notificationRoute(AppNotification n) {
  for (final entry in _payloadRoutes.entries) {
    final value = n.payload[entry.key];
    if (value is String && value.isNotEmpty) return entry.value(value);
  }
  final topic = n.type ?? '';
  for (final entry in _topicRoots.entries) {
    if (topic.startsWith(entry.key)) return entry.value;
  }
  return null;
}
