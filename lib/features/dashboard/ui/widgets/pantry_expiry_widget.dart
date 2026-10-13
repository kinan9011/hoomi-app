import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/utils/calendar_days.dart';
import '../../../../core/widgets/inline_error_banner.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../food/models/food_models.dart';
import '../../data/dashboard_food_providers.dart';
import 'dashboard_module_card.dart';

/// Food that is expired or expires within the next 7 days, soonest first.
class PantryExpiryWidget extends ConsumerWidget {
  const PantryExpiryWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(dashboardExpiringFoodProvider);
    // Tells an empty pantry ("add an item") apart from "nothing expiring".
    final pantryEmpty =
        ref.watch(dashboardRecentFoodProvider).valueOrNull?.total == 0;

    return DashboardModuleCard(
      icon: Icons.event_busy_outlined,
      title: l10n.dashboardPantryExpiryTitle,
      actionLabel: l10n.dashboardSeeAll,
      onAction: () => context.go(Routes.pantryFood_),
      child: async.when(
        skipLoadingOnRefresh: true,
        skipLoadingOnReload: true,
        loading: () => const DashboardCardLoading(),
        error: (_, _) => HoomiInlineErrorBanner(
          message: l10n.analyticsSectionError,
          retryLabel: l10n.commonRetry,
          onRetry: () => ref.invalidate(dashboardExpiringFoodProvider),
        ),
        data: (expiring) {
          if (expiring.isEmpty && pantryEmpty) {
            return DashboardCardMessage(
              icon: Icons.kitchen_outlined,
              message: l10n.foodItemsEmpty,
              actionLabel: l10n.foodAddItem,
              onAction: () => context.push(Routes.pantryFoodNew_),
            );
          }
          if (expiring.isEmpty) {
            return DashboardCardMessage(
              icon: Icons.check_circle_outline,
              iconColor: Theme.of(context).extension<HoomiColors>()!.success,
              message: l10n.dashboardPantryExpiryEmpty,
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < expiring.length; i++) ...[
                if (i > 0) const SizedBox(height: HoomiSpacing.xs),
                _ExpiryRow(
                  item: expiring[i],
                  onTap: () => context.push(
                    Routes.pantryFoodDetail_(id: expiring[i].id),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _ExpiryRow extends StatelessWidget {
  const _ExpiryRow({required this.item, required this.onTap});

  final FoodItemOut item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final days = daysUntilExpiry(item.expiryDate!, DateTime.now());
    final tone = days < 0 ? colors.danger : colors.warning;
    // Darken the semantic tone in light mode so the label keeps AA contrast.
    final foreground = theme.brightness == Brightness.light
        ? Color.lerp(tone, colors.ink, 0.55)!
        : tone;
    final label = switch (days) {
      < 0 => l10n.foodBatchExpired,
      0 => l10n.foodBatchExpiresToday,
      1 => l10n.foodBatchExpiresTomorrow,
      _ => l10n.foodBatchExpiresInDays(days),
    };

    return Semantics(
      button: true,
      label: '${item.name}, $label',
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              vertical: HoomiSpacing.xs,
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: tone.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  ),
                  child: Icon(
                    days < 0 ? Icons.event_busy_outlined : Icons.event_outlined,
                    size: 20,
                    color: foreground,
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: foreground,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: HoomiSpacing.xs),
                Icon(Icons.chevron_right, color: colors.inkMuted),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
