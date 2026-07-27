import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/auth_providers_controller.dart';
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

    return Scaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: Text(l10n.adminAuthAddProvider),
        onPressed: () => showDialog<void>(
          context: context,
          builder: (_) => const AuthProviderDialog(),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (state.sectionError != null)
              AuthErrorBanner(message: state.sectionError!),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async =>
                    ref.read(authProvidersControllerProvider.notifier).load(),
                child: state.providers.when(
                  loading: () => const LoadingView(),
                  error: (e, _) => ErrorView(message: l10n.adminAuthLoadError),
                  data: (providers) => providers.isEmpty
                      ? EmptyStateView(
                          icon: Icons.security_outlined,
                          title: l10n.adminAuthEmptyHeading,
                          subtitle: l10n.adminAuthEmptyBody,
                        )
                      : ListView.builder(
                          physics: const AlwaysScrollableScrollPhysics(),
                          itemCount: providers.length,
                          itemBuilder: (_, i) => AuthProviderListTile(
                            provider: providers[i],
                            onEdit: () => showDialog<void>(
                              context: context,
                              builder: (_) =>
                                  AuthProviderDialog(existing: providers[i]),
                            ),
                          ),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
