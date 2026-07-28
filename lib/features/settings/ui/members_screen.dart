import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/members_controller.dart';
import 'widgets/member_list_tile.dart';
import '../../../core/widgets/responsive_scaffold.dart';

class MembersScreen extends ConsumerStatefulWidget {
  const MembersScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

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
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final state = ref.watch(membersControllerProvider);
    final notifier = ref.read(membersControllerProvider.notifier);
    final user = ref.watch(authControllerProvider).user;
    final canManage = user?.can('members:manage') ?? false;

    return ResponsiveScaffold(
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      appBar: AppBar(title: Text(l10n.membersTitle)),
      body: Column(
        children: [
          if (state.sectionError != null)
            AuthErrorBanner(message: l10n.settingsActionError),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
              vertical: HoomiSpacing.sm,
            ),
            child: TextField(
              onChanged: notifier.setSearchQuery,
              decoration: InputDecoration(
                hintText: l10n.membersSearchHint,
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async => notifier.load(),
              child: state.members.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (_, _) =>
                    AuthErrorBanner(message: l10n.membersLoadError),
                data: (_) {
                  final members = notifier.filteredMembers;
                  if (members.isEmpty) {
                    return _buildEmpty(context, theme, colorScheme);
                  }
                  return ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
                    itemCount: members.length,
                    itemBuilder: (_, i) => MemberListTile(
                      member: members[i],
                      canManage: canManage,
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
            Icons.group_off_outlined,
            size: 48,
            color: colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            AppLocalizations.of(context)!.membersEmpty,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            AppLocalizations.of(context)!.membersEmptyHint,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
