import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../l10n/app_localizations.dart';
import '../ui/widgets/dashboard_module_card.dart';
import 'utilities_dashboard_data.dart';

/// Loading / error / empty handling shared by the utilities dashboard
/// widgets; [builder] only ever sees a non-empty list of meters.
class UtilitiesDashboardAsync extends ConsumerWidget {
  const UtilitiesDashboardAsync({
    super.key,
    required this.builder,
    this.loadingHeight = 120,
  });

  final Widget Function(List<DashboardMeterRow> rows) builder;
  final double loadingHeight;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return ref
        .watch(dashboardMeterRowsProvider)
        .when(
          skipLoadingOnRefresh: true,
          skipLoadingOnReload: true,
          loading: () => DashboardCardLoading(height: loadingHeight),
          error: (_, _) => HoomiInlineErrorBanner(
            message: l10n.utilitiesErrorState,
            retryLabel: l10n.retry,
            onRetry: () => ref.invalidate(dashboardMeterRowsProvider),
          ),
          data: (rows) => rows.isEmpty
              ? DashboardCardMessage(
                  icon: Icons.speed_outlined,
                  message: l10n.utilitiesEmptyHeading,
                  actionLabel: l10n.utilitiesEmptyCta,
                  onAction: () => context.push(Routes.metersCreate_),
                )
              : builder(rows),
        );
  }
}

/// Small tinted status label (balance state, reading freshness). Wraps or
/// ellipsizes instead of forcing its parent row wider.
class UtilitiesStatusChip extends StatelessWidget {
  const UtilitiesStatusChip({
    super.key,
    required this.label,
    required this.color,
  });

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Darken the tone in light mode so the label keeps AA contrast.
    final foreground = theme.brightness == Brightness.light
        ? Color.lerp(color, theme.colorScheme.onSurface, 0.45)!
        : color;
    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.labelSmall?.copyWith(
          color: foreground,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
