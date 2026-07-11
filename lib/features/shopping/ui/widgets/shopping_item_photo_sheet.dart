import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../data/shopping_detail_controller.dart';
import '../../models/shopping_models.dart';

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
  bool _submitting = false;

  Future<void> _pickAndUpload() async {
    setState(() => _submitting = true);
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(source: ImageSource.gallery);
      if (picked == null) {
        if (mounted) setState(() => _submitting = false);
        return;
      }
      final bytes = await picked.readAsBytes();
      if (bytes.length > 10 * 1024 * 1024) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Photo too large (max 10 MB).')),
        );
        return;
      }
      final ext = picked.name.contains('.')
          ? picked.name.split('.').last
          : 'jpg';
      await ref
          .read(shoppingDetailControllerProvider(widget.listId).notifier)
          .uploadItemPhoto(widget.item.id, bytes, 'photo.$ext');
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Photo uploaded.')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not upload photo.')),
      );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _delete() async {
    showModalBottomSheet<void>(
      context: context,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: 'Delete photo?',
        description: 'The photo will be removed from this item.',
        destructiveLabel: 'Delete',
        keepLabel: 'Cancel',
        onConfirm: () async {
          try {
            await ref
                .read(shoppingDetailControllerProvider(widget.listId).notifier)
                .deleteItemPhoto(widget.item.id);
            if (!mounted) return;
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Photo deleted.')),
            );
          } catch (_) {
            if (!mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Could not delete photo.')),
            );
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final hasPhoto =
        widget.item.photoPath != null && widget.item.photoPath!.isNotEmpty;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Item photo',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: colors.surfaceAlt,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              ),
              child: Center(
                child: Icon(
                  hasPhoto
                      ? Icons.image
                      : Icons.add_photo_alternate_outlined,
                  size: 64,
                  color: colors.inkMuted,
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _submitting ? null : _pickAndUpload,
                    icon: Icon(
                      hasPhoto ? Icons.swap_horiz : Icons.upload_outlined,
                    ),
                    label: Text(hasPhoto ? 'Replace photo' : 'Upload photo'),
                  ),
                ),
                if (hasPhoto) ...[
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _submitting ? null : _delete,
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Delete'),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}