// "Upcoming" strip (Wave 3): the next 7 days across every enabled module
// that has due dates. Each source is independent — one failing (a premium
// 402, a flaky endpoint) must not blank the others, so every fetch is
// wrapped and logged rather than left to propagate.

import 'package:flutter/material.dart' show IconData, Icons;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/routing/generated/manifest.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../payments/data/subscription_status_notifier.dart';
import '../../payments/models/subscription_models.dart';
import '../../recipes/data/meal_plan_repository.dart';
import '../../recipes/models/recipe_models.dart';
import '../../subscription_tracker/data/subscription_tracker_repository.dart';
import '../../wardrobe/data/wardrobe_planning_repository.dart';
import 'cached_dashboard_repository_provider.dart';

class UpcomingEvent {
  const UpcomingEvent({
    required this.date,
    required this.title,
    required this.icon,
    required this.route,
  });

  final DateTime date;
  final String title;
  final IconData icon;
  final String route;
}

DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
String _monthKey(DateTime d) =>
    '${d.year}-${d.month.toString().padLeft(2, '0')}';
String _isoDate(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

final dashboardUpcomingProvider =
    FutureProvider.autoDispose<List<UpcomingEvent>>((ref) async {
      final enabled = ref.watch(enabledModulesProvider);
      final hasPremium =
          ref
              .watch(subscriptionStatusNotifierProvider)
              .valueOrNull
              ?.tier
              .hasAccess(SubscriptionTier.premium) ??
          false;

      final now = DateTime.now();
      final today = _dateOnly(now);
      final windowEnd = today.add(const Duration(days: 7));
      final events = <UpcomingEvent>[];

      Future<void> safe(String source, Future<void> Function() body) async {
        try {
          await body();
        } catch (error, stackTrace) {
          printError(
            error,
            stackTrace,
            '[dashboardUpcomingProvider] $source failed',
          );
        }
      }

      if (enabled.contains(HoomiModule.maintenance.id)) {
        await safe('maintenance', () async {
          final alerts = await ref
              .read(cachedDashboardRepositoryProvider)
              .fetchMaintenanceAlerts(limit: 20);
          for (final alert in alerts) {
            final date = alert.scheduledDate;
            if (date == null) continue;
            if (date.isBefore(today) || date.isAfter(windowEnd)) continue;
            events.add(
              UpcomingEvent(
                date: date,
                title: alert.name,
                icon: Icons.build_outlined,
                route: Routes.itemsDetail_(id: alert.itemId),
              ),
            );
          }
        });
      }

      if (hasPremium && enabled.contains(HoomiModule.subscriptionTracker.id)) {
        await safe('subscriptions', () async {
          final subs = await ref
              .read(subscriptionTrackerRepositoryProvider)
              .fetchUpcoming();
          for (final sub in subs) {
            events.add(
              UpcomingEvent(
                date: sub.nextBilling,
                title: sub.name,
                icon: Icons.subscriptions_outlined,
                route: Routes.subscriptionTrackerDetail_(id: sub.id),
              ),
            );
          }
        });
      }

      if (hasPremium && enabled.contains(HoomiModule.wardrobe.id)) {
        await safe('wardrobe', () async {
          final repo = ref.read(wardrobePlanningRepositoryProvider);
          final months = {_monthKey(today), _monthKey(windowEnd)};
          for (final month in months) {
            final response = await repo.fetchMonth(month: month);
            for (final day in response.days) {
              if (day.plans.isEmpty) continue;
              if (day.date.isBefore(today) || day.date.isAfter(windowEnd)) {
                continue;
              }
              events.add(
                UpcomingEvent(
                  date: day.date,
                  title: day.plans.first.lookName ?? day.plans.first.note ?? '',
                  icon: Icons.checkroom_outlined,
                  route: Routes.wardrobeToday_,
                ),
              );
            }
          }
        });
      }

      if (hasPremium && enabled.contains(HoomiModule.recipes.id)) {
        await safe('mealPlans', () async {
          final plans = await ref
              .read(mealPlanRepositoryProvider)
              .fetchMealPlans(
                MealPlanQuery(from: _isoDate(today), to: _isoDate(windowEnd)),
              );
          for (final plan in plans) {
            final date = DateTime.tryParse(plan.plannedDate);
            if (date == null) continue;
            events.add(
              UpcomingEvent(
                date: date,
                title: plan.recipeName,
                icon: Icons.menu_book_outlined,
                route: Routes.recipesDetail_(id: plan.recipeId),
              ),
            );
          }
        });
      }

      events.sort((a, b) => a.date.compareTo(b.date));
      return events.take(10).toList(growable: false);
    });
