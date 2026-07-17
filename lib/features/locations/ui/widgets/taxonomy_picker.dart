import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../tags/models/tag_models.dart';
import '../../data/taxonomy_controller.dart';
import '../../models/location_models.dart';

class LocationMultiSelectPicker extends StatelessWidget {
  const LocationMultiSelectPicker({
    super.key,
    required this.initialSelectedIds,
    required this.onApply,
    this.title = 'Select Locations',
    this.applyLabel = 'Apply Location Filters',
  });

  final List<String> initialSelectedIds;
  final ValueChanged<List<String>> onApply;
  final String title;
  final String applyLabel;

  @override
  Widget build(BuildContext context) {
    return _TaxonomyPickerShell(
      title: title,
      applyLabel: applyLabel,
      mode: _TaxonomyPickerMode.multiple,
      initialSelectedIds: initialSelectedIds,
      onApply: onApply,
      optionsBuilder: (state) => _flattenLocationOptions(state.locationTree),
      statusBuilder: (state) => state.locationsStatus,
      onRefresh: context.mounted
          ? () => ProviderScope.containerOf(
              context,
              listen: false,
            ).read(taxonomyControllerProvider.notifier).refresh()
          : null,
    );
  }
}

class LocationSingleSelectPicker extends StatelessWidget {
  const LocationSingleSelectPicker({
    super.key,
    this.initialSelectedId,
    required this.onApply,
    this.title = 'Select Location',
    this.applyLabel = 'Set Item Location',
  });

  final String? initialSelectedId;
  final ValueChanged<String?> onApply;
  final String title;
  final String applyLabel;

  @override
  Widget build(BuildContext context) {
    return _TaxonomyPickerShell(
      title: title,
      applyLabel: applyLabel,
      mode: _TaxonomyPickerMode.single,
      initialSelectedIds: initialSelectedId == null
          ? const <String>[]
          : [initialSelectedId!],
      onApply: (ids) => onApply(ids.isEmpty ? null : ids.first),
      optionsBuilder: (state) => _flattenLocationOptions(state.locationTree),
      statusBuilder: (state) => state.locationsStatus,
      onRefresh: context.mounted
          ? () => ProviderScope.containerOf(
              context,
              listen: false,
            ).read(taxonomyControllerProvider.notifier).refresh()
          : null,
    );
  }
}

class TagMultiSelectPicker extends StatelessWidget {
  const TagMultiSelectPicker({
    super.key,
    required this.initialSelectedIds,
    required this.onApply,
    this.title = 'Select Tags',
    this.applyLabel = 'Apply Tag Filters',
  });

  final List<String> initialSelectedIds;
  final ValueChanged<List<String>> onApply;
  final String title;
  final String applyLabel;

  @override
  Widget build(BuildContext context) {
    return _TaxonomyPickerShell(
      title: title,
      applyLabel: applyLabel,
      mode: _TaxonomyPickerMode.multiple,
      initialSelectedIds: initialSelectedIds,
      onApply: onApply,
      optionsBuilder: (state) => _tagOptions(state.tags),
      statusBuilder: (state) => state.tagsStatus,
      onRefresh: context.mounted
          ? () => ProviderScope.containerOf(
              context,
              listen: false,
            ).read(taxonomyControllerProvider.notifier).refresh()
          : null,
    );
  }
}

enum _TaxonomyPickerMode { single, multiple }

class _TaxonomyPickerShell extends ConsumerStatefulWidget {
  const _TaxonomyPickerShell({
    required this.title,
    required this.applyLabel,
    required this.mode,
    required this.initialSelectedIds,
    required this.onApply,
    required this.optionsBuilder,
    required this.statusBuilder,
    this.onRefresh,
  });

  final String title;
  final String applyLabel;
  final _TaxonomyPickerMode mode;
  final List<String> initialSelectedIds;
  final ValueChanged<List<String>> onApply;
  final List<_TaxonomyOption> Function(TaxonomyState state) optionsBuilder;
  final TaxonomyLoadStatus Function(TaxonomyState state) statusBuilder;
  final Future<void> Function()? onRefresh;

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

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(taxonomyControllerProvider);
    final status = widget.statusBuilder(state);
    final allOptions = widget.optionsBuilder(state);
    final query = _searchController.text.trim().toLowerCase();
    final options = query.isEmpty
        ? allOptions
        : allOptions
              .where((option) {
                return option.label.toLowerCase().contains(query) ||
                    option.id.toLowerCase().contains(query);
              })
              .toList(growable: false);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
      ),
      child: SizedBox(
        height: 520,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: 'Search',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: widget.onRefresh == null
                    ? null
                    : IconButton(
                        tooltip: 'Refresh Taxonomy',
                        onPressed: widget.onRefresh,
                        icon: const Icon(Icons.refresh),
                      ),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Expanded(child: _buildBody(status, options)),
            const SizedBox(height: HoomiSpacing.md),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  widget.onApply(_selectedIds.toList(growable: false));
                  Navigator.of(context).pop();
                },
                child: Text(widget.applyLabel),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(TaxonomyLoadStatus status, List<_TaxonomyOption> options) {
    return switch (status) {
      TaxonomyLoadStatus.initial || TaxonomyLoadStatus.loading =>
        const LoadingView(message: 'Loading taxonomy...'),
      TaxonomyLoadStatus.failure => const ErrorView(
        message: 'Taxonomy could not load. Try refreshing.',
      ),
      TaxonomyLoadStatus.empty => const EmptyStateView(
        icon: Icons.filter_alt_off_outlined,
        title: 'No matching taxonomy options',
        subtitle: 'Try a different search term or refresh taxonomy options.',
      ),
      TaxonomyLoadStatus.loaded =>
        options.isEmpty
            ? const EmptyStateView(
                icon: Icons.search_off_outlined,
                title: 'No matching taxonomy options',
                subtitle:
                    'Try a different search term or refresh taxonomy options.',
              )
            : ListView.separated(
                itemCount: options.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: HoomiSpacing.xs),
                itemBuilder: (context, index) {
                  final option = options[index];
                  final isSelected = _selectedIds.contains(option.id);
                  return CheckboxListTile(
                    value: isSelected,
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.only(
                      left: HoomiSpacing.md + (option.level * HoomiSpacing.sm),
                      right: HoomiSpacing.sm,
                    ),
                    secondary: option.metadata == null
                        ? null
                        : Text(
                            option.metadata!,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                    title: Text(option.label),
                    subtitle: Text(option.id),
                    onChanged: (_) => setState(() {
                      if (widget.mode == _TaxonomyPickerMode.single) {
                        _selectedIds = isSelected ? <String>{} : {option.id};
                      } else if (!isSelected) {
                        _selectedIds = {..._selectedIds, option.id};
                      } else {
                        _selectedIds = {..._selectedIds}..remove(option.id);
                      }
                    }),
                  );
                },
              ),
    };
  }
}

class _TaxonomyOption {
  const _TaxonomyOption({
    required this.id,
    required this.label,
    this.level = 0,
    this.metadata,
  });

  final String id;
  final String label;
  final int level;
  final String? metadata;
}

List<_TaxonomyOption> _flattenLocationOptions(
  List<LocationTreeNode> nodes, {
  int level = 0,
}) {
  final options = <_TaxonomyOption>[];
  for (final node in nodes) {
    options.add(
      _TaxonomyOption(
        id: node.id,
        label: node.name,
        level: level,
        metadata: '${node.recursiveItemCount} items selected state',
      ),
    );
    options.addAll(_flattenLocationOptions(node.children, level: level + 1));
  }
  return options;
}

List<_TaxonomyOption> _tagOptions(List<InventoryTag> tags) {
  return tags
      .map(
        (tag) => _TaxonomyOption(
          id: tag.id,
          label: tag.name,
          metadata: tag.itemCount == null ? null : '${tag.itemCount} items',
        ),
      )
      .toList(growable: false);
}
