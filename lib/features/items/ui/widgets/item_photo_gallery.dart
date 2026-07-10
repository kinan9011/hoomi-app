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
  final controller = ref.read(
    itemDetailControllerProvider(itemId).notifier,
  );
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

class ItemPhotoGallery extends ConsumerWidget {
  const ItemPhotoGallery({
    super.key,
    required this.itemId,
    required this.photos,
    this.onAddPhoto,
  });

  final String itemId;
  final List<ItemAttachment> photos;
  final VoidCallback? onAddPhoto;


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final baseUrl = ref.watch(currentBaseUrlProvider);
    final token = ref.watch(activeAuthTokenProvider);

    if (photos.isEmpty) {
      return HoomiCard(
        child: SizedBox(
          height: 240,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.photo_camera_back_outlined, size: 40),
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  l10n.noItemPhotosYet,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: HoomiSpacing.xs),
                TextButton.icon(
                  onPressed: onAddPhoto,
                  icon: const Icon(Icons.add_a_photo_outlined),
                  label: Text(l10n.addItemPhoto),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 240,
            child: PageView.builder(
              itemCount: photos.length,
              itemBuilder: (context, index) {
                final photo = photos[index];
                final url = attachmentImageUrl(baseUrl, itemId, photo.id);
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
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    HoomiNetworkImage(
                      url: url,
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
                    ),
                    Positioned(
                      left: HoomiSpacing.md,
                      right: HoomiSpacing.md,
                      bottom: HoomiSpacing.md,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Text(
                          //   photo.title,
                          //   maxLines: 2,
                          //   overflow: TextOverflow.ellipsis,
                          //   textAlign: TextAlign.center,
                          //   style: Theme.of(context).textTheme.bodySmall
                          //       ?.copyWith(
                          //         color: Colors.white,
                          //         shadows: const [
                          //           Shadow(
                          //             offset: Offset(0, 1),
                          //             blurRadius: 3,
                          //             color: Colors.black54,
                          //           ),
                          //         ],
                          //       ),
                          // ),
                          // if (photo.primary) ...[
                          //   const SizedBox(height: HoomiSpacing.xs),
                          //   Chip(label: Text(l10n.primaryPhoto)),
                          // ],
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          if (photos.length > 1) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var index = 0; index < photos.length; index++) ...[
                  if (index > 0) const SizedBox(width: HoomiSpacing.xs),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}
