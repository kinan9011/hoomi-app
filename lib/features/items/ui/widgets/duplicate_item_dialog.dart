import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/item_detail_controller.dart';
import '../../models/item_models.dart';

class DuplicateItemDialog extends ConsumerStatefulWidget {
  const DuplicateItemDialog({super.key, required this.itemId, this.onSuccess});

  final String itemId;
  final VoidCallback? onSuccess;

  @override
  ConsumerState<DuplicateItemDialog> createState() =>
      _DuplicateItemDialogState();
}

class _DuplicateItemDialogState extends ConsumerState<DuplicateItemDialog> {
  bool _copyMaintenance = true;
  bool _copyAttachments = true;
  bool _copyCustomFields = true;
  bool _copyChildren = false;
  String _nameSuffix = ' (Copy)';
  String _quantityBehavior = 'keep';
  bool _isSubmitting = false;

  Future<void> _onConfirm() async {
    setState(() => _isSubmitting = true);

    final request = ItemDuplicateRequest(
      copyMaintenance: _copyMaintenance,
      copyAttachments: _copyAttachments,
      copyCustomFields: _copyCustomFields,
      copyChildren: _copyChildren,
      nameSuffix: _nameSuffix.trim().isEmpty ? null : _nameSuffix,
      quantityBehavior: _quantityBehavior,
    );

    final newItem = await ref
        .read(itemDetailControllerProvider(widget.itemId).notifier)
        .duplicateItem(request);

    if (!mounted) return;

    setState(() => _isSubmitting = false);

    if (newItem != null) {
      Navigator.of(context).pop();
      if (widget.onSuccess != null) {
        widget.onSuccess!();
      } else {
        context.go(Routes.itemsDetail_(id: newItem.id));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AlertDialog(
      scrollable: true,
      title: Text(l10n.duplicateItemDialogTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.duplicateItemDialogBody),
          const SizedBox(height: HoomiSpacing.sm),
          CheckboxListTile(
            key: const Key('copyMaintenance'),
            title: Text(l10n.duplicateItemCopyMaintenance),
            value: _copyMaintenance,
            onChanged: _isSubmitting
                ? null
                : (v) =>
                      setState(() => _copyMaintenance = v ?? _copyMaintenance),
          ),
          CheckboxListTile(
            key: const Key('copyAttachments'),
            title: Text(l10n.duplicateItemCopyAttachments),
            value: _copyAttachments,
            onChanged: _isSubmitting
                ? null
                : (v) =>
                      setState(() => _copyAttachments = v ?? _copyAttachments),
          ),
          CheckboxListTile(
            key: const Key('copyCustomFields'),
            title: Text(l10n.duplicateItemCopyCustomFields),
            value: _copyCustomFields,
            onChanged: _isSubmitting
                ? null
                : (v) => setState(
                    () => _copyCustomFields = v ?? _copyCustomFields,
                  ),
          ),
          CheckboxListTile(
            key: const Key('copyChildren'),
            title: Text(l10n.duplicateItemCopyChildren),
            value: _copyChildren,
            onChanged: _isSubmitting
                ? null
                : (v) => setState(() => _copyChildren = v ?? _copyChildren),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
            child: TextFormField(
              initialValue: _nameSuffix,
              enabled: !_isSubmitting,
              decoration: InputDecoration(
                labelText: l10n.duplicateItemNameSuffix,
              ),
              onChanged: (v) => setState(() => _nameSuffix = v),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
            child: DropdownButtonFormField<String>(
              initialValue: _quantityBehavior,
              decoration: InputDecoration(
                labelText: l10n.duplicateItemQuantityBehavior,
              ),
              items: [
                DropdownMenuItem(
                  value: 'keep',
                  child: Text(l10n.duplicateItemQuantityKeep),
                ),
                DropdownMenuItem(
                  value: 'reset',
                  child: Text(l10n.duplicateItemQuantityReset),
                ),
              ],
              onChanged: _isSubmitting
                  ? null
                  : (v) => setState(
                      () => _quantityBehavior = v ?? _quantityBehavior,
                    ),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          key: const Key('cancelButton'),
          onPressed: _isSubmitting ? null : () => Navigator.of(context).pop(),
          child: Text(l10n.duplicateItemKeepOriginal),
        ),
        ElevatedButton(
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
