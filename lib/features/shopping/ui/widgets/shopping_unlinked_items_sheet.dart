import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';
import 'shopping_complete_item_row.dart';
import 'shopping_item_link_sheet.dart';
import 'shopping_ui_helpers.dart';

String _actionToApi(CompleteAction action) => switch (action) {
  CompleteAction.addToFood => 'add_new',
  CompleteAction.addToSupplies => 'add_new',
  CompleteAction.linkExisting => 'link_existing',
  CompleteAction.skip => 'skip',
};

class ShoppingUnlinkedItemsSheet extends ConsumerStatefulWidget {
  const ShoppingUnlinkedItemsSheet({super.key, required this.unlinkedItems});

  final List<ShoppingItemOut> unlinkedItems;

  @override
  ConsumerState<ShoppingUnlinkedItemsSheet> createState() =>
      _ShoppingUnlinkedItemsSheetState();
}

class _ShoppingUnlinkedItemsSheetState
    extends ConsumerState<ShoppingUnlinkedItemsSheet> {
  final Map<String, _Resolution> _resolutions = {};
  bool _selectingLink = false;

  bool get _allResolved =>
      _resolutions.length == widget.unlinkedItems.length;

  void _save() {
    if (!_allResolved) return;
    Navigator.of(context).pop(_buildActions(_resolutions));
  }

  void _skipAll() {
    final skipped = <String, _Resolution>{
      for (final item in widget.unlinkedItems)
        item.id: const _Resolution(action: CompleteAction.skip),
    };
    Navigator.of(context).pop(_buildActions(skipped));
  }

  List<CompleteItemAction> _buildActions(
      Map<String, _Resolution> resolutions,
      ) {
    return [
      for (final entry in resolutions.entries)
        CompleteItemAction(
          shoppingItemId: entry.key,
          action: _actionToApi(entry.value.action),
          linkToId: entry.value.linkToId,
        ),
    ];
  }

  Future<void> _onResolved(
      ShoppingItemOut item,
      CompleteAction action,
      ) async {
    String? linkToId;
    if (action == CompleteAction.linkExisting) {
      setState(() => _selectingLink = true);
      final result = await showModalBottomSheet<ShoppingItemLinkResult>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        showDragHandle: true,
        builder: (_) => ShoppingItemLinkSheet(category: item.category),
      );
      if (!mounted) return;
      setState(() => _selectingLink = false);
      if (result == null) return;
      linkToId = result.id;
    }

    if (!mounted) return;
    setState(() {
      _resolutions[item.id] = _Resolution(
        action: action,
        linkToId: linkToId,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final listHeight = (MediaQuery.sizeOf(context).height * 0.54).clamp(
      240.0,
      520.0,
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
                  l10n.shoppingUnlinkedItemsTitle,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  l10n.shoppingUnlinkedItemsBody,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                SizedBox(
                  height: listHeight,
                  child: ListView.builder(
                    itemCount: widget.unlinkedItems.length,
                    itemBuilder: (context, index) {
                      final item = widget.unlinkedItems[index];
                      return ShoppingCompleteItemRow(
                        key: ValueKey(item.id),
                        item: item,
                        resolution: _resolutions[item.id]?.action,
                        onResolved: (action) => _onResolved(item, action),
                      );
                    },
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                if (!_allResolved)
                  Text(
                    l10n.shoppingResolveRemainingItems(
                      widget.unlinkedItems.length - _resolutions.length,
                    ),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                const SizedBox(height: HoomiSpacing.sm),
                OverflowBar(
                  alignment: MainAxisAlignment.end,
                  spacing: HoomiSpacing.sm,
                  overflowSpacing: HoomiSpacing.sm,
                  children: [
                    OutlinedButton(
                      onPressed: _selectingLink ? null : _skipAll,
                      child: Text(l10n.shoppingUnlinkedItemsSkipAll),
                    ),
                    FilledButton.icon(
                      onPressed: _allResolved && !_selectingLink ? _save : null,
                      icon: _selectingLink
                          ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                          : const Icon(Icons.check),
                      label: Text(l10n.shoppingUnlinkedItemsSave),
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

class _Resolution {
  const _Resolution({required this.action, this.linkToId});

  final CompleteAction action;
  final String? linkToId;
}