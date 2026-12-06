import '../../../_shared/module_definitions.dart';
import '../../data/notification_route.dart';
import '../../models/notification_models.dart';

/// The module that owns [route]: the one whose `rootRoute` is the longest
/// path prefix of it (`/pantry/food/f1` -> Pantry food). A bare parent such as
/// `/pantry` (the pantry root, which no module uses as its own root) goes to
/// the first module whose root lives below it.
///
/// This is the only module lookup: it hangs off `notificationRoute`, so the
/// module the tap gate checks always matches the screen that would open.
HoomiModule? moduleForRoute(String route) {
  bool under(String root) => route == root || route.startsWith('$root/');
  HoomiModule? best;
  for (final m in HoomiModule.values) {
    final root = m.rootRoute;
    if (under(root) && (best == null || root.length > best.rootRoute.length)) {
      best = m;
    }
  }
  if (best != null) return best;
  for (final m in HoomiModule.values) {
    if (m.rootRoute.startsWith('$route/')) return m;
  }
  return null;
}

/// The module [n] belongs to (null when it resolves to no route).
HoomiModule? notificationModule(AppNotification n) {
  final route = notificationRoute(n);
  return route == null ? null : moduleForRoute(route);
}

/// The module an event [topic] belongs to, for grouping preferences.
HoomiModule? moduleForTopic(String topic) => notificationModule(
  AppNotification(id: '', title: '', createdAt: DateTime(0), type: topic),
);
