import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/users_controller.dart';
import 'widgets/admin_search_field.dart';
import 'widgets/admin_section_body.dart';
import 'widgets/user_list_tile.dart';

class AdminUsersScreen extends ConsumerWidget {
  const AdminUsersScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(usersControllerProvider);
    final notifier = ref.read(usersControllerProvider.notifier);
    final all = state.users.valueOrNull ?? const [];
    final visible = state.visibleUsers;

    return Scaffold(
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      body: AdminSectionBody(
        title: l10n.adminUsersTitle,
        subtitle: l10n.adminUsersSubtitle,
        maxWidth: kAdminListMaxWidth,
        onRefresh: notifier.load,
        slivers: [
          SliverToBoxAdapter(
            child: AdminSearchField(
              hintText: l10n.adminUsersSearch,
              initialValue: state.searchQuery,
              onChanged: notifier.setSearchQuery,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: HoomiSpacing.sm)),
          SliverToBoxAdapter(
            child: _FilterRow(
              state: state,
              blockedCount: all.where((u) => u.isBlocked).length,
              superuserCount: all.where((u) => u.isSuperuser).length,
              onFilter: notifier.setFilter,
              onSort: notifier.setSort,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: HoomiSpacing.sm)),
          ...state.users.when(
            loading: () => const [
              SliverFillRemaining(hasScrollBody: false, child: LoadingView()),
            ],
            error: (_, _) => [
              SliverFillRemaining(
                hasScrollBody: false,
                child: ErrorView(
                  message: l10n.adminUsersLoadError,
                  retryLabel: l10n.retry,
                  onRetry: notifier.load,
                ),
              ),
            ],
            data: (_) => visible.isEmpty
                ? [
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: EmptyStateView(
                        icon: Icons.people_outline,
                        title: l10n.adminUsersEmptyHeading,
                        subtitle: l10n.adminUsersEmptyBody,
                      ),
                    ),
                  ]
                : [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsetsDirectional.only(
                          bottom: HoomiSpacing.xs,
                        ),
                        child: Text(
                          l10n.adminUsersCount(visible.length),
                          style: HoomiOneUi.subList(context)?.copyWith(
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                    SliverList.separated(
                      itemCount: visible.length,
                      itemBuilder: (_, index) => UserListTile(
                        key: ValueKey(visible[index].id),
                        user: visible[index],
                      ),
                      separatorBuilder: (_, _) => const Divider(height: 1),
                    ),
                  ],
          ),
        ],
      ),
    );
  }
}

class _FilterRow extends StatelessWidget {
  const _FilterRow({
    required this.state,
    required this.blockedCount,
    required this.superuserCount,
    required this.onFilter,
    required this.onSort,
  });

  final UsersState state;
  final int blockedCount;
  final int superuserCount;
  final ValueChanged<AdminUserFilter> onFilter;
  final ValueChanged<AdminUserSort> onSort;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    String label(AdminUserFilter filter) => switch (filter) {
      AdminUserFilter.all => l10n.adminFilterAll,
      AdminUserFilter.blocked =>
        '${l10n.adminUsersFilterBlocked} ($blockedCount)',
      AdminUserFilter.superusers =>
        '${l10n.adminUsersFilterSuperusers} ($superuserCount)',
    };
    String sortLabel(AdminUserSort sort) => switch (sort) {
      AdminUserSort.name => l10n.adminUsersSortName,
      AdminUserSort.email => l10n.adminUsersSortEmail,
      AdminUserSort.newest => l10n.adminUsersSortNewest,
    };

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            children: [
              for (final filter in AdminUserFilter.values)
                ChoiceChip(
                  label: Text(label(filter)),
                  selected: state.filter == filter,
                  onSelected: (_) => onFilter(filter),
                ),
            ],
          ),
        ),
        PopupMenuButton<AdminUserSort>(
          tooltip: l10n.adminUsersSort,
          icon: const Icon(Icons.sort),
          initialValue: state.sort,
          onSelected: onSort,
          itemBuilder: (_) => [
            for (final sort in AdminUserSort.values)
              CheckedPopupMenuItem<AdminUserSort>(
                value: sort,
                checked: state.sort == sort,
                child: Text(sortLabel(sort)),
              ),
          ],
        ),
      ],
    );
  }
}
