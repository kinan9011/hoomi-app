import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/collections_controller.dart';
import 'widgets/admin_search_field.dart';
import 'widgets/admin_section_body.dart';
import 'widgets/collection_list_tile.dart';

class AdminCollectionsScreen extends ConsumerWidget {
  const AdminCollectionsScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(collectionsControllerProvider);
    final notifier = ref.read(collectionsControllerProvider.notifier);
    final visible = state.visibleCollections;
    final hasAny = state.collections.valueOrNull?.isNotEmpty ?? false;

    return Scaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      body: AdminSectionBody(
        title: l10n.adminCollectionsTitle,
        subtitle: l10n.adminCollectionsSubtitle,
        maxWidth: kAdminListMaxWidth,
        onRefresh: notifier.load,
        slivers: [
          SliverToBoxAdapter(
            child: AdminSearchField(
              hintText: l10n.adminCollectionsSearch,
              initialValue: state.searchQuery,
              onChanged: notifier.setSearchQuery,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: HoomiSpacing.md)),
          ...state.collections.when(
            loading: () => const [
              SliverFillRemaining(hasScrollBody: false, child: LoadingView()),
            ],
            error: (_, _) => [
              SliverFillRemaining(
                hasScrollBody: false,
                child: ErrorView(
                  message: l10n.adminCollectionsLoadError,
                  retryLabel: l10n.retry,
                  onRetry: notifier.load,
                ),
              ),
            ],
            data: (_) => visible.isEmpty
                ? [
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: EmptyStateView(
                        icon: Icons.folder_open_outlined,
                        title: hasAny
                            ? l10n.adminNoMatchesHeading
                            : l10n.adminCollectionsEmptyHeading,
                        subtitle: hasAny
                            ? l10n.adminUsersEmptyBody
                            : l10n.adminCollectionsEmptyBody,
                      ),
                    ),
                  ]
                : [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsetsDirectional.only(
                          bottom: HoomiSpacing.sm,
                        ),
                        child: Text(
                          l10n.adminCollectionsCount(visible.length),
                          style: hText(
                            context,
                            14,
                            color: context.glass.inkSoft,
                          ),
                        ),
                      ),
                    ),
                    SliverList.separated(
                      itemCount: visible.length,
                      itemBuilder: (_, index) => CollectionListTile(
                        key: ValueKey(visible[index].id),
                        collection: visible[index],
                      ),
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: HoomiSpacing.sm),
                    ),
                  ],
          ),
        ],
      ),
    );
  }
}
