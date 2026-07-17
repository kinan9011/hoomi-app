import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/server_config_provider.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_network_image.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';
import 'item_photo_gallery.dart';

class PhotoCardWithStar extends ConsumerWidget {
  const PhotoCardWithStar({
    super.key,
    required this.attachment,
    required this.itemId,
    required this.onSetPrimary,
  });

  final ItemAttachment attachment;
  final String itemId;
  final VoidCallback onSetPrimary;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isPrimary = attachment.primary;
    final baseUrl = ref.watch(currentBaseUrlProvider);
    return Stack(
      children: [
        SizedBox(
          width: 80,
          height: 80,
          child: HoomiNetworkImage(
            url: attachmentImageUrl(baseUrl, itemId, attachment.id),
            width: 80,
            height: 80,
            thumbWidth: 160,
            errorWidget: const _PlaceholderPhoto(),
          ),
        ),
        Positioned.directional(
          textDirection: Directionality.of(context),
          top: HoomiSpacing.xs,
          end: HoomiSpacing.xs,
          child: Semantics(
            label: isPrimary
                ? l10n.primaryPhotoTooltip
                : l10n.setPrimaryPhotoTooltip,
            child: Tooltip(
              message: isPrimary
                  ? l10n.primaryPhotoTooltip
                  : l10n.setPrimaryPhotoTooltip,
              child: SizedBox(
                width: 44,
                height: 44,
                child: GestureDetector(
                  onTap: isPrimary
                      ? () => ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(l10n.primaryPhotoAlreadySet),
                            duration: const Duration(seconds: 4),
                          ),
                        )
                      : onSetPrimary,
                  child: Center(
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: const BoxDecoration(
                        color: Colors.black26,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isPrimary ? Icons.star : Icons.star_border,
                        color: isPrimary
                            ? Colors.amber
                            : Colors.amber.withValues(alpha: 0.8),
                        size: 22,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PlaceholderPhoto extends StatelessWidget {
  const _PlaceholderPhoto();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: const Center(child: Icon(Icons.photo_library, size: 40)),
    );
  }
}
