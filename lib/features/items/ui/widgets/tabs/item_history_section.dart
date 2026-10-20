import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/routing/app_router.dart';
import '../../../../../core/routing/generated/manifest.dart';
import '../../../../../core/widgets/glass/glass.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../data/activity_tab_controller.dart';
import '../../../data/condition_history_tab_controller.dart';
import '../activity_event_tile.dart';
import '../condition_entry_tile.dart';
import 'item_section_states.dart';

/// History section of the item detail page (`hoomi-screens1.jsx:109`): the
/// latest [limit] activity and condition entries merged by date, "See all"
/// opens `/items/:id/activity` (full activity + condition log).
class ItemHistorySection extends ConsumerStatefulWidget {
  const ItemHistorySection({super.key, required this.itemId, this.limit = 5});

  final String itemId;
  final int limit;

  @override
  ConsumerState<ItemHistorySection> createState() => _ItemHistorySectionState();
}

class _ItemHistorySectionState extends ConsumerState<ItemHistorySection> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final activity = activityTabControllerProvider(widget.itemId);
      if (ref.read(activity).status == ActivityTabStatus.initial) {
        ref.read(activity.notifier).load();
      }
      final conditions = conditionHistoryTabControllerProvider(widget.itemId);
      if (ref.read(conditions).status == ConditionHistoryTabStatus.initial) {
        ref.read(conditions.notifier).load();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final activity = ref.watch(activityTabControllerProvider(widget.itemId));
    final conditions = ref.watch(
      conditionHistoryTabControllerProvider(widget.itemId),
    );

    final rows = <(DateTime?, Widget)>[
      // A condition change is logged twice (activity event + condition
      // entry); keep the richer condition entry once those are in.
      for (final e in activity.entries)
        if (conditions.entries.isEmpty || e.eventType != 'condition_change')
          (e.createdAt, ActivityEventTile(entry: e)),
      for (final c in conditions.entries)
        (c.createdAt, ConditionEntryTile(entry: c)),
    ]..sort((a, b) => _newestFirst(a.$1, b.$1));

    final waiting =
        activity.status == ActivityTabStatus.initial ||
        activity.status == ActivityTabStatus.loading ||
        conditions.status == ConditionHistoryTabStatus.initial ||
        conditions.status == ConditionHistoryTabStatus.loading;
    final Widget body;
    if (rows.isEmpty && waiting) {
      body = const ItemSectionLoading();
    } else if (rows.isEmpty &&
        (activity.status == ActivityTabStatus.failure ||
            conditions.status == ConditionHistoryTabStatus.failure)) {
      body = ItemSectionNotice(
        icon: Icons.error_outline_rounded,
        title: l10n.activityLoadError,
        actionLabel: l10n.activityReloadAction,
        onAction: () {
          ref
              .read(activityTabControllerProvider(widget.itemId).notifier)
              .load();
          ref
              .read(
                conditionHistoryTabControllerProvider(widget.itemId).notifier,
              )
              .load();
        },
      );
    } else if (rows.isEmpty) {
      body = ItemSectionNotice(
        icon: Icons.history_rounded,
        title: l10n.activityEmptyTitle,
        subtitle: l10n.activityEmptyBody,
      );
    } else {
      body = GlassList(
        children: [for (final r in rows.take(widget.limit)) r.$2],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecTitle(
          title: l10n.itemDetailHistoryTitle,
          actionLabel: l10n.itemDetailSeeAll,
          onAction: () =>
              context.push(Routes.itemsActivity_(id: widget.itemId)),
        ),
        body,
      ],
    );
  }
}

int _newestFirst(DateTime? a, DateTime? b) {
  if (a == null && b == null) return 0;
  if (a == null) return 1;
  if (b == null) return -1;
  return b.compareTo(a);
}
