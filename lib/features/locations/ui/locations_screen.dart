import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/taxonomy_controller.dart';
import '../../tags/ui/widgets/tag_board_section.dart';
import 'widgets/location_form_sheet.dart';
import 'widgets/location_tree_section.dart';

enum _LocationMenuAction { expandAll, collapseAll, toggleShowItems }

class LocationsScreen extends ConsumerWidget {
  const LocationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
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

              return CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverAppBar(
                    pinned: true,
                    backgroundColor: colors.surface,
                    surfaceTintColor: Colors.transparent,
                    elevation: 0,
                    title: Text(
                      l10n.locationsModule,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: colors.ink,
                      ),
                    ),
                    actions: [
                      PopupMenuButton<_LocationMenuAction>(
                        icon: const Icon(Icons.more_vert),
                        tooltip: l10n.locationsMoreOptions,
                        onSelected: (action) {
                          switch (action) {
                            case _LocationMenuAction.expandAll:
                              controller.expandAll();
                            case _LocationMenuAction.collapseAll:
                              controller.collapseAll();
                            case _LocationMenuAction.toggleShowItems:
                              controller.toggleShowItems();
                          }
                        },
                        itemBuilder: (_) => [
                          PopupMenuItem(
                            value: _LocationMenuAction.expandAll,
                            child: ListTile(
                              leading: const Icon(Icons.unfold_more),
                              title: Text(l10n.locationsExpandAll),
                            ),
                          ),
                          PopupMenuItem(
                            value: _LocationMenuAction.collapseAll,
                            child: ListTile(
                              leading: const Icon(Icons.unfold_less),
                              title: Text(l10n.locationsCollapseAll),
                            ),
                          ),
                          const PopupMenuDivider(),
                          CheckedPopupMenuItem(
                            value: _LocationMenuAction.toggleShowItems,
                            checked: state.showItems,
                            child: Text(l10n.locationsShowItems),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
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
                    ),
                  ),
                ],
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
