import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/item_detail_controller.dart';
import '../../models/item_models.dart';

class DuplicateItemDialog extends ConsumerStatefulWidget {
  const DuplicateItemDialog({
    super.key,
    required this.itemId,
    this.onSuccess,
  });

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
  bool _isSubmitting = false;

  Future<void> _onConfirm() async {
    setState(() => _isSubmitting = true);

    final request = ItemDuplicateRequest(
      copyMaintenance: _copyMaintenance,
      copyAttachments: _copyAttachments,
      copyCustomFields: _copyCustomFields,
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
        context.go(AppRoutes.itemDetail(newItem.id));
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
                : (v) => setState(() => _copyMaintenance = v ?? _copyMaintenance),
          ),
          CheckboxListTile(
            key: const Key('copyAttachments'),
            title: Text(l10n.duplicateItemCopyAttachments),
            value: _copyAttachments,
            onChanged: _isSubmitting
                ? null
                : (v) => setState(() => _copyAttachments = v ?? _copyAttachments),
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
