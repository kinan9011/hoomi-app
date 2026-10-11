import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/inline_error_banner.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/wardrobe_dashboard_summary_provider.dart';
import '../../models/wardrobe_core_models.dart' show WardrobeCostPerWearRow;
import '../../models/wardrobe_lifecycle_models.dart' show WardrobeLendingDetail;
import '../items/wardrobe_item_format.dart';

/// Home-dashboard card for the Wardrobe module: today's worn count, up to 3
/// lendings due back, and the top 3 items by cost-per-wear. Every row links
/// into Wardrobe or the underlying (host) item; nothing here mutates state.
class WardrobeDashboardCard extends ConsumerWidget {
  const WardrobeDashboardCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final async = ref.watch(wardrobeDashboardSummaryProvider);

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(Icons.checkroom_outlined, color: colors.accent, size: 20),
              const SizedBox(width: HoomiSpacing.xs),
              Expanded(
                child: Text(
                  l10n.wardrobeModule,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Flexible(
                child: TextButton(
                  onPressed: () => context.push(Routes.wardrobeToday_),
                  child: Text(
                    l10n.wardrobeDetailLogWearAction,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          async.when(
            data: (summary) => _Content(summary: summary, colors: colors),
            loading: () => const SizedBox(height: 96, child: LoadingView()),
            error: (e, st) => HoomiInlineErrorBanner(
              message: l10n.wardrobeDashboardLoadError,
              retryLabel: l10n.retry,
              onRetry: () => ref.invalidate(wardrobeDashboardSummaryProvider),
            ),
          ),
        ],
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({required this.summary, required this.colors});

  final WardrobeDashboardSummary summary;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();

    final hasLending = summary.dueLendings.isNotEmpty;
    final hasCostPerWear = summary.topCostPerWear.isNotEmpty;

    if (!hasLending && !hasCostPerWear && summary.todayWornCount == 0) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
        child: Text(
          l10n.wardrobeDashboardWidgetEmpty,
          style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.wardrobeDashboardWidgetWornToday(summary.todayWornCount),
          style: theme.textTheme.bodyMedium,
        ),
        if (hasLending) ...[
          const SizedBox(height: HoomiSpacing.md),
          Text(
            l10n.wardrobeDashboardWidgetLendingDue,
            style: theme.textTheme.labelLarge,
          ),
          for (final lending in summary.dueLendings)
            _LendingRow(lending: lending, colors: colors),
        ],
        if (hasCostPerWear) ...[
          const SizedBox(height: HoomiSpacing.md),
          Text(
            l10n.wardrobeDashboardWidgetTopCostPerWear,
            style: theme.textTheme.labelLarge,
          ),
          for (final row in summary.topCostPerWear)
            _CostPerWearRow(row: row, colors: colors, locale: locale),
        ],
      ],
    );
  }
}

class _LendingRow extends StatelessWidget {
  const _LendingRow({required this.lending, required this.colors});

  final WardrobeLendingDetail lending;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final overdue =
        lending.nextReminderAt != null &&
        lending.nextReminderAt!.isBefore(DateTime.now());

    return InkWell(
      onTap: () => context.push(Routes.wardrobeLending_),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
        child: Row(
          children: [
            Icon(
              overdue
                  ? Icons.warning_amber_outlined
                  : Icons.swap_horiz_outlined,
              size: 18,
              color: overdue ? colors.danger : colors.inkMuted,
            ),
            const SizedBox(width: HoomiSpacing.xs),
            Expanded(
              child: Text(
                lending.itemId,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: overdue ? colors.danger : null),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CostPerWearRow extends StatelessWidget {
  const _CostPerWearRow({
    required this.row,
    required this.colors,
    required this.locale,
  });

  final WardrobeCostPerWearRow row;
  final HoomiColors colors;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final label = formatWardrobeMoney(
      row.costPerWearMinor,
      row.currency,
      locale,
    );

    return InkWell(
      onTap: () => context.push(Routes.itemsDetail_(id: row.itemId)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
        child: Row(
          children: [
            Expanded(
              child: Text(
                row.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (label != null)
              Text(label, style: TextStyle(color: colors.inkSoft)),
          ],
        ),
      ),
    );
  }
}
