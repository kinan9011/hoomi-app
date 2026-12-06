// Bodies of the Home widget blocks (design `WidgetBody`,
// `hoomi-home.jsx:31-63`). The frame (icon, title, padding) is the screen's;
// a body only fills the space under the header. That space is fixed, so a
// body never grows: loading and errors are one compact line, and content
// that doesn't fit is clipped (legacy sections scroll instead).

import 'dart:async';
import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/api/app_exception.dart' show ConflictException;
import '../../../core/pantry/pantry_enums.dart';
import '../../../core/routing/adaptive_shell.dart'
    show isBranchRoot, openModuleRoute;
import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/utils/calendar_days.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart'
    show permittedModulesProvider, usableModulesProvider;
import '../../calendar/data/calendar_controller.dart';
import '../../expenses/models/expenses_models.dart'
    show
        AccountOut,
        AccountOutDisplay,
        BudgetOut,
        BudgetProgressOutX,
        RepeatCycle;
import '../../expenses/ui/widgets/expense_quick_sheet.dart'
    show showExpenseQuickSheet;
import '../../expenses/models/expenses_money.dart';
import '../../food/data/food_repository.dart' show foodRepositoryProvider;
import '../../food/data/food_sync.dart' show foodDataRevisionProvider;
import '../../food/models/food_models.dart';
import '../../payments/models/subscription_models.dart';
import '../../payments/ui/widgets/subscription_guard.dart';
import '../../printing/data/printing_spools_controller.dart';
import '../../recipes/data/recipe_list_controller.dart';
import '../../recipes/models/recipe_models.dart' show RecipeOutSummary;
import '../../reports/ui/widgets/reports_insights_section.dart';
import '../../settings/controllers/collection_controller.dart';
import '../../shell/data/module_nav_tree.dart' show shellModulesProvider;
import '../../shell/models/shell_layout.dart' show HomeBlockSize;
import '../../shopping/data/shopping_detail_controller.dart';
import '../../shopping/data/shopping_list_preview_provider.dart';
import '../../shopping/data/shopping_lists_controller.dart';
import '../../shopping/models/shopping_models.dart' show ShoppingItemOut;
import '../../subscription_tracker/data/subscription_tracker_stats_provider.dart';
import '../../subscription_tracker/models/subscription_tracker_models.dart'
    show CategoryTotal, TrackedSubscriptionOut;
import '../../subscription_tracker/ui/subscription_tracker_dashboard_screen.dart'
    show subscriptionTrackerRootListProvider;
import '../../subscription_tracker/ui/widgets/subscription_list_enums.dart'
    show formatSubscriptionMoney, formatSubscriptionNumber;
import '../../supplies/data/supplies_repository.dart';
import '../../supplies/data/supplies_sync.dart';
import '../../supplies/models/supplies_models.dart';
import '../../utilities/ui/widgets/utilities_reading_form_sheet.dart'
    show showUtilitiesReadingSheet;
import '../../wardrobe/controllers/wardrobe_item_covers_provider.dart';
import '../../wardrobe/controllers/wardrobe_picker_providers.dart';
import '../../wardrobe/data/wardrobe_capabilities_provider.dart';
import '../../wardrobe/data/wardrobe_dashboard_summary_provider.dart';
import '../../wardrobe/models/wardrobe_core_models.dart'
    show WardrobeTodayItemWornToday;
import '../../wardrobe/ui/home/wardrobe_home_today.dart'
    show kWardrobeOutfitSize, logOutfitWear, wardrobeHomeTodayProvider;
import '../../wardrobe/ui/items/widgets/wardrobe_item_card.dart'
    show WardrobeCoverImage, WardrobeSwatch;
import '../data/dashboard_controller.dart';
import '../data/dashboard_expenses_provider.dart';
import '../data/dashboard_food_providers.dart'
    show dashboardFoodWarningsProvider;
import '../data/dashboard_upcoming_provider.dart';
import '../models/dashboard_models.dart' show MaintenanceAlert;
import '../pantry/pantry_food_warnings_widget.dart';
import '../pantry/pantry_recent_food_section.dart';
import '../ui/widgets/budget_progress_widget.dart';
import '../ui/widgets/dashboard_stats_grid.dart';
import '../ui/widgets/gated_stats_section.dart';
import '../ui/widgets/home_pulse_card.dart';
import '../ui/widgets/low_balance_alert_widget.dart';
import '../ui/widgets/recent_items_section.dart';
import '../ui/widgets/recent_transactions_widget.dart';
import '../utilities/utilities_dashboard_data.dart';
import '../utilities/widget_consumption_trend.dart';
import '../utilities/widget_cost_breakdown.dart';
import '../utilities/widget_ingestion_health.dart';
import '../utilities/widget_meter_summary.dart';
import 'today_attention_provider.dart';

part 'extra_widget_bodies.dart';

// ─── Shared pieces ────────────────────────────────────────────────────────────

/// Grid rows the enclosing widget block spans (fine grid), and the rows it
/// had by default. Bodies read it to show more entries when it's taller.
class HomeBlockSpan extends InheritedWidget {
  const HomeBlockSpan({
    super.key,
    required this.rows,
    required this.baseRows,
    required super.child,
  });

  final int rows;
  final int baseRows;

  static HomeBlockSpan? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<HomeBlockSpan>();

  @override
  bool updateShouldNotify(HomeBlockSpan old) =>
      rows != old.rows || baseRows != old.baseRows;
}

/// [base] list entries, plus one per grid row the block was stretched by.
// ponytail: a grid row (~55 px) is about one list line; bodies clip, so a
// miss costs a cut-off line, not an overflow. Measure with LayoutBuilder if
// it ever looks off.
int homeListCap(BuildContext context, int base) {
  final span = HomeBlockSpan.maybeOf(context);
  if (span == null) return base;
  return base + math.max(0, span.rows - span.baseRows);
}

/// Lays [child] out at its natural height and clips whatever doesn't fit,
/// so a body never overflows its block (or paints the debug stripes).
Widget _fit(Widget child) => UnconstrainedBox(
  constrainedAxis: Axis.horizontal,
  alignment: AlignmentDirectional.topStart,
  clipBehavior: Clip.hardEdge,
  child: child,
);

/// Big figure + caption (design `big`): 25/800 (28 wide) and 13.5 inkSoft.
class _Big extends StatelessWidget {
  const _Big(this.value, this.caption, {required this.wide});

  final String value;
  final String caption;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Long money strings shrink instead of ellipsizing the digits.
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            value,
            maxLines: 1,
            style: hText(
              context,
              wide ? 28 : 25,
              weight: FontWeight.w800,
              letterSpacing: -0.5,
              height: 1.1,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          caption,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: hText(
            context,
            13.5,
            color: context.glass.inkSoft,
            height: 1.3,
          ),
        ),
      ],
    );
  }
}

/// Static placeholder lines (no animation, so it never blocks settling).
class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    Widget line(double width, double height) => Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: g.hair,
        borderRadius: BorderRadius.circular(6),
      ),
    );
    return Semantics(
      label: AppLocalizations.of(context)!.commonLoading,
      child: _fit(
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [line(64, 24), const SizedBox(height: 8), line(96, 12)],
        ),
      ),
    );
  }
}

class _Error extends StatelessWidget {
  const _Error({this.onRetry});

  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return _fit(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.homeWidgetLoadError,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: hText(context, 13.5, color: context.glass.inkSoft),
          ),
          if (onRetry != null)
            HButton.ghost(label: l10n.commonRetry, onPressed: onRetry),
        ],
      ),
    );
  }
}

Widget _whenAsync<T>(
  AsyncValue<T> value,
  Widget Function(T data) data, {
  VoidCallback? onRetry,
}) => value.when(
  // A refresh keeps the last figure instead of flashing the placeholder.
  skipLoadingOnRefresh: true,
  skipLoadingOnReload: true,
  data: data,
  loading: () => const _Loading(),
  error: (_, _) => _Error(onRetry: onRetry),
);

/// [section] of the dashboard controller as loading / error / data.
Widget _whenSection<T>(
  DashboardSection<T> section,
  Widget Function(T data) data, {
  required VoidCallback onRetry,
}) {
  final value = section.data;
  if (value != null) return data(value);
  if (section.isFailure) return _Error(onRetry: onRetry);
  return const _Loading();
}

String _count(BuildContext context, num n) => NumberFormat.decimalPattern(
  Localizations.localeOf(context).toString(),
).format(n);

/// Today / Tomorrow / short weekday + date.
String _dayLabel(BuildContext context, DateTime date) {
  final l10n = AppLocalizations.of(context)!;
  final days = daysUntilExpiry(date, DateTime.now());
  if (days == 0) return l10n.dashboardUpcomingToday;
  if (days == 1) return l10n.dashboardUpcomingTomorrow;
  return DateFormat.MMMEd(
    Localizations.localeOf(context).toString(),
  ).format(date);
}

/// Opens [route] from Home: a module root switches branch, a deeper page is
/// pushed so Back returns Home.
void _open(BuildContext context, String route) =>
    isBranchRoot(route) ? openModuleRoute(context, route) : context.push(route);

/// A one-tap link in a wide body's [_Shortcuts] row.
class _Link extends StatelessWidget {
  const _Link({required this.icon, required this.label, required this.route});

  final IconData icon;
  final String label;
  final String route;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    // Long names (items, events) ellipsize instead of filling the row.
    constraints: const BoxConstraints(maxWidth: 220),
    child: HButton.glass(
      small: true,
      icon: icon,
      label: label,
      onPressed: () => _open(context, route),
    ),
  );
}

/// A wide body's figure ([top]) over one row of [links]: the one-tap
/// shortcuts the old dashboard sections had (D4). The row stays pinned
/// under the figure, which is clipped first, and scrolls sideways when the
/// links don't fit.
class _Shortcuts extends StatelessWidget {
  const _Shortcuts({required this.top, required this.links});

  final Widget top;
  final List<Widget> links;

  @override
  Widget build(BuildContext context) {
    if (links.isEmpty) return top;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(child: ClipRect(child: top)),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final (i, link) in links.indexed) ...[
                if (i > 0) const SizedBox(width: 6),
                link,
              ],
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Today ────────────────────────────────────────────────────────────────────

class TodayHomeBody extends ConsumerWidget {
  const TodayHomeBody({super.key, required this.size});

  final HomeBlockSize size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final wide = size == HomeBlockSize.wide;
    return _whenAsync(
      ref.watch(todayAttentionProvider),
      onRetry: () => ref.invalidate(todayAttentionProvider),
      (items) {
        if (items.isEmpty) {
          return _fit(
            _Big(l10n.homeTodayAllDone, l10n.homeTodayNothing, wide: wide),
          );
        }
        if (!wide) {
          return _fit(
            _Big(
              l10n.homeTodayThings(items.length),
              items.first.title,
              wide: false,
            ),
          );
        }
        return _fit(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final (i, a) in items.take(homeListCap(context, 2)).indexed)
                HRow(
                  divider: i > 0,
                  leading: ModIcon.module(a.module, size: 34),
                  title: Text(
                    a.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    a.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Icon(
                    Icons.chevron_right_rounded,
                    color: context.glass.inkMuted,
                  ),
                  onTap: () => unawaited(actOnAttention(ref, context, a)),
                ),
            ],
          ),
        );
      },
    );
  }
}

// ─── Module bodies ────────────────────────────────────────────────────────────

/// The body of [module]'s Home widget.
class ModuleHomeBody extends StatelessWidget {
  const ModuleHomeBody({super.key, required this.module, required this.size});

  final HoomiModule module;
  final HomeBlockSize size;

  @override
  Widget build(BuildContext context) {
    final wide = size == HomeBlockSize.wide;
    return switch (module) {
      HoomiModule.food => _FoodBody(wide: wide),
      HoomiModule.expenses => _ExpensesBody(wide: wide),
      HoomiModule.shopping => _ShoppingBody(wide: wide),
      HoomiModule.maintenance => _MaintenanceBody(wide: wide),
      HoomiModule.inventory => _InventoryBody(wide: wide),
      HoomiModule.locations => _LocationsBody(wide: wide),
      HoomiModule.calendar => _CalendarBody(wide: wide),
      HoomiModule.subscriptionTracker => _SubscriptionsBody(wide: wide),
      HoomiModule.utilities => _UtilitiesBody(wide: wide),
      HoomiModule.recipes => _RecipesBody(wide: wide),
      HoomiModule.supplies => _SuppliesBody(wide: wide),
      HoomiModule.wardrobe => _WardrobeBody(wide: wide),
      HoomiModule.printing => _PrintingBody(wide: wide),
      HoomiModule.tags ||
      HoomiModule.templates ||
      HoomiModule.reports ||
      HoomiModule.scanner => _OpenBody(module: module, wide: wide),
    };
  }
}

class _OpenBody extends StatelessWidget {
  const _OpenBody({required this.module, required this.wide});

  final HoomiModule module;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return _fit(
      _Big(l10n.homeWidgetOpen, module.description(l10n), wide: wide),
    );
  }
}

class _FoodBody extends ConsumerWidget {
  const _FoodBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    // The Today list's food source: [total] counts every food expired or
    // due within its window, [items] are the soonest, expired first.
    return _whenAsync(
      ref.watch(attentionFoodProvider),
      onRetry: () => ref.invalidate(attentionFoodProvider),
      (food) {
        final big = _Big(
          l10n.homeFoodCount(food.total),
          l10n.homeFoodCaption(food.total),
          wide: wide,
        );
        if (wide) {
          // The old expiry card opened each food in one tap.
          return _Shortcuts(
            top: _fit(big),
            links: [
              for (final f in food.items.take(homeListCap(context, 4)))
                _Link(
                  icon: _foodExpired(f)
                      ? Icons.error_rounded
                      : Icons.schedule_rounded,
                  label: _foodLabel(l10n, f),
                  route: Routes.pantryFoodDetail_(id: f.id),
                ),
            ],
          );
        }
        return _fit(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              big,
              if (food.items.isNotEmpty) ...[
                const SizedBox(height: 10),
                _FoodPill(food: food.items.first),
              ],
            ],
          ),
        );
      },
    );
  }
}

int? _foodDays(FoodItemOut food) {
  final expiry = food.expiryDate;
  return expiry == null ? null : daysUntilExpiry(expiry, DateTime.now());
}

bool _foodExpired(FoodItemOut food) => (_foodDays(food) ?? 0) < 0;

/// "Name · when" (expired, today, tomorrow, in N days) or just the name.
String _foodLabel(AppLocalizations l10n, FoodItemOut food) {
  final when = switch (_foodDays(food)) {
    null => null,
    < 0 => l10n.homeFoodExpired,
    0 => l10n.homeFoodToday,
    1 => l10n.homeFoodTomorrow,
    final d => l10n.homeDays(d),
  };
  return when == null ? food.name : '${food.name} · $when';
}

class _FoodPill extends StatelessWidget {
  const _FoodPill({required this.food});

  final FoodItemOut food;

  @override
  Widget build(BuildContext context) {
    final expired = _foodExpired(food);
    return HPill(
      label: _foodLabel(AppLocalizations.of(context)!, food),
      tone: expired ? HTone.danger : HTone.warn,
      icon: expired ? Icons.error_rounded : Icons.schedule_rounded,
    );
  }
}

class _ExpensesBody extends ConsumerWidget {
  const _ExpensesBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    return _whenAsync(
      ref.watch(expensesDashboardRawProvider),
      onRetry: () => ref.invalidate(expensesDashboardRawProvider),
      (d) {
        final currency = d.netCurrency;
        String money(double v) =>
            formatExpensesMoney(context, v, currency: currency);
        final plan = homeMonthBudget(d, DateTime.now());
        final spent = d.spentThisMonth ?? plan?.spent ?? 0;
        final budget = plan?.limit ?? 0;
        // Bar and "left" measure what the budget itself counts.
        final used = plan?.spent ?? spent;
        final left = budget - used;
        // Month aggregates are never masked (`HiddenAmountText`: hidden
        // amounts still count in totals), matching the old expenses
        // section; no single transaction's amount is shown here.
        return _fit(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _Big(
                money(spent),
                wide && budget > 0
                    ? l10n.homeExpensesSpentOf(money(budget))
                    : l10n.homeExpensesSpent,
                wide: wide,
              ),
              if (budget > 0) ...[
                const SizedBox(height: 10),
                HBar(
                  value: used / budget,
                  hue: HoomiModule.expenses.hue,
                  semanticLabel: l10n.homeExpensesSpent,
                ),
                const SizedBox(height: 8),
                Text(
                  left >= 0
                      ? l10n.homeExpensesLeft(money(left))
                      : l10n.homeExpensesOver(money(-left)),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: hText(
                    context,
                    13.5,
                    weight: FontWeight.w700,
                    color: left >= 0 ? g.ok.fg : g.danger.fg,
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

/// This month's budget for Home's Money widget, in the month's currency:
/// the overall monthly budget (no category, no wallet) whose period
/// contains [now], else the monthly category budgets summed (an overall
/// budget already covers its categories, so never both). [spent] comes from
/// the budgets' current-period progress, null when any of it is missing.
@visibleForTesting
({double limit, double? spent})? homeMonthBudget(
  ExpensesDashboardData d,
  DateTime now,
) {
  final currency = d.netCurrency.toUpperCase();
  bool current(BudgetOut b) {
    final p = d.budgetProgress[b.id];
    final start = p?.periodStartDate ?? _budgetDate(b.periodStart);
    final end = p?.periodEndDate ?? _budgetDate(b.periodEnd);
    // Unknown bounds: a monthly budget repeats, so it covers this month.
    if (start == null || end == null) return true;
    return !now.isBefore(start) && now.isBefore(end);
  }

  final monthly = [
    for (final b in d.budgets)
      if (b.repeatCycle == RepeatCycle.monthly &&
          b.currency.toUpperCase() == currency &&
          current(b))
        b,
  ];
  final overall = monthly
      .where((b) => b.categoryId == null && b.walletId == null)
      .firstOrNull;
  final picked = overall != null
      ? [overall]
      : [
          for (final b in monthly)
            if (b.categoryId != null) b,
        ];
  if (picked.isEmpty) return null;
  var limit = 0.0;
  double? spent = 0;
  for (final b in picked) {
    final p = d.budgetProgress[b.id];
    limit += p != null && p.limitMajor > 0 ? p.limitMajor : b.amount;
    spent = p == null || spent == null ? null : spent + p.spentMajor;
  }
  return (limit: limit, spent: spent);
}

/// Budget bounds: unix ms (like progress rows) or an ISO date.
DateTime? _budgetDate(String raw) {
  final ms = int.tryParse(raw);
  if (ms != null) return DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true);
  return DateTime.tryParse(raw);
}

class _ShoppingBody extends ConsumerWidget {
  const _ShoppingBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(shoppingListsControllerProvider);
    // The old active-list card's pick: the first active non-template
    // list, never a completed one or a template.
    final list = state.items
        .where((l) => l.status == ShoppingListStatus.active && !l.isTemplate)
        .firstOrNull;
    if (list == null) {
      return switch (state.status) {
        ShoppingListsStatus.initial ||
        ShoppingListsStatus.loading => const _Loading(),
        ShoppingListsStatus.failure => _Error(
          onRetry: () =>
              ref.read(shoppingListsControllerProvider.notifier).retry(),
        ),
        _ => _fit(
          _Big(
            l10n.homeWidgetOpen,
            l10n.dashboardNoActiveShoppingList,
            wide: wide,
          ),
        ),
      };
    }
    final left = (list.itemCount - list.checkedCount).clamp(0, list.itemCount);
    final names = wide
        ? [
            for (final i
                in ref
                        .watch(shoppingListPreviewProvider(list.id))
                        .valueOrNull ??
                    const [])
              if (!i.checked) i.name,
          ].take(homeListCap(context, 4)).join(', ')
        : '';
    final figure = _fit(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _Big(_count(context, left), l10n.homeShoppingLeft(left), wide: wide),
          if (names.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              names,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: hText(context, 14, color: context.glass.inkSoft),
            ),
          ],
        ],
      ),
    );
    if (!wide) return figure;
    // The old active-list card opened the list in one tap.
    return _Shortcuts(
      top: figure,
      links: [
        _Link(
          icon: HoomiModule.shopping.glyph,
          label: list.name,
          route: Routes.shoppingListDetail_(id: list.id),
        ),
      ],
    );
  }
}

class _MaintenanceBody extends ConsumerWidget {
  const _MaintenanceBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return _whenSection(
      ref.watch(dashboardControllerProvider.select((s) => s.maintenanceAlerts)),
      onRetry: () => ref
          .read(dashboardControllerProvider.notifier)
          .reloadMaintenanceAlerts(),
      (alerts) {
        final open =
            alerts
                .where(
                  (a) => a.completedDate == null && a.scheduledDate != null,
                )
                .toList()
              ..sort((a, b) => a.scheduledDate!.compareTo(b.scheduledDate!));
        if (open.isEmpty) {
          return _fit(
            _Big(
              l10n.homeTodayAllDone,
              l10n.dashboardMaintenanceEmptyTitle,
              wide: wide,
            ),
          );
        }
        final next = open.first;
        final days = daysUntilExpiry(next.scheduledDate!, DateTime.now());
        final when = switch (days) {
          < 0 => l10n.dashboardMaintenanceStatusOverdue,
          0 => l10n.dashboardUpcomingToday,
          1 => l10n.dashboardUpcomingTomorrow,
          final d => l10n.homeDays(d),
        };
        final figure = _fit(
          _Big(
            when,
            wide && next.itemName.isNotEmpty
                ? '${next.name} · ${next.itemName}'
                : next.name,
            wide: wide,
          ),
        );
        if (!wide) return figure;
        // The old alerts section opened the alert's item in one tap.
        return _Shortcuts(
          top: figure,
          links: [
            _Link(
              icon: HoomiModule.maintenance.glyph,
              label: next.name,
              route: Routes.maintenanceDetail_(id: next.id),
            ),
            if (next.itemId.isNotEmpty)
              _Link(
                icon: HoomiModule.inventory.glyph,
                label: next.itemName.isNotEmpty
                    ? next.itemName
                    : l10n.homeWidgetOpen,
                route: Routes.itemsDetail_(id: next.itemId),
              ),
          ],
        );
      },
    );
  }
}

class _InventoryBody extends ConsumerWidget {
  const _InventoryBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return _whenSection(
      ref.watch(dashboardControllerProvider.select((s) => s.stats)),
      onRetry: () =>
          ref.read(dashboardControllerProvider.notifier).reloadStats(),
      (stats) => _fit(
        _Big(
          _count(context, stats.totalItems),
          l10n.homeInventoryCaption(stats.totalItems),
          wide: wide,
        ),
      ),
    );
  }
}

class _LocationsBody extends ConsumerWidget {
  const _LocationsBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return _whenSection(
      ref.watch(dashboardControllerProvider.select((s) => s.stats)),
      onRetry: () =>
          ref.read(dashboardControllerProvider.notifier).reloadStats(),
      (stats) => _fit(
        _Big(
          _count(context, stats.totalLocations),
          l10n.homeRoomsCaption(stats.totalLocations),
          wide: wide,
        ),
      ),
    );
  }
}

class _CalendarBody extends ConsumerWidget {
  const _CalendarBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return _whenAsync(
      ref.watch(dashboardUpcomingProvider),
      onRetry: () => ref.invalidate(dashboardUpcomingProvider),
      (events) {
        final next = events.firstOrNull;
        final figure = _fit(
          next == null
              ? _Big(
                  l10n.homeWidgetNothingSoon,
                  l10n.dashboardUpcomingEmpty,
                  wide: wide,
                )
              : _Big(_dayLabel(context, next.date), next.title, wide: wide),
        );
        if (!wide) return figure;
        // The old Upcoming strip: each event opens its own page.
        return _Shortcuts(
          top: figure,
          links: [
            for (final e in events.take(homeListCap(context, 3)))
              _Link(icon: e.icon, label: e.title, route: e.route),
          ],
        );
      },
    );
  }
}

class _SubscriptionsBody extends ConsumerWidget {
  const _SubscriptionsBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return _whenAsync(
      ref.watch(subscriptionTrackerStatsProvider),
      onRetry: () => ref.invalidate(subscriptionTrackerStatsProvider),
      (stats) {
        final currency = stats.primaryCurrency;
        // The primary currency's total, like the module's own stats.
        final total = currency == null
            ? formatSubscriptionNumber(context, stats.monthlyTotal)
            : formatSubscriptionMoney(context, stats.monthlyTotal, currency);
        return _fit(
          _Big(
            total,
            wide
                ? l10n.homeSubsPayments(stats.activeCount)
                : l10n.homeSubsMonth,
            wide: wide,
          ),
        );
      },
    );
  }
}

class _UtilitiesBody extends ConsumerWidget {
  const _UtilitiesBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return _whenAsync(
      ref.watch(dashboardMeterRowsProvider),
      onRetry: () => ref.invalidate(dashboardMeterRowsProvider),
      (rows) {
        final row = rows
            .where((r) => r.meter.active && r.stats != null)
            .firstOrNull;
        if (row == null) {
          return _OpenBody(module: HoomiModule.utilities, wide: wide);
        }
        final consumed = NumberFormat.decimalPattern(
          Localizations.localeOf(context).toString(),
        )..maximumFractionDigits = 1;
        return _fit(
          _Big(
            '${consumed.format(row.stats!.consumed)} ${row.meter.unit}'.trim(),
            l10n.homeUtilitiesCaption(row.meter.name),
            wide: wide,
          ),
        );
      },
    );
  }
}

class _RecipesBody extends ConsumerWidget {
  const _RecipesBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    // The unfiltered picker list, like the old active-recipes card.
    final state = ref.watch(recipePickerControllerProvider);
    if (state.recipes.isEmpty) {
      if (state.status == RecipeListStatus.initial ||
          state.status == RecipeListStatus.loading) {
        return const _Loading();
      }
      if (state.status == RecipeListStatus.failure) {
        return _Error(
          onRetry: () =>
              ref.read(recipePickerControllerProvider.notifier).retry(),
        );
      }
    }
    bool isReady(RecipeOutSummary r) =>
        r.readiness?.status == RecipeReadinessStatus.ready;
    final ready = state.recipes.where(isReady).length;
    final figure = _fit(
      _Big(_count(context, ready), l10n.homeRecipesCaption(ready), wide: wide),
    );
    if (!wide) return figure;
    // The old active-recipes card opened each recipe in one tap; ready
    // ones first.
    return _Shortcuts(
      top: figure,
      links: [
        for (final r in [
          ...state.recipes.where(isReady),
          ...state.recipes.where((r) => !isReady(r)),
        ].take(homeListCap(context, 3)))
          _Link(
            icon: HoomiModule.recipes.glyph,
            label: r.name,
            route: Routes.recipesDetail_(id: r.id),
          ),
      ],
    );
  }
}

/// Low-stock supplies: the total and the first few names.
final homeLowSuppliesProvider =
    FutureProvider.autoDispose<SupplyItemPaginatedResult>((ref) {
      watchSuppliesDataChanges(ref);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ref
          .watch(suppliesRepositoryProvider)
          .fetchSupplyItems(
            const SupplyItemQuery(lowStock: true, pageSize: 4),
            cancelToken: cancelToken,
          );
    });

class _SuppliesBody extends ConsumerWidget {
  const _SuppliesBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return _whenAsync(
      ref.watch(homeLowSuppliesProvider),
      onRetry: () => ref.invalidate(homeLowSuppliesProvider),
      (page) => _fit(
        _Big(
          l10n.homeLowCount(page.total),
          page.items.isEmpty
              ? l10n.homeSuppliesStocked
              : page.items.map((s) => s.name).join(', '),
          wide: wide,
        ),
      ),
    );
  }
}

class _WardrobeBody extends ConsumerWidget {
  const _WardrobeBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final figure = _whenAsync(
      ref.watch(wardrobePickableItemsProvider),
      onRetry: () => ref.invalidate(wardrobePickableItemsProvider),
      (items) => _fit(
        _Big(
          _count(context, items.length),
          l10n.homeWardrobeCaption(items.length),
          wide: wide,
        ),
      ),
    );
    if (!wide) return figure;
    // The old Wardrobe card's links: log today's outfit, lending, and its
    // best cost-per-wear item. Until the summary loads there is no item
    // link (no flicker); when it fails or has no wear history yet, the first
    // wardrobe item stands in, so the link never just vanishes.
    final summary = ref.watch(wardrobeDashboardSummaryProvider);
    final best = summary.valueOrNull?.topCostPerWear.firstOrNull;
    final first = ref
        .watch(wardrobePickableItemsProvider)
        .valueOrNull
        ?.firstOrNull;
    final ({String id, String name})? item = best != null
        ? (id: best.itemId, name: best.name)
        : summary.isLoading || first == null
        ? null
        : (id: first.id, name: first.name);
    return _Shortcuts(
      top: figure,
      links: [
        _Link(
          icon: Icons.today_rounded,
          label: l10n.wardrobeHomeTodaysOutfit,
          route: Routes.wardrobeToday_,
        ),
        _Link(
          icon: Icons.swap_horiz_rounded,
          label: l10n.wardrobeLendingAction,
          route: Routes.wardrobeLending_,
        ),
        if (item != null)
          _Link(
            icon: HoomiModule.wardrobe.glyph,
            label: item.name,
            route: Routes.wardrobeItemDetail_(id: item.id),
          ),
      ],
    );
  }
}

class _PrintingBody extends ConsumerWidget {
  const _PrintingBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingSpoolsControllerProvider);
    if (state.allSpools.isEmpty) {
      if (state.status == PrintingSpoolsStatus.initial ||
          state.status == PrintingSpoolsStatus.loading) {
        return const _Loading();
      }
      if (state.status == PrintingSpoolsStatus.failure) {
        return _Error(
          onRetry: ref.read(printingSpoolsControllerProvider.notifier).load,
        );
      }
    }
    final lowSpools = state.lowStockSpools;
    if (lowSpools == null) return const _Loading();
    final low = lowSpools.length;
    final figure = _fit(
      _Big(l10n.homeLowCount(low), l10n.homePrintingCaption(low), wide: wide),
    );
    if (!wide) return figure;
    // The old spools card: add a spool, open one. Low spools come first.
    final seen = <String>{};
    final spools = [
      for (final s in [...lowSpools, ...state.allSpools])
        if (!s.archived && seen.add(s.id)) s,
    ].take(homeListCap(context, 2));
    return _Shortcuts(
      top: figure,
      links: [
        _Link(
          icon: Icons.add_rounded,
          label: l10n.printingAddSpoolTooltip,
          route: Routes.printingCreate_,
        ),
        for (final s in spools)
          _Link(
            icon: HoomiModule.printing.glyph,
            label: s.filament?.name ?? l10n.printingSpoolUnknownFilament,
            route: Routes.printingSpoolDetail_(id: s.id),
          ),
      ],
    );
  }
}

// ─── Legacy sections ──────────────────────────────────────────────────────────

/// An old-dashboard section inside a wide block, wired like the old
/// `DashboardScreen`. It never scrolls (the page keeps every drag and
/// pull-to-refresh): top-aligned, clipped, fading out at the bottom; the
/// block itself opens the full screen.
class LegacyHomeBody extends ConsumerWidget {
  const LegacyHomeBody({super.key, required this.id, required this.title});

  final String id;

  /// Feature name for the premium upsell.
  final String Function(AppLocalizations l10n) title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    void open(String route) => openModuleRoute(context, route);
    void reloadExpenses() => ref.invalidate(expensesDashboardRawProvider);

    /// Premium-gated like the old screen's `gatedSection`.
    Widget gated(Widget child) => SubscriptionGuard(
      requiredTier: SubscriptionTier.premium,
      featureName: title(l10n),
      child: child,
    );

    final Widget child = switch (id) {
      'reports.overview' => const _Analytics(),
      'utilities.meterSummary' => gated(const WidgetMeterSummary()),
      'utilities.consumptionTrend' => gated(const WidgetConsumptionTrend()),
      'utilities.costBreakdown' => gated(const WidgetCostBreakdown()),
      'utilities.ingestionHealth' => gated(const WidgetIngestionHealth()),
      'expenses.recentTransactions' => gated(
        RecentTransactionsWidget(
          onSeeAll: () => context.push(Routes.expensesTransactionsList_),
          onRetry: reloadExpenses,
        ),
      ),
      'expenses.lowBalance' => gated(const _LowBalance()),
      'expenses.budgetProgress' => gated(
        BudgetProgressWidget(
          onManage: () => context.push(Routes.expensesBudgets_),
          onRetry: reloadExpenses,
        ),
      ),
      'food.foodWarnings' => gated(const _FoodWarnings()),
      'food.recentFood' => gated(const PantryRecentFoodSection()),
      'inventory.recentItems' => _RecentItems(open: open),
      'inventory.homePulse' => _HomePulse(open: open),
      'inventory.stats' => _Stats(open: open),
      _ => const SizedBox.shrink(),
    };
    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (rect) => const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.white, Colors.white, Colors.transparent],
        stops: [0, 0.85, 1],
      ).createShader(rect),
      child: _fit(child),
    );
  }
}

/// Item analytics, fetched only when Reports is permitted (no 403s).
class _Analytics extends ConsumerWidget {
  const _Analytics();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final permitted = ref.watch(
      permittedModulesProvider.select(
        (m) => m.contains(HoomiModule.reports.id),
      ),
    );
    if (!permitted) {
      final l10n = AppLocalizations.of(context)!;
      return _Big('—', l10n.homeAnalyticsUnavailable, wide: true);
    }
    return SubscriptionGuard(
      requiredTier: SubscriptionTier.premium,
      featureName: AppLocalizations.of(context)!.homeLegacyAnalytics,
      child: const ReportsInsightsSection(),
    );
  }
}

/// [LowBalanceAlertWidget], or "All good" where it would render nothing.
class _LowBalance extends ConsumerWidget {
  const _LowBalance();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return _whenAsync(
      ref.watch(lowBalanceAlertsProvider),
      onRetry: () => ref.invalidate(expensesDashboardRawProvider),
      (alerts) => alerts.isEmpty
          ? _Big(l10n.homeAllGood, l10n.homeLowBalanceNone, wide: true)
          : const LowBalanceAlertWidget(),
    );
  }
}

/// [PantryFoodWarningsWidget], or "All good" where it would render nothing.
class _FoodWarnings extends ConsumerWidget {
  const _FoodWarnings();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return _whenAsync(
      ref.watch(dashboardFoodWarningsProvider),
      onRetry: () => ref.invalidate(dashboardFoodWarningsProvider),
      (warnings) => warnings.isEmpty
          ? _Big(l10n.homeAllGood, l10n.homeFoodWarningsNone, wide: true)
          : const PantryFoodWarningsWidget(),
    );
  }
}

class _RecentItems extends ConsumerWidget {
  const _RecentItems({required this.open});

  final void Function(String route) open;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(dashboardControllerProvider.notifier);
    return RecentItemsSection(
      section: ref.watch(
        dashboardControllerProvider.select((s) => s.recentItems),
      ),
      onRetry: controller.reloadRecentItems,
      onOpenItem: (itemId) => context.push(Routes.itemsDetail_(id: itemId)),
      onSeeAll: () => open(Routes.items_),
      onAddItem: () => context.push(Routes.itemsNew_),
    );
  }
}

class _HomePulse extends ConsumerWidget {
  const _HomePulse({required this.open});

  final void Function(String route) open;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(dashboardControllerProvider.select((s) => s.stats));
    final currency =
        ref.watch(
          collectionControllerProvider.select(
            (s) => s.groupInfo.valueOrNull?.currency,
          ),
        ) ??
        'USD';
    // Reports isn't always on; the card then opens the item list rather
    // than a route the disabled-module guard would bounce.
    final reports = ref.watch(
      permittedModulesProvider.select(
        (m) => m.contains(HoomiModule.reports.id),
      ),
    );
    return HomePulseCard(
      stats: stats.data,
      isLoading: !stats.hasData && !stats.isFailure,
      currency: currency,
      onTap: () => open(reports ? Routes.reports_ : Routes.items_),
    );
  }
}

class _Stats extends ConsumerWidget {
  const _Stats({required this.open});

  final void Function(String route) open;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dashboardControllerProvider);
    final controller = ref.read(dashboardControllerProvider.notifier);
    final maintenance = ref.watch(
      permittedModulesProvider.select(
        (m) => m.contains(HoomiModule.maintenance.id),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DashboardStatsGrid(
          statsSection: state.stats,
          maintenanceSection: state.maintenanceAlerts,
          showMaintenance: maintenance,
          onRetry: controller.reloadStats,
          onItemsTap: () => open(Routes.items_),
          onLocationsTap: () => open(Routes.locations_),
          onTagsTap: () => open(Routes.tags_),
          onMaintenanceTap: () => open(Routes.maintenance_),
        ),
        const SizedBox(height: 12),
        const GatedStatsSection(),
      ],
    );
  }
}
