import 'package:flutter/material.dart';

import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';

/// Multi-select bar (`GlassCard`): count, Clear, Select all, danger Delete,
/// primary "Bulk edit…".
class BulkSelectionBar extends StatelessWidget {
  const BulkSelectionBar({
    super.key,
    required this.selectedCount,
    required this.onClearSelection,
    this.onChooseAction,
    this.onSelectAll,
    this.onDelete,
    this.onExport,
    this.isBusy = false,
  });

  final int selectedCount;
  final VoidCallback onClearSelection;

  /// Opens the bulk edit sheet; hidden when null (no edit rights).
  final VoidCallback? onChooseAction;

  /// Shown when non-null; hosts hide it once everything loaded is selected.
  final VoidCallback? onSelectAll;
  final VoidCallback? onDelete;

  /// "Export selected" on the bar itself, for hosts without the bulk sheet.
  final VoidCallback? onExport;

  /// Disables the actions while a bulk operation runs.
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    VoidCallback? busy(VoidCallback? f) => isBusy ? null : f;

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.itemsSelectedCount(selectedCount),
                  style: hText(context, 16, weight: FontWeight.w800),
                ),
              ),
              if (isBusy)
                const SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
            ],
          ),
          const SizedBox(height: 10),
          // Wrap, not Row: at 320dp / 2x text the buttons drop to a new line
          // instead of squeezing their labels.
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              HButton.ghost(
                label: l10n.commonClear,
                onPressed: busy(onClearSelection),
              ),
              if (onSelectAll != null)
                HButton.ghost(
                  label: l10n.itemsListSelectAll,
                  onPressed: busy(onSelectAll),
                ),
              if (onDelete != null)
                HButton.danger(
                  label: l10n.itemsListBulkDelete,
                  onPressed: busy(onDelete),
                ),
              if (onExport != null)
                HButton.glass(
                  icon: Icons.download_rounded,
                  label: l10n.itemsBulkExportSelected,
                  onPressed: busy(onExport),
                ),
              if (onChooseAction != null)
                HButton(
                  label: l10n.itemsListBulkEdit,
                  onPressed: busy(onChooseAction),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
