import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../items/models/item_models.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/maintenance_controller.dart';
import '../data/maintenance_repository.dart';
import 'widgets/maintenance_actions.dart';

/// Deep-link fallback when the entry is not in the loaded list: there is no
/// single-entry GET, so page through `GET /maintenance?status=both`.
final maintenanceEntryByIdProvider = FutureProvider.autoDispose
    .family<MaintenanceEntrySummary?, String>((ref, id) async {
      const pageSize = 100;
      final repo = ref.watch(maintenanceRepositoryProvider);
      for (var page = 1; ; page++) {
        final result = await repo.fetchMaintenance(
          status: 'both',
          page: page,
          pageSize: pageSize,
        );
        final hit = result.items.where((e) => e.id == id).firstOrNull;
        if (hit != null) return hit;
        if (result.items.isEmpty || page * pageSize >= result.total) {
          return null;
        }
      }
    });

/// Splits a description into steps when it is a multi-line / numbered list
/// ("1. Turn off", "- Drain"…); null when it reads as one paragraph.
List<String>? maintenanceSteps(String description) {
  final lines = [
    for (final line in description.split('\n'))
      if (line.trim().isNotEmpty)
        line.trim().replaceFirst(RegExp(r'^(\d+[.)]|[-*•])\s*'), ''),
  ];
  return lines.length > 1 ? lines : null;
}

/// Task detail (`hoomi-details1.jsx:275-302`): hero, due banner, "Next week"
/// (long-press: full snooze sheet) + "Mark as done", How to do it, Details,
/// overflow Snooze / Edit / Delete. "Done before", "Takes about" and
/// "Reminder" are omitted: no series id, duration or reminder field (D8).
class MaintenanceTaskDetailScreen extends ConsumerWidget {
  const MaintenanceTaskDetailScreen({super.key, required this.entryId});

  final String entryId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final fromList = ref.watch(
      maintenanceControllerProvider.select(
        (s) => s.entries.where((e) => e.id == entryId).firstOrNull,
      ),
    );
    final busy = ref.watch(
      maintenanceControllerProvider.select((s) => s.busyIds.contains(entryId)),
    );
    final MaintenanceEntrySummary? entry;
    if (fromList != null) {
      entry = fromList;
    } else {
      final fetched = ref.watch(maintenanceEntryByIdProvider(entryId));
      if (fetched.isLoading) {
        return _stateScaffold(
          context,
          LoadingView(semanticsLabel: l10n.maintenanceModule),
        );
      }
      if (fetched.hasError) {
        return _stateScaffold(
          context,
          ErrorView(
            message: l10n.maintenanceLoadError,
            retryLabel: l10n.maintenanceReloadAction,
            onRetry: () =>
                ref.invalidate(maintenanceEntryByIdProvider(entryId)),
          ),
        );
      }
      entry = fetched.valueOrNull;
    }
    if (entry == null) {
      return _stateScaffold(
        context,
        EmptyStateView(
          icon: Icons.search_off_outlined,
          title: l10n.maintenanceEntryGoneSnackbar,
        ),
      );
    }
    return _Detail(entry: entry, busy: busy, fromList: fromList != null);
  }

  Widget _stateScaffold(BuildContext context, Widget child) => Scaffold(
    backgroundColor: Colors.transparent,
    body: Column(
      children: [
        shellTopBar(context, actions: const []),
        Expanded(child: child),
      ],
    ),
  );
}

class _Detail extends ConsumerWidget {
  const _Detail({
    required this.entry,
    required this.busy,
    required this.fromList,
  });

  final MaintenanceEntrySummary entry;
  final bool busy;
  final bool fromList;

  void _back(BuildContext context) => Navigator.of(context).maybePop();

  Future<void> _edit(BuildContext context, WidgetRef ref) async {
    final container = ProviderScope.containerOf(context, listen: false);
    await editMaintenanceEntry(context, ref, entry);
    if (!fromList) container.invalidate(maintenanceEntryByIdProvider(entry.id));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFormat = DateFormat.yMMMd(locale);
    final completed = entry.completedDate != null;
    final days = maintenanceDueDays(entry, DateTime.now());
    final group = maintenanceGroupFor(days);
    final itemLine = maintenanceItemLine(l10n, entry);
    final itemName = entry.itemName?.trim() ?? '';
    final description = entry.description?.trim() ?? '';
    final steps = maintenanceSteps(description);

    final banner = completed
        ? HBanner(
            tone: HTone.ok,
            icon: Icons.check_circle_rounded,
            title: l10n.maintenanceCompletedOnDate(
              dateFormat.format(entry.completedDate!),
            ),
          )
        : HBanner(
            tone: maintenanceGroupTone(group),
            icon: days != null && days < 0
                ? Icons.error_rounded
                : Icons.schedule_rounded,
            title: switch (days) {
              null => l10n.maintenanceNoDate,
              < 0 => l10n.maintenanceDaysLate(-days),
              0 => l10n.maintenanceDetailDueToday,
              _ => l10n.maintenanceDetailDueInDays(days),
            },
            // "Last done …" needs the series' history, which entries don't
            // link (D8); show the due date instead.
            subtitle: entry.scheduledDate == null
                ? null
                : l10n.maintenanceDueOn(
                    dateFormat.format(entry.scheduledDate!),
                  ),
          );

    final nextWeek = GestureDetector(
      // Long-press: the full snooze sheet (also in the overflow menu).
      onLongPress: busy
          ? null
          : () => showMaintenanceSnoozeSheet(context, ref, entry),
      child: HButton.glass(
        full: true,
        icon: Icons.snooze_rounded,
        label: l10n.maintenanceNextWeekAction,
        onPressed: busy
            ? null
            : () {
                ref
                    .read(maintenanceControllerProvider.notifier)
                    .snooze(entry, MaintenanceSnooze.oneWeek);
                _back(context);
              },
      ),
    );
    final markDone = HButton(
      full: true,
      icon: Icons.check_rounded,
      label: l10n.maintenanceMarkDoneAction,
      loading: busy,
      onPressed: busy
          ? null
          : () {
              completeMaintenanceEntry(ref, entry);
              _back(context);
            },
    );

    final hero = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HeroBox(
          hue: HoomiModule.maintenance.hue,
          icon: HoomiModule.maintenance.glyph,
          height: 170,
        ),
        HeroTitle(
          title: entry.name,
          subtitle: itemLine.isEmpty ? null : itemLine,
        ),
        banner,
        if (!completed)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: LayoutBuilder(
              builder: (context, c) {
                final scale = MediaQuery.textScalerOf(context).scale(1);
                if (c.maxWidth >= 340 * scale) {
                  return Row(
                    children: [
                      Expanded(child: nextWeek),
                      const SizedBox(width: 10),
                      Expanded(child: markDone),
                    ],
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [nextWeek, const SizedBox(height: 10), markDone],
                );
              },
            ),
          ),
      ],
    );

    final body = <Widget>[
      if (description.isNotEmpty) ...[
        SecTitle(title: l10n.maintenanceHowToTitle),
        steps != null
            ? HSteps(steps: steps)
            : GlassCard(
                child: Text(
                  description,
                  style: hText(context, 15.5, height: 1.45),
                ),
              ),
      ],
      SecTitle(title: l10n.maintenanceDetailsTitle),
      HFacts(
        facts: [
          HFact(
            label: l10n.maintenanceRepeatsLabel,
            icon: Icons.repeat_rounded,
            value: entry.recurringIntervalDays > 0
                ? l10n.itemDetailMaintenanceEveryDays(
                    entry.recurringIntervalDays,
                  )
                : l10n.maintenanceRepeatsNever,
          ),
          HFact(
            label: l10n.maintenanceCostLabel,
            icon: Icons.payments_rounded,
            value: entry.cost > 0
                ? NumberFormat.simpleCurrency(locale: locale).format(entry.cost)
                : null,
          ),
        ],
      ),
      if (itemName.isNotEmpty) ...[
        const SizedBox(height: 10),
        GlassList(
          children: [
            Semantics(
              button: true,
              label: l10n.maintenanceOpenItem(itemName),
              excludeSemantics: true,
              child: HRow(
                leading: Icon(Icons.inventory_2_rounded, color: g.inkSoft),
                title: Text(itemName),
                subtitle: Text(l10n.maintenanceForItemLabel),
                trailing: Icon(Icons.chevron_right_rounded, color: g.inkSoft),
                onTap: () =>
                    context.push(Routes.itemsDetail_(id: entry.itemId)),
              ),
            ),
          ],
        ),
      ],
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        bottomBar: false,
        top: shellTopBar(
          context,
          actions: [
            PopupMenuButton<MaintenanceEntryAction>(
              tooltip: l10n.itemDetailMoreActions,
              enabled: !busy,
              icon: Icon(Icons.more_horiz_rounded, color: g.ink),
              itemBuilder: (context) => maintenanceMenuItems(context, entry),
              onSelected: (action) => action == MaintenanceEntryAction.edit
                  ? _edit(context, ref)
                  : runMaintenanceAction(
                      context,
                      ref,
                      entry,
                      action,
                      beforeDelete: () => _back(context),
                    ),
            ),
          ],
        ),
        children: [
          DetailLayout(
            hero: hero,
            body: [
              for (final section in body)
                Semantics(container: true, child: section),
            ],
          ),
        ],
      ),
    );
  }
}
