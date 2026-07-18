import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../auth/auth_controller.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/invites_controller.dart';
import 'widgets/invitation_list_tile.dart';

class InvitesScreen extends ConsumerWidget {
  const InvitesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final colors = theme.extension<HoomiColors>()!;
    final state = ref.watch(invitesControllerProvider);
    final notifier = ref.read(invitesControllerProvider.notifier);
    final user = ref.watch(authControllerProvider).user;
    final canManage = user?.can('members:manage') ?? false;

    return Scaffold(
      appBar: AppBar(title: const Text('Invitations')),
      floatingActionButton: canManage
          ? FloatingActionButton(
              onPressed: () => _showCreateDialog(context, ref),
              tooltip: 'Create Invitation',
              backgroundColor: colors.accent,
              foregroundColor: Colors.white,
              child: const Icon(Icons.add),
            )
          : null,
      body: SafeArea(
        child: Column(
          children: [
            if (state.sectionError != null)
              AuthErrorBanner(message: state.sectionError!),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async => notifier.load(),
                child: state.invitations.when(
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (e, _) =>
                      Center(child: AuthErrorBanner(message: e.toString())),
                  data: (invitations) {
                    if (invitations.isEmpty) {
                      return _buildEmpty(context, theme, colorScheme);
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
      ),
    );
  }

  Widget _buildEmpty(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.mail_lock_outlined,
            size: 48,
            color: colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            'No active invitations.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            'Tap + to create one.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  void _showCreateDialog(BuildContext context, WidgetRef ref) {
    String? selectedRole;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('New Invitation'),
        content: StatefulBuilder(
          builder: (context, setStateLocal) {
            return DropdownButton<String?>(
              value: selectedRole,
              isExpanded: true,
              hint: const Text('Role (optional)'),
              items: const [
                DropdownMenuItem(
                  value: null,
                  child: Text('No role (inherit default)'),
                ),
                DropdownMenuItem(value: 'owner', child: Text('Owner')),
                DropdownMenuItem(value: 'editor', child: Text('Editor')),
                DropdownMenuItem(value: 'viewer', child: Text('Viewer')),
              ],
              onChanged: (v) => setStateLocal(() => selectedRole = v),
            );
          },
        ),
        actions: [
          OutlinedButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Discard'),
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
                    : const Text('Create Invitation'),
              );
            },
          ),
        ],
      ),
    );
  }
}
