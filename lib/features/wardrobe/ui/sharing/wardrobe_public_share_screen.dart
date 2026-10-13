// `/shared/wardrobe/:token` (Wave 6) — public, unauthenticated redacted
// wardrobe share viewer. Reached via the web share link or the
// `hoomi://wardrobe/shares/:token` deep link. Never touches WardrobeItem —
// only the redacted DTO (see shares.md). Every state (loading, expired or
// revoked, unknown token, error, empty, content) keeps the AppBar.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/api/server_config_provider.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/wardrobe_public_share_repository.dart';
import '../../models/wardrobe_transfer_models.dart';
import '../items/wardrobe_item_format.dart';

/// Absolute URL for a redacted photo path (`/api/v1/wardrobe/shares/...`).
String wardrobePublicPhotoUrl(String baseUrl, String path) {
  if (path.startsWith('http://') || path.startsWith('https://')) return path;
  var base = baseUrl.trim();
  while (base.endsWith('/')) {
    base = base.substring(0, base.length - 1);
  }
  return path.startsWith('/') ? '$base$path' : '$base/$path';
}

/// Formats a timestamp/date string in the device's local time; returns
/// `null` when it does not parse. Date-only values (`YYYY-MM-DD`) are kept
/// on their calendar day.
String? _formatDate(String raw, String locale) {
  final parsed = DateTime.tryParse(raw);
  if (parsed == null) return null;
  return DateFormat.yMMMd(
    locale,
  ).format(parsed.isUtc ? parsed.toLocal() : parsed);
}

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
          error: (error, _) => _buildError(ref, l10n, error),
          data: (view) => RefreshIndicator(
            onRefresh: () =>
                ref.refresh(wardrobePublicShareViewProvider(token).future),
            child: _buildContent(context, l10n, view),
          ),
        ),
      ),
    );
  }

  Widget _buildError(WidgetRef ref, AppLocalizations l10n, Object error) {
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
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    final expiresAt = view.share.expiresAt;
    final until = expiresAt == null ? null : _formatDate(expiresAt, locale);

    return LayoutBuilder(
      builder: (context, constraints) {
        if (view.items.isEmpty) {
          return ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              SizedBox(
                height: constraints.maxHeight,
                child: EmptyStateView(
                  icon: Icons.checkroom_outlined,
                  title: l10n.wardrobeSharedViewerEmpty,
                ),
              ),
            ],
          );
        }
        final width = constraints.maxWidth;
        final side = width > 1232 ? (width - 1200) / 2 : HoomiSpacing.md;
        return CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                side,
                HoomiSpacing.md,
                side,
                HoomiSpacing.sm,
              ),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.wardrobeSharedViewerSharedWith(
                        view.share.recipientLabel,
                      ),
                      style: theme.textTheme.titleMedium,
                    ),
                    if (until != null)
                      Text(
                        l10n.wardrobeSharedViewerAvailableUntil(until),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(side, 0, side, HoomiSpacing.md),
              sliver: SliverGrid.builder(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 220,
                  mainAxisSpacing: HoomiSpacing.sm,
                  crossAxisSpacing: HoomiSpacing.sm,
                  childAspectRatio: 0.72,
                ),
                itemCount: view.items.length,
                itemBuilder: (context, index) =>
                    _RedactedItemCard(item: view.items[index]),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _PhotoPlaceholder extends StatelessWidget {
  const _PhotoPlaceholder({this.broken = false});

  final bool broken;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ColoredBox(
      color: scheme.surfaceContainerHighest,
      child: Center(
        child: Icon(
          broken ? Icons.broken_image_outlined : Icons.checkroom_outlined,
          color: scheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _RedactedPhoto extends ConsumerWidget {
  const _RedactedPhoto({required this.photo, required this.semanticLabel});

  final WardrobeRedactedPhoto photo;
  final String semanticLabel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final baseUrl = ref.watch(currentBaseUrlProvider);
    return Image.network(
      wardrobePublicPhotoUrl(baseUrl, photo.url),
      fit: BoxFit.cover,
      semanticLabel: semanticLabel,
      errorBuilder: (context, error, stackTrace) =>
          const _PhotoPlaceholder(broken: true),
    );
  }
}

class _RedactedItemCard extends StatelessWidget {
  const _RedactedItemCard({required this.item});

  final WardrobeRedactedItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final photo = item.photos.isEmpty ? null : item.photos.first;
    final category = _categoryLabel(item);

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _showDetails(context, item),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: photo == null
                  ? const _PhotoPlaceholder()
                  : _RedactedPhoto(
                      photo: photo,
                      semanticLabel: l10n.wardrobeSharedViewerPhotoLabel(
                        item.name,
                      ),
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium,
                  ),
                  if (category != null)
                    Text(
                      category,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDetails(BuildContext context, WardrobeRedactedItem item) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _RedactedItemDetails(item: item),
    );
  }
}

String? _categoryLabel(WardrobeRedactedItem item) {
  final other = item.categoryOther?.trim() ?? '';
  if (item.category == 'other' && other.isNotEmpty) return other;
  final category = item.category?.trim() ?? '';
  return category.isEmpty ? null : formatWardrobeEnumValue(category);
}

class _RedactedItemDetails extends StatelessWidget {
  const _RedactedItemDetails({required this.item});

  final WardrobeRedactedItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    final added = item.createdAt.isEmpty
        ? null
        : _formatDate(item.createdAt, locale);

    String? join(Iterable<String?> values) {
      final parts = values
          .whereType<String>()
          .map((v) => v.trim())
          .where((v) => v.isNotEmpty)
          .map(formatWardrobeEnumValue)
          .toList();
      return parts.isEmpty ? null : parts.join(', ');
    }

    final size = [
      item.sizeLabel?.trim() ?? '',
      if ((item.sizeSystem?.trim() ?? '').isNotEmpty)
        '(${item.sizeSystem!.trim().toUpperCase()})',
    ].where((s) => s.isNotEmpty).join(' ');

    final rows = <(String, String?)>[
      (l10n.wardrobeFormCategoryLabel, _categoryLabel(item)),
      (
        l10n.wardrobeSharedViewerColors,
        join([item.primaryColor, ...item.secondaryColors]),
      ),
      (l10n.wardrobeFormPatternLabel, join([item.pattern])),
      (l10n.wardrobeSharedViewerMaterials, join(item.materials)),
      (l10n.wardrobeFormSizeLabelLabel, size.isEmpty ? null : size),
      (l10n.wardrobeFormFitLabel, join([item.fit])),
      (l10n.wardrobeSharedViewerSeasons, join(item.seasons)),
      (l10n.wardrobeSharedViewerOccasions, join(item.occasions)),
      (l10n.wardrobeSharedViewerStyle, join(item.styleTags)),
    ];

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          0,
          HoomiSpacing.md,
          HoomiSpacing.md,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (item.photos.isNotEmpty) ...[
              SizedBox(
                height: 240,
                child: PageView(
                  children: [
                    for (final photo in item.photos)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusLg,
                        ),
                        child: _RedactedPhoto(
                          photo: photo,
                          semanticLabel: l10n.wardrobeSharedViewerPhotoLabel(
                            item.name,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
            ],
            Text(item.name, style: theme.textTheme.titleLarge),
            if (item.description?.trim().isNotEmpty ?? false) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(item.description!.trim()),
            ],
            const SizedBox(height: HoomiSpacing.sm),
            for (final (label, value) in rows)
              if (value != null)
                Padding(
                  padding: const EdgeInsets.only(top: HoomiSpacing.sm),
                  child: MergeSemantics(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          label,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        Text(value, style: theme.textTheme.bodyLarge),
                      ],
                    ),
                  ),
                ),
            if (added != null) ...[
              const SizedBox(height: HoomiSpacing.md),
              Text(
                l10n.wardrobeSharedViewerAddedOn(added),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
