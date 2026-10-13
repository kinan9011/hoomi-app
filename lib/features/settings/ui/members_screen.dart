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

    return ResponsiveScaffold(
      appBar: AppBar(title: Text(l10n.membersTitle)),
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
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
              vertical: HoomiSpacing.sm,
            ),
            child: TextField(
              onChanged: notifier.setSearchQuery,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: l10n.membersSearchHint,
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: notifier.load,
              child: state.members.when(
                loading: () => const LoadingView(),
                error: (error, _) => ErrorView(
                  message: settingsErrorText(
                    l10n,
                    error,
                    fallback: l10n.membersLoadError,
                  ),
                  onRetry: notifier.load,
                ),
                data: (all) {
                  final members = notifier.filteredMembers;
                  if (members.isEmpty) {
                    return EmptyStateView(
                      icon: all.isEmpty
                          ? Icons.group_off_outlined
                          : Icons.search_off,
                      title: all.isEmpty
                          ? l10n.membersEmpty
                          : l10n.membersNoMatches,
                      subtitle: all.isEmpty ? l10n.membersEmptyHint : null,
                    );
                  }
                  return ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
                    itemCount: members.length,
                    itemBuilder: (_, i) => MemberListTile(
                      member: members[i],
                      canRemove: canRemove,
                      canChangeRole: canChangeRole,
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
}
