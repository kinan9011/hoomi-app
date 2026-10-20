import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/logging/logs.dart';
import '../../../core/routing/adaptive_shell.dart';
import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/data/module_nav_tree.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../controllers/notifications_controller.dart';
import '../data/notification_route.dart';
import '../models/notification_models.dart';
import 'widgets/notification_module.dart';
import 'widgets/notification_settings_parts.dart';
import 'widgets/notification_tile.dart';

/// Notification inbox (`NotificationsScreen`, `hoomi-screens3.jsx:332`):
/// Today / Earlier groups, All / Unread filter, swipe-to-delete with undo,
/// infinite scroll and pull-to-refresh. Standalone route (`/notifications`,
/// opened from the bell) outside the shell, so it draws its own top bar with
/// Back on every width (there is no sidebar to leave by), "Mark all read" and
/// the preferences entry.
class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  /// Content never grows wider than this on tablets and desktops.
  static const maxContentWidth = 720.0;

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  late final ScrollController _scrollController;

  NotificationsController get _controller =>
      ref.read(notificationsControllerProvider.notifier);

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
    // The controller outlives this screen; catch up on anything that
    // arrived while it was closed (the backend sends no live events yet).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _controller.refresh();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.extentAfter < 300) _maybeLoadMore();
  }

  void _maybeLoadMore() {
    final state = ref.read(notificationsControllerProvider);
    // A failed page waits for the explicit Retry instead of re-firing on
    // every scroll tick.
    if (state.sectionError != null) return;
    _controller.loadMore();
  }

  /// When a page does not fill the viewport (tablets, or the Unread filter
  /// hiding read rows) the user cannot scroll, so fetch the next one.
  void _fillViewport() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) return;
      if (_scrollController.position.extentAfter < 300) _maybeLoadMore();
    });
  }

  void _back() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(Routes.dashboard_);
    }
  }

  Future<void> _markAllRead() async {
    final l10n = AppLocalizations.of(context)!;
    final toastContext = context;
    try {
      await _controller.markAllRead();
    } catch (e, stackTrace) {
      printLog('[NotificationsScreen] markAllRead failed: $e\n$stackTrace');
      if (!toastContext.mounted) return;
      showHToast(
        toastContext,
        l10n.notifMarkAllReadError,
        icon: Icons.error_outline_rounded,
      );
    }
  }

  /// Marks the row read and opens its target: the specific screen when the
  /// payload names one, else the module root (both from
  /// `notificationRoute`). A module that is switched off (or not usable for
  /// this user) or a notification with no target only shows a toast, so
  /// there is never a dead route.
  void _open(AppNotification notification) {
    final l10n = AppLocalizations.of(context)!;
    _controller.markRead(notification.id);
    final module = notificationModule(notification);
    final route = notificationRoute(notification);
    if (route == null) {
      showHToast(
        context,
        l10n.notifNothingToOpen,
        icon: Icons.info_outline_rounded,
      );
      return;
    }
    if (module != null && !ref.read(shellModulesProvider).contains(module.id)) {
      showHToast(
        context,
        l10n.moduleOffNotice(module.shortLabel(l10n)),
        icon: Icons.block_rounded,
      );
      return;
    }
    if (isTabRoot(route)) {
      openModuleRoute(context, route);
    } else {
      context.push(route);
    }
  }

  /// Hides the row at once and deletes it on the server only when the undo
  /// snackbar closes without Undo being pressed.
  Future<void> _delete(AppNotification notification) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context)!;
    final controller = _controller;
    final removed = controller.hide(notification.id);
    if (removed == null) return;

    messenger.hideCurrentSnackBar();
    final reason = await messenger
        .showSnackBar(
          SnackBar(
            content: Text(l10n.notificationsDeleted),
            // An action makes a SnackBar persist by default; the delete
            // must commit on its own.
            persist: false,
            duration: const Duration(seconds: 4),
            action: SnackBarAction(
              label: l10n.notificationsUndo,
              onPressed: () {},
            ),
          ),
        )
        .closed;
    if (reason == SnackBarClosedReason.action) {
      controller.restore(removed);
      return;
    }
    try {
      await controller.commitDelete(removed);
    } catch (e, stackTrace) {
      printLog('[NotificationsScreen] delete failed: $e\n$stackTrace');
      messenger.showSnackBar(SnackBar(content: Text(l10n.notifDeleteError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(notificationsControllerProvider);
    final size = MediaQuery.sizeOf(context);
    final desk = context.isExpanded;
    final hasUnread =
        state.unreadCount > 0 ||
        (state.notifications.valueOrNull?.any((n) => !n.isRead) ?? false);

    final top = GlassTopBar(
      // Back on every width: this standalone route sits outside the shell,
      // so desktop has no sidebar to leave by (overrides the design).
      leading: TopBarLeading.back,
      onLeading: _back,
      actions: [
        // Narrow desktop windows (900–1099 px) also carry Back, the search
        // pill, the bell and Add, so the action collapses to an icon there.
        if (desk && size.width < 1100)
          HIconButton(
            icon: Icons.done_all_rounded,
            label: l10n.notifMarkAllRead,
            onPressed: hasUnread ? _markAllRead : null,
          )
        else
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: desk ? 200 : size.width * 0.45,
            ),
            // Full-size (50) rather than the design's small ghost (40): the
            // tap target must stay >= 44.
            child: HButton.ghost(
              label: l10n.notifMarkAllRead,
              tooltip: l10n.notifMarkAllRead,
              onPressed: hasUnread ? _markAllRead : null,
            ),
          ),
        HIconButton(
          icon: Icons.tune_rounded,
          label: l10n.notifPreferencesTitle,
          onPressed: () => context.push(Routes.notificationsPreferences_),
        ),
      ],
    );

    final body = switch (state.notifications) {
      AsyncData(:final value) => _buildBody(context, state, value),
      AsyncError() => [
        notificationColumn(
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 320),
            child: ErrorView(
              message: l10n.notifLoadError,
              onRetry: _controller.load,
            ),
          ),
        ),
      ],
      _ => [
        notificationColumn(const SizedBox(height: 320, child: LoadingView())),
      ],
    };

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: top,
        controller: _scrollController,
        onRefresh: _controller.refresh,
        children: [
          notificationColumn(
            BigTitle(
              title: l10n.notifScreenTitle,
              subtitle: l10n.notifNewCount(state.unreadCount),
            ),
          ),
          ...body,
        ],
      ),
    );
  }

  List<Widget> _buildBody(
    BuildContext context,
    NotificationsState state,
    List<AppNotification> all,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final visible = state.unreadOnly
        ? all.where((n) => !n.isRead).toList()
        : all;

    if (state.hasMore && !state.isLoadingMore) _fillViewport();

    final filters = notificationColumn(
      _FilterBar(
        unreadOnly: state.unreadOnly,
        unreadCount: state.unreadCount,
        onChanged: _controller.setUnreadOnly,
      ),
    );

    if (visible.isEmpty && !state.hasMore) {
      return [
        filters,
        notificationColumn(
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Center(
              child: state.unreadOnly
                  ? EmptyStateView(
                      icon: Icons.mark_email_read_outlined,
                      title: l10n.notificationsUnreadEmptyTitle,
                      subtitle: l10n.notificationsUnreadEmptyBody,
                      actionLabel: l10n.notificationsShowAll,
                      onAction: () => _controller.setUnreadOnly(false),
                    )
                  : EmptyStateView(
                      icon: Icons.notifications_none,
                      title: l10n.notifEmptyTitle,
                      subtitle: l10n.notifEmptyBody,
                    ),
            ),
          ),
        ),
      ];
    }

    final groups = _groupByDay(visible, DateTime.now());
    final showFooter = state.isLoadingMore || state.sectionError != null;
    return [
      filters,
      for (final group in groups) ...[
        notificationColumn(
          SecTitle(
            title: switch (group.section) {
              _DaySection.today => l10n.notificationsSectionToday,
              _DaySection.earlier => l10n.notificationsSectionEarlier,
            },
          ),
        ),
        notificationColumn(
          GlassList(children: [for (final n in group.items) _buildRow(n)]),
        ),
      ],
      if (showFooter)
        notificationColumn(
          _ListFooter(
            failed: state.sectionError != null,
            onRetry: _controller.loadMore,
          ),
        ),
    ];
  }

  Widget _buildRow(AppNotification notification) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    return Dismissible(
      key: ValueKey(notification.id),
      // endToStart follows the reading direction, so RTL swipes the other way.
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsetsDirectional.only(end: 16),
        color: g.danger.bg,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.delete_outline, color: g.danger.fg),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                l10n.delete,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: hText(
                  context,
                  14,
                  weight: FontWeight.w700,
                  color: g.danger.fg,
                ),
              ),
            ),
          ],
        ),
      ),
      onDismissed: (_) => _delete(notification),
      child: NotificationTile(
        notification: notification,
        onTap: () => _open(notification),
        onDelete: () => _delete(notification),
      ),
    );
  }
}

enum _DaySection { today, earlier }

typedef _DayGroup = ({_DaySection section, List<AppNotification> items});

/// Splits the newest-first list into Today and Earlier (everything before
/// today, yesterday included), dropping empty buckets.
List<_DayGroup> _groupByDay(List<AppNotification> items, DateTime now) {
  final today = DateUtils.dateOnly(now);
  final groups = <_DayGroup>[];
  for (final n in items) {
    final section = DateUtils.dateOnly(n.createdAt.toLocal()).isBefore(today)
        ? _DaySection.earlier
        : _DaySection.today;
    if (groups.isEmpty || groups.last.section != section) {
      groups.add((section: section, items: <AppNotification>[]));
    }
    groups.last.items.add(n);
  }
  return groups;
}

class _ListFooter extends StatelessWidget {
  const _ListFooter({required this.failed, required this.onRetry});

  final bool failed;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (!failed) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: LinearProgressIndicator(minHeight: 2),
      );
    }
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        children: [
          Text(
            l10n.notificationsLoadMoreError,
            textAlign: TextAlign.center,
            style: hText(context, 14, color: g.inkSoft),
          ),
          HButton.ghost(label: l10n.commonRetry, onPressed: onRetry),
        ],
      ),
    );
  }
}

/// All / Unread choice chips under the title. Scrolls sideways instead of
/// overflowing when large text makes the chips wider than a phone.
class _FilterBar extends StatelessWidget {
  const _FilterBar({
    required this.unreadOnly,
    required this.unreadCount,
    required this.onChanged,
  });

  final bool unreadOnly;
  final int unreadCount;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            HChip(
              label: l10n.notificationsFilterAll,
              selected: !unreadOnly,
              onTap: () => onChanged(false),
            ),
            const SizedBox(width: 8),
            HChip(
              label: unreadCount > 0
                  ? l10n.notificationsFilterUnreadCount(unreadCount)
                  : l10n.notificationsFilterUnread,
              selected: unreadOnly,
              onTap: () => onChanged(true),
            ),
          ],
        ),
      ),
    );
  }
}
