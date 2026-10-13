import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../tags/models/tag_models.dart';
import '../../data/taxonomy_controller.dart';
import '../../models/location_models.dart';

/// Bottom-sheet body for choosing any number of locations from the tree.
class LocationMultiSelectPicker extends StatelessWidget {
  const LocationMultiSelectPicker({
    super.key,
    required this.initialSelectedIds,
    required this.onApply,
    this.title,
    this.applyLabel,
  });

  final List<String> initialSelectedIds;
  final ValueChanged<List<String>> onApply;

  /// Defaults to the localized "Select locations".
  final String? title;

  /// Defaults to the localized "Apply".
  final String? applyLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return _TaxonomyPickerShell(
      title: title ?? l10n.taxonomyPickerSelectLocations,
      applyLabel: applyLabel ?? l10n.taxonomyPickerApply,
      mode: _TaxonomyPickerMode.multiple,
      kind: _TaxonomyKind.locations,
      initialSelectedIds: initialSelectedIds,
      onApply: onApply,
    );
  }
}

/// Bottom-sheet body for choosing at most one location from the tree.
class LocationSingleSelectPicker extends StatelessWidget {
  const LocationSingleSelectPicker({
    super.key,
    this.initialSelectedId,
    required this.onApply,
    this.title,
    this.applyLabel,
  });

  final String? initialSelectedId;
  final ValueChanged<String?> onApply;

  /// Defaults to the localized "Select location".
  final String? title;

  /// Defaults to the localized "Apply".
  final String? applyLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return _TaxonomyPickerShell(
      title: title ?? l10n.taxonomyPickerSelectLocation,
      applyLabel: applyLabel ?? l10n.taxonomyPickerApply,
      mode: _TaxonomyPickerMode.single,
      kind: _TaxonomyKind.locations,
      initialSelectedIds: initialSelectedId == null
          ? const <String>[]
          : [initialSelectedId!],
      onApply: (ids) => onApply(ids.isEmpty ? null : ids.first),
    );
  }
}

/// Bottom-sheet body for choosing any number of tags.
class TagMultiSelectPicker extends StatelessWidget {
  const TagMultiSelectPicker({
    super.key,
    required this.initialSelectedIds,
    required this.onApply,
    this.title,
    this.applyLabel,
  });

  final List<String> initialSelectedIds;
  final ValueChanged<List<String>> onApply;

  /// Defaults to the localized "Select tags".
  final String? title;

  /// Defaults to the localized "Apply".
  final String? applyLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return _TaxonomyPickerShell(
      title: title ?? l10n.taxonomyPickerSelectTags,
      applyLabel: applyLabel ?? l10n.taxonomyPickerApply,
      mode: _TaxonomyPickerMode.multiple,
      kind: _TaxonomyKind.tags,
      initialSelectedIds: initialSelectedIds,
      onApply: onApply,
    );
  }
}

enum _TaxonomyPickerMode { single, multiple }

enum _TaxonomyKind { locations, tags }

class _TaxonomyPickerShell extends ConsumerStatefulWidget {
  const _TaxonomyPickerShell({
    required this.title,
    required this.applyLabel,
    required this.mode,
    required this.kind,
    required this.initialSelectedIds,
    required this.onApply,
  });

  final String title;
  final String applyLabel;
  final _TaxonomyPickerMode mode;
  final _TaxonomyKind kind;
  final List<String> initialSelectedIds;
  final ValueChanged<List<String>> onApply;

  @override
  ConsumerState<_TaxonomyPickerShell> createState() =>
      _TaxonomyPickerShellState();
}

class _TaxonomyPickerShellState extends ConsumerState<_TaxonomyPickerShell> {
  late final TextEditingController _searchController;
  late Set<String> _selectedIds;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _selectedIds = widget.initialSelectedIds.toSet();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool get _isSingle => widget.mode == _TaxonomyPickerMode.single;

  void _toggle(String id) {
    setState(() {
      final isSelected = _selectedIds.contains(id);
      if (_isSingle) {
        _selectedIds = isSelected ? <String>{} : {id};
      } else if (isSelected) {
        _selectedIds = {..._selectedIds}..remove(id);
      } else {
        _selectedIds = {..._selectedIds, id};
      }
    });
  }

  void _apply(List<_TaxonomyOption> allOptions) {
    // Drop ids that no longer exist (deleted since they were selected) once
    // the real list is known, so a stale id is not applied as a filter.
    final known = allOptions.map((o) => o.id).toSet();
    final ids = known.isEmpty
        ? _selectedIds.toList(growable: false)
        : _selectedIds.where(known.contains).toList(growable: false);
    widget.onApply(ids);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(taxonomyControllerProvider);
    final status = widget.kind == _TaxonomyKind.locations
        ? state.locationsStatus
        : state.tagsStatus;
    final allOptions = widget.kind == _TaxonomyKind.locations
        ? _flattenLocationOptions(state.locationTree)
        : _tagOptions(state.tags);
    final query = _searchController.text.trim().toLowerCase();
    final options = query.isEmpty
        ? allOptions
        : allOptions
              .where(
                (o) =>
                    o.label.toLowerCase().contains(query) ||
                    (o.path?.toLowerCase().contains(query) ?? false),
              )
              .toList(growable: false);

    // A fixed height overflowed on short screens and with the keyboard up;
    // use what is actually available, capped for tablets.
    final media = MediaQuery.of(context);
    final available =
        media.size.height * 0.9 -
        media.viewInsets.bottom -
        media.padding.top -
        HoomiSpacing.lg * 2;
    final height = math.max(240.0, math.min(560.0, available));

    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        media.viewInsets.bottom + HoomiSpacing.lg,
      ),
      child: SizedBox(
        height: height,
        // One scroll view for header + options: with large text on a short
        // screen the fixed header alone can exceed the sheet, which left the
        // option list zero pixels tall. The apply button stays pinned.
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Text(
                      widget.title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  const SliverToBoxAdapter(
                    child: SizedBox(height: HoomiSpacing.md),
                  ),
                  SliverToBoxAdapter(
                    child: TextField(
                      controller: _searchController,
                      textInputAction: TextInputAction.search,
                      decoration: InputDecoration(
                        labelText: l10n.taxonomyPickerSearchLabel,
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: IconButton(
                          tooltip: l10n.taxonomyPickerRefresh,
                          onPressed: state.isRefreshing
                              ? null
                              : () => ref
                                    .read(taxonomyControllerProvider.notifier)
                                    .refresh(),
                          icon: const Icon(Icons.refresh),
                        ),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  if (!_isSingle && allOptions.isNotEmpty)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.only(top: HoomiSpacing.xs),
                        child: Wrap(
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: HoomiSpacing.sm,
                          children: [
                            Text(
                              l10n.taxonomyPickerSelectedCount(
                                _selectedIds.length,
                              ),
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            TextButton(
                              onPressed: _selectedIds.isEmpty
                                  ? null
                                  : () => setState(
                                      () => _selectedIds = <String>{},
                                    ),
                              child: Text(l10n.taxonomyPickerClear),
                            ),
                          ],
                        ),
                      ),
                    ),
                  const SliverToBoxAdapter(
                    child: SizedBox(height: HoomiSpacing.xs),
                  ),
                  _buildBody(context, l10n, status, allOptions, options),
                ],
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            FilledButton(
              onPressed: () => _apply(allOptions),
              child: Text(widget.applyLabel, textAlign: TextAlign.center),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    AppLocalizations l10n,
    TaxonomyLoadStatus status,
    List<_TaxonomyOption> allOptions,
    List<_TaxonomyOption> options,
  ) {
    Widget fill(Widget child) =>
        SliverFillRemaining(hasScrollBody: false, child: child);

    // Data from an earlier load stays usable when a refresh fails.
    if (allOptions.isEmpty) {
      switch (status) {
        case TaxonomyLoadStatus.initial || TaxonomyLoadStatus.loading:
          return fill(LoadingView(message: l10n.commonLoading));
        case TaxonomyLoadStatus.failure:
          return fill(
            ErrorView(
              message: l10n.taxonomyPickerLoadError,
              retryLabel: l10n.commonRetry,
              onRetry: () =>
                  ref.read(taxonomyControllerProvider.notifier).refresh(),
            ),
          );
        case TaxonomyLoadStatus.empty || TaxonomyLoadStatus.loaded:
          return fill(
            EmptyStateView(
              icon: widget.kind == _TaxonomyKind.locations
                  ? Icons.location_off_outlined
                  : Icons.label_off_outlined,
              title: widget.kind == _TaxonomyKind.locations
                  ? l10n.taxonomyPickerNoLocations
                  : l10n.taxonomyPickerNoTags,
            ),
          );
      }
    }
    if (options.isEmpty) {
      return fill(
        EmptyStateView(
          icon: Icons.search_off_outlined,
          title: l10n.taxonomyPickerNoMatches,
          subtitle: l10n.taxonomyPickerNoMatchesBody,
        ),
      );
    }
    final searching = _searchController.text.trim().isNotEmpty;
    return SliverList.builder(
      itemCount: options.length,
      itemBuilder: (context, index) {
        final option = options[index];
        final isSelected = _selectedIds.contains(option.id);
        // Indent nested locations (capped so deep trees keep room for the
        // name at narrow widths); while searching, the path says where.
        final indent = searching
            ? 0.0
            : math.min(option.level, 4) * HoomiSpacing.md;
        final subtitleParts = <String>[
          if (option.path != null && (searching || option.level > 4))
            option.path!,
          if (option.itemCount != null)
            l10n.taxonomyPickerItemCount(option.itemCount!),
        ];
        final subtitle = subtitleParts.isEmpty
            ? null
            : Text(
                subtitleParts.join(' · '),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              );
        final title = Text(
          option.label,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        );
        final padding = EdgeInsetsDirectional.only(
          start: HoomiSpacing.sm + indent,
          end: HoomiSpacing.sm,
        );
        if (_isSingle) {
          return Semantics(
            inMutuallyExclusiveGroup: true,
            selected: isSelected,
            child: ListTile(
              contentPadding: padding,
              leading: Icon(
                isSelected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: isSelected
                    ? Theme.of(context).colorScheme.primary
                    : null,
              ),
              title: title,
              subtitle: subtitle,
              selected: isSelected,
              onTap: () => _toggle(option.id),
            ),
          );
        }
        return CheckboxListTile(
          value: isSelected,
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: padding,
          title: title,
          subtitle: subtitle,
          onChanged: (_) => _toggle(option.id),
        );
      },
    );
  }
}

class _TaxonomyOption {
  const _TaxonomyOption({
    required this.id,
    required this.label,
    this.level = 0,
    this.path,
    this.itemCount,
  });

  final String id;
  final String label;
  final int level;

  /// Ancestor names ("House / Kitchen") for nested locations.
  final String? path;
  final int? itemCount;
}

List<_TaxonomyOption> _flattenLocationOptions(List<LocationTreeNode> nodes) {
  final options = <_TaxonomyOption>[];
  void visit(LocationTreeNode node, int level, List<String> ancestors) {
    options.add(
      _TaxonomyOption(
        id: node.id,
        label: node.name,
        level: level,
        path: ancestors.isEmpty ? null : ancestors.join(' / '),
        itemCount: node.recursiveItemCount,
      ),
    );
    for (final child in node.children) {
      visit(child, level + 1, [...ancestors, node.name]);
    }
  }

  for (final node in nodes) {
    visit(node, 0, const <String>[]);
  }
  return options;
}

List<_TaxonomyOption> _tagOptions(List<InventoryTag> tags) {
  return tags
      .map(
        (tag) => _TaxonomyOption(
          id: tag.id,
          label: tag.name,
          itemCount: tag.itemCount,
        ),
      )
      .toList(growable: false);
}
