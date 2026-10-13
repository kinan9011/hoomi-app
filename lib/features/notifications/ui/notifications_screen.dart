import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/logging/logs.dart';
import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/notifications_controller.dart';
import '../data/notification_route.dart';
import '../models/notification_models.dart';
import 'widgets/notification_tile.dart';

/// Notification inbox: day sections, All/Unread filter, swipe-to-delete with
/// undo, infinite scroll and pull-to-refresh. Standalone route
/// (`/notifications`, opened from the bell), so it draws its own AppBar.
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
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context)!;
    try {
      await _controller.markAllRead();
    } catch (e, stackTrace) {
      printLog('[NotificationsScreen] markAllRead failed: $e\n$stackTrace');
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.notifMarkAllReadError)),
      );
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
    final hasUnread =
        state.unreadCount > 0 ||
        (state.notifications.valueOrNull?.any((n) => !n.isRead) ?? false);

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: _back),
        title: Text(
          l10n.notifScreenTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.done_all),
            tooltip: l10n.notifMarkAllRead,
            onPressed: hasUnread ? _markAllRead : null,
          ),
          IconButton(
            icon: const Icon(Icons.tune),
            tooltip: l10n.notifPreferencesTitle,
            onPressed: () => context.push(Routes.notificationsPreferences_),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(_FilterBar.heightFor(context)),
          child: _FilterBar(
            unreadOnly: state.unreadOnly,
            unreadCount: state.unreadCount,
            onChanged: _controller.setUnreadOnly,
          ),
        ),
      ),
      body: SafeArea(
        top: false,
        child: RefreshIndicator(
          onRefresh: _controller.refresh,
          child: switch (state.notifications) {
            AsyncData(:final value) => _buildList(context, state, value),
            AsyncError() => _ScrollableFill(
              child: ErrorView(
                message: l10n.notifLoadError,
                onRetry: _controller.load,
              ),
            ),
            _ => const LoadingView(),
          },
        ),
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    NotificationsState state,
    List<AppNotification> all,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final visible = state.unreadOnly
        ? all.where((n) => !n.isRead).toList()
        : all;

    if (state.hasMore && !state.isLoadingMore) _fillViewport();

    if (visible.isEmpty && !state.hasMore) {
      return _ScrollableFill(
        child: state.unreadOnly
            ? EmptyStateView(
                icon: Icons.mark_email_read_outlined,
                title: l10n.notificationsUnreadEmptyTitle,
                subtitle: l10n.notificationsUnreadEmptyBody,
                action: TextButton(
                  onPressed: () => _controller.setUnreadOnly(false),
                  child: Text(l10n.notificationsShowAll),
                ),
              )
            : EmptyStateView(
                icon: Icons.notifications_none,
                title: l10n.notifEmptyTitle,
                subtitle: l10n.notifEmptyBody,
              ),
      );
    }

    final rows = _withDayHeaders(visible, DateTime.now());
    final showFooter = state.isLoadingMore || state.sectionError != null;

    return LayoutBuilder(
      builder: (context, constraints) {
        final gutter = math.max(
          0.0,
          (constraints.maxWidth - NotificationsScreen.maxContentWidth) / 2,
        );
        return ListView.builder(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            gutter,
            HoomiSpacing.xs,
            gutter,
            HoomiSpacing.lg,
          ),
          itemCount: rows.length + (showFooter ? 1 : 0),
          itemBuilder: (context, i) {
            if (i == rows.length) {
              return _ListFooter(
                failed: state.sectionError != null,
                onRetry: _controller.loadMore,
              );
            }
            return switch (rows[i]) {
              final _DaySection section => _DayHeader(
                label: switch (section) {
                  _DaySection.today => l10n.notificationsSectionToday,
                  _DaySection.yesterday => l10n.notificationsSectionYesterday,
                  _DaySection.earlier => l10n.notificationsSectionEarlier,
                },
              ),
              final AppNotification n => _buildRow(context, n),
              _ => const SizedBox.shrink(),
            };
          },
        );
      },
    );
  }

  Widget _buildRow(BuildContext context, AppNotification notification) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final route = notificationRoute(notification);
    return Dismissible(
      key: ValueKey(notification.id),
      // endToStart follows the reading direction, so RTL swipes the other way.
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        margin: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.xs,
        ),
        padding: const EdgeInsetsDirectional.only(end: HoomiSpacing.lg),
        decoration: BoxDecoration(
          color: colorScheme.error,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.delete_outline, color: colorScheme.onError),
            const SizedBox(width: HoomiSpacing.sm),
            Flexible(
              child: Text(
                l10n.delete,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: colorScheme.onError,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
      onDismissed: (_) => _delete(notification),
      child: NotificationTile(
        notification: notification,
        onTap: () {
          _controller.markRead(notification.id);
          if (route != null) context.push(route);
        },
        onDelete: () => _delete(notification),
      ),
    );
  }
}

enum _DaySection { today, yesterday, earlier }

/// Interleaves a section header before the first row of each day bucket.
/// The list is newest-first, so buckets arrive in order.
List<Object> _withDayHeaders(List<AppNotification> items, DateTime now) {
  final today = DateUtils.dateOnly(now);
  final yesterday = today.subtract(const Duration(days: 1));
  _DaySection sectionOf(AppNotification n) {
    final day = DateUtils.dateOnly(n.createdAt.toLocal());
    if (!day.isBefore(today)) return _DaySection.today;
    if (!day.isBefore(yesterday)) return _DaySection.yesterday;
    return _DaySection.earlier;
  }

  final rows = <Object>[];
  _DaySection? current;
  for (final n in items) {
    final section = sectionOf(n);
    if (section != current) {
      rows.add(section);
      current = section;
    }
    rows.add(n);
  }
  return rows;
}

class _DayHeader extends StatelessWidget {
  const _DayHeader({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    return Semantics(
      header: true,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md + 4,
          HoomiSpacing.md,
          HoomiSpacing.md,
          HoomiSpacing.xs,
        ),
        child: Text(
          label,
          style: theme.textTheme.labelLarge?.copyWith(color: colors.inkSoft),
        ),
      ),
    );
  }
}

class _ListFooter extends StatelessWidget {
  const _ListFooter({required this.failed, required this.onRetry});

  final bool failed;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (!failed) {
      return const Padding(
        padding: EdgeInsets.all(HoomiSpacing.md),
        child: LinearProgressIndicator(minHeight: 2),
      );
    }
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: HoomiSpacing.sm,
        children: [
          Text(l10n.notificationsLoadMoreError, textAlign: TextAlign.center),
          TextButton(onPressed: onRetry, child: Text(l10n.commonRetry)),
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

  /// Chips grow with the text scale, so the AppBar row must too.
  static double heightFor(BuildContext context) =>
      math.max(56, 40 * MediaQuery.textScalerOf(context).scale(1) + 16);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
        child: Row(
          children: [
            ChoiceChip(
              label: Text(l10n.notificationsFilterAll),
              selected: !unreadOnly,
              onSelected: (_) => onChanged(false),
            ),
            const SizedBox(width: HoomiSpacing.sm),
            ChoiceChip(
              label: Text(
                unreadCount > 0
                    ? l10n.notificationsFilterUnreadCount(unreadCount)
                    : l10n.notificationsFilterUnread,
              ),
              selected: unreadOnly,
              onSelected: (_) => onChanged(true),
            ),
          ],
        ),
      ),
    );
  }
}

/// Lets a non-list state (empty, error) take part in pull-to-refresh.
class _ScrollableFill extends StatelessWidget {
  const _ScrollableFill({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(child: child),
        ),
      ),
    );
  }
}
