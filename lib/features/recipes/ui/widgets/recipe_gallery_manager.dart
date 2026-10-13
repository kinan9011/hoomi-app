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

/// Recipe photo gallery: add, open, reorder (inline arrows), set the cover,
/// edit captions, replace and delete photos.
///
/// Photo mutations go through [RecipeDetailController], which reports
/// failures through `photoStatus` instead of throwing, so every action checks
/// that status before reporting success.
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

  RecipeDetailController get _controller =>
      ref.read(recipeDetailControllerProvider(widget.recipeId).notifier);

  bool get _lastPhotoMutationSucceeded =>
      ref.read(recipeDetailControllerProvider(widget.recipeId)).photoStatus ==
      RecipeMutationStatus.success;

  void _showSnack(ScaffoldMessengerState messenger, String message) {
    messenger
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _pickAndUpload() async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final List<XFile> files;
    try {
      files = await ImagePicker().pickMultiImage(imageQuality: 85);
    } catch (_) {
      if (mounted) _showSnack(messenger, l10n.recipeGalleryUploadFailed);
      return;
    }
    if (files.isEmpty || !mounted) return;

    setState(() => _uploading = true);
    var failed = 0;
    for (final file in files) {
      try {
        final bytes = await file.readAsBytes();
        if (!mounted) return;
        await _controller.uploadPhoto(
          FormData.fromMap({
            'file': MultipartFile.fromBytes(bytes, filename: file.name),
          }),
        );
        if (!mounted) return;
        if (!_lastPhotoMutationSucceeded) failed++;
      } catch (_) {
        failed++;
      }
    }
    if (!mounted) return;
    setState(() => _uploading = false);
    _showSnack(
      messenger,
      failed == 0
          ? l10n.recipeGalleryUploadSuccess
          : l10n.recipeGalleryUploadFailed,
    );
  }

  Future<void> _pickAndReplace(RecipePhotoOut photo) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final file = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      if (file == null || !mounted) return;
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      final succeeded = await _controller.replacePhotoBytes(
        photo.id,
        caption: photo.caption,
        bytes: bytes,
        filename: file.name,
      );
      if (!mounted) return;
      _showSnack(
        messenger,
        succeeded
            ? l10n.recipeGalleryReplaceSuccess
            : l10n.recipeGalleryReplaceFailed,
      );
    } catch (_) {
      if (!mounted) return;
      _showSnack(messenger, l10n.recipeGalleryReplaceFailed);
    }
  }

  Future<void> _editCaption(RecipePhotoOut photo) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final result = await showDialog<String?>(
      context: context,
      builder: (dialogContext) =>
          _CaptionDialog(initialCaption: photo.caption ?? ''),
    );
    if (result == null || !mounted) return;
    if (result == (photo.caption ?? '')) return;

    await _controller.updatePhotoCaption(
      photo.id,
      result.isEmpty ? null : result,
    );
    if (!mounted || _lastPhotoMutationSucceeded) return;
    _showSnack(messenger, l10n.recipeGalleryCaptionSaveFailed);
  }

  Future<void> _deletePhoto(RecipePhotoOut photo) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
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

    await _controller.deletePhoto(photo.id);
    if (!mounted || _lastPhotoMutationSucceeded) return;
    _showSnack(messenger, l10n.recipeGalleryDeleteFailed);
  }

  Future<void> _setCover(RecipePhotoOut photo) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    await _controller.setPhotoCover(photo.id);
    if (!mounted || _lastPhotoMutationSucceeded) return;
    _showSnack(messenger, l10n.recipeGallerySetCoverFailed);
  }

  Future<void> _movePhoto(int oldIndex, int newIndex) async {
    if (oldIndex == newIndex ||
        newIndex < 0 ||
        newIndex >= widget.photos.length) {
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final ids = widget.photos.map((photo) => photo.id).toList();
    final movedId = ids.removeAt(oldIndex);
    ids.insert(newIndex, movedId);
    await _controller.reorderPhotos(ids);
    if (!mounted || _lastPhotoMutationSucceeded) return;
    _showSnack(messenger, l10n.commonActionFailed);
  }

  void _showPhotoActions(RecipePhotoOut photo) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 560),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (sheetContext) {
        final colors = Theme.of(sheetContext).extension<HoomiColors>()!;
        void run(VoidCallback action) {
          Navigator.pop(sheetContext);
          action();
        }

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
                    onTap: () => run(() => _setCover(photo)),
                  ),
                ListTile(
                  leading: const Icon(Icons.edit_outlined),
                  title: Text(l10n.recipeGalleryEditCaption),
                  onTap: () => run(() => _editCaption(photo)),
                ),
                ListTile(
                  leading: const Icon(Icons.image_outlined),
                  title: Text(l10n.recipeGalleryReplaceImage),
                  onTap: () => run(() => _pickAndReplace(photo)),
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
                  onTap: () => run(() => _deletePhoto(photo)),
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final busy =
        _uploading ||
        ref.watch(
          recipeDetailControllerProvider(
            widget.recipeId,
          ).select((s) => s.photoStatus == RecipeMutationStatus.submitting),
        );

    final addButton = OutlinedButton.icon(
      onPressed: _uploading ? null : _pickAndUpload,
      icon: _uploading
          ? const SizedBox.square(
              dimension: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.add_a_photo_outlined),
      label: Text(l10n.recipeGalleryAdd),
    );

    if (widget.photos.isEmpty) {
      return Align(
        alignment: AlignmentDirectional.centerStart,
        child: addButton,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
              padding: EdgeInsets.zero,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columnCount,
                mainAxisSpacing: HoomiSpacing.sm,
                crossAxisSpacing: HoomiSpacing.sm,
              ),
              itemCount: widget.photos.length,
              itemBuilder: (context, index) {
                final photo = widget.photos[index];
                return _GalleryCell(
                  key: ValueKey(photo.id),
                  photo: photo,
                  semanticLabel: l10n.recipeGalleryPhotoLabel(index + 1),
                  coverLabel: l10n.recipeGalleryCover,
                  actionsLabel: l10n.recipeGalleryPhotoActions,
                  movePreviousLabel: l10n.recipeGalleryMovePrevious,
                  moveNextLabel: l10n.recipeGalleryMoveNext,
                  onTap: () => _openViewer(index),
                  onActions: () => _showPhotoActions(photo),
                  onMovePrevious: index == 0 || busy
                      ? null
                      : () => _movePhoto(index, index - 1),
                  onMoveNext: index == widget.photos.length - 1 || busy
                      ? null
                      : () => _movePhoto(index, index + 1),
                  showMoveControls: widget.photos.length > 1,
                );
              },
            );
          },
        ),
        const SizedBox(height: HoomiSpacing.sm),
        addButton,
      ],
    );
  }
}

class _CaptionDialog extends StatefulWidget {
  const _CaptionDialog({required this.initialCaption});

  final String initialCaption;

  @override
  State<_CaptionDialog> createState() => _CaptionDialogState();
}

class _CaptionDialogState extends State<_CaptionDialog> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initialCaption,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(l10n.recipeGalleryEditCaption),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLines: 3,
        minLines: 1,
        textInputAction: TextInputAction.done,
        decoration: InputDecoration(labelText: l10n.recipeGalleryCaptionHint),
        onSubmitted: (value) => Navigator.pop(context, value.trim()),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.recipeGalleryCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _controller.text.trim()),
          child: Text(l10n.recipeGallerySave),
        ),
      ],
    );
  }
}

class _GalleryCell extends StatelessWidget {
  const _GalleryCell({
    super.key,
    required this.photo,
    required this.semanticLabel,
    required this.coverLabel,
    required this.actionsLabel,
    required this.movePreviousLabel,
    required this.moveNextLabel,
    required this.onTap,
    required this.onActions,
    required this.onMovePrevious,
    required this.onMoveNext,
    required this.showMoveControls,
  });

  final RecipePhotoOut photo;
  final String semanticLabel;
  final String coverLabel;
  final String actionsLabel;
  final String movePreviousLabel;
  final String moveNextLabel;
  final VoidCallback onTap;
  final VoidCallback onActions;
  final VoidCallback? onMovePrevious;
  final VoidCallback? onMoveNext;
  final bool showMoveControls;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final caption = photo.caption?.trim() ?? '';
    final label = [
      semanticLabel,
      if (photo.isCover) coverLabel,
      if (caption.isNotEmpty) caption,
    ].join(', ');

    return Material(
      color: colors.surfaceAlt,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Semantics(
            button: true,
            label: label,
            child: InkWell(
              onTap: onTap,
              child: ExcludeSemantics(
                child: HoomiNetworkImage(url: photo.fileUrl, thumbWidth: 360),
              ),
            ),
          ),
          if (photo.isCover)
            PositionedDirectional(
              top: HoomiSpacing.xs,
              start: HoomiSpacing.xs,
              child: ExcludeSemantics(
                child: _CellBadge(
                  child: Icon(
                    Icons.star_rounded,
                    color: colors.warning,
                    size: 18,
                  ),
                ),
              ),
            ),
          PositionedDirectional(
            top: 0,
            end: 0,
            child: _CellButton(
              icon: Icons.more_vert_rounded,
              tooltip: actionsLabel,
              onPressed: onActions,
            ),
          ),
          if (showMoveControls) ...[
            // Icons.chevron_left/right mirror automatically in RTL, matching
            // the grid's reading order.
            if (onMovePrevious != null)
              PositionedDirectional(
                bottom: 0,
                start: 0,
                child: _CellButton(
                  icon: Icons.chevron_left,
                  tooltip: movePreviousLabel,
                  onPressed: onMovePrevious!,
                ),
              ),
            if (onMoveNext != null)
              PositionedDirectional(
                bottom: 0,
                end: 0,
                child: _CellButton(
                  icon: Icons.chevron_right,
                  tooltip: moveNextLabel,
                  onPressed: onMoveNext!,
                ),
              ),
          ],
        ],
      ),
    );
  }
}

/// 48dp tap target with a small translucent circle behind the icon so it
/// stays legible on any photo.
class _CellButton extends StatelessWidget {
  const _CellButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      constraints: const BoxConstraints.tightFor(width: 48, height: 48),
      padding: EdgeInsets.zero,
      icon: _CellBadge(child: Icon(icon, size: 20)),
    );
  }
}

class _CellBadge extends StatelessWidget {
  const _CellBadge({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface.withValues(alpha: 0.9),
        shape: BoxShape.circle,
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.xs),
        child: IconTheme.merge(
          data: IconThemeData(color: colors.ink),
          child: child,
        ),
      ),
    );
  }
}
