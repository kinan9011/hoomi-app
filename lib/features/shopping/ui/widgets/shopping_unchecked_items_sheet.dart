import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import 'shopping_ui_helpers.dart';

enum UncheckedChoice { checkAll, ignore, moveToNew }

class ShoppingUncheckedItemsSheet extends StatefulWidget {
  const ShoppingUncheckedItemsSheet({super.key, required this.uncheckedCount});

  final int uncheckedCount;

  @override
  State<ShoppingUncheckedItemsSheet> createState() =>
      _ShoppingUncheckedItemsSheetState();
}

class _ShoppingUncheckedItemsSheetState
    extends State<ShoppingUncheckedItemsSheet> {
  UncheckedChoice _choice = UncheckedChoice.checkAll;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return SafeArea(
      child: Align(
        alignment: AlignmentDirectional.bottomCenter,
        child: ConstrainedBox(
          constraints: shoppingModalConstraints(context),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(HoomiSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.shoppingUncheckedItemsCount(widget.uncheckedCount),
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  l10n.shoppingUncheckedItemsSubtitle,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                RadioListTile<UncheckedChoice>(
                  value: UncheckedChoice.checkAll,
                  groupValue: _choice,
                  onChanged: (value) {
                    if (value != null) setState(() => _choice = value);
                  },
                  title: Text(l10n.shoppingUncheckedCheckAll),
                  subtitle: Text(l10n.shoppingUncheckedCheckAllSubtitle),
                ),
                RadioListTile<UncheckedChoice>(
                  value: UncheckedChoice.ignore,
                  groupValue: _choice,
                  onChanged: (value) {
                    if (value != null) setState(() => _choice = value);
                  },
                  title: Text(l10n.shoppingUncheckedIgnore),
                  subtitle: Text(l10n.shoppingUncheckedIgnoreSubtitle),
                ),
                RadioListTile<UncheckedChoice>(
                  value: UncheckedChoice.moveToNew,
                  groupValue: _choice,
                  onChanged: (value) {
                    if (value != null) setState(() => _choice = value);
                  },
                  title: Text(l10n.shoppingUncheckedMoveToNew),
                  subtitle: Text(l10n.shoppingUncheckedMoveToNewSubtitle),
                ),
                const SizedBox(height: HoomiSpacing.lg),
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(_choice),
                  child: Text(l10n.shoppingContinue),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
