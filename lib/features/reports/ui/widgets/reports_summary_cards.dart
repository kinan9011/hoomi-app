import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/generated/manifest.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../dashboard/data/analytics_controller.dart';
import '../../../dashboard/data/dashboard_controller.dart'
    show DashboardSection;
import '../../../dashboard/models/analytics_models.dart';
import '../../../dashboard/ui/widgets/analytics_chart_utils.dart';
import '../../../dashboard/ui/widgets/analytics_section_shell.dart';
import '../../../expenses/data/budget_progress_controller.dart';
import '../../../expenses/data/expenses_repository.dart';
import '../../../expenses/models/expenses_models.dart';
import '../../../expenses/models/expenses_money.dart';
import '../../../items/models/item_models.dart' show ItemSummary;
import '../../../locations/ui/widgets/room_identity.dart';
import '../../../settings/controllers/active_group_notifier.dart';

/// "What your things are worth" (`hoomi-screens3.jsx:213`): item value per
/// location as horizontal bars in the room's hue, from the value-by-location
/// analytics.
class ReportsWorthCard extends ConsumerWidget {
  const ReportsWorthCard({super.key, required this.currencyCode});

  /// Household currency; item values carry none of their own.
  final String? currencyCode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final section = ref.watch(
      analyticsControllerProvider.select((s) => s.locationStats),
    );
    final money = analyticsMoneyFormat(
      Localizations.localeOf(context).toString(),
      currencyCode,
    );
    final stats = [
      for (final s in section.data ?? const <LocationStat>[])
        if (s.total.isFinite && s.total > 0) s,
    ]..sort((a, b) => b.total.compareTo(a.total));
    final total = stats.fold<double>(0, (sum, s) => sum + s.total);

    return AnalyticsSectionShell<List<LocationStat>>(
      title: l10n.reportsGlassWorthTitle,
      subtitle: stats.isEmpty
          ? null
          : l10n.reportsGlassWorthSubtitle(money.format(total)),
      // Nothing worth drawing a bar for reads as empty, not as a blank card.
      section: section.hasData && stats.isEmpty
          ? DashboardSection.empty(data: const [])
          : section,
      onRetry: ref
          .read(analyticsControllerProvider.notifier)
          .reloadLocationStats,
      emptyMessage: l10n.analyticsLocationEmpty,
      builder: (_) => Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 12),
        child: Column(
          children: [
            for (final s in stats)
              _WorthBar(
                name: s.name,
                amount: money.format(s.total),
                share: s.total / stats.first.total,
                hue: roomHue(s.id),
              ),
          ],
        ),
      ),
    );
  }
}

class _WorthBar extends StatelessWidget {
  const _WorthBar({
    required this.name,
    required this.amount,
    required this.share,
    required this.hue,
  });

  final String name;
  final String amount;
  final double share;
  final double hue;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: hText(context, 14, weight: FontWeight.w700),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  amount,
                  style: hText(
                    context,
                    13.5,
                    weight: FontWeight.w700,
                    color: g.inkSoft,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ExcludeSemantics(
              child: HBar(value: share, hue: hue, height: 12),
            ),
          ],
        ),
      ),
    );
  }
}

/// Budgets of the active collection; refetched on group switch and dropped
/// with the screen. Read-only use of the expenses repository.
final reportsBudgetsProvider = FutureProvider.autoDispose<List<BudgetOut>>((
  ref,
) {
  ref.watch(activeGroupIdProvider);
  return ref.read(expensesRepositoryProvider).fetchBudgets();
});

/// Whether "Spending this month" has anything to show for [budgets]: a
/// monthly budget, or a failed first load (error + retry). Loading and
/// "no monthly budget" leave the card out of the grid entirely.
bool reportsSpendingVisible(AsyncValue<List<BudgetOut>> budgets) =>
    (budgets.hasError && !budgets.hasValue) ||
    (budgets.valueOrNull ?? const <BudgetOut>[]).any(
      (b) => b.repeatCycle == RepeatCycle.monthly,
    );

/// "Spending this month" (`hoomi-screens3.jsx:220`): spent per monthly
/// budget with a bar against its limit. Each budget keeps its own currency —
/// nothing is summed. Hidden while loading and when there is no monthly
/// budget; the section only builds it when Expenses is usable and
/// [reportsSpendingVisible].
class ReportsSpendingCard extends ConsumerWidget {
  const ReportsSpendingCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final budgets = ref.watch(reportsBudgetsProvider);
    final monthly = [
      for (final b in budgets.valueOrNull ?? const <BudgetOut>[])
        if (b.repeatCycle == RepeatCycle.monthly) b,
    ];
    // The section only builds this card when [reportsSpendingVisible].
    if (!reportsSpendingVisible(budgets)) return const SizedBox.shrink();
    final DashboardSection<List<BudgetOut>> section =
        budgets.hasError && !budgets.hasValue
        ? DashboardSection.failure(budgets.error!)
        : DashboardSection.loaded(monthly);
    return AnalyticsSectionShell<List<BudgetOut>>(
      title: l10n.reportsGlassSpendingTitle,
      subtitle: l10n.reportsGlassSpendingSubtitle,
      section: section,
      onRetry: () => ref.invalidate(reportsBudgetsProvider),
      builder: (data) => Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 12, 8),
        child: Column(children: [for (final b in data) _BudgetRow(budget: b)]),
      ),
    );
  }
}

class _BudgetRow extends ConsumerWidget {
  const _BudgetRow({required this.budget});

  final BudgetOut budget;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final g = context.glass;
    final progress = ref.watch(budgetProgressControllerProvider(budget.id));
    final p = progress.progress;
    final ratio = p == null || p.limitMajor <= 0
        ? 0.0
        : p.spentMajor / p.limitMajor;
    final over = p != null && p.limitMajor > 0 && p.spentMajor > p.limitMajor;
    final amount = p == null
        ? (progress.status == BudgetProgressStatus.error ? '—' : '')
        : formatExpensesMoney(context, p.spentMajor, currency: p.currency);

    return MergeSemantics(
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () =>
              context.push(Routes.expensesBudgetDetail_(budgetId: budget.id)),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          budget.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: hText(context, 14, weight: FontWeight.w700),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        amount,
                        style: hText(
                          context,
                          14,
                          weight: FontWeight.w700,
                          color: over ? g.danger.fg : g.inkSoft,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ExcludeSemantics(
                    child: HBar(
                      value: ratio,
                      hue: HoomiModule.expenses.hue,
                      height: 8,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// "Warranties ending soon" (`hoomi-screens3.jsx:226`): the upcoming
/// warranties as item rows that open the item.
class ReportsWarrantiesCard extends ConsumerWidget {
  const ReportsWarrantiesCard({super.key});

  static const _maxItems = 10;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final section = ref.watch(
      analyticsControllerProvider.select((s) => s.warrantyExpiring),
    );
    final dates = DateFormat.yMMMd(Localizations.localeOf(context).toString());

    String subtitle(ItemSummary item) {
      final expires = item.warrantyExpires;
      if (expires == null) return '';
      final now = DateTime.now();
      final days = DateTime(
        expires.year,
        expires.month,
        expires.day,
      ).difference(DateTime(now.year, now.month, now.day)).inDays;
      final left = days < 0
          ? l10n.dashboardWarrantyExpired
          : l10n.dashboardWarrantyDaysLeft(days);
      return '${l10n.reportsGlassWarrantyUntil(dates.format(expires))} · $left';
    }

    return AnalyticsSectionShell<List<ItemSummary>>(
      title: l10n.reportsGlassWarrantiesTitle,
      subtitle: l10n.analyticsWarrantyExpiringSubtitle,
      section: section,
      onRetry: ref
          .read(analyticsControllerProvider.notifier)
          .reloadWarrantyExpiring,
      emptyMessage: l10n.analyticsWarrantyExpiringEmpty,
      builder: (items) => Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 12, 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, item) in items.take(_maxItems).indexed)
              HRow(
                divider: i > 0,
                onTap: () => context.push(Routes.itemsDetail_(id: item.id)),
                leading: HThumb(
                  icon: Icons.verified_user_outlined,
                  hue: HoomiModule.inventory.hue,
                  size: 40,
                ),
                title: Text(item.name),
                subtitle: Text(subtitle(item)),
                // Mirrors itself in RTL (matchTextDirection).
                trailing: Icon(Icons.chevron_right_rounded, color: g.inkMuted),
              ),
          ],
        ),
      ),
    );
  }
}
