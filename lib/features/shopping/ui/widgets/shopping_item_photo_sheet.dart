import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/shopping_detail_controller.dart';
import '../../models/shopping_models.dart';
import 'shopping_ui_helpers.dart';

class ShoppingItemPhotoSheet extends ConsumerStatefulWidget {
  const ShoppingItemPhotoSheet({
    super.key,
    required this.listId,
    required this.item,
  });

  final String listId;
  final ShoppingItemOut item;

  @override
  ConsumerState<ShoppingItemPhotoSheet> createState() =>
      _ShoppingItemPhotoSheetState();
}

class _ShoppingItemPhotoSheetState
    extends ConsumerState<ShoppingItemPhotoSheet> {
  static const _maxBytes = 10 * 1024 * 1024;
  static const _allowedExtensions = <String>{
    'jpg',
    'jpeg',
    'png',
    'webp',
    'heic',
    'heif',
  };

  bool _submitting = false;

  Future<void> _pickAndUpload() async {
    if (_submitting) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _submitting = true);

    try {
      final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (picked == null) return;

      final extension = _extensionOf(picked.name);
      final mimeType = picked.mimeType?.toLowerCase();
      final hasValidType =
          _allowedExtensions.contains(extension) &&
          (mimeType == null || mimeType.startsWith('image/'));
      if (!hasValidType) {
        if (!mounted) return;
        _showMessage(l10n.shoppingPhotoUnsupportedType);
        return;
      }

      final bytes = await picked.readAsBytes();
      if (bytes.length > _maxBytes) {
        if (!mounted) return;
        _showMessage(l10n.shoppingPhotoTooLarge);
        return;
      }

      await ref
          .read(shoppingDetailControllerProvider(widget.listId).notifier)
          .uploadItemPhoto(widget.item.id, bytes, 'photo.$extension');
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.shoppingPhotoUploaded)));
    } catch (_) {
      if (!mounted) return;
      _showMessage(l10n.shoppingPhotoUploadFailure);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context)!;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.shoppingDeletePhotoConfirmTitle,
        description: l10n.shoppingDeletePhotoConfirmBody,
        destructiveLabel: l10n.shoppingActionDelete,
        keepLabel: l10n.shoppingActionCancel,
        onConfirm: () async {
          try {
            await ref
                .read(shoppingDetailControllerProvider(widget.listId).notifier)
                .deleteItemPhoto(widget.item.id);
            if (!mounted) return;
            Navigator.of(context).pop();
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(l10n.shoppingPhotoDeleted)));
          } catch (_) {
            if (!mounted) return;
            _showMessage(l10n.shoppingPhotoDeleteFailure);
          }
        },
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  String _extensionOf(String name) {
    final dot = name.lastIndexOf('.');
    if (dot < 0 || dot == name.length - 1) return 'jpg';
    return name.substring(dot + 1).toLowerCase();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final hasPhoto =
        widget.item.photoPath != null && widget.item.photoPath!.isNotEmpty;

    return SafeArea(
      child: Align(
        alignment: AlignmentDirectional.bottomCenter,
        child: ConstrainedBox(
          constraints: shoppingModalConstraints(context),
          child: SingleChildScrollView(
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
                  l10n.shoppingItemPhotoTitle,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  l10n.shoppingPhotoRequirements,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusLg,
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        hasPhoto
                            ? Icons.image_outlined
                            : Icons.add_photo_alternate_outlined,
                        size: 64,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                OverflowBar(
                  alignment: MainAxisAlignment.end,
                  spacing: HoomiSpacing.sm,
                  overflowSpacing: HoomiSpacing.sm,
                  children: [
                    if (hasPhoto)
                      OutlinedButton.icon(
                        onPressed: _submitting ? null : _delete,
                        icon: const Icon(Icons.delete_outline),
                        label: Text(l10n.shoppingDeletePhoto),
                      ),
                    FilledButton.icon(
                      onPressed: _submitting ? null : _pickAndUpload,
                      icon: _submitting
                          ? const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Icon(
                              hasPhoto
                                  ? Icons.swap_horiz
                                  : Icons.upload_outlined,
                            ),
                      label: Text(
                        hasPhoto
                            ? l10n.shoppingReplacePhoto
                            : l10n.shoppingUploadPhoto,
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
