import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';

/// Glass bottom bar for multi-selection: clear, "N selected", Delete (N).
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
    final g = context.glass;

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 6, 12, 6),
      child: GlassSurface(
        decoration: g.bar.copyWith(borderRadius: BorderRadius.circular(999)),
        blur: g.barBlur,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Row(
            children: [
              HIconButton(
                icon: Icons.close,
                label: l10n.expensesTransactionsAllClear,
                onPressed: onClear,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.expensesTransactionsAllSelected(selectedCount),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: hText(context, 15, weight: FontWeight.w800),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: HButton.danger(
                  icon: Icons.delete_outline,
                  label: l10n.expensesTransactionsAllDeleteSelected(
                    selectedCount,
                  ),
                  onPressed: hasSelection ? onDelete : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
