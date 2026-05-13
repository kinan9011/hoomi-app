import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

class ItemPhotoGallery extends StatelessWidget {
  const ItemPhotoGallery({super.key, required this.photos, this.onAddPhoto});

  final List<ItemAttachment> photos;
  final VoidCallback? onAddPhoto;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                    color: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerHighest,
                  ),
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.photo_outlined, size: 48),
                      const SizedBox(height: HoomiSpacing.sm),
                      Text(
                        photo.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                      ),
                      if (photo.primary) ...[
                        const SizedBox(height: HoomiSpacing.xs),
                        Chip(label: Text(l10n.primaryPhoto)),
                      ],
                    ],
                  ),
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
