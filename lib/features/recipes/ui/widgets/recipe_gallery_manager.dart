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
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (file == null || !mounted) return;

    setState(() => _uploading = true);
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      final formData = FormData.fromMap({
        'file': MultipartFile.fromBytes(bytes, filename: file.name),
      });
      await ref
          .read(recipeDetailControllerProvider(widget.recipeId).notifier)
          .uploadPhoto(formData);
      if (!mounted) return;
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.recipeGalleryUploadSuccess)),
        );
    } catch (_) {
      if (!mounted) return;
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.recipeGalleryUploadFailed)),
        );
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _pickAndReplace(RecipePhotoOut photo) async {
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (file == null || !mounted) return;

    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      final succeeded = await ref
          .read(recipeDetailControllerProvider(widget.recipeId).notifier)
          .replacePhotoBytes(
        photo.id,
        caption: photo.caption,
        bytes: bytes,
        filename: file.name,
      );
      if (!mounted) return;
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(
              succeeded
                  ? l10n.recipeGalleryReplaceSuccess
                  : l10n.recipeGalleryReplaceFailed,
            ),
          ),
        );
    } catch (_) {
      if (!mounted) return;
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.recipeGalleryReplaceFailed)),
        );
    }
  }

  Future<void> _editCaption(RecipePhotoOut photo) async {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController(text: photo.caption ?? '');
    final result = await showDialog<String?>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.recipeGalleryEditCaption),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLines: 3,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            labelText: l10n.recipeGalleryCaptionHint,
          ),
          onSubmitted: (value) => Navigator.pop(
            dialogContext,
            value.trim(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.recipeGalleryCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(
              dialogContext,
              controller.text.trim(),
            ),
            child: Text(l10n.recipeGallerySave),
          ),
        ],
      ),
    );
    controller.dispose();
    if (result == null || !mounted) return;

    try {
      await ref
          .read(recipeDetailControllerProvider(widget.recipeId).notifier)
          .updatePhotoCaption(photo.id, result.isEmpty ? null : result);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.recipeGalleryCaptionSaveFailed)),
        );
    }
  }

  Future<void> _deletePhoto(RecipePhotoOut photo) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 560),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (sheetContext) => ConfirmDeleteSheet(
        icon: Icons.delete_outline_rounded,
        title: l10n.recipeGalleryConfirmDeleteTitle,
        description: l10n.recipeGalleryConfirmDeleteBody,
        destructiveLabel: l10n.recipeGalleryDelete,
        keepLabel: l10n.recipeDetailKeep,
        onConfirm: () => Navigator.pop(sheetContext, true),
      ),
    );
    if (confirmed != true || !mounted) return;

    try {
      await ref
          .read(recipeDetailControllerProvider(widget.recipeId).notifier)
          .deletePhoto(photo.id);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.recipeGalleryDeleteFailed)),
        );
    }
  }

  void _setCover(RecipePhotoOut photo) {
    ref
        .read(recipeDetailControllerProvider(widget.recipeId).notifier)
        .setPhotoCover(photo.id);
  }

  void _showPhotoActions(RecipePhotoOut photo, int index) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 560),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (sheetContext) {
        final colors = Theme.of(sheetContext).extension<HoomiColors>()!;
        return SafeArea(
          top: false,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!photo.isCover)
                  ListTile(
                    leading: const Icon(Icons.star_outline_rounded),
                    title: Text(l10n.recipeGallerySetCover),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      _setCover(photo);
                    },
                  ),
                ListTile(
                  leading: const Icon(Icons.edit_outlined),
                  title: Text(l10n.recipeGalleryEditCaption),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _editCaption(photo);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.image_outlined),
                  title: Text(l10n.recipeGalleryReplaceImage),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _pickAndReplace(photo);
                  },
                ),
                if (index > 0)
                  ListTile(
                    leading: const Icon(Icons.arrow_upward_rounded),
                    title: Text(l10n.recipeGalleryMoveEarlier),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      _movePhoto(index, index - 1);
                    },
                  ),
                if (index < widget.photos.length - 1)
                  ListTile(
                    leading: const Icon(Icons.arrow_downward_rounded),
                    title: Text(l10n.recipeGalleryMoveLater),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      _movePhoto(index, index + 1);
                    },
                  ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(
                    Icons.delete_outline_rounded,
                    color: colors.danger,
                  ),
                  title: Text(
                    l10n.recipeGalleryDelete,
                    style: TextStyle(color: colors.danger),
                  ),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _deletePhoto(photo);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _openViewer(int index) {
    final token = ref.read(activeAuthTokenProvider);
    final images = [
      for (final photo in widget.photos)
        ViewerImage.url(
          photo.fileUrl,
          heroTag: 'recipe-photo-${photo.id}',
          accessToken: token,
        ),
    ];
    ImageViewer.open(context, images: images, initialIndex: index);
  }

  void _movePhoto(int oldIndex, int newIndex) {
    if (oldIndex == newIndex ||
        newIndex < 0 ||
        newIndex >= widget.photos.length) {
      return;
    }
    final ids = widget.photos.map((photo) => photo.id).toList();
    final movedId = ids.removeAt(oldIndex);
    ids.insert(newIndex, movedId);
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
          onPressed: _uploading ? null : _pickAndUpload,
          icon: _uploading
              ? const SizedBox.square(
            dimension: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
              : const Icon(Icons.add_a_photo_outlined),
          label: Text(l10n.recipeGalleryAdd),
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
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: colors.inkSoft),
              ),
            ),
            IconButton(
              icon: _uploading
                  ? const SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
                  : const Icon(Icons.add_a_photo_outlined),
              tooltip: l10n.recipeGalleryAdd,
              onPressed: _uploading ? null : _pickAndUpload,
            ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.sm),
        LayoutBuilder(
          builder: (context, constraints) {
            final columnCount = constraints.maxWidth < 360
                ? 2
                : constraints.maxWidth < 640
                ? 3
                : 4;
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columnCount,
                mainAxisSpacing: HoomiSpacing.sm,
                crossAxisSpacing: HoomiSpacing.sm,
              ),
              itemCount: widget.photos.length,
              itemBuilder: (context, index) {
                final photo = widget.photos[index];
                return _GalleryCell(
                  photo: photo,
                  semanticLabel: l10n.recipeGalleryPhotoLabel(index + 1),
                  coverLabel: l10n.recipeGalleryCover,
                  actionsLabel: l10n.recipeGalleryPhotoActions,
                  onTap: () => _openViewer(index),
                  onActions: () => _showPhotoActions(photo, index),
                );
              },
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
    required this.semanticLabel,
    required this.coverLabel,
    required this.actionsLabel,
    required this.onTap,
    required this.onActions,
  });

  final RecipePhotoOut photo;
  final String semanticLabel;
  final String coverLabel;
  final String actionsLabel;
  final VoidCallback onTap;
  final VoidCallback onActions;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Stack(
            fit: StackFit.expand,
            children: [
              HoomiNetworkImage(url: photo.fileUrl, thumbWidth: 360),
              if (photo.isCover)
                PositionedDirectional(
                  top: HoomiSpacing.xs,
                  start: HoomiSpacing.xs,
                  child: Semantics(
                    label: coverLabel,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: colors.surface.withValues(alpha: 0.9),
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusFull,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(HoomiSpacing.xs),
                        child: Icon(
                          Icons.star_rounded,
                          color: colors.warning,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ),
              PositionedDirectional(
                top: 0,
                end: 0,
                child: IconButton(
                  tooltip: actionsLabel,
                  onPressed: onActions,
                  icon: DecoratedBox(
                    decoration: BoxDecoration(
                      color: colors.surface.withValues(alpha: 0.9),
                      shape: BoxShape.circle,
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(HoomiSpacing.xs),
                      child: Icon(Icons.more_vert_rounded, size: 20),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}