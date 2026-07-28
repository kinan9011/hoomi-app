import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/auth_providers_controller.dart';
import 'widgets/admin_section_body.dart';
import 'widgets/auth_provider_dialog.dart';
import 'widgets/auth_provider_list_tile.dart';

class AdminAuthScreen extends ConsumerWidget {
  const AdminAuthScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(authProvidersControllerProvider);
    final notifier = ref.read(authProvidersControllerProvider.notifier);

    void addProvider() => showDialog<void>(
      context: context,
      builder: (_) => const AuthProviderDialog(),
    );

    return Scaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: Text(l10n.adminAuthAddProvider),
        onPressed: state.isSubmitting ? null : addProvider,
      ),
      body: AdminSectionBody(
        title: l10n.adminAuthTitle,
        subtitle: l10n.adminAuthSubtitle,
        onRefresh: notifier.load,
        errorMessage: state.sectionError == null
            ? null
            : l10n.adminAuthActionError,
        retryLabel: l10n.retry,
        onRetry: notifier.load,
        slivers: state.providers.when(
          loading: () => const [
            SliverFillRemaining(hasScrollBody: false, child: LoadingView()),
          ],
          error: (_, _) => [
            SliverFillRemaining(
              hasScrollBody: false,
              child: ErrorView(
                message: l10n.adminAuthLoadError,
                retryLabel: l10n.retry,
                onRetry: notifier.load,
              ),
            ),
          ],
          data: (providers) => providers.isEmpty
              ? [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: EmptyStateView(
                      icon: Icons.security_outlined,
                      title: l10n.adminAuthEmptyHeading,
                      subtitle: l10n.adminAuthEmptyBody,
                      action: FilledButton.icon(
                        onPressed: addProvider,
                        icon: const Icon(Icons.add),
                        label: Text(l10n.adminAuthAddProvider),
                      ),
                    ),
                  ),
                ]
              : [
                  SliverList.separated(
                    itemCount: providers.length,
                    itemBuilder: (_, index) => AuthProviderListTile(
                      key: ValueKey(providers[index].id),
                      provider: providers[index],
                      onEdit: () => showDialog<void>(
                        context: context,
                        builder: (_) =>
                            AuthProviderDialog(existing: providers[index]),
                      ),
                    ),
                    separatorBuilder: (_, _) => const Divider(height: 1),
                  ),
                ],
        ),
      ),
    );
  }
}
