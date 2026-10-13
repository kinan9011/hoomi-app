import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../../../../core/api/dio_provider.dart';
import '../../../../core/api/server_config_provider.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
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

class ItemPhotoGallery extends ConsumerStatefulWidget {
  const ItemPhotoGallery({
    super.key,
    required this.itemId,
    required this.photos,
    this.onAddPhoto,
    this.onSetPrimary,
  });

  final String itemId;
  final List<ItemAttachment> photos;

  /// Null hides every "add photo" affordance (read-only users).
  final VoidCallback? onAddPhoto;

  /// Null makes the primary star a read-only badge (read-only users).
  final ValueChanged<String>? onSetPrimary;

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
    final colorScheme = Theme.of(context).colorScheme;
    final baseUrl = ref.watch(currentBaseUrlProvider);
    final token = ref.watch(activeAuthTokenProvider);
    final itemId = widget.itemId;
    // Primary photo first so the gallery opens on it.
    final photos = [
      ...widget.photos.where((p) => p.primary),
      ...widget.photos.where((p) => !p.primary),
    ];

    if (photos.isEmpty) {
      return HoomiCard(
        // Min (not fixed) height: the message wraps at large text sizes.
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 200),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.photo_camera_back_outlined, size: 40),
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  l10n.noItemPhotosYet,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                if (widget.onAddPhoto != null) ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  TextButton.icon(
                    onPressed: widget.onAddPhoto,
                    icon: const Icon(Icons.add_a_photo_outlined),
                    label: Text(l10n.addItemPhoto),
                  ),
                ],
              ],
            ),
          ),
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

    return HoomiCard(
      child: SizedBox(
        height: 240,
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
              top: HoomiSpacing.xs,
              end: HoomiSpacing.xs,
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
            if (widget.onAddPhoto != null)
              PositionedDirectional(
                top: HoomiSpacing.xs,
                start: HoomiSpacing.xs,
                child: _OverlayIconButton(
                  icon: Icons.add_a_photo_outlined,
                  tooltip: l10n.addItemPhoto,
                  onPressed: widget.onAddPhoto,
                ),
              ),
            if (photos.length > 1)
              PositionedDirectional(
                bottom: HoomiSpacing.sm,
                end: HoomiSpacing.sm,
                // A counter instead of one dot per photo: dots overflowed the
                // card on narrow screens once an item had ~25 photos.
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: colorScheme.inverseSurface.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiSpacing.sm,
                      vertical: 2,
                    ),
                    child: Text(
                      l10n.itemDetailPhotoCounter(page + 1, photos.length),
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: colorScheme.onInverseSurface,
                      ),
                    ),
                  ),
                ),
              ),
          ],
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
