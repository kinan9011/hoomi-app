import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../../shell/widgets/glass_top_bar.dart';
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

    final hasInvites = state.invitations.valueOrNull?.isNotEmpty ?? false;

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: canInvite
          ? HFab(
              icon: Icons.person_add_alt_1_rounded,
              label: l10n.inviteCreate,
              onPressed: () {
                if (!state.isCreating) createInvite(context, ref);
              },
            )
          : null,
      body: GlassScreen(
        top: shellTopBar(context),
        onRefresh: notifier.load,
        children: [
          BigTitle(
            title: l10n.invitesTitle,
            subtitle: hasInvites ? l10n.invitesListHint : null,
          ),
          if (state.sectionError != null) ...[
            AuthErrorBanner(
              message: settingsErrorText(l10n, state.sectionError),
            ),
            const SizedBox(height: 12),
          ],
          ...state.invitations.when(
            loading: () => [const SizedBox(height: 320, child: LoadingView())],
            error: (error, _) => [
              ErrorView(
                message: settingsErrorText(
                  l10n,
                  error,
                  fallback: l10n.invitesLoadError,
                ),
                onRetry: notifier.load,
              ),
            ],
            data: (invitations) => [
              if (invitations.isEmpty)
                EmptyStateView(
                  icon: Icons.mail_lock_outlined,
                  title: l10n.invitesEmpty,
                  subtitle: canInvite ? l10n.invitesEmptyAction : null,
                )
              else
                GlassList(
                  children: [
                    for (final invitation in invitations)
                      InvitationListTile(
                        key: ValueKey(invitation.id),
                        invitation: invitation,
                        canDelete: canInvite,
                      ),
                  ],
                ),
              // Keeps the last row clear of the FAB.
              if (canInvite) const SizedBox(height: 72),
            ],
          ),
        ],
      ),
    );
  }

  /// Asks for uses and validity, creates the invitation and shows its
  /// one-time link.
  static Future<void> createInvite(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final options = await showGlassSheet<(int, Duration)>(
      context,
      title: l10n.inviteCreateTitle,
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
    final label = hText(context, 14.5, weight: FontWeight.w800);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.inviteCreateHint,
          style: hText(context, 14.5, color: context.glass.inkSoft),
        ),
        const SizedBox(height: 18),
        Text(l10n.inviteUsesLabel, style: label),
        const SizedBox(height: 10),
        SettingsChoiceChips<int>(
          options: [
            for (final n in const [1, 5, 10, 25]) (n, '$n'),
          ],
          selected: _uses,
          onSelected: (n) => setState(() => _uses = n),
        ),
        const SizedBox(height: 18),
        Text(l10n.inviteValidForLabel, style: label),
        const SizedBox(height: 10),
        SettingsChoiceChips<int>(
          options: [
            for (final d in const [1, 7, 30]) (d, l10n.inviteValidDays(d)),
          ],
          selected: _days,
          onSelected: (d) => setState(() => _days = d),
        ),
        const SizedBox(height: 22),
        HButton(
          full: true,
          icon: Icons.link_rounded,
          label: l10n.inviteCreate,
          onPressed: () =>
              Navigator.of(context).pop((_uses, Duration(days: _days))),
        ),
      ],
    );
  }
}
