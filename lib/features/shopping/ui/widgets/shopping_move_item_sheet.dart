import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/shopping_detail_controller.dart';
import '../../data/shopping_lists_controller.dart';
import '../../models/shopping_models.dart';
import 'shopping_ui_helpers.dart';

class ShoppingMoveItemSheet extends ConsumerStatefulWidget {
  const ShoppingMoveItemSheet({
    super.key,
    required this.currentListId,
    required this.itemId,
  });

  final String currentListId;
  final String itemId;

  @override
  ConsumerState<ShoppingMoveItemSheet> createState() =>
      _ShoppingMoveItemSheetState();
}

class _ShoppingMoveItemSheetState extends ConsumerState<ShoppingMoveItemSheet> {
  final _searchController = TextEditingController();
  String _query = '';
  String? _movingToListId;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(shoppingListsControllerProvider);
    final controller = ref.read(shoppingListsControllerProvider.notifier);
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final normalizedQuery = _query.trim().toLowerCase();
    final filtered = state.items
        .where((list) => list.id != widget.currentListId)
        .where((list) =>
    list.status == ShoppingListStatus.active && !list.isTemplate)
        .where((list) =>
    normalizedQuery.isEmpty ||
        list.name.toLowerCase().contains(normalizedQuery))
        .toList(growable: false);

    return SafeArea(
      child: Align(
        alignment: AlignmentDirectional.bottomCenter,
        child: ConstrainedBox(
          constraints: shoppingModalConstraints(context),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(
              HoomiSpacing.lg,
              HoomiSpacing.sm,
              HoomiSpacing.lg,
              MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.shoppingMoveToList,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  l10n.shoppingMoveItemSubtitle,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextField(
                  controller: _searchController,
                  autofocus: true,
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: l10n.shoppingSearchListsHint,
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                      tooltip: l10n.shoppingClearSearch,
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                      icon: const Icon(Icons.clear),
                    ),
                  ),
                  onChanged: (value) => setState(() => _query = value),
                ),
                const SizedBox(height: HoomiSpacing.md),
                Flexible(
                  child: _buildContent(
                    context: context,
                    state: state,
                    filtered: filtered,
                    onRetry: controller.retry,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: OutlinedButton(
                    onPressed: _movingToListId == null
                        ? () => Navigator.of(context).pop()
                        : null,
                    child: Text(l10n.shoppingActionCancel),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent({
    required BuildContext context,
    required ShoppingListsState state,
    required List<ShoppingListOut> filtered,
    required VoidCallback onRetry,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    if (state.status == ShoppingListsStatus.loading && state.items.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.status == ShoppingListsStatus.failure && state.items.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.shoppingListsLoadFailure,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: Text(l10n.shoppingRetry),
            ),
          ],
        ),
      );
    }
    if (filtered.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Text(
            _query.trim().isEmpty
                ? l10n.shoppingNoOtherLists
                : l10n.shoppingNoMatchingLists,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      itemCount: filtered.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final list = filtered[index];
        final moving = _movingToListId == list.id;
        return ListTile(
          contentPadding: const EdgeInsetsDirectional.symmetric(
            horizontal: HoomiSpacing.sm,
          ),
          leading: const Icon(Icons.list_alt_outlined),
          title: Text(list.name),
          subtitle: Text(l10n.shoppingListItemsCount(list.itemCount)),
          trailing: moving
              ? const SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
              : Icon(shoppingForwardIcon(context)),
          enabled: _movingToListId == null,
          onTap: () => _move(list),
        );
      },
    );
  }

  Future<void> _move(ShoppingListOut target) async {
    if (_movingToListId != null) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _movingToListId = target.id);
    try {
      await ref
          .read(shoppingDetailControllerProvider(widget.currentListId).notifier)
          .moveItemTo(widget.itemId, target.id);
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.shoppingMovedToList(target.name))),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.shoppingMoveItemFailure)),
      );
      setState(() => _movingToListId = null);
    }
  }
}