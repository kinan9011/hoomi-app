import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../food/data/food_repository.dart';
import '../../../food/models/food_models.dart';
import '../../data/shopping_lists_controller.dart' show ShoppingMutationStatus;
import '../../data/shopping_stores_controller.dart';
import '../../models/shopping_models.dart';
import '../../../../core/widgets/fold_aware_pane.dart';

class StoreAisleCategoryMapSheet extends ConsumerStatefulWidget {
  const StoreAisleCategoryMapSheet({super.key, required this.store});

  final StoreOut store;

  @override
  ConsumerState<StoreAisleCategoryMapSheet> createState() =>
      _StoreAisleCategoryMapSheetState();
}

class _StoreAisleCategoryMapSheetState
    extends ConsumerState<StoreAisleCategoryMapSheet> {
  late Map<String, Set<String>> _selected;
  List<FoodCategoryOut> _categories = const <FoodCategoryOut>[];
  bool _submitting = false;
  bool _loading = true;
  bool _loadFailed = false;

  @override
  void initState() {
    super.initState();
    _selected = <String, Set<String>>{
      for (final aisle in widget.store.aisles)
        if (aisle.id != null)
          aisle.id!: (widget.store.aisleCategoryMap[aisle.id!] ?? const <String>[])
              .toSet(),
    };
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    if (mounted) {
      setState(() {
        _loading = true;
        _loadFailed = false;
      });
    }

    try {
      final categories = await ref
          .read(foodRepositoryProvider)
          .fetchCategories();
      if (!mounted) return;
      setState(() {
        _categories = categories;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _loadFailed = true;
      });
    }
  }

  void _toggle(String aisleId, String categoryId) {
    setState(() {
      final isCurrentlySelected =
      (_selected[aisleId] ?? const <String>{}).contains(categoryId);

      for (final entry in _selected.entries) {
        entry.value.remove(categoryId);
      }

      if (!isCurrentlySelected) {
        (_selected[aisleId] ??= <String>{}).add(categoryId);
      }
    });
  }

  Future<void> _save() async {
    if (_submitting) return;
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final mapping = <String, List<String>>{
      for (final entry in _selected.entries)
        if (entry.value.isNotEmpty)
          entry.key: entry.value.toList(growable: false),
    };

    setState(() => _submitting = true);
    var succeeded = false;
    try {
      await ref
          .read(shoppingStoresControllerProvider.notifier)
          .updateStore(
        widget.store.id,
        StoreUpdate(
          name: widget.store.name,
          description: widget.store.description,
          address: widget.store.address,
          color: widget.store.color,
          aisles: widget.store.aisles,
          aisleCategoryMap: mapping,
        ),
      );
      if (!mounted) return;
      succeeded =
          ref.read(shoppingStoresControllerProvider).mutationStatus ==
              ShoppingMutationStatus.success;
    } catch (_) {
      succeeded = false;
    }

    if (!mounted) return;
    if (succeeded) {
      navigator.pop();
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.shoppingMappingSaved)),
      );
      return;
    }

    setState(() => _submitting = false);
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.shoppingMappingSaveFailed)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final maxHeight = math.max(
      0.0,
      math.min(
        mediaQuery.size.height * 0.92,
        mediaQuery.size.height -
            mediaQuery.viewInsets.bottom -
            mediaQuery.padding.top -
            HoomiSpacing.md,
      ),
    );

    return HoomiFoldAwarePane(
      child: Padding(
        padding: EdgeInsets.only(bottom: mediaQuery.viewInsets.bottom),
        child: SafeArea(
          top: false,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: 760,
                maxHeight: maxHeight,
              ),
              child: Material(
                color: theme.scaffoldBackgroundColor,
                clipBehavior: Clip.antiAlias,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(HoomiSpacing.lg),
                  ),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        HoomiSpacing.md,
                        HoomiSpacing.sm,
                        HoomiSpacing.sm,
                        HoomiSpacing.sm,
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 40,
                            height: 4,
                            decoration: BoxDecoration(
                              color: colors.hairline,
                              borderRadius: BorderRadius.circular(
                                HoomiSpacing.radiusFull,
                              ),
                            ),
                          ),
                          const SizedBox(height: HoomiSpacing.sm),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      l10n.shoppingAisleMappingTitle,
                                      style: theme.textTheme.headlineSmall
                                          ?.copyWith(fontWeight: FontWeight.w700),
                                    ),
                                    const SizedBox(height: HoomiSpacing.xs),
                                    Text(
                                      l10n.shoppingAisleMappingDescription,
                                      style: theme.textTheme.bodyMedium?.copyWith(
                                        color: colors.inkMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: _submitting
                                    ? null
                                    : () => Navigator.of(context).pop(),
                                tooltip: l10n.shoppingDismiss,
                                icon: const Icon(Icons.close),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Divider(height: 1, color: colors.hairlineSoft),
                    Expanded(child: _buildContent(context)),
                    Divider(height: 1, color: colors.hairlineSoft),
                    Padding(
                      padding: const EdgeInsets.all(HoomiSpacing.md),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final compact = constraints.maxWidth < 420;
                          final cancel = OutlinedButton(
                            onPressed: _submitting
                                ? null
                                : () => Navigator.of(context).pop(),
                            child: Text(l10n.shoppingCancel),
                          );
                          final save = FilledButton(
                            onPressed: _submitting ||
                                _loading ||
                                _loadFailed ||
                                widget.store.aisles.isEmpty
                                ? null
                                : _save,
                            child: _submitting
                                ? const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                                : Text(l10n.shoppingSaveMapping),
                          );

                          if (compact) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                save,
                                const SizedBox(height: HoomiSpacing.sm),
                                cancel,
                              ],
                            );
                          }

                          return Row(
                            children: [
                              Expanded(child: cancel),
                              const SizedBox(width: HoomiSpacing.sm),
                              Expanded(child: save),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_loadFailed) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.error_outline, size: 40, color: colors.danger),
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                l10n.shoppingAisleMappingLoadFailed,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: HoomiSpacing.md),
              FilledButton.tonalIcon(
                onPressed: _loadCategories,
                icon: const Icon(Icons.refresh),
                label: Text(l10n.shoppingRetry),
              ),
            ],
          ),
        ),
      );
    }

    if (widget.store.aisles.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Text(
            l10n.shoppingNoAislesToMap,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.inkMuted,
            ),
          ),
        ),
      );
    }

    if (_categories.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Text(
            l10n.shoppingAisleCategoryMapEmpty,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.inkMuted,
            ),
          ),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      itemCount: widget.store.aisles.length,
      separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.md),
      itemBuilder: (context, index) {
        final aisle = widget.store.aisles[index];
        final aisleId = aisle.id;
        return DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            border: Border.all(color: colors.hairlineSoft),
          ),
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  aisle.name,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Wrap(
                  spacing: HoomiSpacing.xs,
                  runSpacing: HoomiSpacing.xs,
                  children: [
                    for (final category in _categories)
                      FilterChip(
                        label: Text(category.name),
                        selected: aisleId != null &&
                            (_selected[aisleId] ?? const <String>{})
                                .contains(category.id),
                        onSelected: aisleId == null || _submitting
                            ? null
                            : (_) => _toggle(aisleId, category.id),
                      ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
