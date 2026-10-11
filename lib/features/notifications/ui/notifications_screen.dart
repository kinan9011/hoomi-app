import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/notification_route.dart';
import '../controllers/notifications_controller.dart';
import 'notification_preferences_screen.dart';
import 'widgets/notification_tile.dart';

/// Full notifications list with swipe-to-delete, pagination, and pull-to-refresh.
///
/// Open via [NotificationsScreen.show].
class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  /// Opens the notifications overlay as a full-screen dialog with a
  /// smooth fade/slide transition.
  static void show(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 250),
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, -0.05),
            end: Offset.zero,
          ).animate(curved),
          child: FadeTransition(opacity: curved, child: child),
        );
      },
      pageBuilder: (context, animation, secondaryAnimation) {
        return const NotificationsScreen();
      },
    );
  }

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(notificationsControllerProvider.notifier).fetchUnreadCount();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.extentAfter < 200) {
      ref.read(notificationsControllerProvider.notifier).loadMore();
    }
  }

  Future<void> _markAllRead() async {
    try {
      await ref.read(notificationsControllerProvider.notifier).markAllRead();
    } catch (e, stackTrace) {
      printLog('[NotificationsScreen] markAllRead failed: $e\n$stackTrace');
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.notifMarkAllReadError)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(notificationsControllerProvider);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          l10n.notifScreenTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.done_all),
            tooltip: l10n.notifMarkAllRead,
            onPressed: _markAllRead,
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: l10n.notifPreferencesTitle,
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const NotificationPreferencesScreen(),
                ),
              );
            },
          ),
        ],
        // The type filter lives in its own row below the title/actions so it
        // never has to compete for horizontal space with them: at 320/ar@2x
        // the dropdown's scaled label text alone was enough to overflow the
        // single-row AppBar by ~154px.
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(
            56 * MediaQuery.textScalerOf(context).scale(1),
          ),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            // DropdownButton sizes itself to its widest item (measured
            // offstage across ALL items, not just the selected one), so at
            // ar@2x its intrinsic width can exceed even a dedicated row's
            // width at 320px. Scrolling horizontally keeps that width from
            // ever overflowing the row instead of clipping/crashing.
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.xs,
              ),
              child: DropdownButton<String?>(
                value: state.typeFilter,
                icon: const Icon(Icons.filter_list_outlined),
                underline: const SizedBox(),
                onChanged: (value) => ref
                    .read(notificationsControllerProvider.notifier)
                    .setTypeFilter(value),
                items: const [
                  DropdownMenuItem(value: null, child: Text('All')),
                  DropdownMenuItem(
                    value: 'maintenance',
                    child: Text('Maintenance'),
                  ),
                  DropdownMenuItem(value: 'warranty', child: Text('Warranty')),
                  DropdownMenuItem(value: 'lending', child: Text('Lending')),
                  DropdownMenuItem(value: 'label', child: Text('Label')),
                ],
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () =>
              ref.read(notificationsControllerProvider.notifier).load(),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: state.notifications.when(
              loading: () => const LoadingView(key: ValueKey('loading')),
              error: (e, stackTrace) {
                printLog('[NotificationsScreen] Load error: $e\n$stackTrace');
                return ErrorView(
                  key: const ValueKey('error'),
                  message: l10n.notifLoadError,
                );
              },
              data: (notifications) {
                // Apply client-side type filter (D-13).
                final filtered = state.typeFilter == null
                    ? notifications
                    : notifications
                          .where((n) => n.type == state.typeFilter)
                          .toList();

                if (filtered.isEmpty) {
                  return EmptyStateView(
                    key: const ValueKey('empty'),
                    icon: Icons.notifications_none,
                    title: l10n.notifEmptyTitle,
                    subtitle: l10n.notifEmptyBody,
                  );
                }

                return ListView.builder(
                  key: const ValueKey('list'),
                  controller: _scrollController,
                  itemCount: filtered.length + (state.isLoadingMore ? 1 : 0),
                  itemBuilder: (context, i) {
                    if (i == filtered.length) {
                      return const LinearProgressIndicator(minHeight: 2);
                    }
                    final notification = filtered[i];
                    return Dismissible(
                      key: ValueKey(notification.id),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        alignment: Alignment.centerRight,
                        color: colorScheme.error,
                        padding: const EdgeInsets.only(right: HoomiSpacing.md),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (_) async {
                        try {
                          await ref
                              .read(notificationsControllerProvider.notifier)
                              .deleteNotification(notification.id);
                        } catch (e, stackTrace) {
                          printLog(
                            '[NotificationsScreen] deleteNotification failed: $e\n$stackTrace',
                          );
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(l10n.notifDeleteError)),
                            );
                          }
                        }
                      },
                      child: NotificationTile(
                        notification: notification,
                        onTap: switch (notificationRoute(notification)) {
                          final route? => () => context.push(route),
                          null => null,
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
