import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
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
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusXl)),
    ),
    builder: (_) => _RecipeLinkPickerSheet(
      recipeId: recipeId,
      excludeIds: {
        recipeId,
        for (final r in detail.relatedRecipes) r.id,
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
  final _searchCtrl = TextEditingController();
  Timer? _debounce;
  List<RecipeOutSummary> _results = const [];
  bool _loading = false;
  bool _hasSearched = false;

  @override
  void dispose() {
    _debounce?.cancel();
    _searchCtrl.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      _runSearch(value.trim());
    });
  }

  Future<void> _runSearch(String query) async {
    if (query.isEmpty) {
      setState(() {
        _results = const [];
        _hasSearched = false;
        _loading = false;
      });
      return;
    }
    setState(() {
      _loading = true;
      _hasSearched = true;
    });
    try {
      final repo = ref.read(recipesRepositoryProvider);
      final results = await repo.searchRecipes(RecipeQuery(q: query));
      setState(() {
        _results = results
            .where((r) => !widget.excludeIds.contains(r.id))
            .toList(growable: false);
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _results = const [];
        _loading = false;
      });
    }
  }

  Future<void> _select(RecipeOutSummary summary) async {
    final navigator = Navigator.of(context);
    final controller = ref.read(
      recipeDetailControllerProvider(widget.recipeId).notifier,
    );
    navigator.pop();
    await controller.linkRelated(summary.id);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
      ),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.6,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 32,
                height: 4,
                margin: const EdgeInsets.only(bottom: HoomiSpacing.md),
                decoration: BoxDecoration(
                  color: colors.surfaceAlt,
                  borderRadius:
                      BorderRadius.circular(HoomiSpacing.radiusFull),
                ),
              ),
            ),
            Text(
              l10n.recipeLinksPickerTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _searchCtrl,
              decoration: InputDecoration(
                hintText: l10n.recipeLinksPickerSearchHint,
                prefixIcon: const Icon(Icons.search),
              ),
              onChanged: _onSearchChanged,
              autofocus: true,
            ),
            const SizedBox(height: HoomiSpacing.md),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : _results.isEmpty
                      ? Center(
                          child: Text(
                            _hasSearched ? l10n.recipeLinksEmpty : '',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        )
                      : ListView.separated(
                          itemCount: _results.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: HoomiSpacing.xs),
                          itemBuilder: (_, i) {
                            final r = _results[i];
                            return ListTile(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    HoomiSpacing.radiusMd),
                                side: BorderSide(color: colors.hairlineSoft),
                              ),
                              title: Text(r.name),
                              onTap: () => _select(r),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }
}
