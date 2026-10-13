import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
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
      appBar: AppBar(
        title: Text(
          collection.isNotEmpty ? collection : l10n.sharedViewerTitle,
        ),
        automaticallyImplyLeading: false,
        actions: [
          TextButton(
            onPressed: () => context.go('/'),
            child: Text(l10n.sharedViewerOpenApp),
          ),
          const SizedBox(width: HoomiSpacing.xs),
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

  void _clear() {
    _debounce?.cancel();
    setState(_searchController.clear);
    widget.notifier.search('');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final state = widget.state;
    final items = state.items;
    final meta = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final owner = state.share?.ownerName.trim() ?? '';
    final expiresAt = state.share?.expiresAt;
    final showSearch =
        state.total >= _searchThreshold || _searchController.text.isNotEmpty;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _maxContentWidth),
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
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      if (showSearch) ...[
                        const SizedBox(height: HoomiSpacing.sm),
                        TextField(
                          controller: _searchController,
                          onChanged: _onQueryChanged,
                          textInputAction: TextInputAction.search,
                          decoration: InputDecoration(
                            hintText: l10n.sharedViewerSearchHint,
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: _searchController.text.isEmpty
                                ? null
                                : IconButton(
                                    tooltip: MaterialLocalizations.of(
                                      context,
                                    ).deleteButtonTooltip,
                                    icon: const Icon(Icons.close),
                                    onPressed: _clear,
                                  ),
                          ),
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
    );
  }
}

class _SharedItemCard extends StatelessWidget {
  const _SharedItemCard({required this.item});

  final SharedItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final meta = theme.textTheme.bodySmall?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    final assetId = item.assetId?.trim() ?? '';
    final location = item.locationName?.trim() ?? '';
    final placeholder = Icon(
      Icons.inventory_2_outlined,
      size: 22,
      color: scheme.onPrimaryContainer,
    );

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              ),
              child: switch (item.thumbnailUrl) {
                final url? => Image.network(
                  url,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => placeholder,
                ),
                null => placeholder,
              },
            ),
            const SizedBox(width: HoomiSpacing.md),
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
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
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
                                color: scheme.onSurfaceVariant,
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
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                  if (item.tags.isNotEmpty) ...[
                    const SizedBox(height: HoomiSpacing.sm),
                    Wrap(
                      spacing: HoomiSpacing.xs,
                      runSpacing: HoomiSpacing.xs,
                      children: [
                        for (final tag in item.tags)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: HoomiSpacing.sm,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: scheme.secondaryContainer,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              tag,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: scheme.onSecondaryContainer,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
