import 'package:flutter/material.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/widgets/hoomi_network_image.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';

class RecipeGalleryStrip extends StatelessWidget {
  const RecipeGalleryStrip({super.key, required this.photos});

  final List<RecipePhotoOut> photos;

  @override
  Widget build(BuildContext context) {
    if (photos.isEmpty) return const SizedBox.shrink();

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
          ),
        ),
      ),
    );
  }
}
