import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../data/taxonomy_controller.dart';
import '../../tags/ui/widgets/tag_board_section.dart';
import 'widgets/location_form_sheet.dart';
import 'widgets/location_tree_section.dart';

class LocationsScreen extends ConsumerWidget {
  const LocationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(taxonomyControllerProvider);
    final controller = ref.read(taxonomyControllerProvider.notifier);

    final showFullScreenLoading =
        state.locationsStatus == TaxonomyLoadStatus.loading &&
        state.locationTree.isEmpty;
    if (showFullScreenLoading) {
      return const Scaffold(
        body: LoadingView(
          message: 'Loading locations...',
          semanticsLabel: 'Loading locations...',
        ),
      );
    }

    final showFullScreenError =
        state.locationsStatus == TaxonomyLoadStatus.failure &&
        state.locationTree.isEmpty;
    if (showFullScreenError) {
      return Scaffold(
        body: ErrorView(
          message: 'Hoomi could not load locations. Check the connection and try again.',
          retryLabel: 'Reload Locations',
          onRetry: controller.load,
        ),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.refresh,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final breakpoint = constraints.breakpoint;
              final horizontalPadding = switch (breakpoint) {
                LayoutBreakpoint.compact => HoomiSpacing.md,
                LayoutBreakpoint.medium => HoomiSpacing.lg,
                LayoutBreakpoint.expanded => HoomiSpacing.xl,
              };

              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  HoomiSpacing.lg,
                  horizontalPadding,
                  HoomiSpacing.xl,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1120),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (state.isRefreshing) ...[
                          const LinearProgressIndicator(),
                          const SizedBox(height: HoomiSpacing.md),
                        ],
                        Text(
                          'Locations',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: HoomiSpacing.xs),
                        Text(
                          'Where things live',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        const SizedBox(height: HoomiSpacing.lg),
                        LocationTreeSection(
                          state: state,
                          onRefresh: controller.refresh,
                          onCreateLocation: () => _showLocationSheet(context),
                        ),
                        const SizedBox(height: HoomiSpacing.lg),
                        const TagBoardSection(),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _showLocationSheet(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (context) => const LocationFormSheet(),
    );
  }
}
