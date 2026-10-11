// `/shared/wardrobe/:token` (Wave 6) — public, unauthenticated redacted
// wardrobe share viewer. Reached via the web share link or the
// `hoomi://wardrobe/shares/:token` deep link. Never touches WardrobeItem —
// only the redacted DTO (see shares.md).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/api/server_config_provider.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/wardrobe_public_share_repository.dart';
import '../../models/wardrobe_transfer_models.dart';

class WardrobePublicShareScreen extends ConsumerWidget {
  const WardrobePublicShareScreen({super.key, required this.token});

  final String token;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(wardrobePublicShareViewProvider(token));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wardrobeSharedViewerTitle)),
      body: SafeArea(
        child: async.when(
          loading: () => const LoadingView(),
          error: (error, _) => _buildError(context, ref, l10n, error),
          data: (view) => _buildContent(context, l10n, view),
        ),
      ),
    );
  }

  Widget _buildError(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    Object error,
  ) {
    if (error is WardrobeShareExpiredException) {
      return EmptyStateView(
        icon: Icons.link_off_outlined,
        title: l10n.wardrobeSharedViewerExpiredTitle,
        subtitle: l10n.wardrobeSharedViewerExpiredBody,
      );
    }
    if (error is NotFoundException) {
      return EmptyStateView(
        icon: Icons.search_off_outlined,
        title: l10n.wardrobeSharedViewerNotFoundTitle,
        subtitle: l10n.wardrobeSharedViewerNotFoundBody,
      );
    }
    return ErrorView(
      message: l10n.wardrobeSharedViewerLoadError,
      onRetry: () => ref.invalidate(wardrobePublicShareViewProvider(token)),
    );
  }

  Widget _buildContent(
    BuildContext context,
    AppLocalizations l10n,
    WardrobePublicShareView view,
  ) {
    if (view.items.isEmpty) {
      return EmptyStateView(
        icon: Icons.checkroom_outlined,
        title: l10n.wardrobeSharedViewerEmpty,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Text(
            l10n.wardrobeSharedViewerSubtitle(view.share.recipientLabel),
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 200,
              mainAxisSpacing: HoomiSpacing.sm,
              crossAxisSpacing: HoomiSpacing.sm,
              childAspectRatio: 0.75,
            ),
            itemCount: view.items.length,
            itemBuilder: (context, index) =>
                _RedactedItemCard(item: view.items[index]),
          ),
        ),
      ],
    );
  }
}

class _RedactedItemCard extends ConsumerWidget {
  const _RedactedItemCard({required this.item});

  final WardrobeRedactedItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final baseUrl = ref.watch(currentBaseUrlProvider);
    final photo = item.photos.isEmpty ? null : item.photos.first;

    return InkWell(
      onTap: () => _showDetails(context, item),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: photo == null
                  ? const ColoredBox(
                      color: Colors.black12,
                      child: Icon(Icons.checkroom_outlined),
                    )
                  : Image.network(
                      '$baseUrl${photo.url}',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const ColoredBox(
                            color: Colors.black12,
                            child: Icon(Icons.broken_image_outlined),
                          ),
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.sm),
              child: Text(
                item.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDetails(BuildContext context, WardrobeRedactedItem item) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.name, style: Theme.of(context).textTheme.titleMedium),
            if (item.description?.isNotEmpty ?? false) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(item.description!),
            ],
            const SizedBox(height: HoomiSpacing.sm),
            Wrap(
              spacing: HoomiSpacing.sm,
              runSpacing: HoomiSpacing.sm,
              children: [
                if (item.category != null) Chip(label: Text(item.category!)),
                if (item.primaryColor != null)
                  Chip(label: Text(item.primaryColor!)),
                if (item.sizeLabel != null) Chip(label: Text(item.sizeLabel!)),
                for (final tag in item.styleTags) Chip(label: Text(tag)),
              ],
            ),
            if (item.createdAt.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                l10n.wardrobeSharedViewerAddedOn(item.createdAt),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
