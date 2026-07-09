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

    // Listen for background transient errors (when tree is NOT empty but refresh fails)
    ref.listen<TaxonomyState>(taxonomyControllerProvider, (previous, next) {
      if (previous?.locationsStatus != TaxonomyLoadStatus.failure &&
          next.locationsStatus == TaxonomyLoadStatus.failure &&
          next.locationTree.isNotEmpty) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              // TODO(l10n): Move to AppLocalizations
              content: const Text(
                'Failed to refresh locations. Check your connection.',
              ),
              behavior: SnackBarBehavior.floating,
              action: SnackBarAction(
                label: 'Retry', // TODO(l10n): Move to AppLocalizations
                onPressed: controller.refresh,
              ),
            ),
          );
      }
    });

    final showFullScreenLoading =
        state.locationsStatus == TaxonomyLoadStatus.loading &&
        state.locationTree.isEmpty;

    if (showFullScreenLoading) {
      return const Scaffold(
        body: LoadingView(
          // TODO(l10n): Move to AppLocalizations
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
          // TODO(l10n): Move to AppLocalizations
          message:
              'Hoomi could not load locations. Check the connection and try again.',
          retryLabel: 'Reload Locations',
          onRetry: controller.load,
        ),
      );
    }

    return Scaffold(
      backgroundColor: colors.surface,
      // Added a FAB for better discoverability of the primary action
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showLocationSheet(context),
        tooltip: 'Add Location', // TODO(l10n): Move to AppLocalizations
        child: const Icon(Icons.add),
      ),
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
                              contentPadding: EdgeInsets.zero,
                              leading: const Icon(Icons.unfold_more),
                              title: Text(l10n.locationsExpandAll),
                            ),
                          ),
                          PopupMenuItem(
                            value: _LocationMenuAction.collapseAll,
                            child: ListTile(
                              contentPadding: EdgeInsets.zero,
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
                        HoomiSpacing.sm,
                        // Reduced slightly to account for the animated indicator
                        horizontalPadding,
                        // Give extra bottom padding so the FAB doesn't obscure content
                        HoomiSpacing.xl + 80.0,
                      ),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1120),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Smooth animated transition for the loading bar to prevent layout jumps
                              AnimatedSize(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                                child: state.isRefreshing
                                    ? const Padding(
                                        padding: EdgeInsets.only(
                                          bottom: HoomiSpacing.md,
                                        ),
                                        child: LinearProgressIndicator(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(4),
                                          ),
                                        ),
                                      )
                                    : const SizedBox.shrink(),
                              ),
                              Text(
                                'Where things live',
                                // TODO(l10n): Move to AppLocalizations
                                style: Theme.of(context).textTheme.bodyLarge
                                    ?.copyWith(
                                      // Soften the subtitle so it doesn't compete with main data
                                      color: colors.ink.withValues(alpha: 0.6),
                                    ),
                              ),
                              const SizedBox(height: HoomiSpacing.lg),
                              LocationTreeSection(
                                state: state,
                                onRefresh: controller.refresh,
                                onCreateLocation: () =>
                                    _showLocationSheet(context),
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
      useSafeArea: true,
      // IMPORTANT: Prevents the sheet from hiding behind system notches (iOS/Android)
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (context) => const LocationFormSheet(),
    );
  }
}
