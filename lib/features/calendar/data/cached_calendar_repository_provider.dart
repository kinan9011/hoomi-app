import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/offline/outbox_controller_provider.dart';
import '../../maintenance/data/cached_maintenance_repository_provider.dart';
import '../../maintenance/data/maintenance_repository.dart';
import '../../subscription_tracker/data/subscription_tracker_repository.dart';
import 'cached_calendar_repository.dart';
import 'calendar_repository.dart';
import 'recurrence_expander.dart';

/// Riverpod adapter for [OnlineStatusSnapshot]. Production code wires
/// this to the actual online status provider; tests can override it
/// with a `ProviderContainer` override returning a fake.
final calendarOnlineStatusProvider = Provider<OnlineStatusSnapshot>((ref) {
  // Default: assume online. Production wiring in `lib/main.dart` will
  // override this with a snapshot backed by `onlineStatusProvider`.
  return _DefaultOnlineStatus();
});

class _DefaultOnlineStatus implements OnlineStatusSnapshot {
  @override
  bool get isOnline => true;
}

final cachedCalendarRepositoryProvider = Provider<CachedCalendarRepository>(
  (ref) {
    final inner = CalendarRepository(
      MaintenanceRepository(ref.watch(dioProvider)),
      SubscriptionTrackerRepository(ref.watch(dioProvider)),
    );
    final maintenance = ref.read(cachedMaintenanceRepositoryProvider);
    // The subscription tracker is intentionally not cached; online-only.
    final subscriptionTracker = ref.read(subscriptionTrackerRepositoryProvider);
    final online = ref.read(calendarOnlineStatusProvider);

    return CachedCalendarRepository(
      inner: inner,
      maintenance: maintenance,
      subscriptionTracker: subscriptionTracker,
      activeGroupId: () => ref.read(outboxActiveGroupIdProvider),
      onlineStatus: online,
    );
  },
);
