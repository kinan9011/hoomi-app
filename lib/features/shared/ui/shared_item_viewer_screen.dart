import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_network_image.dart';
import '../../../core/widgets/image_viewer/image_viewer_entry.dart';
import '../../../core/widgets/image_viewer/viewer_image.dart';
import '../controllers/shared_item_viewer_controller.dart';
import '../models/shared_item.dart';

class SharedItemViewerScreen extends ConsumerStatefulWidget {
  const SharedItemViewerScreen({super.key, required this.token});

  final String token;

  @override
  ConsumerState<SharedItemViewerScreen> createState() =>
      _SharedItemViewerScreenState();
}

class _SharedItemViewerScreenState
    extends ConsumerState<SharedItemViewerScreen> {
  @override
  Widget build(BuildContext context) {
    final asyncState = ref.watch(
      sharedItemViewerControllerProvider(widget.token),
    );
    final colors =
        Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        title: const Text('Shared Items'),
        backgroundColor: colors.surfaceVariant,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          TextButton(
            onPressed: () => context.go('/'),
            child: Text('Open App', style: TextStyle(color: colors.primary)),
          ),
        ],
      ),
      body: SafeArea(
        child: asyncState.when(
          loading: () =>
              Center(child: CircularProgressIndicator(color: colors.primary)),
          error: (error, _) => _buildError(context, error, colors),
          data: (items) => _buildList(context, items, colors, textTheme),
        ),
      ),
    );
  }

  Widget _buildError(BuildContext context, Object error, HoomiColors colors) {
    // Determine error message from DioException status code (per D-07):
    // 404 → invalid token, 410 → expired token, other → network error
    String message = 'Unable to load shared items.';
    if (error is DioException) {
      final code = error.response?.statusCode;
      if (code == 404) {
        message = 'This share link is invalid or has been removed.';
      } else if (code == 410) {
        message = 'This share link has expired.';
      }
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ErrorView(
          message: message,
          onRetry: () => ref
              .read(sharedItemViewerControllerProvider(widget.token).notifier)
              .load(),
          retryLabel: 'Retry',
        ),
        const SizedBox(height: HoomiSpacing.md),
        TextButton.icon(
          onPressed: () => context.go('/'),
          icon: const Icon(Icons.home_outlined),
          label: const Text('Back to app'),
        ),
      ],
    );
  }

  Widget _buildList(
    BuildContext context,
    List<SharedItem> items,
    HoomiColors colors,
    TextTheme textTheme,
  ) {
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 48,
              color: colors.onSurfaceVariant,
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              'No items in this share',
              style: textTheme.bodyLarge?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      itemCount: items.length,
      itemBuilder: (context, index) => _SharedItemCard(
        item: items[index],
        colors: colors,
        textTheme: textTheme,
      ),
    );
  }
}

class _SharedItemCard extends StatelessWidget {
  const _SharedItemCard({
    required this.item,
    required this.colors,
    required this.textTheme,
  });

  final SharedItem item;
  final HoomiColors colors;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      color: colors.surfaceVariant,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.xs,
        ),
        leading: item.primaryPhotoUrl != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                child: HoomiNetworkImage(
                  url: item.primaryPhotoUrl!,
                  width: 48,
                  height: 48,
                  thumbWidth: 96,
                  heroTag: 'shared-item-${item.id}-photo',
                  onTap: () => ImageViewer.openOne(
                    context,
                    image: ViewerImage.url(
                      item.primaryPhotoUrl!,
                      heroTag: 'shared-item-${item.id}-photo',
                    ),
                  ),
                  errorWidget: _placeholder(colors),
                ),
              )
            : _placeholder(colors),
        title: Text(
          item.name,
          style: textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: colors.onSurface,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (item.assetId != null)
              Text(
                '#${item.assetId}',
                style: textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            if (item.locationName != null)
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 12,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(width: 2),
                  Text(
                    item.locationName!,
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _placeholder(HoomiColors colors) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Icon(Icons.inventory_2_outlined, size: 24, color: colors.primary),
    );
  }
}
