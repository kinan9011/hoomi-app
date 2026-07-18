import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/unblock_requests_controller.dart';
import 'widgets/unblock_request_card.dart';

class AdminUnblockScreen extends ConsumerWidget {
  const AdminUnblockScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(unblockRequestsControllerProvider);
    final notifier = ref.read(unblockRequestsControllerProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            if (state.sectionError != null)
              AuthErrorBanner(message: state.sectionError!),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async => notifier.load(),
                child: state.requests.when(
                  loading: () => const LoadingView(),
                  error: (e, _) => ErrorView(message: l10n.adminUnblockLoadError),
                  data: (requests) {
                    if (requests.isEmpty) {
                      return EmptyStateView(
                        icon: Icons.inbox_outlined,
                        title: l10n.adminUnblockEmptyHeading,
                        subtitle: l10n.adminUnblockEmptyBody,
                      );
                    }
                    return ListView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(HoomiSpacing.md),
                      itemCount: requests.length,
                      itemBuilder: (_, i) => Padding(
                        padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                        child: UnblockRequestCard(request: requests[i]),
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
