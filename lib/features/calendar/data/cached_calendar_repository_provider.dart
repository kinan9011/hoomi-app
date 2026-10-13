import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../maintenance/data/cached_maintenance_repository_provider.dart';
import '../../subscription_tracker/data/subscription_tracker_repository.dart';
import '../../wardrobe/data/wardrobe_planning_repository.dart';
import 'calendar_repository.dart';

/// Production calendar repository: the maintenance half reads through the
/// Drift-backed maintenance cache (network-first, cache fallback offline);
/// subscriptions and wardrobe plans stay live and are skipped offline.
final cachedCalendarRepositoryProvider = Provider<CalendarRepository>((ref) {
  return CalendarRepository(
    ref.read(cachedMaintenanceRepositoryProvider),
    ref.read(subscriptionTrackerRepositoryProvider),
    ref.read(wardrobePlanningRepositoryProvider),
    isOnline: ref.read(calendarIsOnlineProvider),
  );
});
