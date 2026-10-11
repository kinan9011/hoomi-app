import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../data/taxonomy_controller.dart';
import '../../models/location_models.dart';
import 'location_tree_row.dart';

class LocationTreeSection extends ConsumerWidget {
  const LocationTreeSection({
    super.key,
    required this.state,
    required this.onRefresh,
    required this.onCreateLocation,
    this.filteredTree,
  });

  final TaxonomyState state;
  final Future<void> Function() onRefresh;
  final VoidCallback onCreateLocation;
  final List<LocationTreeNode>? filteredTree;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(taxonomyControllerProvider.notifier);
    final tree = filteredTree ?? state.locationTree;
    final isFiltered = filteredTree != null;

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (state.mutationNote != null) ...[
            _MutationNote(note: state.mutationNote!),
            const SizedBox(height: HoomiSpacing.md),
          ],
          if (state.locationsStatus == TaxonomyLoadStatus.failure &&
              state.locationTree.isNotEmpty) ...[
            ErrorView(
              message:
                  'Hoomi could not load locations. Check the connection and try again.',
              retryLabel: 'Reload Locations',
              onRetry: onRefresh,
            ),
          ] else if (tree.isEmpty) ...[
            EmptyStateView(
              icon: isFiltered
                  ? Icons.filter_alt_off_outlined
                  : Icons.account_tree_outlined,
              title: isFiltered
                  ? 'No locations match your filter'
                  : 'No locations yet',
              subtitle: isFiltered
                  ? 'Adjust the catalog filter or clear it to see more locations.'
                  : 'Create the first place where inventory items can live.',
              action: isFiltered
                  ? null
                  : FilledButton.icon(
                      onPressed: onCreateLocation,
                      icon: const Icon(Icons.add),
                      label: const Text('Create First Location'),
                    ),
            ),
          ] else ...[
            for (final node in tree) ...[
              LocationTreeRow(
                node: node,
                parentId: state.parentOfId[node.id],
                expandedIds: state.expandedLocationIds,
                onToggleExpanded: controller.toggleExpanded,
              ),
              const SizedBox(height: HoomiSpacing.sm),
            ],
          ],
        ],
      ),
    );
  }
}

class _MutationNote extends StatelessWidget {
  const _MutationNote({required this.note});

  final TaxonomyMutationNote note;

  @override
  Widget build(BuildContext context) {
    final message = switch (note.type) {
      TaxonomyMutationNoteType.success => 'Taxonomy options refreshed.',
      TaxonomyMutationNoteType.staleFiltersPruned =>
        'Some deleted taxonomy options were removed from active filters.',
      TaxonomyMutationNoteType.refreshFailure =>
        'Taxonomy changed, but the latest refresh did not fully complete.',
    };

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Text(message),
      ),
    );
  }
}
