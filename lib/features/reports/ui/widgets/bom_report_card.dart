import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../controllers/bom_report_controller.dart';

/// Bill of Materials card with a description and a Download CSV button.
class BomReportCard extends ConsumerWidget {
  const BomReportCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final state = ref.watch(bomReportControllerProvider);
    final notifier = ref.read(bomReportControllerProvider.notifier);

    return HoomiCard(
      style: HoomiCardStyle.elevated,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            l10n.reportsBomTitle,
            style: theme.textTheme.headlineLarge,
          ),
          const SizedBox(height: HoomiSpacing.xs),
          // Description
          Text(
            l10n.reportsBomDescription,
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: HoomiSpacing.md),

          // Download CSV button (reportsBomDownload)
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: state.isLoading ? null : notifier.download,
              child: state.isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.reportsBomDownload),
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
      ),
    );
  }
}

/// Inline error row: icon + message (no retry button for BOM — re-tap the
/// download button to retry).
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
