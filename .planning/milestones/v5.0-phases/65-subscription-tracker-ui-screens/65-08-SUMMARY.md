---
plan: 65-08
phase: 65
status: complete
committed: true
---
# Plan 65-08 Summary

## Deliverables
- `lib/features/subscription_tracker/ui/widgets/subscription_tracker_widget.dart` — dashboard home card (ConsumerWidget, loading/error/data states, trend chip, next payment row)
- `lib/features/dashboard/ui/dashboard_screen.dart` — SubscriptionTrackerWidget integrated after 3D Printing section, wrapped in SubscriptionGuard(SubscriptionTier.premium)
- `lib/core/routing/app_router.dart` — `expenses` route wired to `SubscriptionTrackerExpensesScreen`, `:id` route wired to `SubscriptionTrackerDetailScreen`

## Key decisions
- D-05: `SubscriptionGuard(requiredTier: SubscriptionTier.premium)` wraps widget in dashboard
- `subscriptionTrackerUpcomingProvider` exists — watched for next payment; falls back to `stats.nextPayment` if upcoming list is empty
- `SubscriptionTrackerStats.lastMonthTotal` exists — trend chip rendered when lastMonthTotal > 0
- `HoomiSpacing.radiusSm` does not exist — used `radiusXs` (4dp) for trend chip border radius
- Currency label uses first `byCurrency` entry currency code, falls back to USD

## Deviations
- Used `stats.nextPayment` as fallback when upcoming list is empty (stats model has a `nextPayment` field directly)
- `HoomiSpacing.radiusSm` replaced with `HoomiSpacing.radiusXs` (correct constant name)

## Analyze result
0 errors, 0 warnings (production code)
