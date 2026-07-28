import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/env.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/users_controller.dart';
import 'widgets/admin_section_body.dart';
import 'widgets/user_list_tile.dart';

class AdminUsersScreen extends ConsumerStatefulWidget {
  const AdminUsersScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  ConsumerState<AdminUsersScreen> createState() => _AdminUsersScreenState();
}

class _AdminUsersScreenState extends ConsumerState<AdminUsersScreen> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    if (_scrollController.position.extentAfter < 240) {
      ref.read(usersControllerProvider.notifier).loadMore();
    }
  }

  void _onSearchChanged(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: Env.searchDebounceMsec), () {
      if (mounted) {
        ref.read(usersControllerProvider.notifier).setSearchQuery(query.trim());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(usersControllerProvider);
    final notifier = ref.read(usersControllerProvider.notifier);

    return Scaffold(
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      body: AdminSectionBody(
        title: l10n.adminUsersTitle,
        subtitle: l10n.adminUsersSubtitle,
        scrollController: _scrollController,
        onRefresh: notifier.load,
        errorMessage: state.sectionError == null
            ? null
            : l10n.adminUserActionError,
        retryLabel: l10n.retry,
        onRetry: notifier.load,
        slivers: [
          SliverToBoxAdapter(
            child: SearchBar(
              controller: _searchController,
              leading: const Icon(Icons.search),
              hintText: l10n.adminUsersSearch,
              onChanged: _onSearchChanged,
              trailing: [
                if (_searchController.text.isNotEmpty)
                  IconButton(
                    tooltip: l10n.clearSearch,
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      _searchController.clear();
                      _onSearchChanged('');
                      setState(() {});
                    },
                  ),
              ],
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: HoomiOneUi.sectionSpacing),
          ),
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
            data: (users) => users.isEmpty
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
                    SliverList.builder(
                      itemCount: users.length + (state.isLoadingMore ? 1 : 0),
                      itemBuilder: (_, index) {
                        if (index == users.length) {
                          return const SizedBox(
                            height: HoomiOneUi.minimumTouchTarget,
                            child: Center(child: CircularProgressIndicator()),
                          );
                        }
                        return UserListTile(
                          key: ValueKey(users[index].id),
                          user: users[index],
                        );
                      },
                    ),
                  ],
          ),
        ],
      ),
    );
  }
}
