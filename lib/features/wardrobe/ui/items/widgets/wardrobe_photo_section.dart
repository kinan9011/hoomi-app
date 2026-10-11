// Photo list/upload/patch/delete + cutout save/discard (task 5). Built to
// the full frozen contract (test/features/wardrobe/fixtures/contracts/
// media.md) even though uploaded bytes are currently discarded server-side
// — there is no display URL on WardrobePhoto, so this renders metadata
// placeholders, never a fabricated image. Multipart mechanics copied from
// RecipeGalleryManager / RecipesRepository.uploadPhoto.

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../core/theme/hoomi_colors.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../controllers/wardrobe_item_detail_controller.dart';
import '../../../models/wardrobe_core_models.dart';

const List<String> kWardrobePhotoTypes = <String>[
  'front',
  'back',
  'side',
  'detail',
  'tag',
  'other',
];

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
  bool _uploading = false;

  WardrobeItemDetailController get _controller =>
      ref.read(wardrobeItemDetailControllerProvider(widget.itemId).notifier);

  Future<void> _chooseSourceAndUpload() async {
    final l10n = AppLocalizations.of(context)!;
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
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
    if (source == null || !mounted) return;
    await _pickAndUpload(source);
  }

  Future<void> _pickAndUpload(ImageSource source) async {
    final file = await ImagePicker().pickImage(
      source: source,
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
      final ok = await _controller.uploadPhoto(formData);
      if (!mounted) return;
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(
              ok
                  ? l10n.wardrobeDetailPhotoUploadSuccess
                  : l10n.wardrobeDetailPhotoUploadError,
            ),
          ),
        );
    } catch (_) {
      if (!mounted) return;
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.wardrobeDetailPhotoUploadError)),
        );
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _setCover(WardrobePhoto photo) async {
    final ok = await _controller.patchPhoto(
      photo.id,
      const WardrobePhotoPatchRequest(cover: true),
    );
    if (!mounted) return;
    if (!ok) {
      _showError(
        context,
        AppLocalizations.of(context)!.wardrobeDetailPhotoUpdateError,
      );
    }
  }

  Future<void> _editSettings(WardrobePhoto photo) async {
    final l10n = AppLocalizations.of(context)!;
    final result = await showDialog<WardrobePhotoPatchRequest>(
      context: context,
      builder: (dialogContext) => _PhotoSettingsDialog(photo: photo),
    );
    if (result == null || !mounted) return;
    final ok = await _controller.patchPhoto(photo.id, result);
    if (!mounted) return;
    if (!ok) _showError(context, l10n.wardrobeDetailPhotoUpdateError);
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
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            ok
                ? l10n.wardrobeDetailPhotoDeleteSuccess
                : l10n.wardrobeDetailPhotoDeleteError,
          ),
        ),
      );
  }

  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _showActions(WardrobePhoto photo) {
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
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _setCover(photo);
                  },
                ),
              ListTile(
                leading: const Icon(Icons.tune_outlined),
                title: Text(l10n.wardrobeDetailPhotoTypeLabel),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _editSettings(photo);
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.delete_outline,
                  color: Theme.of(
                    sheetContext,
                  ).extension<HoomiColors>()!.danger,
                ),
                title: Text(
                  l10n.wardrobeDetailPhotoDelete,
                  style: TextStyle(
                    color: Theme.of(
                      sheetContext,
                    ).extension<HoomiColors>()!.danger,
                  ),
                ),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _deletePhoto(photo);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.wardrobeDetailPhotosStorageNotice,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: colors.inkSoft),
              ),
            ),
            if (widget.canManage)
              IconButton(
                tooltip: l10n.wardrobeDetailPhotosAddAction,
                onPressed: _uploading ? null : _chooseSourceAndUpload,
                icon: _uploading
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.add_a_photo_outlined),
              ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.sm),
        if (widget.photos.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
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
                    canManage: widget.canManage,
                    onTap: widget.canManage ? () => _showActions(photo) : null,
                  );
                },
              );
            },
          ),
      ],
    );
  }
}

class _PhotoTile extends StatelessWidget {
  const _PhotoTile({
    required this.photo,
    required this.canManage,
    required this.onTap,
  });

  final WardrobePhoto photo;
  final bool canManage;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Semantics(
      button: canManage,
      label: photo.photoType,
      child: Material(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Center(
                child: Icon(
                  Icons.image_outlined,
                  size: 40,
                  color: colors.inkMuted,
                ),
              ),
              if (photo.isCover)
                PositionedDirectional(
                  top: HoomiSpacing.xs,
                  start: HoomiSpacing.xs,
                  child: _Badge(
                    icon: Icons.star_rounded,
                    tooltip: l10n.wardrobeDetailPhotoCover,
                    color: colors.warning,
                  ),
                ),
              if (photo.private)
                PositionedDirectional(
                  bottom: HoomiSpacing.xs,
                  start: HoomiSpacing.xs,
                  child: _Badge(
                    icon: Icons.lock_outline,
                    tooltip: l10n.wardrobeDetailPhotoPrivateLabel,
                    color: colors.inkMuted,
                  ),
                ),
              if (canManage)
                PositionedDirectional(
                  top: 0,
                  end: 0,
                  child: IconButton(
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).moreButtonTooltip,
                    onPressed: onTap,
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

    return AlertDialog(
      title: Text(l10n.wardrobeDetailPhotoTypeLabel),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<String>(
              initialValue: _photoType,
              decoration: InputDecoration(
                labelText: l10n.wardrobeDetailPhotoTypeLabel,
              ),
              items: [
                for (final type in kWardrobePhotoTypes)
                  DropdownMenuItem(value: type, child: Text(type)),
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
              photoType: _photoType,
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
