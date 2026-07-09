import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/dio_provider.dart';
import '../../../../core/api/server_config_provider.dart';
import '../../../../core/widgets/hoomi_network_image.dart';
import '../../models/location_models.dart';

/// Builds the viewable URL for a floor plan image. The backend stores the
/// image bytes in blob storage and exposes them at this endpoint; the auth
/// token is passed via the `access_token` query parameter because
/// `CachedNetworkImage` cannot attach custom headers to the image request.
String floorPlanImageUrl({
  required String baseUrl,
  required String locationId,
  required String? authToken,
}) {
  final uri = Uri.parse('$baseUrl/api/v1/locations/$locationId/floor-plan/image');
  return uri
      .replace(
    queryParameters: (authToken == null || authToken.isEmpty)
        ? null
        : {'access_token': authToken},
  )
      .toString();
}

class FloorPlanCanvas extends ConsumerWidget {
  const FloorPlanCanvas({
    super.key,
    required this.floorPlan,
    required this.transformController,
    this.imageSize,
    required this.onImageSizeResolved,
    this.onTap,
    required this.onDeleteMarker,
  });

  final FloorPlan floorPlan;
  final TransformationController transformController;
  final Size? imageSize;
  final ValueChanged<Size> onImageSizeResolved;
  final ValueChanged<Offset>? onTap; // null when placement disabled
  final ValueChanged<String> onDeleteMarker; // markerId

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final baseUrl = ref.watch(currentBaseUrlProvider);
    final authToken = ref.watch(activeAuthTokenProvider);
    final locationId = floorPlan.locationId;
    final imageUrl = (locationId == null || locationId.isEmpty)
        ? null
        : floorPlanImageUrl(
      baseUrl: baseUrl,
      locationId: locationId,
      authToken: authToken,
    );

    // Resolve natural image dimensions after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (imageSize != null || imageUrl == null) return;
      final imageStream = NetworkImage(imageUrl).resolve(
        ImageConfiguration.empty,
      );
      imageStream.addListener(
        ImageStreamListener((info, _) {
          onImageSizeResolved(
            Size(
              info.image.width.toDouble(),
              info.image.height.toDouble(),
            ),
          );
        }),
      );
    });

    return InteractiveViewer(
      transformationController: transformController,
      constrained: false,
      minScale: 0.5,
      maxScale: 4.0,
      child: GestureDetector(
        onTapUp: (details) {
          if (onTap == null || imageSize == null) return;
          final matrix = transformController.value;
          final inverse = Matrix4.inverted(matrix);
          final localPos = MatrixUtils.transformPoint(
            inverse,
            details.localPosition,
          );
          final normalized = Offset(
            (localPos.dx / imageSize!.width).clamp(0.0, 1.0),
            (localPos.dy / imageSize!.height).clamp(0.0, 1.0),
          );
          onTap!(normalized);
        },
        child: Stack(
          children: [
            if (imageUrl != null)
              HoomiNetworkImage(
                url: imageUrl,
                fit: BoxFit.contain,
                thumbWidth: 1200,
                thumbQuality: 85,
              )
            else
              const ColoredBox(color: Colors.black12),
            if (imageSize != null)
              for (final marker in floorPlan.markers)
                Positioned(
                  left: marker.x * imageSize!.width - 6,
                  top: marker.y * imageSize!.height - 6,
                  child: _MarkerDot(
                    marker: marker,
                    onDelete: onDeleteMarker,
                  ),
                ),
          ],
        ),
      ),
    );
  }
}

class _MarkerDot extends StatelessWidget {
  const _MarkerDot({
    required this.marker,
    required this.onDelete,
  });

  final FloorPlanMarker marker;
  final ValueChanged<String> onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      label: '${marker.itemName ?? 'Unknown'} marker — tap to remove',
      button: true,
      child: GestureDetector(
        onTap: () => onDelete(marker.id),
        onLongPress: () => onDelete(marker.id),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 100),
              child: Container(
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(4),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                child: Text(
                  marker.itemName ?? '',
                  maxLines: 1,
                  style: theme.textTheme.labelSmall,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: theme.colorScheme.primary,
                border: Border.all(color: Colors.white, width: 1.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
