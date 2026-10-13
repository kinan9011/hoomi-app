import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/utilities_dashboard_provider.dart';
import 'utilities_meter_card.dart';

class UtilitiesDashboardWidget extends ConsumerWidget {
  const UtilitiesDashboardWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);
    final async = ref.watch(utilitiesPrimaryMeterProvider);

    if (async.isLoading) {
      return const HoomiCard(
        child: SizedBox(height: 120, child: LoadingView()),
      );
    }

    if (async.hasError) {
      return HoomiCard(
        child: ErrorView(
          message: l10n.error,
          onRetry: () => ref.invalidate(utilitiesPrimaryMeterProvider),
          retryLabel: l10n.retry,
        ),
      );
    }

    final data = async.valueOrNull;
    if (data == null) return const SizedBox.shrink();

    return GestureDetector(
      onTap: () => context.push(Routes.meterDetail_(id: data.meter.id)),
      child: HoomiCard(
        child: _buildCardContent(context, data, l10n, colors, theme),
      ),
    );
  }

  Widget _buildCardContent(
    BuildContext context,
    PrimaryMeterData data,
    AppLocalizations l10n,
    HoomiColors colors,
    ThemeData theme,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.bolt_outlined, color: colors.accent, size: 20),
            const SizedBox(width: HoomiSpacing.xs),
            Text(
              data.meter.name,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            Icon(Icons.chevron_right, color: colors.inkMuted, size: 18),
          ],
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Wrap(
          spacing: HoomiSpacing.sm,
          runSpacing: HoomiSpacing.sm,
          children: [
            _MetricChip(
              label: l10n.utilitiesCostEngineConsumed,
              value: data.meterStats.consumed.toStringAsFixed(1),
              colors: colors,
            ),
            _MetricChip(
              label: l10n.utilitiesCostEngineCost,
              value: utilitiesMoney(
                context,
                data.meterStats.costToDate.total,
                data.meterStats.currency,
              ),
              colors: colors,
            ),
            if (data.meterStats.anomalies.isNotEmpty)
              _MetricChip(
                label: l10n.utilitiesCostEnginePrepayBalance,
                value: data.meterStats.anomalies.length.toString(),
                colors: colors,
              ),
          ],
        ),
      ],
    );
  }
}

class _MetricChip extends StatelessWidget {
  const _MetricChip({
    required this.label,
    required this.value,
    required this.colors,
  });

  final String label;
  final String value;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 11, color: colors.inkMuted)),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: colors.ink,
          ),
        ),
      ],
    );
  }
}
