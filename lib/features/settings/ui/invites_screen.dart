import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/invites_controller.dart';
import 'widgets/invitation_list_tile.dart';

class InvitesScreen extends ConsumerWidget {
  const InvitesScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(invitesControllerProvider);
    final notifier = ref.read(invitesControllerProvider.notifier);
    final user = ref.watch(authControllerProvider).user;
    final canManage = user?.can('members:manage') ?? false;

    return ResponsiveScaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      // When optional app bar support is enabled, keep this page title and
      // create action single-source.
      appBar: AppBar(title: Text(l10n.invitesTitle)),
      floatingActionButton: canManage
          ? FloatingActionButton(
              onPressed: () => _showCreateDialog(context, ref),
              tooltip: l10n.inviteCreate,
              backgroundColor: colors.accent,
              foregroundColor: Colors.white,
              child: const Icon(Icons.add),
            )
          : null,
      body: Column(
        children: [
          if (state.sectionError != null)
            AuthErrorBanner(message: l10n.settingsActionError),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async => notifier.load(),
              child: state.invitations.when(
                loading: () => const LoadingView(),
                error: (e, _) => Center(
                  child: AuthErrorBanner(message: l10n.invitesLoadError),
                ),
                data: (invitations) {
                  if (invitations.isEmpty) {
                    return _buildEmpty(context, canManage);
                  }
                  return ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 80),
                    itemCount: invitations.length,
                    itemBuilder: (_, i) =>
                        InvitationListTile(invitation: invitations[i]),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty(BuildContext context, bool canManage) {
    final l10n = AppLocalizations.of(context)!;
    return EmptyStateView(
      icon: Icons.mail_lock_outlined,
      title: l10n.invitesEmpty,
      subtitle: canManage ? l10n.invitesEmptyAction : null,
      action: canManage
          ? FilledButton.icon(
              onPressed: () => _showCreateDialog(context, null),
              icon: const Icon(Icons.add),
              label: Text(l10n.inviteCreate),
            )
          : null,
    );
  }

  void _showCreateDialog(BuildContext context, WidgetRef? ref) {
    String? selectedRole;
    final l10n = AppLocalizations.of(context)!;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.inviteCreateTitle),
        content: StatefulBuilder(
          builder: (context, setStateLocal) {
            return DropdownButton<String?>(
              value: selectedRole,
              isExpanded: true,
              hint: Text(l10n.inviteRole),
              items: [
                DropdownMenuItem(
                  value: null,
                  child: Text(l10n.inviteRoleDefault),
                ),
                DropdownMenuItem(
                  value: 'owner',
                  child: Text(l10n.inviteRoleOwner),
                ),
                DropdownMenuItem(
                  value: 'editor',
                  child: Text(l10n.inviteRoleEditor),
                ),
                DropdownMenuItem(
                  value: 'viewer',
                  child: Text(l10n.inviteRoleViewer),
                ),
              ],
              onChanged: (v) => setStateLocal(() => selectedRole = v),
            );
          },
        ),
        actions: [
          OutlinedButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.inviteCreateDiscard),
          ),
          Consumer(
            builder: (context, ref, _) {
              final isCreating = ref
                  .watch(invitesControllerProvider)
                  .isCreating;
              final dialogColors = Theme.of(context).extension<HoomiColors>()!;
              return FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: dialogColors.accent,
                  foregroundColor: Colors.white,
                ),
                onPressed: isCreating
                    ? null
                    : () async {
                        await ref
                            .read(invitesControllerProvider.notifier)
                            .createInvitation(role: selectedRole);
                        if (context.mounted) Navigator.pop(context);
                      },
                child: isCreating
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(l10n.inviteCreate),
              );
            },
          ),
        ],
      ),
    );
  }
}
