import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/api/dio_provider.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/hoomi_network_image.dart';
import '../../../../core/widgets/image_viewer/image_viewer_entry.dart';
import '../../../../core/widgets/image_viewer/viewer_image.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/recipe_detail_controller.dart';
import '../../models/recipe_models.dart';

class RecipeGalleryManager extends ConsumerStatefulWidget {
  const RecipeGalleryManager({
    super.key,
    required this.recipeId,
    required this.photos,
  });

  final String recipeId;
  final List<RecipePhotoOut> photos;

  @override
  ConsumerState<RecipeGalleryManager> createState() =>
      _RecipeGalleryManagerState();
}

class _RecipeGalleryManagerState extends ConsumerState<RecipeGalleryManager> {
  bool _uploading = false;

  Future<void> _pickAndUpload() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (file == null || !mounted) return;
    setState(() => _uploading = true);
    final controller = ref.read(
      recipeDetailControllerProvider(widget.recipeId).notifier,
    );
    final bytes = await file.readAsBytes();
    final formData = FormData.fromMap({
      'file': MultipartFile.fromBytes(bytes, filename: file.name),
    });
    try {
      await controller.uploadPhoto(formData);
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _pickAndReplace(RecipePhotoOut photo) async {
    final picker = ImagePicker();
    final file = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (file == null || !mounted) return;
    final controller = ref.read(
      recipeDetailControllerProvider(widget.recipeId).notifier,
    );
    final bytes = await file.readAsBytes();
    final ok = await controller.replacePhotoBytes(
      photo.id,
      caption: photo.caption,
      bytes: bytes,
      filename: file.name,
    );
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          ok ? 'Photo replaced' : 'Photo replace failed',
        ),
        backgroundColor: ok ? null : colors.danger,
      ),
    );
  }

  Future<void> _editCaption(RecipePhotoOut photo) async {
    final l10n = AppLocalizations.of(context)!;
    final ctrl = TextEditingController(text: photo.caption ?? '');
    final result = await showDialog<String?>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit caption'),
        content: TextField(
          controller: ctrl,
          decoration: InputDecoration(
            labelText: l10n.recipeGalleryCaptionHint,
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, ctrl.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (result == null || !mounted) return;
    final caption = result.isEmpty ? null : result;
    await ref
        .read(recipeDetailControllerProvider(widget.recipeId).notifier)
        .updatePhotoCaption(photo.id, caption);
  }

  Future<void> _deletePhoto(RecipePhotoOut photo) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (ctx) => ConfirmDeleteSheet(
        icon: Icons.delete_outline_rounded,
        title: l10n.recipeGalleryConfirmDeleteTitle,
        description: l10n.recipeGalleryConfirmDeleteBody,
        destructiveLabel: l10n.recipeGalleryDelete,
        onConfirm: () => Navigator.pop(ctx, true),
      ),
    );
    if (confirmed != true || !mounted) return;
    await ref
        .read(recipeDetailControllerProvider(widget.recipeId).notifier)
        .deletePhoto(photo.id);
  }

  void _setCover(RecipePhotoOut photo) {
    ref
        .read(recipeDetailControllerProvider(widget.recipeId).notifier)
        .setPhotoCover(photo.id);
  }

  void _showOverflowMenu(RecipePhotoOut photo) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!photo.isCover)
                ListTile(
                  leading: const Icon(Icons.star_outline_rounded),
                  title: Text(l10n.recipeGallerySetCover),
                  onTap: () {
                    Navigator.pop(ctx);
                    _setCover(photo);
                  },
                ),
              ListTile(
                leading: const Icon(Icons.edit_outlined),
                title: Text(l10n.recipeGalleryEditCaption),
                onTap: () {
                  Navigator.pop(ctx);
                  _editCaption(photo);
                },
              ),
              ListTile(
                leading: const Icon(Icons.image_outlined),
                title: Text(l10n.recipeGalleryReplaceImage),
                onTap: () {
                  Navigator.pop(ctx);
                  _pickAndReplace(photo);
                },
              ),
              const Divider(height: 1),
              ListTile(
                leading: Icon(
                  Icons.delete_outline_rounded,
                  color: Theme.of(ctx).extension<HoomiColors>()!.danger,
                ),
                title: Text(
                  l10n.recipeGalleryDelete,
                  style: TextStyle(
                    color: Theme.of(ctx).extension<HoomiColors>()!.danger,
                  ),
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  _deletePhoto(photo);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _openViewer(int index) {
    final token = ref.read(activeAuthTokenProvider);
    final images = [
      for (final p in widget.photos)
        ViewerImage.url(
          p.fileUrl,
          heroTag: 'recipe-photo-${p.id}',
          accessToken: token,
        ),
    ];
    ImageViewer.open(context, images: images, initialIndex: index);
  }

  void _movePhoto(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    if (oldIndex == newIndex) return;
    final ids = widget.photos.map((p) => p.id).toList();
    final id = ids.removeAt(oldIndex);
    ids.insert(newIndex, id);
    ref
        .read(recipeDetailControllerProvider(widget.recipeId).notifier)
        .reorderPhotos(ids);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    if (widget.photos.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
        child: OutlinedButton.icon(
          icon: const Icon(Icons.add_a_photo_outlined),
          label: Text(l10n.recipeGalleryAdd),
          onPressed: _uploading ? null : _pickAndUpload,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.recipeGalleryReorderHint,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.inkSoft,
                    ),
              ),
            ),
            if (_uploading)
              const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            else
              IconButton(
                icon: const Icon(Icons.add_a_photo_outlined),
                tooltip: l10n.recipeGalleryAdd,
                onPressed: _pickAndUpload,
              ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.sm),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: HoomiSpacing.sm,
            crossAxisSpacing: HoomiSpacing.sm,
            childAspectRatio: 1,
          ),
          itemCount: widget.photos.length,
          itemBuilder: (context, i) {
            final photo = widget.photos[i];
            return _GalleryCell(
              photo: photo,
              onTap: () => _openViewer(i),
              onLongPress: () => _showOverflowMenu(photo),
              onMoveLeft: i == 0
                  ? null
                  : () => _movePhoto(i, i - 1),
              onMoveRight: i == widget.photos.length - 1
                  ? null
                  : () => _movePhoto(i, i + 1),
            );
          },
        ),
      ],
    );
  }
}

class _GalleryCell extends StatelessWidget {
  const _GalleryCell({
    required this.photo,
    required this.onTap,
    required this.onLongPress,
    this.onMoveLeft,
    this.onMoveRight,
  });

  final RecipePhotoOut photo;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final VoidCallback? onMoveLeft;
  final VoidCallback? onMoveRight;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            child: HoomiNetworkImage(
              url: photo.fileUrl,
              thumbWidth: 320,
            ),
          ),
          if (photo.isCover)
            Positioned(
              top: 4,
              left: 4,
              child: Container(
                decoration: BoxDecoration(
                  color: colors.surface.withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.all(2),
                child: Icon(
                  Icons.star_rounded,
                  color: colors.warning,
                  size: 18,
                ),
              ),
            ),
          if (onMoveLeft != null || onMoveRight != null)
            Positioned(
              bottom: 4,
              right: 4,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (onMoveLeft != null)
                    _MoveChip(
                      icon: Icons.chevron_left,
                      onTap: onMoveLeft!,
                    ),
                  if (onMoveRight != null)
                    _MoveChip(
                      icon: Icons.chevron_right,
                      onTap: onMoveRight!,
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _MoveChip extends StatelessWidget {
  const _MoveChip({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).extension<HoomiColors>()!.surface.withValues(alpha: 0.85),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Icon(icon, size: 16),
        ),
      ),
    );
  }
}
