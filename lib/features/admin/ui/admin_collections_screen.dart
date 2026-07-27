import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/collections_controller.dart';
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
      body: SafeArea(
        child: Column(
          children: [
            if (state.sectionError != null)
              AuthErrorBanner(message: state.sectionError!),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async => notifier.load(),
                child: state.collections.when(
                  loading: () => const LoadingView(),
                  error: (e, _) =>
                      ErrorView(message: l10n.adminCollectionsLoadError),
                  data: (collections) {
                    if (collections.isEmpty) {
                      return EmptyStateView(
                        icon: Icons.folder_open_outlined,
                        title: l10n.adminCollectionsEmptyHeading,
                        subtitle: l10n.adminCollectionsEmptyBody,
                      );
                    }
                    return ListView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(HoomiSpacing.md),
                      itemCount: collections.length,
                      itemBuilder: (_, i) => Padding(
                        padding: const EdgeInsetsDirectional.only(
                          bottom: HoomiSpacing.sm,
                        ),
                        child: CollectionListTile(collection: collections[i]),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
