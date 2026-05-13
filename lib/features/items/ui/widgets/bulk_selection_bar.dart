import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';

class BulkSelectionBar extends StatelessWidget {
  const BulkSelectionBar({
    super.key,
    required this.selectedCount,
    required this.onClearSelection,
    required this.onChooseAction,
  });

  final int selectedCount;
  final VoidCallback onClearSelection;
  final VoidCallback onChooseAction;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.itemsSelectedCount(selectedCount),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            children: [
              TextButton(
                onPressed: onClearSelection,
                child: Text(l10n.itemsClearSelection),
              ),
              FilledButton.icon(
                onPressed: onChooseAction,
                icon: const Icon(Icons.edit_outlined),
                label: Text(l10n.itemsBulkChooseAction),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
