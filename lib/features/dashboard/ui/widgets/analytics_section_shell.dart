import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/shimmer_box.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/dashboard_controller.dart'
    show DashboardSection, DashboardSectionStatus;
import 'dashboard_inline_error.dart';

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

  static const EdgeInsetsGeometry _bodyPadding = EdgeInsetsDirectional.fromSTEB(
    HoomiSpacing.md,
    0,
    HoomiSpacing.md,
    HoomiSpacing.md,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    Widget error() => Padding(
      padding: _bodyPadding,
      child: DashboardInlineError(
        message: l10n.analyticsSectionError,
        retryLabel: l10n.analyticsSectionRetry,
        onRetry: onRetry,
      ),
    );

    return HoomiCard(
      style: HoomiCardStyle.elevated,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              HoomiSpacing.md,
              HoomiSpacing.md,
              HoomiSpacing.md,
              HoomiSpacing.sm,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  child: Text(title, style: theme.textTheme.titleMedium),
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
          ?headerExtra,
          if (section.status == DashboardSectionStatus.empty)
            _SectionEmpty(message: emptyMessage)
          else if (section.isFailure && !section.hasData)
            error()
          else if (section.data != null)
            builder(section.data as T)
          else
            _AnalyticsSectionShimmer(height: shimmerHeight),
          if (section.isFailure && section.hasData) error(),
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
        margin: AnalyticsSectionShell._bodyPadding,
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
    final muted = theme.colorScheme.onSurfaceVariant;

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.sm,
        HoomiSpacing.md,
        HoomiSpacing.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.insights_outlined, size: 32, color: muted),
          if (message.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(color: muted),
            ),
          ],
        ],
      ),
    );
  }
}
