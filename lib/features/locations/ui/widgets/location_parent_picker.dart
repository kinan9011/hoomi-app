import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/taxonomy_controller.dart';
import '../../models/location_models.dart';

class LocationParentPicker extends ConsumerWidget {
  const LocationParentPicker({
    super.key,
    required this.selectedParentId,
    required this.onChanged,
    this.editingLocationId,
  });

  final String? selectedParentId;
  final ValueChanged<String?> onChanged;
  final String? editingLocationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(taxonomyControllerProvider);
    final options = _flatten(state.locationTree);
    final selected = options
        .where((option) => option.id == selectedParentId)
        .firstOrNull;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Parent Location', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: HoomiSpacing.sm),
        OutlinedButton.icon(
          onPressed: () => _showPicker(context, options),
          icon: const Icon(Icons.account_tree_outlined),
          label: Text(selected?.name ?? 'No Parent'),
        ),
      ],
    );
  }

  Future<void> _showPicker(BuildContext context, List<_ParentOption> options) {
    final blockedIds = editingLocationId == null
        ? const <String>{}
        : _descendantIds(options, editingLocationId!);

    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            HoomiSpacing.md,
            HoomiSpacing.lg,
            HoomiSpacing.md,
            MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Search locations',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              ListTile(
                title: const Text('No Parent'),
                onTap: () {
                  onChanged(null);
                  Navigator.of(context).pop();
                },
              ),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    for (final option in options)
                      ListTile(
                        enabled:
                            option.id != editingLocationId &&
                            !blockedIds.contains(option.id),
                        contentPadding: EdgeInsetsDirectional.only(
                          start:
                              HoomiSpacing.md +
                              (option.level * HoomiSpacing.sm),
                          end: HoomiSpacing.sm,
                        ),
                        title: Text(option.name),
                        subtitle:
                            option.id == editingLocationId ||
                                blockedIds.contains(option.id)
                            ? const Text('Blocked descendant choice')
                            : Text(option.id),
                        onTap:
                            option.id != editingLocationId &&
                                !blockedIds.contains(option.id)
                            ? () {
                                onChanged(option.id);
                                Navigator.of(context).pop();
                              }
                            : null,
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ParentOption {
  const _ParentOption({
    required this.id,
    required this.name,
    required this.level,
    required this.parentId,
  });

  final String id;
  final String name;
  final int level;
  final String? parentId;
}

List<_ParentOption> _flatten(
  List<LocationTreeNode> nodes, {
  int level = 0,
  String? parentId,
}) {
  final options = <_ParentOption>[];
  for (final node in nodes) {
    options.add(
      _ParentOption(
        id: node.id,
        name: node.name,
        level: level,
        parentId: parentId,
      ),
    );
    options.addAll(
      _flatten(node.children, level: level + 1, parentId: node.id),
    );
  }
  return options;
}

Set<String> _descendantIds(List<_ParentOption> options, String rootId) {
  final directChildren = options
      .where((option) => option.parentId == rootId)
      .map((option) => option.id)
      .toList(growable: false);
  final ids = <String>{};
  for (final childId in directChildren) {
    ids.add(childId);
    ids.addAll(_descendantIds(options, childId));
  }
  return ids;
}
