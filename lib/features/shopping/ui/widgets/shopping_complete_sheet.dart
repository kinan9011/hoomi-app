import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/shopping_lists_controller.dart';
import '../../models/shopping_models.dart';
import 'shopping_ui_helpers.dart';

class ShoppingCompleteSheet extends ConsumerStatefulWidget {
  const ShoppingCompleteSheet({
    super.key,
    required this.listId,
    required this.uncheckedItems,
  });

  final String listId;
  final List<ShoppingItemOut> uncheckedItems;

  @override
  ConsumerState<ShoppingCompleteSheet> createState() =>
      _ShoppingCompleteSheetState();
}

class _ShoppingCompleteSheetState extends ConsumerState<ShoppingCompleteSheet> {
  bool _submitting = false;

  Future<void> _submit() async {
    if (_submitting) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _submitting = true);
    try {
      await ref
          .read(shoppingListsControllerProvider.notifier)
          .completeList(widget.listId);
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.shoppingListMarkedComplete)));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.shoppingListCompleteFailure)));
      setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final listHeight = (MediaQuery.sizeOf(context).height * 0.36).clamp(
      160.0,
      360.0,
    );

    return SafeArea(
      child: Align(
        alignment: AlignmentDirectional.bottomCenter,
        child: ConstrainedBox(
          constraints: shoppingModalConstraints(context),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              HoomiSpacing.lg,
              HoomiSpacing.sm,
              HoomiSpacing.lg,
              HoomiSpacing.lg,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.shoppingCompleteListAction,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  widget.uncheckedItems.isEmpty
                      ? l10n.shoppingCompleteListReady
                      : l10n.shoppingCompleteListUncheckedWarning(
                          widget.uncheckedItems.length,
                        ),
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                if (widget.uncheckedItems.isNotEmpty) ...[
                  const SizedBox(height: HoomiSpacing.md),
                  SizedBox(
                    height: listHeight,
                    child: ListView.separated(
                      itemCount: widget.uncheckedItems.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final item = widget.uncheckedItems[index];
                        return ListTile(
                          leading: const Icon(Icons.radio_button_unchecked),
                          title: Text(item.name),
                          subtitle: Text(
                            '${item.quantity} ${item.unit}'.trim(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
                const SizedBox(height: HoomiSpacing.lg),
                OverflowBar(
                  alignment: MainAxisAlignment.end,
                  spacing: HoomiSpacing.sm,
                  overflowSpacing: HoomiSpacing.sm,
                  children: [
                    OutlinedButton(
                      onPressed: _submitting
                          ? null
                          : () => Navigator.of(context).pop(),
                      child: Text(l10n.shoppingKeepEditing),
                    ),
                    FilledButton.icon(
                      onPressed: _submitting ? null : _submit,
                      icon: _submitting
                          ? const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.task_alt_outlined),
                      label: Text(
                        widget.uncheckedItems.isEmpty
                            ? l10n.shoppingCompleteListAction
                            : l10n.shoppingCompleteAnyway,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
