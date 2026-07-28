import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/collections_controller.dart';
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

    return Scaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      body: AdminSectionBody(
        title: l10n.adminCollectionsTitle,
        subtitle: l10n.adminCollectionsSubtitle,
        onRefresh: notifier.load,
        errorMessage: state.sectionError == null
            ? null
            : l10n.adminCollectionActionError,
        retryLabel: l10n.retry,
        onRetry: notifier.load,
        slivers: state.collections.when(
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
          data: (collections) => collections.isEmpty
              ? [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: EmptyStateView(
                      icon: Icons.folder_open_outlined,
                      title: l10n.adminCollectionsEmptyHeading,
                      subtitle: l10n.adminCollectionsEmptyBody,
                    ),
                  ),
                ]
              : [
                  SliverList.separated(
                    itemCount: collections.length,
                    itemBuilder: (_, index) => CollectionListTile(
                      key: ValueKey(collections[index].id),
                      collection: collections[index],
                    ),
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                  ),
                ],
        ),
      ),
    );
  }
}
