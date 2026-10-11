import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../controllers/bom_report_controller.dart';

/// Bill of Materials card with a 48dp accent icon circle and Export button.
class BomReportCard extends ConsumerWidget {
  const BomReportCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final state = ref.watch(bomReportControllerProvider);
    final notifier = ref.read(bomReportControllerProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          decoration: BoxDecoration(
            color: colors.surfaceAlt,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          child: Row(
            children: [
              // Icon circle
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: colors.accentSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.list_alt_outlined,
                  color: colors.accent,
                  size: 24,
                ),
              ),
              const SizedBox(width: HoomiSpacing.md),
              // Text column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.reportsBomTitle,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: colors.ink,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      l10n.reportsBomDescription,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: colors.inkSoft,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              // Action button
              Flexible(
                child: FilledButton(
                  onPressed: state.isLoading ? null : notifier.download,
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.accent,
                    foregroundColor: colors.accentInk,
                  ),
                  child: state.isLoading
                      ? SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: colors.accentInk,
                          ),
                        )
                      : Text(
                          l10n.reportsBomDownload,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                ),
              ),
            ],
          ),
        ),

        // Inline error row
        if (state.error != null) ...[
          const SizedBox(height: HoomiSpacing.sm),
          _InlineErrorRow(
            message: l10n.reportsBomError,
            onRetry: notifier.download,
          ),
        ],
      ],
    );
  }
}

/// Inline error row: icon + message (re-tap the download button to retry).
class _InlineErrorRow extends StatelessWidget {
  const _InlineErrorRow({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dangerColor = theme.colorScheme.error;

    return Row(
      children: [
        Icon(Icons.error_outline, size: 16, color: dangerColor),
        const SizedBox(width: HoomiSpacing.xs),
        Expanded(
          child: Text(
            message,
            style: theme.textTheme.bodySmall?.copyWith(color: dangerColor),
          ),
        ),
      ],
    );
  }
}
