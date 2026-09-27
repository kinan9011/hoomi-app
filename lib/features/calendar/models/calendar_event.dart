import '../../items/models/item_models.dart';
import '../../subscription_tracker/models/subscription_tracker_models.dart';
import '../../wardrobe/models/wardrobe_planning_models.dart';

sealed class CalendarEvent {
  const CalendarEvent();
}

class CalendarEventMaintenance extends CalendarEvent {
  final MaintenanceEntrySummary entry;
  const CalendarEventMaintenance(this.entry);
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
