import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../items/data/items_repository.dart';
import '../../items/models/item_models.dart';
import '../data/recent_searches_store.dart';
import 'search_result_tile.dart';

/// Full-screen search overlay with debounced server search, result tiles, and
/// recent search suggestions.
///
/// Open via [GlobalSearchOverlay.show].
class GlobalSearchOverlay extends ConsumerStatefulWidget {
  const GlobalSearchOverlay({super.key});

  /// Opens the search overlay as a full-screen dialog with a slide-from-top
  /// transition.
  static void show(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 300),
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, -1),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        );
      },
      pageBuilder: (context, animation, secondaryAnimation) {
        return const GlobalSearchOverlay();
      },
    );
  }

  @override
  ConsumerState<GlobalSearchOverlay> createState() =>
      _GlobalSearchOverlayState();
}

class _GlobalSearchOverlayState extends ConsumerState<GlobalSearchOverlay> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounce;
  List<ItemSummary> _results = [];
  List<String> _recentSearches = [];
  bool _isLoading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadRecent();
  }

  Future<void> _loadRecent() async {
    final recent = await ref.read(recentSearchesStoreProvider).load();
    if (mounted) {
      setState(() => _recentSearches = recent);
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    final trimmed = value.trim();
    if (trimmed.length < Env.searchMinChars) {
      setState(() {
        _results = [];
        _error = null;
      });
      return;
    }
    _debounce = Timer(
      const Duration(milliseconds: Env.globalSearchDebounceMsec),
      () => _executeSearch(trimmed),
    );
  }

  Future<void> _executeSearch(String query) async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final page = await ref.read(itemsRepositoryProvider).fetchItems(
            ItemsQuery(search: query, pageSize: 10),
          );
      if (!mounted) return;
      setState(() {
        _results = page.items;
        _isLoading = false;
      });

      // Persist the successful query to recent searches.
      await ref.read(recentSearchesStoreProvider).add(query);
      await _loadRecent();
    } catch (e) {
      printLog('[GlobalSearchOverlay] _executeSearch failed: $e');
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      setState(() {
        _error = l10n.globalSearchError;
        _isLoading = false;
      });
    }
  }

  void _onResultTap(ItemSummary item) {
    Navigator.of(context).pop();
    context.go(AppRoutes.itemDetail(item.id));
  }

  void _onRecentTap(String query) {
    _controller.text = query;
    _controller.selection = TextSelection.collapsed(offset: query.length);
    _onSearchChanged(query);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: TextField(
          controller: _controller,
          autofocus: true,
          onChanged: _onSearchChanged,
          decoration: InputDecoration(
            hintText: l10n.globalSearchPlaceholder,
            border: InputBorder.none,
            prefixIcon: const Icon(Icons.search),
            suffixIcon: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () {
                if (_controller.text.isNotEmpty) {
                  _controller.clear();
                  _onSearchChanged('');
                } else {
                  Navigator.of(context).pop();
                }
              },
            ),
          ),
        ),
      ),
      body: _buildBody(l10n, theme),
    );
  }

  Widget _buildBody(AppLocalizations l10n, ThemeData theme) {
    // Error state.
    if (_error != null) {
      return EmptyStateView(
        icon: Icons.error_outline,
        title: _error!,
      );
    }

    final queryText = _controller.text.trim();

    // Empty query — show recent searches or hint.
    if (queryText.isEmpty) {
      if (_recentSearches.isNotEmpty) {
        return _buildRecentSearches(l10n, theme);
      }
      return EmptyStateView(
        icon: Icons.search,
        title: l10n.globalSearchHint,
        subtitle: l10n.globalSearchHintBody,
      );
    }

    // Loading indicator above results area.
    if (_isLoading) {
      return Column(
        children: [
          const LinearProgressIndicator(minHeight: 2),
          const Spacer(),
        ],
      );
    }

    // No results.
    if (_results.isEmpty && queryText.length >= Env.searchMinChars) {
      return EmptyStateView(
        icon: Icons.search_off,
        title: l10n.globalSearchNoResults,
        subtitle: l10n.globalSearchNoResultsBody,
      );
    }

    // Results list.
    if (_results.isNotEmpty) {
      return ListView.separated(
        itemCount: _results.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _results[index];
          return SearchResultTile(
            item: item,
            query: queryText,
            onTap: () => _onResultTap(item),
          );
        },
      );
    }

    // Typing but below min chars — show hint.
    return EmptyStateView(
      icon: Icons.search,
      title: l10n.globalSearchHint,
      subtitle: l10n.globalSearchHintBody,
    );
  }

  Widget _buildRecentSearches(AppLocalizations l10n, ThemeData theme) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.globalSearchRecent,
                style: theme.textTheme.titleMedium,
              ),
              TextButton(
                onPressed: () async {
                  await ref.read(recentSearchesStoreProvider).clear();
                  await _loadRecent();
                },
                child: Text(l10n.globalSearchClearRecent),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            children: _recentSearches.map((query) {
              return ActionChip(
                label: Text(query),
                backgroundColor: colors.surfaceAlt,
                onPressed: () => _onRecentTap(query),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
