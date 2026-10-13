import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/appearance_notifier.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/inline_error_banner.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/printing_spools_controller.dart';
import '../../models/printing_models.dart';

/// Dashboard widget showing up to 4 active (non-archived) spools with
/// mini weight gauges.
///
/// Intended to be wrapped in [SubscriptionGuard] by the dashboard screen.
class PrintingSpoolsWidget extends ConsumerWidget {
  const PrintingSpoolsWidget({super.key});

  // Optional app bar integration placeholders:
  // final bool showAppBar;
  // this.showAppBar = true,
  // appBar: showAppBar ? _buildAppBar(context) : null,

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(printingSpoolsControllerProvider);
    final appearance = ref.watch(appearanceNotifierProvider);

    // Filter to active (non-archived) spools, cap at 4
    final activeSpools = state.allSpools
        .where((s) => !s.archived)
        .take(4)
        .toList(growable: false);

    // 1. Loading State
    if (state.status == PrintingSpoolsStatus.initial ||
        (state.status == PrintingSpoolsStatus.loading &&
            activeSpools.isEmpty)) {
      return const HoomiCard(
        child: SizedBox(height: 140, child: LoadingView()),
      );
    }

    // 2. Error State
    if (state.status == PrintingSpoolsStatus.failure && activeSpools.isEmpty) {
      return HoomiCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(context, colors, l10n),
            const SizedBox(height: HoomiSpacing.md),
            HoomiInlineErrorBanner(
              message: l10n.printingSpoolsWidgetError,
              retryLabel: l10n.retry,
              onRetry: ref.read(printingSpoolsControllerProvider.notifier).load,
            ),
          ],
        ),
      );
    }

    // 3. Empty State
    if (activeSpools.isEmpty) {
      return HoomiCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(context, colors, l10n),
            const SizedBox(height: HoomiSpacing.md),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.print_outlined,
                      size: 48,
                      color: colors.inkMuted.withValues(alpha: 0.5),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    Text(
                      l10n.printingSpoolsWidgetEmpty,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    FilledButton.icon(
                      onPressed: () => context.push(Routes.printingCreate_),
                      icon: const Icon(Icons.add),
                      label: Text(l10n.printingAddSpoolTooltip),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

    // 4. Content State
    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeader(context, colors, l10n),
          const SizedBox(height: HoomiSpacing.md),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: activeSpools.length,
            separatorBuilder: (context, index) =>
                const SizedBox(height: HoomiSpacing.xs),
            itemBuilder: (context, index) {
              final spool = activeSpools[index];
              return _SpoolMiniRow(
                spool: spool,
                colors: colors,
                appearance: appearance,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    HoomiColors colors,
    AppLocalizations l10n,
  ) {
    return Row(
      children: [
        Icon(Icons.print_outlined, color: colors.accent, size: 20),
        const SizedBox(width: HoomiSpacing.xs),
        Expanded(
          child: Text(
            l10n.printingSpoolsWidgetHeader,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        IconButton(
          tooltip: l10n.printingSpoolsWidgetViewAll,
          icon: const Icon(Icons.arrow_forward_ios, size: 16),
          onPressed: () => context.go(Routes.printingRoot_),
        ),
      ],
    );
  }
}

// ─── Mini row for a single spool ─────────────────────────────────────────────

class _SpoolMiniRow extends StatelessWidget {
  const _SpoolMiniRow({
    required this.spool,
    required this.colors,
    required this.appearance,
  });

  final SpoolOut spool;
  final HoomiColors colors;
  final AppearanceState appearance;

  @override
  Widget build(BuildContext context) {
    // WR-01: Robust hex color parsing — handles no-# prefix, 6 and 8 char forms.
    Color swatchColor = colors.info;
    final colorsList = spool.filament?.colors ?? const <String>[];
    final colorHex = colorsList.isNotEmpty ? colorsList.first : null;
    if (colorHex != null && colorHex.isNotEmpty) {
      final h = colorHex.trim().startsWith('#')
          ? colorHex.trim().substring(1)
          : colorHex.trim();
      if (h.length == 6 || h.length == 8) {
        try {
          swatchColor = Color(int.parse(h.length == 6 ? 'FF$h' : h, radix: 16));
        } catch (e) {
          printLog('[PrintingSpoolsWidget] loading spool color failed: $e');
        }
      }
    }

    final filamentName =
        spool.filament?.name ??
        AppLocalizations.of(context)!.printingSpoolUnknownFilament;

    return Semantics(
      label: AppLocalizations.of(context)!.printingSpoolCardSemanticsRemaining(
        filamentName,
        spool.weightRemaining.toStringAsFixed(0),
      ),
      child: InkWell(
        onTap: () => context.push(Routes.printingSpoolDetail_(id: spool.id)),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: appearance.density.rowPad,
            horizontal: HoomiSpacing.xs,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: swatchColor,
                  border: Border.all(color: colors.hairlineSoft, width: 1.0),
                ),
              ),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Text(
                  filamentName,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: colors.ink),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: HoomiSpacing.md),
              _SpoolMiniGauge(
                remaining: spool.weightRemaining,
                total: spool.weightTotal,
                colors: colors,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Mini weight gauge for dashboard presentation ───────────────────────────

class _SpoolMiniGauge extends StatelessWidget {
  const _SpoolMiniGauge({
    required this.remaining,
    required this.total,
    required this.colors,
  });

  final double remaining;
  final double total;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final ratio = total > 0 ? (remaining / total).clamp(0.0, 1.0) : 0.0;

    Color gaugeColor;
    if (total <= 0) {
      gaugeColor = colors.success;
    } else if (ratio > 0.50) {
      gaugeColor = colors.success;
    } else if (ratio >= 0.10) {
      gaugeColor = colors.warning;
    } else {
      gaugeColor = colors.danger;
    }

    final textStyle = Theme.of(context).textTheme.bodySmall?.copyWith(
      fontWeight: FontWeight.w600,
      color: colors.inkSoft,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '${remaining.toStringAsFixed(0)}g / ${total.toStringAsFixed(0)}g',
          style: textStyle,
        ),
        const SizedBox(height: 4),
        Container(
          width: 80,
          height: 6,
          decoration: BoxDecoration(
            color: colors.surfaceAlt,
            borderRadius: BorderRadius.circular(3),
          ),
          clipBehavior: Clip.antiAlias,
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: FractionallySizedBox(
              widthFactor: ratio,
              child: Container(color: gaugeColor),
            ),
          ),
        ),
      ],
    );
  }
}
