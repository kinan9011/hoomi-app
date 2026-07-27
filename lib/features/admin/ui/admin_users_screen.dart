import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/env.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/users_controller.dart';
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
  late ScrollController _scrollController;
  Timer? _debounce;
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
    final current = ref.read(usersControllerProvider).users;
    if (current is AsyncError) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) ref.read(usersControllerProvider.notifier).load();
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.extentAfter < 200) {
      ref.read(usersControllerProvider.notifier).loadMore();
    }
  }

  void _onSearchChanged(String q) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: Env.searchDebounceMsec), () {
      ref.read(usersControllerProvider.notifier).setSearchQuery(q);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(usersControllerProvider);

    return Scaffold(
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      body: SafeArea(
        child: Column(
          children: [
            if (state.sectionError != null)
              AuthErrorBanner(message: state.sectionError!),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.sm,
              ),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: l10n.adminUsersSearch,
                  border: const OutlineInputBorder(),
                ),
                onChanged: _onSearchChanged,
              ),
            ),
            Expanded(
              child: state.users.when(
                loading: () => const LoadingView(),
                error: (e, _) => ErrorView(message: l10n.adminUsersLoadError),
                data: (users) {
                  if (users.isEmpty) {
                    return EmptyStateView(
                      icon: Icons.people_outline,
                      title: l10n.adminUsersEmptyHeading,
                      subtitle: l10n.adminUsersEmptyBody,
                    );
                  }
                  return ListView.builder(
                    controller: _scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsetsDirectional.only(bottom: 80),
                    itemCount: users.length + (state.isLoadingMore ? 1 : 0),
                    itemBuilder: (_, i) {
                      if (i == users.length) {
                        return const SizedBox(
                          height: 56,
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                      return UserListTile(user: users[i]);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
