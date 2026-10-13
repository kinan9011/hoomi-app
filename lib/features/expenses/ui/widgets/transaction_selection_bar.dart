import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';

/// One UI compliant bottom action bar for multi-selection mode.
class TransactionSelectionBar extends StatelessWidget {
  const TransactionSelectionBar({
    super.key,
    required this.selectedCount,
    required this.onClear,
    required this.onDelete,
  });

  final int selectedCount;
  final VoidCallback onClear;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final hasSelection = selectedCount > 0;
    final l10n = AppLocalizations.of(context)!;
    final colors =
        Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;

    return HoomiOneUiBottomActionBar(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiOneUi.minimumSideMargin,
          vertical: HoomiSpacing.xs,
        ),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.close),
              tooltip: l10n.expensesTransactionsAllClear,
              onPressed: onClear,
            ),
            const SizedBox(width: HoomiSpacing.xs),
            Expanded(
              child: Text(
                l10n.expensesTransactionsAllSelected(selectedCount),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: HoomiOneUi.mainList(
                  context,
                )?.copyWith(fontWeight: FontWeight.w700, color: colors.ink),
              ),
            ),
            const SizedBox(width: HoomiSpacing.xs),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: colors.danger,
                foregroundColor: colors.accentInk,
              ),
              icon: const Icon(Icons.delete_outline, size: 18),
              label: Text(
                l10n.expensesTransactionsAllDeleteSelected(selectedCount),
              ),
              onPressed: hasSelection ? onDelete : null,
            ),
          ],
        ),
      ),
    );
  }
}
