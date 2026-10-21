import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../controllers/members_controller.dart';
import 'widgets/member_list_tile.dart';
import 'widgets/settings_error_text.dart';

class MembersScreen extends ConsumerStatefulWidget {
  const MembersScreen({super.key});

  @override
  ConsumerState<MembersScreen> createState() => _MembersScreenState();
}

class _MembersScreenState extends ConsumerState<MembersScreen> {
  @override
  void initState() {
    super.initState();
    // Non-autoDispose provider retains stale error state across navigations.
    // Trigger a fresh load after the first frame so the screen never opens stuck on error.
    final current = ref.read(membersControllerProvider).members;
    if (current is AsyncError) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) ref.read(membersControllerProvider.notifier).load();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(membersControllerProvider);
    final notifier = ref.read(membersControllerProvider.notifier);
    final user = ref.watch(authControllerProvider).user;
    final canRemove = user?.can('users:remove') ?? false;
    final canChangeRole = user?.can('roles:edit') ?? false;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(context),
        onRefresh: notifier.load,
        children: [
          BigTitle(title: l10n.membersTitle),
          if (state.sectionError != null) ...[
            AuthErrorBanner(
              message: settingsErrorText(l10n, state.sectionError),
            ),
            const SizedBox(height: 12),
          ],
          // Keyed: the banner above comes and goes without losing the query.
          HField(
            key: const ValueKey('members.search'),
            hint: l10n.membersSearchHint,
            icon: Icons.search_rounded,
            textInputAction: TextInputAction.search,
            onChanged: notifier.setSearchQuery,
          ),
          const SizedBox(height: 14),
          ...state.members.when(
            loading: () => [const SizedBox(height: 320, child: LoadingView())],
            error: (error, _) => [
              ErrorView(
                message: settingsErrorText(
                  l10n,
                  error,
                  fallback: l10n.membersLoadError,
                ),
                onRetry: notifier.load,
              ),
            ],
            data: (all) {
              final members = notifier.filteredMembers;
              if (members.isEmpty) {
                return [
                  EmptyStateView(
                    icon: all.isEmpty
                        ? Icons.group_off_outlined
                        : Icons.search_off,
                    title: all.isEmpty
                        ? l10n.membersEmpty
                        : l10n.membersNoMatches,
                    subtitle: all.isEmpty ? l10n.membersEmptyHint : null,
                  ),
                ];
              }
              return [
                GlassList(
                  children: [
                    for (final m in members)
                      MemberListTile(
                        key: ValueKey(m.id),
                        member: m,
                        canRemove: canRemove,
                        canChangeRole: canChangeRole,
                      ),
                  ],
                ),
              ];
            },
          ),
        ],
      ),
    );
  }
}
