import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/invites_controller.dart';
import 'widgets/invitation_list_tile.dart';
import 'widgets/link_sheet.dart';
import 'widgets/settings_choice_chips.dart';
import 'widgets/settings_error_text.dart';

class InvitesScreen extends ConsumerWidget {
  const InvitesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(invitesControllerProvider);
    final notifier = ref.read(invitesControllerProvider.notifier);
    final user = ref.watch(authControllerProvider).user;
    final canInvite = user?.can('users:invite') ?? false;

    return ResponsiveScaffold(
      appBar: AppBar(title: Text(l10n.invitesTitle)),
      floatingActionButton: canInvite
          ? FloatingActionButton.extended(
              onPressed: state.isCreating
                  ? null
                  : () => createInvite(context, ref),
              icon: const Icon(Icons.person_add_alt_1_outlined),
              label: Text(l10n.inviteCreate),
            )
          : null,
      body: Column(
        children: [
          if (state.sectionError != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                HoomiSpacing.sm,
                HoomiSpacing.md,
                0,
              ),
              child: AuthErrorBanner(
                message: settingsErrorText(l10n, state.sectionError),
              ),
            ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: notifier.load,
              child: state.invitations.when(
                loading: () => const LoadingView(),
                error: (error, _) => ErrorView(
                  message: settingsErrorText(
                    l10n,
                    error,
                    fallback: l10n.invitesLoadError,
                  ),
                  onRetry: notifier.load,
                ),
                data: (invitations) {
                  if (invitations.isEmpty) {
                    return EmptyStateView(
                      icon: Icons.mail_lock_outlined,
                      title: l10n.invitesEmpty,
                      subtitle: canInvite ? l10n.invitesEmptyAction : null,
                    );
                  }
                  return ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 96),
                    itemCount: invitations.length + 1,
                    itemBuilder: (_, i) => i == 0
                        ? Padding(
                            padding: const EdgeInsets.fromLTRB(
                              HoomiSpacing.md,
                              HoomiSpacing.sm,
                              HoomiSpacing.md,
                              HoomiSpacing.xs,
                            ),
                            child: Text(
                              l10n.invitesListHint,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurfaceVariant,
                                  ),
                            ),
                          )
                        : InvitationListTile(
                            invitation: invitations[i - 1],
                            canDelete: canInvite,
                          ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Asks for uses and validity, creates the invitation and shows its
  /// one-time link.
  static Future<void> createInvite(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final options = await showModalBottomSheet<(int, Duration)>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => const _CreateInviteSheet(),
    );
    if (options == null || !context.mounted) return;
    final invite = await ref
        .read(invitesControllerProvider.notifier)
        .createInvitation(uses: options.$1, validFor: options.$2);
    if (invite == null || !context.mounted) return;
    if (invite.token.isEmpty) return;
    await showLinkSheet(
      context,
      title: l10n.inviteCreatedTitle,
      body: l10n.inviteCreatedBody,
      link: serverLink(ref, 'invite/${invite.token}'),
      copiedMessage: l10n.inviteLinkCopied,
    );
  }
}

class _CreateInviteSheet extends StatefulWidget {
  const _CreateInviteSheet();

  @override
  State<_CreateInviteSheet> createState() => _CreateInviteSheetState();
}

class _CreateInviteSheetState extends State<_CreateInviteSheet> {
  int _uses = 1;
  int _days = 7;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        0,
        HoomiSpacing.md,
        HoomiSpacing.lg + MediaQuery.viewPaddingOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(
              l10n.inviteCreateTitle,
              style: theme.textTheme.titleMedium,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            l10n.inviteCreateHint,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          Text(l10n.inviteUsesLabel, style: theme.textTheme.labelLarge),
          const SizedBox(height: HoomiSpacing.sm),
          SettingsChoiceChips<int>(
            options: [
              for (final n in const [1, 5, 10, 25]) (n, '$n'),
            ],
            selected: _uses,
            onSelected: (n) => setState(() => _uses = n),
          ),
          const SizedBox(height: HoomiSpacing.md),
          Text(l10n.inviteValidForLabel, style: theme.textTheme.labelLarge),
          const SizedBox(height: HoomiSpacing.sm),
          SettingsChoiceChips<int>(
            options: [
              for (final d in const [1, 7, 30]) (d, l10n.inviteValidDays(d)),
            ],
            selected: _days,
            onSelected: (d) => setState(() => _days = d),
          ),
          const SizedBox(height: HoomiSpacing.lg),
          FilledButton.icon(
            onPressed: () =>
                Navigator.of(context).pop((_uses, Duration(days: _days))),
            icon: const Icon(Icons.link),
            label: Text(l10n.inviteCreate),
          ),
        ],
      ),
    );
  }
}
