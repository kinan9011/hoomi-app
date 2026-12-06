import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/api/custom_headers.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/shared_view_repository.dart';
import '../models/shared_item.dart';

/// Search only pays off once the share no longer fits on one screen.
const _searchThreshold = 6;

/// Keeps cards readable on tablets/desktop instead of stretching edge to edge.
const _maxContentWidth = 720.0;

/// Public, unauthenticated viewer for `/shared/:token` item shares.
class SharedItemViewerScreen extends ConsumerWidget {
  const SharedItemViewerScreen({super.key, required this.token});

  final String token;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(sharedItemsProvider(token));
    final collection = async.valueOrNull?.share?.collectionName.trim() ?? '';

    return Scaffold(
      // Public, unauthenticated: a glass bar with no leading control and no
      // shell search / bell / Add; the title is ellipsised by the bar.
      appBar: GlassTopBar(
        leading: TopBarLeading.none,
        showShellActions: false,
        title: Text(
          collection.isNotEmpty ? collection : l10n.sharedViewerTitle,
        ),
        actions: [
          // Capped so a long label at large text can't squeeze the title.
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 160),
            child: HButton.ghost(
              small: true,
              label: l10n.sharedViewerOpenApp,
              onPressed: () => context.go('/'),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: async.when(
          loading: () => const LoadingView(),
          error: (error, _) => _buildError(ref, l10n, error),
          data: (state) => state.items.isEmpty && state.query.isEmpty
              ? EmptyStateView(
                  icon: Icons.inventory_2_outlined,
                  title: l10n.sharedViewerEmpty,
                )
              : _SharedItemList(
                  state: state,
                  notifier: ref.read(sharedItemsProvider(token).notifier),
                ),
        ),
      ),
    );
  }

  Widget _buildError(WidgetRef ref, AppLocalizations l10n, Object error) {
    // Retrying a dead link cannot help, so those states get no retry button.
    if (error is SharedLinkExpiredException) {
      return EmptyStateView(
        icon: Icons.link_off_outlined,
        title: l10n.sharedViewerExpiredTitle,
        subtitle: l10n.sharedViewerExpiredBody,
      );
    }
    if (error is NotFoundException) {
      return EmptyStateView(
        icon: Icons.search_off_outlined,
        title: l10n.sharedViewerNotFoundTitle,
        subtitle: l10n.sharedViewerNotFoundBody,
      );
    }
    return ErrorView(
      message: l10n.sharedViewerLoadError,
      onRetry: () => ref.invalidate(sharedItemsProvider(token)),
    );
  }
}

class _SharedItemList extends StatefulWidget {
  const _SharedItemList({required this.state, required this.notifier});

  final SharedItemsState state;
  final SharedItemsNotifier notifier;

  @override
  State<_SharedItemList> createState() => _SharedItemListState();
}

class _SharedItemListState extends State<_SharedItemList> {
  late final _searchController = TextEditingController(
    text: widget.state.query,
  );
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    setState(() {}); // clear button
    _debounce?.cancel();
    _debounce = Timer(
      const Duration(milliseconds: 300),
      () => widget.notifier.search(value),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final state = widget.state;
    final items = state.items;
    final meta = hText(context, 13.5, color: g.inkSoft);
    final owner = state.share?.ownerName.trim() ?? '';
    final expiresAt = state.share?.expiresAt;
    final showSearch =
        state.total >= _searchThreshold || _searchController.text.isNotEmpty;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _maxContentWidth),
        child: BackdropGroup(
          child: RefreshIndicator(
            onRefresh: widget.notifier.reload,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(
                    HoomiSpacing.md,
                    HoomiSpacing.md,
                    HoomiSpacing.md,
                    HoomiSpacing.sm,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (owner.isNotEmpty)
                          Text(l10n.sharedViewerSharedBy(owner), style: meta),
                        if (expiresAt != null)
                          Text(
                            l10n.sharedViewerAvailableUntil(
                              DateFormat.yMMMd(
                                l10n.localeName,
                              ).format(expiresAt.toLocal()),
                            ),
                            style: meta,
                          ),
                        Text(
                          l10n.sharedViewerItemCount(state.total),
                          style: hText(context, 17, weight: FontWeight.w800),
                        ),
                        if (showSearch) ...[
                          const SizedBox(height: HoomiSpacing.sm),
                          HField(
                            controller: _searchController,
                            onChanged: _onQueryChanged,
                            hint: l10n.sharedViewerSearchHint,
                            icon: Icons.search_rounded,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                if (items.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: EmptyStateView(
                      icon: Icons.search_off_outlined,
                      title: l10n.sharedViewerNoMatches(state.query),
                    ),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(
                      HoomiSpacing.md,
                      0,
                      HoomiSpacing.md,
                      HoomiSpacing.lg,
                    ),
                    sliver: SliverList.separated(
                      itemCount: items.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: HoomiSpacing.sm),
                      itemBuilder: (context, index) {
                        // Fetch the next page a few rows before the end.
                        if (index >= items.length - 5 &&
                            state.hasMore &&
                            !state.loadingMore &&
                            !state.loadMoreFailed) {
                          WidgetsBinding.instance.addPostFrameCallback(
                            (_) => widget.notifier.loadMore(),
                          );
                        }
                        return _SharedItemCard(item: items[index]);
                      },
                    ),
                  ),
                // Only while a page loads (an idle spinner never settles).
                if (state.loadingMore || state.loadMoreFailed)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: HoomiSpacing.lg),
                      child: Center(
                        child: state.loadMoreFailed
                            ? TextButton(
                                onPressed: widget.notifier.loadMore,
                                child: Text(l10n.commonRetry),
                              )
                            : const CircularProgressIndicator(),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The item's public thumbnail, or the inventory glyph when it has none (or
/// the image fails to load).
class _ItemThumb extends ConsumerWidget {
  const _ItemThumb({required this.url, required this.size});

  final String? url;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fallback = HThumb(
      icon: Icons.inventory_2_outlined,
      hue: context.glass.hue,
      size: size,
    );
    final u = url;
    if (u == null) return fallback;
    return ClipRRect(
      borderRadius: BorderRadius.circular(size * 0.3),
      child: Image.network(
        u,
        headers: serverImageHeaders(ref, u),
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback,
      ),
    );
  }
}

class _TagPill extends StatelessWidget {
  const _TagPill(this.tag);

  final String tag;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: g.accentSoft,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        tag,
        style: hText(
          context,
          12.5,
          weight: FontWeight.w700,
          color: g.accentText,
        ),
      ),
    );
  }
}

class _SharedItemCard extends StatelessWidget {
  const _SharedItemCard({required this.item});

  final SharedItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final meta = hText(context, 13, color: g.inkSoft);
    final assetId = item.assetId?.trim() ?? '';
    final location = item.locationName?.trim() ?? '';

    return GlassCard(
      padding: const EdgeInsets.all(14),
      onTap: () => Navigator.of(context).push<void>(
        MaterialPageRoute(builder: (_) => _SharedItemDetailScreen(item: item)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ItemThumb(url: item.thumbnailUrl, size: 52),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name gets the full width; side-by-side metadata squeezed
                // it to one letter per line at large text scales.
                Text(
                  item.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: hText(context, 16, weight: FontWeight.w800),
                ),
                if (item.quantity > 1 ||
                    assetId.isNotEmpty ||
                    location.isNotEmpty) ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  Wrap(
                    spacing: HoomiSpacing.md,
                    runSpacing: HoomiSpacing.xs,
                    children: [
                      if (item.quantity > 1)
                        Text(
                          l10n.sharedViewerQuantity(item.quantity),
                          style: meta,
                        ),
                      if (assetId.isNotEmpty) Text('#$assetId', style: meta),
                      if (location.isNotEmpty)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              size: 14,
                              color: g.inkSoft,
                            ),
                            const SizedBox(width: 2),
                            Flexible(
                              child: Text(
                                location,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: meta,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ],
                if (item.description.trim().isNotEmpty) ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    item.description.trim(),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: hText(context, 13.5),
                  ),
                ],
                if (item.tags.isNotEmpty) ...[
                  const SizedBox(height: HoomiSpacing.sm),
                  Wrap(
                    spacing: HoomiSpacing.xs,
                    runSpacing: HoomiSpacing.xs,
                    children: [for (final tag in item.tags) _TagPill(tag)],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Read-only Detail page for one shared item (Detail pattern, no shell
/// chrome, no auth): everything the public share exposes about it.
class _SharedItemDetailScreen extends StatelessWidget {
  const _SharedItemDetailScreen({required this.item});

  final SharedItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final assetId = item.assetId?.trim() ?? '';
    final location = item.locationName?.trim() ?? '';
    final description = item.description.trim();

    return DetailScreen(
      child: DetailLayout(
        hero: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HeroBox(
              hue: g.hue,
              icon: Icons.inventory_2_outlined,
              child: item.thumbnailUrl == null
                  ? null
                  : Consumer(
                      builder: (context, ref, _) => Image.network(
                        item.thumbnailUrl!,
                        headers: serverImageHeaders(ref, item.thumbnailUrl!),
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Center(
                          child: Icon(
                            Icons.inventory_2_outlined,
                            size: 84,
                            color: g.modTone(g.hue).fg,
                          ),
                        ),
                      ),
                    ),
            ),
            HeroTitle(
              title: item.name,
              chips: [for (final tag in item.tags) _TagPill(tag)],
            ),
          ],
        ),
        body: [
          const SizedBox(height: HoomiSpacing.md),
          HFacts(
            facts: [
              HFact(
                label: l10n.itemFormQuantityLabel,
                value: '${item.quantity}',
                icon: Icons.numbers_rounded,
              ),
              if (assetId.isNotEmpty)
                HFact(
                  label: l10n.itemFormAssetIdLabel,
                  value: assetId,
                  icon: Icons.qr_code_2_rounded,
                ),
              if (location.isNotEmpty)
                HFact(
                  label: l10n.itemFormLocationLabel,
                  value: location,
                  icon: Icons.location_on_outlined,
                ),
            ],
          ),
          if (description.isNotEmpty) ...[
            SecTitle(title: l10n.itemFormDescriptionLabel),
            GlassCard(
              child: Text(description, style: hText(context, 15, height: 1.4)),
            ),
          ],
        ],
      ),
    );
  }
}
