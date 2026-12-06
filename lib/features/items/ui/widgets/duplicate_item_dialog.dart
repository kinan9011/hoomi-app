import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/item_detail_controller.dart';
import '../../data/items_controller.dart';
import '../../models/item_models.dart';

/// Options for `POST /items/{id}/duplicate` (`repo.DuplicateOptions`): the
/// copy flags, a localized name prefix and an optional quantity reset.
class DuplicateItemDialog extends ConsumerStatefulWidget {
  const DuplicateItemDialog({super.key, required this.itemId, this.onSuccess});

  final String itemId;

  /// Called with the new item instead of navigating to it.
  final ValueChanged<ItemDetail>? onSuccess;

  @override
  ConsumerState<DuplicateItemDialog> createState() =>
      _DuplicateItemDialogState();
}

class _DuplicateItemDialogState extends ConsumerState<DuplicateItemDialog> {
  bool _copyMaintenance = true;
  bool _copyAttachments = true;
  bool _copyCustomFields = true;
  bool _resetQuantity = false;
  bool _isSubmitting = false;
  bool _failed = false;

  Future<void> _onConfirm() async {
    setState(() {
      _isSubmitting = true;
      _failed = false;
    });

    final newItem = await ref
        .read(itemDetailControllerProvider(widget.itemId).notifier)
        .duplicateItem(
          ItemDuplicateRequest(
            copyMaintenance: _copyMaintenance,
            copyAttachments: _copyAttachments,
            copyCustomFields: _copyCustomFields,
            // The server adds no text of its own; without a prefix the copy
            // would carry the exact same name.
            copyPrefix: AppLocalizations.of(
              context,
            )!.itemDetailDuplicateCopyPrefix,
            quantity: _resetQuantity ? 1 : null,
          ),
        );

    if (!mounted) return;

    if (newItem == null) {
      setState(() {
        _isSubmitting = false;
        _failed = true;
      });
      return;
    }

    // The list only refreshes itself on websocket events; don't rely on one.
    // (Skip when the list was never opened, e.g. after a deep link.)
    if (ref.exists(itemsControllerProvider)) {
      ref.read(itemsControllerProvider.notifier).refreshAfterItemMutation();
    }
    final router = GoRouter.maybeOf(context);
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context)!;
    Navigator.of(context).pop();
    if (widget.onSuccess != null) {
      widget.onSuccess!(newItem);
      return;
    }
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.itemDetailDuplicateSuccess(newItem.name))),
    );
    router?.push(Routes.itemsDetail_(id: newItem.id));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    Widget option({
      required Key key,
      required String label,
      required bool value,
      required ValueChanged<bool> onChanged,
    }) {
      return CheckboxListTile(
        key: key,
        contentPadding: EdgeInsets.zero,
        title: Text(label),
        value: value,
        onChanged: _isSubmitting ? null : (v) => onChanged(v ?? value),
      );
    }

    return AlertDialog(
      scrollable: true,
      title: Text(l10n.duplicateItemDialogTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.duplicateItemDialogBody),
          const SizedBox(height: HoomiSpacing.sm),
          option(
            key: const Key('copyMaintenance'),
            label: l10n.duplicateItemCopyMaintenance,
            value: _copyMaintenance,
            onChanged: (v) => setState(() => _copyMaintenance = v),
          ),
          option(
            key: const Key('copyAttachments'),
            label: l10n.duplicateItemCopyAttachments,
            value: _copyAttachments,
            onChanged: (v) => setState(() => _copyAttachments = v),
          ),
          option(
            key: const Key('copyCustomFields'),
            label: l10n.duplicateItemCopyCustomFields,
            value: _copyCustomFields,
            onChanged: (v) => setState(() => _copyCustomFields = v),
          ),
          option(
            key: const Key('resetQuantity'),
            label: l10n.itemsDuplicateResetQuantity,
            value: _resetQuantity,
            onChanged: (v) => setState(() => _resetQuantity = v),
          ),
          if (_failed) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.itemDetailDuplicateError,
              key: const Key('duplicateError'),
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          key: const Key('cancelButton'),
          onPressed: _isSubmitting ? null : () => Navigator.of(context).pop(),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        FilledButton(
          key: const Key('confirmButton'),
          onPressed: _isSubmitting ? null : _onConfirm,
          child: _isSubmitting
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.duplicateItemConfirm),
        ),
      ],
    );
  }
}
