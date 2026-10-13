import '../../items/models/item_models.dart';
import '../../subscription_tracker/models/subscription_tracker_models.dart';
import '../../wardrobe/models/wardrobe_planning_models.dart';

sealed class CalendarEvent {
  const CalendarEvent();
}

class CalendarEventMaintenance extends CalendarEvent {
  final MaintenanceEntrySummary entry;

  /// The day this occurrence falls on. A recurring entry shows up on several
  /// days, so this can differ from the entry's own scheduled date. Null means
  /// the entry's own date.
  final DateTime? date;

  const CalendarEventMaintenance(this.entry, [this.date]);
}

class CalendarEventSubscription extends CalendarEvent {
  final TrackedSubscriptionOut subscription;
  const CalendarEventSubscription(this.subscription);
}

class CalendarEventWardrobePlan extends CalendarEvent {
  final WardrobePlanEntry plan;
  final DateTime date;
  const CalendarEventWardrobePlan(this.plan, this.date);
}
