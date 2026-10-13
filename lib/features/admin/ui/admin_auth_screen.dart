import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/auth_providers_controller.dart';
import '../models/admin_models.dart';
import 'widgets/admin_form_helpers.dart';
import 'widgets/admin_section_body.dart';
import 'widgets/auth_provider_dialog.dart';
import 'widgets/auth_provider_list_tile.dart';

class AdminAuthScreen extends ConsumerWidget {
  const AdminAuthScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  Future<void> _openEditor(
    BuildContext context, {
    AuthProvider? existing,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final saved = await showAuthProviderDialog(context, existing: existing);
    if (saved == true && context.mounted) {
      showAdminSnack(
        context,
        existing == null ? l10n.adminAuthCreated : l10n.adminAuthUpdated,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(authProvidersControllerProvider);
    final notifier = ref.read(authProvidersControllerProvider.notifier);
    final hasProviders = state.providers.value?.isNotEmpty ?? false;

    return Scaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      floatingActionButton: hasProviders
          ? FloatingActionButton.extended(
              icon: const Icon(Icons.add),
              label: Text(l10n.adminAuthAddProvider),
              onPressed: state.isSubmitting ? null : () => _openEditor(context),
            )
          : null,
      body: AdminSectionBody(
        title: l10n.adminAuthTitle,
        subtitle: l10n.adminAuthSubtitle,
        maxWidth: 720,
        onRefresh: notifier.load,
        errorMessage: state.sectionError == null
            ? null
            : adminErrorText(
                l10n,
                state.sectionError,
                l10n.adminAuthActionError,
              ),
        retryLabel: l10n.retry,
        onRetry: notifier.load,
        slivers: state.providers.when(
          skipLoadingOnRefresh: true,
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
                      icon: Icons.key_outlined,
                      title: l10n.adminAuthEmptyHeading,
                      subtitle: l10n.adminAuthEmptyBody,
                      action: FilledButton.icon(
                        onPressed: () => _openEditor(context),
                        icon: const Icon(Icons.add),
                        label: Text(l10n.adminAuthAddProvider),
                      ),
                    ),
                  ),
                ]
              : [
                  SliverToBoxAdapter(
                    child: HoomiOneUiInteractionBlock(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          for (var i = 0; i < providers.length; i++) ...[
                            AuthProviderListTile(
                              key: ValueKey(providers[i].slug),
                              provider: providers[i],
                              onEdit: () =>
                                  _openEditor(context, existing: providers[i]),
                            ),
                            if (i != providers.length - 1)
                              const Divider(height: 1),
                          ],
                        ],
                      ),
                    ),
                  ),
                  // Room for the extended FAB over the last row.
                  const SliverToBoxAdapter(child: SizedBox(height: 72)),
                ],
        ),
      ),
    );
  }
}
