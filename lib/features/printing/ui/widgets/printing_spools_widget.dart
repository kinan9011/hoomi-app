import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/printing_spools_controller.dart';
import '../../models/printing_models.dart';
import 'printing_weight_gauge.dart';

/// Dashboard widget showing up to 4 active (non-archived) spools with
/// mini weight gauges.
///
/// Intended to be wrapped in [SubscriptionGuard] by the dashboard screen.
class PrintingSpoolsWidget extends ConsumerWidget {
  const PrintingSpoolsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(printingSpoolsControllerProvider);

    // Filter to active (non-archived) spools, cap at 4
    final activeSpools = state.allSpools
        .where((s) => !s.archived)
        .take(4)
        .toList(growable: false);

    if (activeSpools.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Center(
          child: Text(
            l10n.printingSpoolsWidgetEmpty,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colors.inkMuted,
                ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header row
        Row(
          children: [
            Icon(Icons.print_outlined, color: colors.accent, size: 20),
            const SizedBox(width: HoomiSpacing.xs),
            Text(
              l10n.printingSpoolsWidgetHeader,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            TextButton(
              onPressed: () => context.push(AppRoutes.threeDPrinting),
              child: Text(l10n.printingSpoolsWidgetViewAll),
            ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.sm),
        // Spool rows
        for (final spool in activeSpools) ...[
          _SpoolMiniRow(spool: spool, colors: colors),
          const SizedBox(height: HoomiSpacing.xs),
        ],
      ],
    );
  }
}

// ─── Mini row for a single spool ─────────────────────────────────────────────

class _SpoolMiniRow extends StatelessWidget {
  const _SpoolMiniRow({
    required this.spool,
    required this.colors,
  });

  final SpoolOut spool;
  final HoomiColors colors;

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
          swatchColor = Color(
              int.parse(h.length == 6 ? 'FF$h' : h, radix: 16));
        } catch (e) {
          printLog('[PrintingSpoolsWidget] loading spools failed: $e');
        }
      }
    }

    final filamentName = spool.filament?.name ?? 'Unknown filament';

    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: swatchColor,
          ),
        ),
        const SizedBox(width: HoomiSpacing.sm),
        Expanded(
          child: Text(
            filamentName,
            style: Theme.of(context).textTheme.bodyMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        SizedBox(
          width: 80,
          child: PrintingWeightGauge(
            remaining: spool.weightRemaining,
            initial: spool.weightTotal,
          ),
        ),
      ],
    );
  }
}
