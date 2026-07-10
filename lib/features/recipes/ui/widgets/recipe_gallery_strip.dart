import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/dio_provider.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_network_image.dart';
import '../../../../core/widgets/image_viewer/image_viewer_entry.dart';
import '../../../../core/widgets/image_viewer/viewer_image.dart';
import '../../models/recipe_models.dart';

class RecipeGalleryStrip extends ConsumerWidget {
  const RecipeGalleryStrip({super.key, required this.photos});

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
        itemBuilder: (context, i) => ClipRRect(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          child: HoomiNetworkImage(
            url: photos[i].fileUrl,
            width: 80,
            height: 80,
            thumbWidth: 160,
            heroTag: 'recipe-photo-${photos[i].id}',
            onTap: () => ImageViewer.open(
              context,
              images: viewerImages,
              initialIndex: i,
            ),
          ),
        ),
      ),
    );
  }
}