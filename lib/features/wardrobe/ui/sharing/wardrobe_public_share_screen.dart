// `/shared/wardrobe/:token` (Wave 6) — public, unauthenticated redacted
// wardrobe share viewer. Reached via the web share link or the
// `hoomi://wardrobe/shares/:token` deep link. Never touches WardrobeItem —
// only the redacted DTO (see shares.md). Every state (loading, expired or
// revoked, unknown token, error, empty, content) keeps the top bar.
//
// Public and chrome-free: no shell, no drawer. The glass backdrop is the
// app-level `GlassBackground` (`HoomiApp`'s builder), so it is not doubled
// here.

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/api/custom_headers.dart';
import '../../../../core/api/server_config_provider.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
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

    // The shell is not around: a route-local bar (GlassTopBar always adds
    // the shell's search / bell / Add, which are authenticated features).
    final top = _PublicBar(title: l10n.wardrobeSharedViewerTitle);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BackdropGroup(
        child: Column(
          children: [
            top,
            Expanded(
              child: async.when(
                loading: () => const LoadingView(),
                error: (error, _) => _buildError(ref, l10n, error),
                data: (view) => RefreshIndicator(
                  onRefresh: () => ref.refresh(
                    wardrobePublicShareViewProvider(token).future,
                  ),
                  child: _buildContent(context, l10n, view),
                ),
              ),
            ),
          ],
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
    final locale = Localizations.localeOf(context).toString();
    final expiresAt = view.share.expiresAt;
    final until = expiresAt == null ? null : _formatDate(expiresAt, locale);
    final bottom = 40 + MediaQuery.paddingOf(context).bottom;

    return LayoutBuilder(
      builder: (context, constraints) {
        final side = math.max(
          constraints.maxWidth >= 900 ? 32.0 : 16.0,
          (constraints.maxWidth - GlassScreen.maxContentWidth) / 2,
        );
        final hero = SliverPadding(
          padding: EdgeInsetsDirectional.fromSTEB(side, 0, side, 12),
          sliver: SliverToBoxAdapter(
            child: HeroTitle(
              title: l10n.wardrobeSharedViewerSharedWith(
                view.share.recipientLabel,
              ),
              subtitle: until == null
                  ? null
                  : l10n.wardrobeSharedViewerAvailableUntil(until),
            ),
          ),
        );
        if (view.items.isEmpty) {
          return CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              hero,
              SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyStateView(
                  icon: Icons.checkroom_outlined,
                  title: l10n.wardrobeSharedViewerEmpty,
                ),
              ),
            ],
          );
        }
        return CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            hero,
            SliverPadding(
              padding: EdgeInsetsDirectional.fromSTEB(side, 0, side, bottom),
              sliver: SliverGrid.builder(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 220,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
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

/// Back (only when something is below to pop to) + title, nothing else.
class _PublicBar extends StatelessWidget {
  const _PublicBar({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final mq = MediaQuery.of(context);
    final desk = mq.size.width >= 900;
    final canPop = ModalRoute.of(context)?.canPop ?? false;
    final back = canPop
        ? (desk
              ? HButton.glass(
                  small: true,
                  icon: Icons.arrow_back_rounded,
                  label: l10n.commonBack,
                  onPressed: () => Navigator.of(context).maybePop(),
                )
              : HIconButton(
                  icon: Icons.arrow_back_rounded,
                  label: l10n.commonBack,
                  onPressed: () => Navigator.of(context).maybePop(),
                ))
        : null;
    final text = Semantics(
      header: true,
      child: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: desk ? TextAlign.start : TextAlign.center,
        style: hText(context, 16, weight: FontWeight.w700),
      ),
    );
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        desk ? 32 : 16,
        mq.padding.top + (desk ? 22 : 10),
        desk ? 32 : 16,
        desk ? 14 : 10,
      ),
      child: Row(
        children: [
          if (back != null) ...[back, const SizedBox(width: 10)],
          Expanded(child: text),
          // Keeps the title centred on phones.
          if (back != null && !desk) const SizedBox(width: 54),
        ],
      ),
    );
  }
}

class _PhotoPlaceholder extends StatelessWidget {
  const _PhotoPlaceholder({this.broken = false});

  final bool broken;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return ColoredBox(
      color: g.field,
      child: Center(
        child: Icon(
          broken ? Icons.broken_image_outlined : Icons.checkroom_outlined,
          color: g.inkMuted,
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
    final url = wardrobePublicPhotoUrl(baseUrl, photo.url);
    return Image.network(
      url,
      headers: serverImageHeaders(ref, url),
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
    final g = context.glass;
    final photo = item.photos.isEmpty ? null : item.photos.first;
    final category = _categoryLabel(item);

    return GlassCard(
      padding: EdgeInsets.zero,
      onTap: () => _showDetails(context, item),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(g.radius),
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
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: hText(context, 15, weight: FontWeight.w700),
                  ),
                  if (category != null)
                    Text(
                      category,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: hText(context, 13, color: g.inkMuted),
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
    showGlassSheet<void>(
      context,
      title: item.name,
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
    final g = context.glass;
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

    final rows = <(String, IconData, String?)>[
      (
        l10n.wardrobeFormCategoryLabel,
        Icons.category_outlined,
        _categoryLabel(item),
      ),
      (
        l10n.wardrobeSharedViewerColors,
        Icons.palette_outlined,
        join([item.primaryColor, ...item.secondaryColors]),
      ),
      (
        l10n.wardrobeFormPatternLabel,
        Icons.texture_rounded,
        join([item.pattern]),
      ),
      (
        l10n.wardrobeSharedViewerMaterials,
        Icons.layers_outlined,
        join(item.materials),
      ),
      (
        l10n.wardrobeFormSizeLabelLabel,
        Icons.straighten_rounded,
        size.isEmpty ? null : size,
      ),
      (l10n.wardrobeFormFitLabel, Icons.checkroom_outlined, join([item.fit])),
      (
        l10n.wardrobeSharedViewerSeasons,
        Icons.wb_sunny_outlined,
        join(item.seasons),
      ),
      (
        l10n.wardrobeSharedViewerOccasions,
        Icons.event_outlined,
        join(item.occasions),
      ),
      (
        l10n.wardrobeSharedViewerStyle,
        Icons.auto_awesome_outlined,
        join(item.styleTags),
      ),
    ];
    final facts = [
      for (final (label, icon, value) in rows)
        if (value != null) HFact(label: label, value: value, icon: icon),
    ];

    return Column(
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
                    borderRadius: BorderRadius.circular(g.radius),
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
          const SizedBox(height: 16),
        ],
        if (item.description?.trim().isNotEmpty ?? false) ...[
          Text(item.description!.trim(), style: hText(context, 15)),
          const SizedBox(height: 12),
        ],
        if (facts.isNotEmpty) HFacts(facts: facts),
        if (added != null) ...[
          const SizedBox(height: 16),
          Text(
            l10n.wardrobeSharedViewerAddedOn(added),
            style: hText(context, 13, color: g.inkMuted),
          ),
        ],
      ],
    );
  }
}
