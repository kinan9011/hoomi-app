import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/shopping_detail_controller.dart';
import '../../models/shopping_models.dart';
import 'shopping_ui_helpers.dart';

class ShoppingNewItemsSheet extends ConsumerStatefulWidget {
  const ShoppingNewItemsSheet({super.key, required this.listId, this.newItems});

  final String listId;
  final List<ShoppingItemOut>? newItems;

  @override
  ConsumerState<ShoppingNewItemsSheet> createState() =>
      _ShoppingNewItemsSheetState();
}

class _ShoppingNewItemsSheetState extends ConsumerState<ShoppingNewItemsSheet> {
  final Set<String> _selected = <String>{};
  bool _submitting = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final items = widget.newItems ?? const <ShoppingItemOut>[];
    final listHeight = (MediaQuery.sizeOf(context).height * 0.48).clamp(
      220.0,
      460.0,
    );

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
                  l10n.shoppingNewItemsTitle,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  l10n.shoppingNewItemsBody,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                if (items.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: HoomiSpacing.xl,
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: 48,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        Text(
                          l10n.shoppingNoNewItemsToSync,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )
                else ...[
                  Row(
                    children: [
                      Text(
                        l10n.shoppingSelectedItemsCount(_selected.length),
                        style: theme.textTheme.labelLarge,
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: _submitting
                            ? null
                            : () {
                                setState(() {
                                  if (_selected.length == items.length) {
                                    _selected.clear();
                                  } else {
                                    _selected
                                      ..clear()
                                      ..addAll(items.map((item) => item.id));
                                  }
                                });
                              },
                        child: Text(
                          _selected.length == items.length
                              ? l10n.shoppingClearSelection
                              : l10n.shoppingSelectAll,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: listHeight,
                    child: ListView.builder(
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return CheckboxListTile(
                          value: _selected.contains(item.id),
                          title: Text(
                            item.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Text(
                            shoppingQuantityLabel(
                              l10n,
                              item.quantity,
                              item.unit,
                            ),
                          ),
                          onChanged: _submitting
                              ? null
                              : (selected) {
                                  setState(() {
                                    if (selected ?? false) {
                                      _selected.add(item.id);
                                    } else {
                                      _selected.remove(item.id);
                                    }
                                  });
                                },
                        );
                      },
                    ),
                  ),
                ],
                const SizedBox(height: HoomiSpacing.md),
                OverflowBar(
                  alignment: MainAxisAlignment.end,
                  spacing: HoomiSpacing.sm,
                  overflowSpacing: HoomiSpacing.sm,
                  children: [
                    OutlinedButton(
                      onPressed: _submitting
                          ? null
                          : () => Navigator.of(context).pop(),
                      child: Text(l10n.shoppingCaptureSkip),
                    ),
                    FilledButton.icon(
                      onPressed: _submitting || _selected.isEmpty
                          ? null
                          : _sync,
                      icon: _submitting
                          ? const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.sync),
                      label: Text(l10n.shoppingNewItemsSync),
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

  Future<void> _sync() async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _submitting = true);
    try {
      final result = await ref
          .read(shoppingDetailControllerProvider(widget.listId).notifier)
          .syncNewItems(_selected.toList(growable: false));
      if (!mounted) return;
      Navigator.of(context).pop();
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            result.failed > 0
                ? l10n.shoppingNewItemsSyncPartial(
                    result.created,
                    result.failed,
                  )
                : l10n.shoppingNewItemsSynced(result.created),
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.shoppingNewItemsSyncFailure)),
      );
      setState(() => _submitting = false);
    }
  }
}
