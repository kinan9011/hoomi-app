import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';

class BulkSelectionBar extends StatelessWidget {
  const BulkSelectionBar({
    super.key,
    required this.selectedCount,
    required this.onClearSelection,
    required this.onChooseAction,
    this.onSelectAll,
    this.onDelete,
    this.isBusy = false,
  });

  final int selectedCount;
  final VoidCallback onClearSelection;
  final VoidCallback onChooseAction;

  /// Shown when non-null; hosts hide it once everything loaded is selected.
  final VoidCallback? onSelectAll;
  final VoidCallback? onDelete;

  /// Disables the actions while a bulk operation runs.
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    // At 2x text the icons alone cost a 320dp card ~45px, enough to break
    // short labels like "Löschen" mid-word; the label carries the meaning.
    final showIcons = !HoomiOneUi.isLargeText(context);

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.itemsSelectedCount(selectedCount),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              if (isBusy)
                const SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          // Wrap, not Row: at 320dp / 2x text the buttons drop to a new line
          // instead of squeezing their labels.
          Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            children: [
              TextButton(
                onPressed: isBusy ? null : onClearSelection,
                child: Text(l10n.itemsClearSelection),
              ),
              if (onSelectAll != null)
                TextButton(
                  onPressed: isBusy ? null : onSelectAll,
                  child: Text(l10n.itemsListSelectAll),
                ),
              if (onDelete != null)
                OutlinedButton.icon(
                  onPressed: isBusy ? null : onDelete,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: colorScheme.error,
                  ),
                  icon: showIcons ? const Icon(Icons.delete_outline) : null,
                  label: Text(l10n.itemsListBulkDelete),
                ),
              FilledButton.icon(
                onPressed: isBusy ? null : onChooseAction,
                icon: showIcons ? const Icon(Icons.edit_outlined) : null,
                label: Text(l10n.itemsBulkChooseAction),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
