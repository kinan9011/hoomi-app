// Item photos: list/upload/patch/delete + cutout save/discard (media.md).
// Photos are rendered from the host attachment endpoint
// (`/api/v1/items/{itemId}/attachments/{attachmentId}`): the wardrobe
// upload handler writes the bytes to the host attachment bucket and links
// an Attachment row to the item (mediasvc.RegisterPhoto), so the same
// authenticated image route the Items feature uses serves them.

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../core/api/app_exception.dart';
import '../../../../../core/api/dio_provider.dart';
import '../../../../../core/api/items_api_paths.dart';
import '../../../../../core/api/server_config_provider.dart';
import '../../../../../core/theme/hoomi_colors.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../../core/widgets/glass/glass.dart';
import '../../../../../core/widgets/hoomi_network_image.dart';
import '../../../../../core/widgets/image_viewer/image_viewer_entry.dart';
import '../../../../../core/widgets/image_viewer/viewer_image.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../controllers/wardrobe_item_detail_controller.dart';
import '../../../models/wardrobe_core_models.dart';
import '../wardrobe_item_format.dart';

/// Absolute URL of a wardrobe photo's image bytes (host attachment route).
String wardrobePhotoUrl(String baseUrl, String itemId, WardrobePhoto photo) =>
    '$baseUrl${ItemsApiPaths.itemAttachment(itemId, photo.attachmentId)}';

DioMediaType _mediaTypeFor(String filename) {
  final lower = filename.toLowerCase();
  if (lower.endsWith('.png')) return DioMediaType('image', 'png');
  if (lower.endsWith('.webp')) return DioMediaType('image', 'webp');
  if (lower.endsWith('.heic')) return DioMediaType('image', 'heic');
  if (lower.endsWith('.gif')) return DioMediaType('image', 'gif');
  return DioMediaType('image', 'jpeg');
}

enum _PhotoAction { setCover, settings, saveCutout, discardCutout, delete }

Future<ImageSource?> _chooseWardrobePhotoSource(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  return showModalBottomSheet<ImageSource>(
    context: context,
    constraints: const BoxConstraints(maxWidth: 560),
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.camera_alt_outlined),
            title: Text(l10n.wardrobeDetailPhotoSourceCamera),
            onTap: () => Navigator.pop(sheetContext, ImageSource.camera),
          ),
          ListTile(
            leading: const Icon(Icons.photo_library_outlined),
            title: Text(l10n.wardrobeDetailPhotoSourceGallery),
            onTap: () => Navigator.pop(sheetContext, ImageSource.gallery),
          ),
        ],
      ),
    ),
  );
}

Future<MultipartFile?> _pickWardrobePhotoFile(BuildContext context) async {
  final source = await _chooseWardrobePhotoSource(context);
  if (source == null || !context.mounted) return null;
  final file = await ImagePicker().pickImage(
    source: source,
    imageQuality: 85,
    maxWidth: 2400,
  );
  if (file == null || !context.mounted) return null;
  final bytes = await file.readAsBytes();
  return MultipartFile.fromBytes(
    bytes,
    filename: file.name,
    contentType: _mediaTypeFor(file.name),
  );
}

/// Add-photo flow (camera/gallery sheet, picker, upload, snackbar), shared by
/// the photo section and the detail hero's "Add photo" pill. The first photo
/// becomes the cover. [onUploading] is true once a file is picked and false
/// when the upload ends.
Future<void> addWardrobePhoto(
  BuildContext context,
  WidgetRef ref, {
  required String itemId,
  required bool isFirst,
  ValueChanged<bool>? onUploading,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final provider = wardrobeItemDetailControllerProvider(itemId);
  void snack(String message) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  var started = false;
  try {
    final file = await _pickWardrobePhotoFile(context);
    if (file == null || !context.mounted) return;
    started = true;
    onUploading?.call(true);
    final ok = await ref
        .read(provider.notifier)
        .uploadPhoto(
          FormData.fromMap({
            'file': file,
            'photo_type': isFirst ? 'front' : 'detail',
            if (isFirst) 'is_cover': 'true',
          }),
        );
    if (ok) {
      snack(l10n.wardrobeDetailPhotoUploadSuccess);
    } else {
      final error = ref.read(provider).photoError;
      snack(
        error == null
            ? l10n.wardrobeDetailPhotoUploadError
            : userErrorMessage(error, l10n.wardrobeDetailPhotoUploadError),
      );
    }
  } catch (_) {
    snack(l10n.wardrobeDetailPhotoUploadError);
  } finally {
    if (started) onUploading?.call(false);
  }
}

class WardrobePhotoSection extends ConsumerStatefulWidget {
  const WardrobePhotoSection({
    super.key,
    required this.itemId,
    required this.photos,
    required this.canManage,
  });

  final String itemId;
  final List<WardrobePhoto> photos;
  final bool canManage;

  @override
  ConsumerState<WardrobePhotoSection> createState() =>
      _WardrobePhotoSectionState();
}

class _WardrobePhotoSectionState extends ConsumerState<WardrobePhotoSection> {
  bool _busy = false;

  WardrobeItemDetailController get _controller =>
      ref.read(wardrobeItemDetailControllerProvider(widget.itemId).notifier);

  String _errorText(String fallback) {
    final error = ref
        .read(wardrobeItemDetailControllerProvider(widget.itemId))
        .photoError;
    return error == null ? fallback : userErrorMessage(error, fallback);
  }

  void _snack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _upload() => addWardrobePhoto(
    context,
    ref,
    itemId: widget.itemId,
    isFirst: widget.photos.isEmpty,
    onUploading: (busy) {
      if (mounted) setState(() => _busy = busy);
    },
  );

  Future<void> _saveCutout(WardrobePhoto photo) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final file = await _pickWardrobePhotoFile(context);
      if (file == null || !mounted) return;
      setState(() => _busy = true);
      final ok = await _controller.saveCutout(
        photo.id,
        FormData.fromMap({'file': file, 'method': 'manual'}),
      );
      _snack(
        ok
            ? l10n.wardrobeDetailPhotoCutoutSaveSuccess
            : _errorText(l10n.wardrobeDetailPhotoCutoutSaveError),
      );
    } catch (_) {
      _snack(l10n.wardrobeDetailPhotoCutoutSaveError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _discardCutout(WardrobePhoto photo) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    final ok = await _controller.discardCutout(photo.id);
    if (!mounted) return;
    setState(() => _busy = false);
    _snack(
      ok
          ? l10n.wardrobeDetailPhotoCutoutDiscardSuccess
          : _errorText(l10n.wardrobeDetailPhotoCutoutDiscardError),
    );
  }

  Future<void> _setCover(WardrobePhoto photo) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await _controller.patchPhoto(
      photo.id,
      const WardrobePhotoPatchRequest(cover: true),
    );
    if (!ok) _snack(_errorText(l10n.wardrobeDetailPhotoUpdateError));
  }

  Future<void> _editSettings(WardrobePhoto photo) async {
    final l10n = AppLocalizations.of(context)!;
    final result = await showDialog<WardrobePhotoPatchRequest>(
      context: context,
      builder: (dialogContext) => _PhotoSettingsDialog(photo: photo),
    );
    if (result == null || !mounted) return;
    final ok = await _controller.patchPhoto(photo.id, result);
    if (!ok) _snack(_errorText(l10n.wardrobeDetailPhotoUpdateError));
  }

  Future<void> _deletePhoto(WardrobePhoto photo) async {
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
        icon: Icons.delete_outline,
        title: l10n.wardrobeDetailPhotoDeleteTitle,
        description: l10n.wardrobeDetailPhotoDeleteBody,
        destructiveLabel: l10n.delete,
        keepLabel: l10n.cancel,
        onConfirm: () => Navigator.pop(sheetContext, true),
      ),
    );
    if (confirmed != true || !mounted) return;
    final ok = await _controller.deletePhoto(photo.id);
    _snack(
      ok
          ? l10n.wardrobeDetailPhotoDeleteSuccess
          : _errorText(l10n.wardrobeDetailPhotoDeleteError),
    );
  }

  Future<void> _showActions(WardrobePhoto photo) async {
    final l10n = AppLocalizations.of(context)!;
    final danger = Theme.of(context).extension<HoomiColors>()!.danger;
    final hasActiveCutout = photo.hasCutout && !photo.cutoutDiscarded;
    final action = await showModalBottomSheet<_PhotoAction>(
      context: context,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 560),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (sheetContext) => SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!photo.isCover)
                ListTile(
                  leading: const Icon(Icons.star_outline_rounded),
                  title: Text(l10n.wardrobeDetailPhotoSetCover),
                  onTap: () =>
                      Navigator.pop(sheetContext, _PhotoAction.setCover),
                ),
              ListTile(
                leading: const Icon(Icons.tune_outlined),
                title: Text(l10n.wardrobeDetailPhotoSettingsTitle),
                onTap: () => Navigator.pop(sheetContext, _PhotoAction.settings),
              ),
              ListTile(
                leading: const Icon(Icons.content_cut_outlined),
                title: Text(l10n.wardrobeDetailPhotoCutoutSave),
                onTap: () =>
                    Navigator.pop(sheetContext, _PhotoAction.saveCutout),
              ),
              if (hasActiveCutout)
                ListTile(
                  leading: const Icon(Icons.layers_clear_outlined),
                  title: Text(l10n.wardrobeDetailPhotoCutoutDiscard),
                  onTap: () =>
                      Navigator.pop(sheetContext, _PhotoAction.discardCutout),
                ),
              ListTile(
                leading: Icon(Icons.delete_outline, color: danger),
                title: Text(
                  l10n.wardrobeDetailPhotoDelete,
                  style: TextStyle(color: danger),
                ),
                onTap: () => Navigator.pop(sheetContext, _PhotoAction.delete),
              ),
            ],
          ),
        ),
      ),
    );
    if (action == null || !mounted) return;
    switch (action) {
      case _PhotoAction.setCover:
        await _setCover(photo);
      case _PhotoAction.settings:
        await _editSettings(photo);
      case _PhotoAction.saveCutout:
        await _saveCutout(photo);
      case _PhotoAction.discardCutout:
        await _discardCutout(photo);
      case _PhotoAction.delete:
        await _deletePhoto(photo);
    }
  }

  void _openViewer(int index) {
    final baseUrl = ref.read(currentBaseUrlProvider);
    final token = ref.read(activeAuthTokenProvider);
    final opened = widget.photos[index];
    final viewable = [
      for (final photo in widget.photos)
        if (!photo.private || widget.canManage) photo,
    ];
    ImageViewer.open(
      context,
      images: [
        for (final photo in viewable)
          ViewerImage.url(
            wardrobePhotoUrl(baseUrl, widget.itemId, photo),
            heroTag: 'wardrobe-photo-${photo.id}',
            accessToken: token,
          ),
      ],
      initialIndex: viewable.indexOf(opened),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final baseUrl = ref.watch(currentBaseUrlProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.photos.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
            child: Text(
              l10n.wardrobeDetailPhotosEmpty,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
            ),
          )
        else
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
                  return _PhotoTile(
                    photo: photo,
                    imageUrl: wardrobePhotoUrl(baseUrl, widget.itemId, photo),
                    canManage: widget.canManage && !_busy,
                    locked: photo.private && !widget.canManage,
                    onOpen: () => _openViewer(index),
                    onActions: () => _showActions(photo),
                  );
                },
              );
            },
          ),
        if (widget.canManage) ...[
          const SizedBox(height: HoomiSpacing.sm),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: HButton.tonal(
              small: true,
              loading: _busy,
              onPressed: _upload,
              icon: Icons.add_a_photo_outlined,
              label: l10n.wardrobeDetailPhotosAddAction,
            ),
          ),
        ],
      ],
    );
  }
}

class _PhotoTile extends StatelessWidget {
  const _PhotoTile({
    required this.photo,
    required this.imageUrl,
    required this.canManage,
    required this.locked,
    required this.onOpen,
    required this.onActions,
  });

  final WardrobePhoto photo;

  /// A private photo seen by a member: shown as a lock, never loaded.
  final bool locked;
  final String imageUrl;
  final bool canManage;
  final VoidCallback onOpen;
  final VoidCallback onActions;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final typeLabel = wardrobePhotoTypeLabel(l10n, photo.photoType);

    return Semantics(
      button: true,
      image: true,
      label: typeLabel,
      child: Material(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: locked ? null : onOpen,
          onLongPress: canManage ? onActions : null,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Private photos are owner-only: the attachment route 403s for
              // members (WR21), so never request one without manage rights.
              if (locked)
                Center(
                  child: Icon(
                    Icons.lock_outline,
                    size: 40,
                    color: colors.inkMuted,
                  ),
                )
              else
                HoomiNetworkImage(
                  url: imageUrl,
                  thumbWidth: 400,
                  heroTag: 'wardrobe-photo-${photo.id}',
                  errorWidget: Center(
                    child: Icon(
                      Icons.image_outlined,
                      size: 40,
                      color: colors.inkMuted,
                    ),
                  ),
                ),
              PositionedDirectional(
                bottom: HoomiSpacing.xs,
                start: HoomiSpacing.xs,
                end: HoomiSpacing.xs,
                child: Wrap(
                  spacing: HoomiSpacing.xs,
                  runSpacing: HoomiSpacing.xs,
                  children: [
                    if (photo.isCover)
                      _Badge(
                        icon: Icons.star_rounded,
                        tooltip: l10n.wardrobeDetailPhotoCover,
                        color: colors.warning,
                      ),
                    if (photo.private)
                      _Badge(
                        icon: Icons.lock_outline,
                        tooltip: l10n.wardrobeDetailPhotoPrivateLabel,
                        color: colors.inkMuted,
                      ),
                    if (photo.hasCutout && !photo.cutoutDiscarded)
                      _Badge(
                        icon: Icons.content_cut_outlined,
                        tooltip: l10n.wardrobeDetailPhotoCutoutBadge,
                        color: colors.accent,
                      ),
                  ],
                ),
              ),
              if (canManage)
                PositionedDirectional(
                  top: 0,
                  end: 0,
                  child: IconButton(
                    tooltip: l10n.wardrobeDetailPhotoOpenActions,
                    style: IconButton.styleFrom(
                      backgroundColor: colors.surface.withValues(alpha: 0.85),
                    ),
                    onPressed: onActions,
                    icon: const Icon(Icons.more_vert_rounded, size: 20),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.icon,
    required this.tooltip,
    required this.color,
  });

  final IconData icon;
  final String tooltip;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Tooltip(
      message: tooltip,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surface.withValues(alpha: 0.9),
          shape: BoxShape.circle,
        ),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.xs),
          child: Icon(icon, color: color, size: 16),
        ),
      ),
    );
  }
}

class _PhotoSettingsDialog extends StatefulWidget {
  const _PhotoSettingsDialog({required this.photo});

  final WardrobePhoto photo;

  @override
  State<_PhotoSettingsDialog> createState() => _PhotoSettingsDialogState();
}

class _PhotoSettingsDialogState extends State<_PhotoSettingsDialog> {
  late String _photoType;
  late bool _private;
  late bool _exportable;
  late bool _aiShareable;

  @override
  void initState() {
    super.initState();
    _photoType = widget.photo.photoType;
    _private = widget.photo.private;
    _exportable = widget.photo.exportable;
    _aiShareable = widget.photo.aiShareable;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final types = <String>{...kWardrobePhotoTypes, _photoType};

    return AlertDialog(
      title: Text(l10n.wardrobeDetailPhotoSettingsTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<String>(
              initialValue: _photoType,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: l10n.wardrobeDetailPhotoTypeLabel,
              ),
              items: [
                for (final type in types)
                  DropdownMenuItem(
                    value: type,
                    child: Text(
                      wardrobePhotoTypeLabel(l10n, type),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: (value) =>
                  setState(() => _photoType = value ?? _photoType),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.wardrobeDetailPhotoPrivateLabel),
              value: _private,
              onChanged: (value) => setState(() => _private = value),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.wardrobeDetailPhotoExportableLabel),
              value: _exportable,
              onChanged: (value) => setState(() => _exportable = value),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.wardrobeDetailPhotoAiShareableLabel),
              value: _aiShareable,
              onChanged: (value) => setState(() => _aiShareable = value),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(
            WardrobePhotoPatchRequest(
              photoType: _photoType == widget.photo.photoType
                  ? null
                  : _photoType,
              // Sent together: PATCH is all-or-nothing for this trio (see
              // media.md) — never send just one of the three.
              private: _private,
              exportable: _exportable,
              aiShareable: _aiShareable,
            ),
          ),
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
