import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/hoomi_network_image.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/recipe_detail_controller.dart';
import '../../data/recipes_repository.dart';
import '../../models/recipe_models.dart';

Future<void> showRecipeLinkPickerSheet({
  required BuildContext context,
  required String recipeId,
  required RecipeOut detail,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    constraints: const BoxConstraints(maxWidth: 640),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusXl),
      ),
    ),
    builder: (_) => _RecipeLinkPickerSheet(
      recipeId: recipeId,
      excludeIds: {
        recipeId,
        for (final recipe in detail.relatedRecipes) recipe.id,
      },
    ),
  );
}

class _RecipeLinkPickerSheet extends ConsumerStatefulWidget {
  const _RecipeLinkPickerSheet({
    required this.recipeId,
    required this.excludeIds,
  });

  final String recipeId;
  final Set<String> excludeIds;

  @override
  ConsumerState<_RecipeLinkPickerSheet> createState() =>
      _RecipeLinkPickerSheetState();
}

class _RecipeLinkPickerSheetState
    extends ConsumerState<_RecipeLinkPickerSheet> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;
  List<RecipeOutSummary> _results = const [];
  bool _loading = false;
  bool _hasSearched = false;
  bool _linking = false;
  String? _errorMessage;
  bool _searchFailed = false;
  String _lastQuery = '';
  int _requestGeneration = 0;

  @override
  void initState() {
    super.initState();
    // Show every recipe straight away; typing narrows the list.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _runSearch('');
    });
  }

  @override
  void dispose() {
    _requestGeneration++;
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    final query = value.trim();
    _debounce = Timer(
      const Duration(milliseconds: 300),
      () => _runSearch(query),
    );
  }

  Future<void> _runSearch(String query) async {
    final generation = ++_requestGeneration;
    _lastQuery = query;

    if (!mounted) return;
    setState(() {
      _loading = true;
      _hasSearched = true;
      _errorMessage = null;
      _searchFailed = false;
    });

    try {
      final repository = ref.read(recipesRepositoryProvider);
      final results = await repository.fetchRecipes(
        RecipeQuery(q: query.isEmpty ? null : query),
      );
      if (!mounted || generation != _requestGeneration) return;
      setState(() {
        _results = results
            .where((recipe) => !widget.excludeIds.contains(recipe.id))
            .toList(growable: false);
        _loading = false;
        _searchFailed = false;
      });
    } catch (_) {
      if (!mounted || generation != _requestGeneration) return;
      setState(() {
        _results = const [];
        _loading = false;
        _searchFailed = true;
        _errorMessage = AppLocalizations.of(context)!.recipeLinksSearchError;
      });
    }
  }

  Future<void> _select(RecipeOutSummary summary) async {
    if (_linking) return;
    setState(() {
      _linking = true;
      _errorMessage = null;
      _searchFailed = false;
    });

    try {
      final provider = recipeDetailControllerProvider(widget.recipeId);
      await ref.read(provider.notifier).linkRelated(summary.id);
      if (!mounted) return;
      // The controller reports failures through relatedStatus, not throws.
      if (ref.read(provider).relatedStatus != RecipeMutationStatus.success) {
        throw StateError('link failed');
      }
      Navigator.pop(context);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _linking = false;
        _searchFailed = false;
        _errorMessage = AppLocalizations.of(context)!.recipeLinksLinkError;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final sheetHeight = math
        .min(MediaQuery.sizeOf(context).height * 0.86, 720.0)
        .toDouble();

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: SizedBox(
          height: sheetHeight,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              HoomiSpacing.md,
              HoomiSpacing.lg,
              HoomiSpacing.md,
              HoomiSpacing.lg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: colors.hairlineSoft,
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusFull,
                      ),
                    ),
                    child: const SizedBox(width: 36, height: 4),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                Text(
                  l10n.recipeLinksPickerTitle,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextField(
                  controller: _searchController,
                  enabled: !_linking,
                  // No autofocus: the full list shows first, and the keyboard
                  // would cover most of it.
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: l10n.recipeLinksPickerSearchHint,
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _searchController.text.isEmpty
                        ? null
                        : IconButton(
                            tooltip: l10n.recipeLinksClearSearch,
                            onPressed: () {
                              _searchController.clear();
                              _runSearch('');
                              setState(() {});
                            },
                            icon: const Icon(Icons.clear_rounded),
                          ),
                  ),
                  onChanged: (value) {
                    _onSearchChanged(value);
                    setState(() {});
                  },
                  onSubmitted: (value) {
                    _debounce?.cancel();
                    _runSearch(value.trim());
                  },
                ),
                if (_errorMessage != null) ...[
                  const SizedBox(height: HoomiSpacing.sm),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: colors.danger.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusMd,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(HoomiSpacing.sm),
                      child: Row(
                        children: [
                          Icon(Icons.error_outline, color: colors.danger),
                          const SizedBox(width: HoomiSpacing.sm),
                          Expanded(child: Text(_errorMessage!)),
                          if (_searchFailed &&
                              _lastQuery.isNotEmpty &&
                              !_linking)
                            TextButton(
                              onPressed: () => _runSearch(_lastQuery),
                              child: Text(l10n.recipeDetailRetry),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: HoomiSpacing.md),
                if (_linking) ...[
                  const LinearProgressIndicator(),
                  const SizedBox(height: HoomiSpacing.sm),
                ],
                Expanded(child: _buildResults(context, l10n)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResults(BuildContext context, AppLocalizations l10n) {
    if (_loading) {
      return LoadingView(semanticsLabel: l10n.recipeLinksSearching);
    }

    if (!_hasSearched) {
      return EmptyStateView(
        icon: Icons.search_rounded,
        title: l10n.recipeLinksSearchPrompt,
      );
    }

    if (_results.isEmpty && _searchFailed) return const SizedBox.shrink();

    if (_results.isEmpty) {
      return EmptyStateView(
        icon: Icons.search_off_rounded,
        title: l10n.recipeLinksEmpty,
      );
    }

    final colors = Theme.of(context).extension<HoomiColors>()!;
    return ListView.separated(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      itemCount: _results.length,
      separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.xs),
      itemBuilder: (context, index) {
        final result = _results[index];
        final cover = result.coverUrl;
        return ListTile(
          enabled: !_linking,
          minVerticalPadding: HoomiSpacing.sm,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            side: BorderSide(color: colors.hairlineSoft),
          ),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            child: SizedBox.square(
              dimension: 48,
              child: cover == null
                  ? ColoredBox(
                      color: colors.surfaceAlt,
                      child: Icon(
                        Icons.menu_book_outlined,
                        color: colors.inkMuted,
                      ),
                    )
                  : HoomiNetworkImage(url: cover, thumbWidth: 160),
            ),
          ),
          title: Text(
            result.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          trailing: Icon(Icons.add_link_rounded, color: colors.accentDeep),
          onTap: () => _select(result),
        );
      },
    );
  }
}
