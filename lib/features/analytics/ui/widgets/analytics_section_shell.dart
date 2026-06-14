import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/shimmer_box.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dashboard/data/dashboard_controller.dart'
    show DashboardSection, DashboardSectionStatus;
import '../../../dashboard/ui/widgets/dashboard_inline_error.dart';

class AnalyticsSectionShell<T> extends StatelessWidget {
  const AnalyticsSectionShell({
    super.key,
    required this.title,
    required this.section,
    required this.builder,
    required this.onRetry,
    this.subtitle,
    this.emptyMessage = '',
    this.shimmerHeight = 200,
    this.headerExtra,
  });

  final String title;
  final DashboardSection<T> section;
  final Widget Function(T data) builder;
  final VoidCallback onRetry;
  final String? subtitle;
  final String emptyMessage;
  final double shimmerHeight;

  /// Optional widget rendered between the title/subtitle row and the
  /// status content branch (shimmer / data / error / empty).
  /// Use this for controls (e.g. period chips) that must remain visible
  /// and interactive even while the section is reloading.
  final Widget? headerExtra;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return HoomiCard(
      style: HoomiCardStyle.elevated,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              HoomiSpacing.md,
              HoomiSpacing.md,
              HoomiSpacing.md,
              HoomiSpacing.sm,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium,
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    subtitle!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (headerExtra != null) headerExtra!,
          if (section.status == DashboardSectionStatus.empty)
            _SectionEmpty(message: emptyMessage)
          else if (section.isFailure && !section.hasData)
            DashboardInlineError(
              message: l10n.analyticsSectionError,
              retryLabel: l10n.analyticsSectionRetry,
              onRetry: onRetry,
            )
          else if (section.data != null)
            builder(section.data as T)
          else
            _AnalyticsSectionShimmer(height: shimmerHeight),
          if (section.isFailure && section.hasData) ...[
            const SizedBox(height: HoomiSpacing.sm),
            DashboardInlineError(
              message: l10n.analyticsSectionError,
              retryLabel: l10n.analyticsSectionRetry,
              onRetry: onRetry,
            ),
          ],
        ],
      ),
    );
  }
}

class _AnalyticsSectionShimmer extends StatelessWidget {
  const _AnalyticsSectionShimmer({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ShimmerBox(
      baseColor: colorScheme.outlineVariant,
      highlightColor: colorScheme.surface,
      child: Container(
        height: height,
        margin: const EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          0,
          HoomiSpacing.md,
          HoomiSpacing.md,
        ),
        decoration: BoxDecoration(
          color: colorScheme.outlineVariant,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
      ),
    );
  }
}

class _SectionEmpty extends StatelessWidget {
  const _SectionEmpty({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        0,
        HoomiSpacing.md,
        HoomiSpacing.md,
      ),
      child: Center(
        child: Text(
          message,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
