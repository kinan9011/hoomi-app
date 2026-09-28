// Wardrobe duplicate & similarity check section widget (Phase 5).
//
// Embedded into WardrobeItemDetailScreen to check for exact and perceptual
// duplicate candidates with signal-level dismissal.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/hoomi_colors.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/hoomi_card.dart';
import '../../../../../core/widgets/inline_error_banner.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../controllers/wardrobe_dedup_controller.dart';
import '../../../models/wardrobe_secondary_models.dart';

class WardrobeDedupSection extends ConsumerWidget {
  const WardrobeDedupSection({
    required this.itemId,
    required this.isOwner,
    super.key,
  });

  final String itemId;
  final bool isOwner;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(wardrobeDedupCompareControllerProvider(itemId));
    final controller = ref.read(
      wardrobeDedupCompareControllerProvider(itemId).notifier,
    );

    final matches = state.matches;

    return HoomiCard(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.copy_all_outlined, size: 20),
                const SizedBox(width: HoomiSpacing.xs),
                Text(
                  l10n.wardrobeDedupHeading,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            if (state.status == WardrobeDedupCompareStatus.initial) ...[
              Text(
                'Scan your wardrobe to detect potential duplicate items.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              FilledButton.icon(
                icon: const Icon(Icons.search, size: 16),
                label: Text(l10n.wardrobeDedupCheckAction),
                onPressed: controller.compare,
              ),
            ] else if (state.status == WardrobeDedupCompareStatus.loading) ...[
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(HoomiSpacing.md),
                  child: CircularProgressIndicator(),
                ),
              ),
            ] else if (state.status == WardrobeDedupCompareStatus.failure) ...[
              HoomiInlineErrorBanner(
                message: l10n.wardrobeDedupCompareError,
                retryLabel: l10n.retry,
                onRetry: controller.compare,
              ),
            ] else if (matches.isEmpty) ...[
              Text(
                l10n.wardrobeDedupNoMatches,
                style: TextStyle(color: colors.success),
              ),
            ] else ...[
              for (final m in matches)
                Padding(
                  padding: const EdgeInsets.only(bottom: HoomiSpacing.xs),
                  child: HoomiCard(
                    child: Padding(
                      padding: const EdgeInsets.all(HoomiSpacing.sm),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.wardrobeDedupMatchFound(m.candidateName),
                                  style: Theme.of(context).textTheme.titleSmall
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                if (m.signalKind ==
                                    WardrobeDedupSignalKind.exact)
                                  const Chip(
                                    label: Text('Exact match'),
                                    visualDensity: VisualDensity.compact,
                                  ),
                              ],
                            ),
                          ),
                          if (m.isDismissed)
                            Chip(
                              label: Text(l10n.wardrobeDedupDismissedBadge),
                              visualDensity: VisualDensity.compact,
                            )
                          else if (isOwner)
                            TextButton(
                              onPressed: () => controller.dismissMatch(
                                candidateItemId: m.candidateId,
                                signalKind: m.signalKind,
                              ),
                              child: Text(l10n.wardrobeDedupDismissAction),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
