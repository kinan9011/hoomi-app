import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../../../../core/api/dio_provider.dart';
import '../../../../core/api/server_config_provider.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/hoomi_network_image.dart';
import '../../../../core/widgets/image_viewer/image_actions.dart';
import '../../../../core/widgets/image_viewer/image_viewer_entry.dart';
import '../../../../core/widgets/image_viewer/viewer_image.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/item_detail_controller.dart';
import '../../models/item_models.dart';

String attachmentImageUrl(String baseUrl, String itemId, String attachmentId) =>
    '$baseUrl/api/v1/items/$itemId/attachments/$attachmentId';

Future<bool> _pushEdit(
  BuildContext context, {
  required WidgetRef ref,
  required String itemId,
  required ItemAttachment attachment,
  required ImageEditResult result,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  final filename = attachment.title.isNotEmpty
      ? attachment.title
      : p.basename(result.croppedFile.path);
  final controller = ref.read(itemDetailControllerProvider(itemId).notifier);
  final croppedBytes = await result.croppedFile.readAsBytes();
  final ok = await controller.replaceAttachmentBytes(
    attachment.id,
    type: attachment.type,
    title: attachment.title,
    bytes: croppedBytes,
    filename: filename,
    primary: attachment.primary,
  );
  messenger.clearSnackBars();
  messenger.showSnackBar(
    SnackBar(
      content: Text(
        ok ? l10n.imageViewerEditSynced : l10n.imageViewerEditSyncFailed,
      ),
    ),
  );
  return ok;
}

/// Hero photo gallery (`HeroBox`, `hoomi-screens1.jsx:85`): 230 px tinted
/// box in the item's room [hue], swipeable photos (primary first), star,
/// "1 / n" counter, "Add photo" pill, tap opens the viewer.
class ItemPhotoGallery extends ConsumerStatefulWidget {
  const ItemPhotoGallery({
    super.key,
    required this.itemId,
    required this.photos,
    this.onAddPhoto,
    this.onSetPrimary,
    this.hue = 250,
  });

  final String itemId;
  final List<ItemAttachment> photos;

  /// Null hides every "add photo" affordance (read-only users).
  final VoidCallback? onAddPhoto;

  /// Null makes the primary star a read-only badge (read-only users).
  final ValueChanged<String>? onSetPrimary;

  /// Room hue of the item's location (box tint).
  final double hue;

  @override
  ConsumerState<ItemPhotoGallery> createState() => _ItemPhotoGalleryState();
}

class _ItemPhotoGalleryState extends ConsumerState<ItemPhotoGallery> {
  final _pageController = PageController();
  int _page = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant ItemPhotoGallery oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Photos can be removed (or reordered by a primary change) underneath us.
    if (_page >= widget.photos.length && widget.photos.isNotEmpty) {
      _page = widget.photos.length - 1;
      if (_pageController.hasClients) _pageController.jumpToPage(_page);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final baseUrl = ref.watch(currentBaseUrlProvider);
    final token = ref.watch(activeAuthTokenProvider);
    final itemId = widget.itemId;
    // Primary photo first so the gallery opens on it.
    final photos = [
      ...widget.photos.where((p) => p.primary),
      ...widget.photos.where((p) => !p.primary),
    ];
    final addPill = widget.onAddPhoto == null
        ? null
        : PositionedDirectional(
            bottom: 6,
            end: 6,
            child: _AddPhotoPill(
              label: l10n.addItemPhoto,
              onTap: widget.onAddPhoto!,
            ),
          );

    if (photos.isEmpty) {
      final tone = g.modTone(widget.hue);
      return HeroBox(
        hue: widget.hue,
        height: 230,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 48),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // The glyph gives way first at large text sizes.
                    Flexible(
                      child: FittedBox(
                        child: Icon(
                          Icons.inventory_2_rounded,
                          size: 72,
                          color: tone.fg,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.noItemPhotosYet,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: hText(context, 15, weight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
            ),
            ?addPill,
          ],
        ),
      );
    }

    final viewerImages = [
      for (final p in photos)
        ViewerImage.url(
          attachmentImageUrl(baseUrl, itemId, p.id),
          heroTag: 'item-$itemId-photo-${p.id}',
          accessToken: token,
          wasPrimary: p.primary,
          isPrimary: p.primary,
        ),
    ];
    final page = _page.clamp(0, photos.length - 1);
    final current = photos[page];

    return HeroBox(
      hue: widget.hue,
      height: 230,
      child: Stack(
        fit: StackFit.expand,
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: photos.length,
            onPageChanged: (i) => setState(() => _page = i),
            itemBuilder: (context, index) {
              final photo = photos[index];
              return HoomiNetworkImage(
                url: attachmentImageUrl(baseUrl, itemId, photo.id),
                fit: BoxFit.contain,
                thumbWidth: 800,
                thumbQuality: 90,
                heroTag: 'item-$itemId-photo-${photo.id}',
                onTap: () => ImageViewer.open(
                  context,
                  images: viewerImages,
                  initialIndex: index,
                  onEdit: (result) => _pushEdit(
                    context,
                    ref: ref,
                    itemId: itemId,
                    attachment: photo,
                    result: result,
                  ),
                  onSetPrimary: () => ref
                      .read(itemDetailControllerProvider(itemId).notifier)
                      .setPrimaryPhoto(photo.id),
                ),
              );
            },
          ),
          // Primary star: filled on the primary photo; on others it sets
          // the photo as primary (writers only).
          PositionedDirectional(
            top: 6,
            end: 6,
            child: _OverlayIconButton(
              icon: current.primary ? Icons.star : Icons.star_border,
              iconColor: Colors.amber,
              tooltip: current.primary
                  ? l10n.primaryPhotoTooltip
                  : l10n.setPrimaryPhotoTooltip,
              onPressed: current.primary || widget.onSetPrimary == null
                  ? null
                  : () => widget.onSetPrimary!(current.id),
            ),
          ),
          if (photos.length > 1)
            PositionedDirectional(
              bottom: 12,
              start: 12,
              // A counter instead of one dot per photo: dots overflowed the
              // box on narrow screens once an item had ~25 photos.
              child: DecoratedBox(
                decoration: g.bar.copyWith(
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  child: Text(
                    l10n.itemDetailPhotoCounter(page + 1, photos.length),
                    style: hText(context, 12.5, weight: FontWeight.w700),
                  ),
                ),
              ),
            ),
          ?addPill,
        ],
      ),
    );
  }
}

/// Glass "Add photo" pill (design `hoomi-screens1.jsx:87`) with a 44 px
/// tap target.
class _AddPhotoPill extends StatelessWidget {
  const _AddPhotoPill({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Tooltip(
      message: label,
      excludeFromSemantics: true,
      child: Semantics(
        button: true,
        child: Pressable(
          onTap: onTap,
          borderRadius: BorderRadius.circular(99),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: GlassSurface(
                decoration: g.bar.copyWith(
                  borderRadius: BorderRadius.circular(99),
                ),
                blur: g.barBlur,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.photo_camera_rounded, size: 16, color: g.ink),
                      const SizedBox(width: 6),
                      Text(
                        label,
                        style: hText(context, 12.5, weight: FontWeight.w700),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// 48dp circular button readable on top of any photo.
class _OverlayIconButton extends StatelessWidget {
  const _OverlayIconButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.iconColor,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      style: IconButton.styleFrom(
        backgroundColor: Colors.black45,
        disabledBackgroundColor: Colors.black45,
        foregroundColor: iconColor ?? Colors.white,
        disabledForegroundColor: iconColor ?? Colors.white,
      ),
      icon: Icon(icon),
    );
  }
}
