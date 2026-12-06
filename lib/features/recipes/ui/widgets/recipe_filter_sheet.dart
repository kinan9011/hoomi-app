import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/recipes/data/recipe_tags_controller.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

/// Sort keys understood by [RecipeFilterSheet] and the recipe list screen.
///
/// `name` and `recent` are server sorts (`sort=name|updated`); `stocked`
/// re-sorts the loaded rows client-side by pantry coverage.
abstract final class RecipeSort {
  static const name = 'name';
  static const recent = 'recent';
  static const stocked = 'stocked';
  static const values = [name, recent, stocked];

  /// Maps unknown values to [name].
  static String normalize(String? value) =>
      values.contains(value) ? value! : name;

  /// The `GET /recipes` `sort` param for [value] (`null` = server default).
  static String? server(String value) =>
      value == recent ? RecipeQuery.sortUpdated : null;

  /// The UI sort a server sort came from ([stocked] can not be told apart
  /// from [name]).
  static String fromServer(String? sort) =>
      sort == RecipeQuery.sortUpdated ? recent : name;
}

/// Readiness filter keys; `all` disables the filter.
abstract final class RecipeReadinessFilter {
  static const all = 'all';
  static const values = [all, 'ready', 'partial', 'missing', 'needs-linking'];
}

class RecipeFilterSheet extends ConsumerStatefulWidget {
  const RecipeFilterSheet({
    super.key,
    required this.currentQuery,
    required this.currentReadiness,
    required this.currentSort,
    required this.onApply,
  });

  final RecipeQuery currentQuery;
  final String currentReadiness;
  final String currentSort;
  final Future<void> Function(RecipeQuery, String, String) onApply;

  @override
  ConsumerState<RecipeFilterSheet> createState() => _RecipeFilterSheetState();
}

class _RecipeFilterSheetState extends ConsumerState<RecipeFilterSheet> {
  String? _categoryId;

  /// Selected tag NAMES. The backend filters `tag` by name, not by id.
  late List<String> _selectedTagNames;
  late String _readiness;
  late String _sort;
  late bool _favoritesOnly;

  List<FoodCategoryOut> _categories = const [];
  bool _categoriesLoading = true;
  bool _categoriesFailed = false;
  bool _applying = false;
  bool _applyFailed = false;

  @override
  void initState() {
    super.initState();
    _categoryId = widget.currentQuery.categoryId;
    _selectedTagNames = List<String>.from(widget.currentQuery.tag ?? []);
    _favoritesOnly = widget.currentQuery.favorites == true;
    _readiness = RecipeReadinessFilter.values.contains(widget.currentReadiness)
        ? widget.currentReadiness
        : RecipeReadinessFilter.all;
    _sort = RecipeSort.normalize(widget.currentSort);
    _loadCategories();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final tagsState = ref.read(recipeTagsControllerProvider);
      if (tagsState.status == RecipeTagsStatus.initial) {
        ref.read(recipeTagsControllerProvider.notifier).load();
      }
    });
  }

  Future<void> _loadCategories() async {
    setState(() {
      _categoriesLoading = true;
      _categoriesFailed = false;
    });
    try {
      final categories = await ref
          .read(recipesRepositoryProvider)
          .fetchCategories();
      if (!mounted) return;
      setState(() {
        _categories = categories;
        if (_categoryId != null &&
            !categories.any((category) => category.id == _categoryId)) {
          _categoryId = null;
        }
        _categoriesLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _categoriesLoading = false;
        _categoriesFailed = true;
      });
    }
  }

  void _reset() {
    setState(() {
      _categoryId = null;
      _selectedTagNames = [];
      _readiness = RecipeReadinessFilter.all;
      _sort = RecipeSort.name;
      _favoritesOnly = false;
      _applyFailed = false;
    });
  }

  Future<void> _apply() async {
    if (_applying) return;
    setState(() {
      _applying = true;
      _applyFailed = false;
    });

    final search = widget.currentQuery.q?.trim();
    final query = RecipeQuery(
      q: search == null || search.isEmpty ? null : search,
      categoryId: _categoryId,
      tag: _selectedTagNames.isEmpty
          ? null
          : List<String>.from(_selectedTagNames),
      favorites: _favoritesOnly ? true : null,
      sort: RecipeSort.server(_sort),
    );

    try {
      await widget.onApply(query, _readiness, _sort);
      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _applying = false;
        _applyFailed = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final l10n = AppLocalizations.of(context)!;
    final rawAvailableHeight =
        mediaQuery.size.height -
        mediaQuery.viewInsets.bottom -
        mediaQuery.padding.top -
        HoomiSpacing.lg;
    final availableHeight = rawAvailableHeight > 0 ? rawAvailableHeight : 0.0;
    final sheetHeight = availableHeight < 760.0 ? availableHeight : 760.0;

    return SafeArea(
      top: false,
      child: AnimatedPadding(
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOutCubic,
        padding: EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          HoomiSpacing.sm,
          HoomiSpacing.md,
          mediaQuery.viewInsets.bottom + HoomiSpacing.md,
        ),
        child: SizedBox(
          height: sheetHeight,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _SheetHeader(
                title: l10n.recipeListFilterTitle,
                closeTooltip: l10n.recipeListFilterClose,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Expanded(
                child: ListView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
                  children: [
                    _SectionLabel(text: l10n.recipeListFilterCategory),
                    const SizedBox(height: HoomiSpacing.sm),
                    _buildCategoryField(context, l10n),
                    const SizedBox(height: HoomiSpacing.lg),
                    _SectionLabel(text: l10n.recipeListFilterReadiness),
                    const SizedBox(height: HoomiSpacing.sm),
                    _ChoiceWrap(
                      enabled: !_applying,
                      values: RecipeReadinessFilter.values,
                      current: _readiness,
                      labelFor: (value) {
                        switch (value) {
                          case 'all':
                            return l10n.recipeListFilterReadinessAll;
                          case 'ready':
                            return l10n.recipeReadinessReady;
                          case 'partial':
                            return l10n.recipeReadinessPartial;
                          case 'missing':
                            return l10n.recipeReadinessMissing;
                          case 'needs-linking':
                            return l10n.recipeReadinessNeedsLinking;
                          default:
                            return value;
                        }
                      },
                      onChanged: (value) {
                        setState(() => _readiness = value);
                      },
                    ),
                    const SizedBox(height: HoomiSpacing.lg),
                    _SectionLabel(text: l10n.recipeListFilterSort),
                    const SizedBox(height: HoomiSpacing.sm),
                    _ChoiceWrap(
                      enabled: !_applying,
                      values: RecipeSort.values,
                      current: _sort,
                      labelFor: (value) => switch (value) {
                        RecipeSort.stocked => l10n.recipeListFilterSortStocked,
                        RecipeSort.recent => l10n.recipeListFilterSortRecent,
                        _ => l10n.recipesSortName,
                      },
                      onChanged: (value) => setState(() => _sort = value),
                    ),
                    const SizedBox(height: HoomiSpacing.lg),
                    _SectionLabel(text: l10n.recipesTagsTitle),
                    const SizedBox(height: HoomiSpacing.sm),
                    _buildTags(context, l10n),
                    const SizedBox(height: HoomiSpacing.lg),
                    Material(
                      color: Theme.of(
                        context,
                      ).extension<HoomiColors>()!.surfaceAlt,
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusMd,
                      ),
                      child: SwitchListTile(
                        title: Text(l10n.recipeListFilterFavorites),
                        secondary: const Icon(Icons.favorite_outline),
                        value: _favoritesOnly,
                        onChanged: _applying
                            ? null
                            : (value) {
                                setState(() => _favoritesOnly = value);
                              },
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            HoomiSpacing.radiusMd,
                          ),
                        ),
                      ),
                    ),
                    if (_applyFailed) ...[
                      const SizedBox(height: HoomiSpacing.md),
                      _InlineError(message: l10n.recipeListFilterApplyFailed),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              _buildActions(context, l10n),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryField(BuildContext context, AppLocalizations l10n) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    if (_categoriesLoading) {
      return InputDecorator(
        decoration: InputDecoration(
          filled: true,
          fillColor: colors.surfaceAlt,
          prefixIcon: Padding(
            padding: const EdgeInsets.all(14),
            child: SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                semanticsLabel: l10n.recipeListFilterCategoriesLoading,
              ),
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            borderSide: BorderSide.none,
          ),
        ),
        child: Text(l10n.recipeListFilterCategoryAll),
      );
    }

    if (_categoriesFailed) {
      return _LoadFailure(
        message: l10n.recipeListFilterCategoriesFailed,
        retryLabel: l10n.tryLoadingAgain,
        onRetry: _loadCategories,
      );
    }

    return DropdownButtonFormField<String?>(
      key: ValueKey(_categoryId),
      initialValue: _categoryId,
      decoration: InputDecoration(
        filled: true,
        fillColor: colors.surfaceAlt,
        prefixIcon: const Icon(Icons.category_outlined),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          borderSide: BorderSide.none,
        ),
      ),
      hint: Text(l10n.recipeListFilterCategoryAll),
      items: [
        DropdownMenuItem<String?>(
          value: null,
          child: Text(l10n.recipeListFilterCategoryAll),
        ),
        for (final category in _categories)
          DropdownMenuItem<String?>(
            value: category.id,
            child: Text(category.name, overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: _applying
          ? null
          : (value) => setState(() => _categoryId = value),
    );
  }

  Widget _buildTags(BuildContext context, AppLocalizations l10n) {
    final tagsState = ref.watch(recipeTagsControllerProvider);

    if (tagsState.status == RecipeTagsStatus.loading ||
        tagsState.status == RecipeTagsStatus.initial) {
      return LinearProgressIndicator(
        semanticsLabel: l10n.recipeListFilterTagsLoading,
      );
    }

    if (tagsState.status == RecipeTagsStatus.failure) {
      return _LoadFailure(
        message: l10n.recipeListFilterTagsFailed,
        retryLabel: l10n.tryLoadingAgain,
        onRetry: ref.read(recipeTagsControllerProvider.notifier).load,
      );
    }

    if (tagsState.tags.isEmpty) {
      return Text(
        l10n.recipeListFilterTagsEmpty,
        style: Theme.of(context).textTheme.bodyMedium,
      );
    }

    final tags = [...tagsState.tags]
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return Wrap(
      spacing: HoomiSpacing.sm,
      runSpacing: HoomiSpacing.sm,
      children: [
        for (final tag in tags)
          FilterChip(
            key: ValueKey('recipe-filter-tag-${tag.id}'),
            label: Text(tag.name),
            selected: _selectedTagNames.contains(tag.name),
            onSelected: _applying
                ? null
                : (selected) {
                    setState(() {
                      if (selected) {
                        _selectedTagNames.add(tag.name);
                      } else {
                        _selectedTagNames.remove(tag.name);
                      }
                    });
                  },
          ),
      ],
    );
  }

  Widget _buildActions(BuildContext context, AppLocalizations l10n) {
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    return LayoutBuilder(
      builder: (context, constraints) {
        final stackActions = constraints.maxWidth < 360 || textScale > 1.3;
        final resetButton = OutlinedButton(
          onPressed: _applying ? null : _reset,
          child: Text(l10n.recipeListFilterReset),
        );
        final applyButton = FilledButton(
          onPressed: _applying ? null : _apply,
          child: _applying
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        semanticsLabel: l10n.recipeListFilterApplying,
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    Flexible(child: Text(l10n.recipeListFilterApplying)),
                  ],
                )
              : Text(l10n.recipeListFilterApply),
        );

        if (stackActions) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              applyButton,
              const SizedBox(height: HoomiSpacing.sm),
              resetButton,
            ],
          );
        }

        return Row(
          children: [
            Expanded(child: resetButton),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(child: applyButton),
          ],
        );
      },
    );
  }
}

class _SheetHeader extends StatelessWidget {
  const _SheetHeader({required this.title, required this.closeTooltip});

  final String title;
  final String closeTooltip;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 32,
          height: 4,
          decoration: BoxDecoration(
            color: Theme.of(context).extension<HoomiColors>()!.hairlineSoft,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.close),
              tooltip: closeTooltip,
            ),
          ],
        ),
      ],
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Text(
      text,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
        color: colors.ink,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _ChoiceWrap extends StatelessWidget {
  const _ChoiceWrap({
    required this.enabled,
    required this.values,
    required this.current,
    required this.labelFor,
    required this.onChanged,
  });

  final bool enabled;
  final List<String> values;
  final String current;
  final String Function(String) labelFor;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: HoomiSpacing.sm,
      runSpacing: HoomiSpacing.sm,
      children: [
        for (final value in values)
          ChoiceChip(
            label: Text(labelFor(value)),
            selected: value == current,
            onSelected: enabled ? (_) => onChanged(value) : null,
          ),
      ],
    );
  }
}

class _LoadFailure extends StatelessWidget {
  const _LoadFailure({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Material(
      color: colors.danger.withValues(alpha: 0.10),
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.sm),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final stackAction =
                constraints.maxWidth < 420 ||
                MediaQuery.textScalerOf(context).scale(1) > 1.3;
            final messageRow = Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.error_outline, color: colors.danger),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(child: Text(message)),
              ],
            );
            if (stackAction) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  messageRow,
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton(
                      onPressed: onRetry,
                      child: Text(retryLabel),
                    ),
                  ),
                ],
              );
            }
            return Row(
              children: [
                Expanded(child: messageRow),
                TextButton(onPressed: onRetry, child: Text(retryLabel)),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _InlineError extends StatelessWidget {
  const _InlineError({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.error_outline, color: colors.danger),
        const SizedBox(width: HoomiSpacing.sm),
        Expanded(
          child: Text(
            message,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: colors.danger),
          ),
        ),
      ],
    );
  }
}
