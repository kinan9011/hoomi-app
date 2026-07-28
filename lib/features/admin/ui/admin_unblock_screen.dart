import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/unblock_requests_controller.dart';
import 'widgets/admin_section_body.dart';
import 'widgets/unblock_request_card.dart';

class AdminUnblockScreen extends ConsumerWidget {
  const AdminUnblockScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(unblockRequestsControllerProvider);
    final notifier = ref.read(unblockRequestsControllerProvider.notifier);

    return Scaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      body: AdminSectionBody(
        title: l10n.adminUnblockTitle,
        subtitle: l10n.adminUnblockSubtitle,
        onRefresh: notifier.load,
        errorMessage: state.sectionError == null
            ? null
            : l10n.adminUnblockActionError,
        retryLabel: l10n.retry,
        onRetry: notifier.load,
        slivers: state.requests.when(
          loading: () => const [
            SliverFillRemaining(hasScrollBody: false, child: LoadingView()),
          ],
          error: (_, _) => [
            SliverFillRemaining(
              hasScrollBody: false,
              child: ErrorView(
                message: l10n.adminUnblockLoadError,
                retryLabel: l10n.retry,
                onRetry: notifier.load,
              ),
            ),
          ],
          data: (requests) => requests.isEmpty
              ? [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: EmptyStateView(
                      icon: Icons.inbox_outlined,
                      title: l10n.adminUnblockEmptyHeading,
                      subtitle: l10n.adminUnblockEmptyBody,
                    ),
                  ),
                ]
              : [
                  SliverList.separated(
                    itemCount: requests.length,
                    itemBuilder: (_, index) => UnblockRequestCard(
                      key: ValueKey(requests[index].id),
                      request: requests[index],
                    ),
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                  ),
                ],
        ),
      ),
    );
  }
}
