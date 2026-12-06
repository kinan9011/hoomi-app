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
import '../../recipes/data/meal_plan_repository.dart';
import '../../recipes/models/recipe_models.dart';
import '../../subscription_tracker/data/subscription_tracker_repository.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../../wardrobe/data/wardrobe_planning_repository.dart';
import 'cached_dashboard_repository_provider.dart';
import 'dashboard_repository.dart';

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

bool _inWindow(DateTime date, DateTime start, DateTime end) {
  final day = _dateOnly(date);
  return !day.isBefore(start) && !day.isAfter(end);
}

final dashboardUpcomingProvider =
    FutureProvider.autoDispose<List<UpcomingEvent>>((ref) async {
      final usable = ref.watch(usableModulesProvider);
      // Refetch for the new collection after a switch.
      ref.watch(activeGroupIdProvider.select((id) => id));

      // Resolve dependencies before the first await (touching `ref` after
      // this autoDispose provider was disposed — screen left while loading
      // — throws), and only for enabled modules. A repository that fails to
      // build only drops its own source.
      T? readIf<T>(HoomiModule module, ProviderListenable<T> provider) {
        if (!usable.contains(module.id)) return null;
        try {
          return ref.read(provider);
        } catch (error, stackTrace) {
          printError(
            error,
            stackTrace,
            '[dashboardUpcomingProvider] ${module.id} unavailable',
          );
          return null;
        }
      }

      final dashboardRepo = readIf(
        HoomiModule.maintenance,
        cachedDashboardRepositoryProvider,
      );
      final subscriptionsRepo = readIf(
        HoomiModule.subscriptionTracker,
        subscriptionTrackerRepositoryProvider,
      );
      final wardrobeRepo = readIf(
        HoomiModule.wardrobe,
        wardrobePlanningRepositoryProvider,
      );
      final mealPlanRepo = readIf(
        HoomiModule.recipes,
        mealPlanRepositoryProvider,
      );

      final now = DateTime.now();
      final today = _dateOnly(now);
      // Calendar arithmetic, not `add(Duration(days: 7))`, which lands on
      // 23:00 / 01:00 across a DST change.
      final windowEnd = DateTime(today.year, today.month, today.day + 7);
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

      // Sources are independent, so they load in parallel.
      await Future.wait<void>([
        if (dashboardRepo != null)
          safe('maintenance', () async {
            // The server returns every open entry, overdue ones first; ask
            // for all of them so the next-7-days ones aren't cut off.
            final alerts = await dashboardRepo.fetchMaintenanceAlerts(
              limit: DashboardRepository.maxMaintenanceAlerts,
            );
            for (final alert in alerts) {
              final date = alert.scheduledDate;
              if (date == null || !_inWindow(date, today, windowEnd)) continue;
              events.add(
                UpcomingEvent(
                  date: date,
                  title: alert.name,
                  icon: Icons.build_outlined,
                  route: Routes.itemsDetail_(id: alert.itemId),
                ),
              );
            }
          }),
        if (subscriptionsRepo != null)
          safe('subscriptions', () async {
            final subs = await subscriptionsRepo.fetchUpcoming();
            for (final sub in subs) {
              if (!_inWindow(sub.nextBilling, today, windowEnd)) continue;
              events.add(
                UpcomingEvent(
                  date: sub.nextBilling,
                  title: sub.name,
                  icon: Icons.subscriptions_outlined,
                  route: Routes.subscriptionTrackerDetail_(id: sub.id),
                ),
              );
            }
          }),
        if (wardrobeRepo != null)
          safe('wardrobe', () async {
            final months = {_monthKey(today), _monthKey(windowEnd)};
            final responses = await Future.wait(
              months.map((month) => wardrobeRepo.fetchMonth(month: month)),
            );
            for (final response in responses) {
              for (final day in response.days) {
                if (day.plans.isEmpty) continue;
                if (!_inWindow(day.date, today, windowEnd)) continue;
                events.add(
                  UpcomingEvent(
                    date: day.date,
                    title:
                        day.plans.first.lookName ?? day.plans.first.note ?? '',
                    icon: Icons.checkroom_outlined,
                    route: Routes.wardrobeToday_,
                  ),
                );
              }
            }
          }),
        if (mealPlanRepo != null)
          safe('mealPlans', () async {
            final plans = await mealPlanRepo.fetchMealPlans(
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
          }),
      ]);

      events.sort((a, b) => a.date.compareTo(b.date));
      return events.take(10).toList(growable: false);
    });
