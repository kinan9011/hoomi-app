// "Today" list (design `useAttention`, `hoomi-home.jsx:12-21`): things that
// need the user's attention across the usable modules. Each source is
// independent — one failing or locked must not blank the others, so every
// fetch is wrapped and logged and a failed source counts as empty.

import 'dart:ui' show Locale, PlatformDispatcher;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/api/api_date.dart';
import '../../../core/api/server_config_provider.dart';
import '../../../core/logging/logs.dart';
import '../../../core/routing/adaptive_shell.dart'
    show isBranchRoot, openModuleRoute;
import '../../../core/routing/generated/manifest.dart';
import '../../../core/widgets/glass/glass.dart' show showHToast;
import '../../../l10n/app_localizations.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../../_shared/module_definitions.dart';
import '../../food/data/food_repository.dart';
import '../../food/data/food_sync.dart';
import '../../food/models/food_models.dart';
import '../../maintenance/data/maintenance_repository.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../../settings/data/locale_notifier.dart';
import '../../shell/data/module_nav_tree.dart';
import '../../subscription_tracker/data/subscription_tracker_repository.dart';
import '../../subscription_tracker/data/subscription_tracker_sync.dart';
import '../../subscription_tracker/models/subscription_tracker_models.dart';
import '../data/analytics_repository.dart';
import '../data/dashboard_controller.dart';
import '../data/dashboard_expenses_provider.dart';
import '../models/analytics_models.dart';
import '../models/dashboard_models.dart';

/// Rule windows, in calendar days from today.
const _foodDays = 3;
const _maintenanceDays = 7;
const _subscriptionDays = 2;
const _lentDays = 7;

enum AttentionKind { navigate, completeMaintenance, acknowledge }

/// One row of the Today list (`HATTENTION`, `hoomi-core.jsx:112-117`).
class AttentionItem {
  const AttentionItem({
    required this.id,
    required this.module,
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.kind,
    required this.due,
    required this.overdue,
    this.route,
    this.maintenanceTaskId,
  });

  final String id;
  final HoomiModule module;
  final String title;
  final String subtitle;
  final String actionLabel;
  final AttentionKind kind;

  /// Where [AttentionKind.navigate] goes; the detail page otherwise.
  final String? route;
  final String? maintenanceTaskId;

  /// Calendar day the item became (or becomes) due — the sort key.
  final DateTime due;

  /// [due] is before today.
  final bool overdue;
}

/// "Now" for the Today list; tests pin it.
final attentionClockProvider = Provider<DateTime Function()>(
  (ref) => DateTime.now,
);

DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

String _isoDate(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// Calendar days from [today] to [date]; `Duration.inDays` is off by one
/// across a DST change.
int _daysFrom(DateTime today, DateTime date) => DateTime.utc(
  date.year,
  date.month,
  date.day,
).difference(DateTime.utc(today.year, today.month, today.day)).inDays;

/// Storage entry for "[id] dismissed on [day]".
String attentionDismissKey(String id, DateTime day) => '$id@${_isoDate(day)}';

const attentionDismissedPrefsKey = 'home.attentionDismissed';

/// Items acknowledged today, as [attentionDismissKey] entries. Keys carry
/// the day, so an item is back tomorrow; older days are pruned on load.
final attentionDismissedProvider =
    StateNotifierProvider<AttentionDismissedNotifier, Set<String>>(
      (ref) => AttentionDismissedNotifier(
        ref.watch(sharedPreferencesProvider),
        ref.watch(attentionClockProvider),
      ),
    );

class AttentionDismissedNotifier extends StateNotifier<Set<String>> {
  AttentionDismissedNotifier(this._prefs, this._clock) : super(const {}) {
    final suffix = attentionDismissKey('', _clock());
    List<String> stored;
    try {
      stored = _prefs.getStringList(attentionDismissedPrefsKey) ?? const [];
    } catch (e) {
      stored = const [];
    }
    state = {...stored.where((k) => k.endsWith(suffix))};
    if (state.length != stored.length) _persist();
  }

  final SharedPreferences _prefs;
  final DateTime Function() _clock;

  Future<void> dismiss(String id) async {
    state = {...state, attentionDismissKey(id, _clock())};
    await _persist();
  }

  Future<void> _persist() async {
    try {
      await _prefs.setStringList(attentionDismissedPrefsKey, state.toList());
    } catch (e) {
      printLog('[AttentionDismissedNotifier] persist failed: $e');
    }
  }
}

/// Food expired or expiring within [_foodDays] days: [total] counts all of
/// them (the server filters, D8), [items] are the soonest few, expired
/// first.
typedef AttentionFood = ({int total, List<FoodItemOut> items});

const _foodNames = 3;

final attentionFoodProvider = FutureProvider.autoDispose<AttentionFood>((
  ref,
) async {
  watchFoodDataChanges(ref);
  final cancelToken = CancelToken();
  ref.onDispose(cancelToken.cancel);
  final repo = ref.watch(foodRepositoryProvider);
  Future<FoodItemPaginatedResult> fetch(FoodItemQuery q) =>
      repo.fetchFoodItems(q, cancelToken: cancelToken);
  // `expired` covers today and earlier, `expiresWithinDays` (today, +3].
  // A food with an expired batch and one due soon is in both lists.
  final pages = await Future.wait([
    fetch(
      const FoodItemQuery(
        expired: true,
        sort: FoodItemQuery.sortByExpiryDate,
        limit: _foodNames,
      ),
    ),
    fetch(
      const FoodItemQuery(
        expiresWithinDays: _foodDays,
        sort: FoodItemQuery.sortByExpiryDate,
        limit: _foodNames,
      ),
    ),
  ]);
  final expiredIds = {for (final f in pages[0].items) f.id};
  final soon = [
    for (final f in pages[1].items)
      if (!expiredIds.contains(f.id)) f,
  ];
  // ponytail: only overlaps among the returned rows (3 per list) are
  // subtracted; one beyond them still counts twice until the server offers
  // an "expired or due within N days" filter with a single total.
  return (
    total:
        pages[0].total + pages[1].total - (pages[1].items.length - soon.length),
    items: [...pages[0].items, ...soon],
  );
});

/// Subscriptions billing within [_subscriptionDays] days.
final attentionSubscriptionsProvider =
    FutureProvider.autoDispose<List<TrackedSubscriptionOut>>((ref) {
      watchSubscriptionTrackerChanges(ref);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ref
          .watch(subscriptionTrackerRepositoryProvider)
          .fetchUpcoming(days: _subscriptionDays, cancelToken: cancelToken);
    });

/// Unreturned loans (the data behind `AnalyticsLentCard`), fetched on their
/// own so Today doesn't load the whole analytics section.
final attentionLendingProvider =
    FutureProvider.autoDispose<List<LendingSummary>>((ref) async {
      ref.watch(activeGroupIdProvider.select((id) => id));
      // Lending and returns publish item events; refetch so a returned item
      // leaves the list while Home stays open.
      ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
        next.whenData((event) {
          final relevant =
              event.mapOrNull(
                itemUpdated: (_) => true,
                itemDeleted: (_) => true,
              ) ??
              false;
          if (relevant) ref.invalidateSelf();
        });
      });
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final response = await ref
          .watch(analyticsRepositoryProvider)
          .fetchActiveLending(cancelToken: cancelToken);
      return response.items;
    });

/// Localizations for labels built outside the widget tree: the user's
/// chosen language, else the device language, else English.
AppLocalizations _l10n(Ref ref) {
  final chosen = ref.watch(localeNotifierProvider);
  final languageCode =
      (chosen ?? PlatformDispatcher.instance.locale).languageCode;
  final supported = AppLocalizations.supportedLocales.any(
    (l) => l.languageCode == languageCode,
  );
  return lookupAppLocalizations(Locale(supported ? languageCode : 'en'));
}

String _money(num amount, String currency, String locale) {
  try {
    return NumberFormat.simpleCurrency(
      locale: locale,
      name: currency.toUpperCase(),
    ).format(amount);
  } catch (_) {
    return NumberFormat.simpleCurrency(locale: 'en').format(amount);
  }
}

String _dueLabel(AppLocalizations l10n, int days) => switch (days) {
  < 0 => l10n.todayAttentionOverdueDays(-days),
  0 => l10n.todayAttentionDueToday,
  1 => l10n.todayAttentionDueTomorrow,
  _ => l10n.todayAttentionDueInDays(days),
};

/// The Today list for the usable modules ([shellModulesProvider], what the
/// shell renders), minus today's dismissals: overdue first, then by due day.
final todayAttentionProvider = FutureProvider.autoDispose<List<AttentionItem>>((
  ref,
) async {
  final usable = ref.watch(shellModulesProvider);
  final today = _dateOnly(ref.watch(attentionClockProvider)());
  final l10n = _l10n(ref);
  final dismissed = ref.watch(attentionDismissedProvider);
  bool on(HoomiModule m) => usable.contains(m.id);

  // Every `ref.watch` happens before the first await (touching `ref` after
  // this autoDispose provider was disposed throws), and only for usable
  // modules, so a locked one is never requested. `load` runs synchronously
  // up to its own first await.
  Future<T?> guard<T>(String source, Future<T> Function() load) async {
    try {
      return await load();
    } catch (error, stackTrace) {
      printError(error, stackTrace, '[todayAttentionProvider] $source failed');
      return null;
    }
  }

  final foodF = on(HoomiModule.food)
      ? guard('food', () => ref.watch(attentionFoodProvider.future))
      : null;
  final subsF = on(HoomiModule.subscriptionTracker)
      ? guard(
          'subscriptions',
          () => ref.watch(attentionSubscriptionsProvider.future),
        )
      : null;
  final lendingF = on(HoomiModule.inventory)
      ? guard('lending', () => ref.watch(attentionLendingProvider.future))
      : null;
  final expensesF = on(HoomiModule.expenses)
      ? guard('budgets', () => ref.watch(expensesDashboardRawProvider.future))
      : null;
  // The dashboard's maintenance alerts; completing one reloads
  // them, which rebuilds this list. Kept while a reload is in flight.
  var alerts = const <MaintenanceAlert>[];
  if (on(HoomiModule.maintenance)) {
    try {
      alerts =
          ref.watch(
            dashboardControllerProvider.select((s) => s.maintenanceAlerts.data),
          ) ??
          const [];
    } catch (error, stackTrace) {
      printError(error, stackTrace, '[todayAttentionProvider] maintenance');
    }
  }

  final items = <AttentionItem>[];
  void add({
    required String id,
    required HoomiModule module,
    required String title,
    required String subtitle,
    required String actionLabel,
    required AttentionKind kind,
    required DateTime due,
    String? route,
    String? maintenanceTaskId,
  }) {
    if (dismissed.contains(attentionDismissKey(id, today))) return;
    items.add(
      AttentionItem(
        id: id,
        module: module,
        title: title,
        subtitle: subtitle,
        actionLabel: actionLabel,
        kind: kind,
        due: due,
        overdue: due.isBefore(today),
        route: route,
        maintenanceTaskId: maintenanceTaskId,
      ),
    );
  }

  // Food expiring within 3 days (or expired): one row for all of them.
  final food = await foodF;
  if (food != null && food.total > 0) {
    final dates = [
      for (final f in food.items)
        if (f.expiryDate case final expiry?) _dateOnly(expiry),
    ];
    // "Expired" only when every one of them is known to be past.
    final allExpired =
        food.total == dates.length && dates.every((d) => d.isBefore(today));
    add(
      id: 'food',
      module: HoomiModule.food,
      title: allExpired
          ? l10n.todayAttentionFoodExpired(food.total)
          : l10n.todayAttentionFoodSoon(food.total),
      subtitle: food.items.take(_foodNames).map((f) => f.name).join(', '),
      actionLabel: l10n.todayAttentionActionSee,
      kind: AttentionKind.navigate,
      due: dates.isEmpty
          ? today
          : dates.reduce((a, b) => a.isBefore(b) ? a : b),
      route: HoomiModule.food.rootRoute,
    );
  }

  // Open maintenance due within 7 days, overdue included.
  for (final alert in alerts) {
    final date = alert.scheduledDate;
    if (date == null) continue;
    final days = _daysFrom(today, date);
    if (days > _maintenanceDays) continue;
    add(
      id: 'maintenance:${alert.id}',
      module: HoomiModule.maintenance,
      title: alert.name,
      subtitle: _dueLabel(l10n, days),
      actionLabel: l10n.todayAttentionActionDone,
      kind: AttentionKind.completeMaintenance,
      due: _dateOnly(date),
      route: Routes.itemsDetail_(id: alert.itemId),
      maintenanceTaskId: alert.id,
    );
  }

  // Subscriptions renewing within 2 days. The billing day is part of the
  // id, so acknowledging one renewal doesn't hide the next.
  for (final sub in await subsF ?? const <TrackedSubscriptionOut>[]) {
    final days = _daysFrom(today, sub.nextBilling);
    if (sub.isPaused || days < 0 || days > _subscriptionDays) continue;
    final amount = _money(sub.amount, sub.currency, l10n.localeName);
    final from = sub.paymentMethod?.trim() ?? '';
    add(
      id: 'subscription:${sub.id}:${_isoDate(sub.nextBilling)}',
      module: HoomiModule.subscriptionTracker,
      title: switch (days) {
        0 => l10n.todayAttentionRenewsToday(sub.name),
        1 => l10n.todayAttentionRenewsTomorrow(sub.name),
        _ => l10n.todayAttentionRenewsInDays(sub.name, days),
      },
      subtitle: from.isEmpty
          ? amount
          : l10n.todayAttentionAmountFrom(amount, from),
      actionLabel: l10n.todayAttentionActionOk,
      kind: AttentionKind.acknowledge,
      due: _dateOnly(sub.nextBilling),
      route: Routes.subscriptionTrackerDetail_(id: sub.id),
    );
  }

  // Items lent more than 7 days ago, unless the agreed return day is still
  // ahead. The lending API sends no item name, so the row names the
  // borrower.
  for (final loan in await lendingF ?? const <LendingSummary>[]) {
    final lent = loan.lentDate;
    if (lent == null) continue;
    final daysAgo = -_daysFrom(today, lent);
    if (daysAgo <= _lentDays) continue;
    final expected = loan.expectedReturnDate;
    if (expected != null && !_dateOnly(expected).isBefore(today)) continue;
    add(
      id: 'lending:${loan.id}',
      module: HoomiModule.inventory,
      title: l10n.todayAttentionLentTitle(loan.borrowerName),
      subtitle: l10n.todayAttentionLentDaysAgo(daysAgo),
      actionLabel: l10n.todayAttentionActionOpen,
      kind: AttentionKind.navigate,
      due: _dateOnly(
        expected ?? DateTime(lent.year, lent.month, lent.day + _lentDays),
      ),
      route: Routes.itemsDetail_(id: loan.itemId),
    );
  }

  // Budgets over their limit (of those whose progress the dashboard
  // fetched).
  final expenses = await expensesF;
  if (expenses != null) {
    for (final budget in expenses.budgets) {
      final percent = expenses.budgetProgress[budget.id]?.percent;
      if (percent == null || percent <= 100) continue;
      add(
        id: 'budget:${budget.id}',
        module: HoomiModule.expenses,
        title: l10n.todayAttentionOverBudget(budget.name),
        subtitle: l10n.todayAttentionBudgetUsed(percent.round()),
        actionLabel: l10n.todayAttentionActionSee,
        kind: AttentionKind.navigate,
        due: today,
        route: Routes.expensesBudgetDetail_(budgetId: budget.id),
      );
    }
  }

  // Ascending due day puts overdue items first; the id keeps ties stable.
  items.sort((a, b) {
    final byDue = a.due.compareTo(b.due);
    return byDue != 0 ? byDue : a.id.compareTo(b.id);
  });
  return items;
});

/// Maintenance tasks whose completion is in flight.
final _completing = <String>{};

/// The row's action: open its page, mark the maintenance task done, or
/// acknowledge it until tomorrow.
Future<void> actOnAttention(
  WidgetRef ref,
  BuildContext context,
  AttentionItem a,
) async {
  final l10n = AppLocalizations.of(context)!;
  switch (a.kind) {
    case AttentionKind.navigate:
      final route = a.route;
      if (route == null) return;
      // A module root switches branch; a detail page is pushed so Back
      // returns Home.
      if (isBranchRoot(route)) {
        openModuleRoute(context, route);
      } else {
        context.push(route);
      }
    case AttentionKind.completeMaintenance:
      final taskId = a.maintenanceTaskId;
      if (taskId == null) return;
      await completeMaintenanceTask(ref, context, taskId);
    case AttentionKind.acknowledge:
      final dismissed = ref.read(attentionDismissedProvider.notifier);
      showHToast(context, l10n.todayAttentionGotIt);
      await dismissed.dismiss(a.id);
  }
}

/// Marks maintenance task [taskId] done today and reloads the dashboard
/// alerts. Shared by the Today rows and the Home "Due soon" widget.
Future<void> completeMaintenanceTask(
  WidgetRef ref,
  BuildContext context,
  String taskId,
) async {
  final l10n = AppLocalizations.of(context)!;
  // A second tap while the first PATCH is in flight is ignored.
  if (!_completing.add(taskId)) return;
  try {
    // Read everything before the awaits: the row may be gone after.
    final repo = ref.read(maintenanceRepositoryProvider);
    final dashboard = ref.read(dashboardControllerProvider.notifier);
    final today = ref.read(attentionClockProvider)();
    try {
      // PATCH sends only the completion date (maintenance audit).
      await repo.patchEntry(taskId, {'completedDate': apiDateOnly(today)});
    } catch (error, stackTrace) {
      printError(error, stackTrace, '[completeMaintenanceTask] failed');
      if (context.mounted) {
        showHToast(
          context,
          l10n.todayAttentionCompleteFailed,
          icon: Icons.error_outline_rounded,
        );
      }
      return;
    }
    if (context.mounted) {
      showHToast(context, l10n.todayAttentionMarkedDone);
    }
    await dashboard.reloadMaintenanceAlerts();
  } finally {
    _completing.remove(taskId);
  }
}
