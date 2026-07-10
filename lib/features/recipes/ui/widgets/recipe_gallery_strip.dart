import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../../../../core/api/dio_provider.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_network_image.dart';
import '../../../../core/widgets/image_viewer/image_actions.dart';
import '../../../../core/widgets/image_viewer/image_viewer_entry.dart';
import '../../../../core/widgets/image_viewer/viewer_image.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/recipe_detail_controller.dart';
import '../../models/recipe_models.dart';

Future<bool> _pushEdit(
  BuildContext context, {
  required WidgetRef ref,
  required String recipeId,
  required RecipePhotoOut photo,
  required ImageEditResult result,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  final filename = (photo.caption?.isNotEmpty ?? false)
      ? photo.caption!
      : p.basename(result.croppedFile.path);
  final controller = ref.read(
    recipeDetailControllerProvider(recipeId).notifier,
  );
  final croppedBytes = await result.croppedFile.readAsBytes();
  final ok = await controller.replacePhotoBytes(
    photo.id,
    caption: photo.caption,
    bytes: croppedBytes,
    filename: filename,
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

class RecipeGalleryStrip extends ConsumerWidget {
  const RecipeGalleryStrip({
    super.key,
    required this.recipeId,
    required this.photos,
  });

  final String recipeId;
  final List<RecipePhotoOut> photos;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (photos.isEmpty) return const SizedBox.shrink();

    final token = ref.watch(activeAuthTokenProvider);
    final viewerImages = [
      for (final p in photos)
        ViewerImage.url(
          p.fileUrl,
          heroTag: 'recipe-photo-${p.id}',
          accessToken: token,
        ),
    ];

    return SizedBox(
      height: 80,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: photos.length,
        separatorBuilder: (ctx, i) => const SizedBox(width: HoomiSpacing.sm),
        itemBuilder: (context, i) {
          final photo = photos[i];
          return ClipRRect(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            child: HoomiNetworkImage(
              url: photo.fileUrl,
              width: 80,
              height: 80,
              thumbWidth: 160,
              heroTag: 'recipe-photo-${photo.id}',
              onTap: () => ImageViewer.open(
                context,
                images: viewerImages,
                initialIndex: i,
                onEdit: (result) => _pushEdit(
                  context,
                  ref: ref,
                  recipeId: recipeId,
                  photo: photo,
                  result: result,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}