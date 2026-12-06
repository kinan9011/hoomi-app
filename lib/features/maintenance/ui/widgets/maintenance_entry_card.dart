import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../items/models/item_models.dart';
import 'maintenance_actions.dart';

/// One maintenance task row (`hoomi-screens3.jsx:21-23`): hue-45 thumb, task
/// name, due pill + "{item} · Every N days", trailing tonal "Done". Tap opens
/// the task detail; long-press (or the screen-reader action) opens Snooze /
/// Edit / Delete. Completed entries show a "Completed {date}" pill instead.
///
/// When the row is too narrow for the trailing button (small phones, large
/// text) "Done" moves under the subtitle so the title keeps its width.
class MaintenanceEntryCard extends ConsumerWidget {
  const MaintenanceEntryCard({
    super.key,
    required this.entry,
    this.busy = false,
  });

  final MaintenanceEntrySummary entry;

  /// A mutation for this entry is in flight.
  final bool busy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final completed = entry.completedDate != null;
    final days = maintenanceDueDays(entry, DateTime.now());
    final group = maintenanceGroupFor(days);
    final itemLine = maintenanceItemLine(l10n, entry);
    final cost = entry.cost > 0
        ? NumberFormat.simpleCurrency(
            locale: Localizations.localeOf(context).toLanguageTag(),
          ).format(entry.cost)
        : null;
    final description = entry.description?.trim() ?? '';

    final pill = completed
        ? HPill(
            tone: HTone.ok,
            icon: Icons.check_circle_rounded,
            label: l10n.maintenanceCompletedOnDate(
              DateFormat.yMMMd(
                Localizations.localeOf(context).toLanguageTag(),
              ).format(entry.completedDate!),
            ),
          )
        : HPill(
            tone: maintenanceGroupTone(group),
            icon: maintenanceGroupIcon(group),
            label: maintenanceDueLabel(l10n, days),
          );

    // Small tonal "Done", padded to the 44 px tap target.
    final done = completed
        ? null
        : ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: HButton.tonal(
              small: true,
              icon: Icons.check_rounded,
              label: l10n.maintenanceDoneAction,
              loading: busy,
              onPressed: busy
                  ? null
                  : () => completeMaintenanceEntry(ref, entry),
            ),
          );

    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = MediaQuery.textScalerOf(context).scale(1);
        final trailingDone =
            done != null && constraints.maxWidth >= 300 * scale;
        return Semantics(
          customSemanticsActions: busy
              ? null
              : {
                  CustomSemanticsAction(
                    label: l10n.itemDetailMoreActions,
                  ): () =>
                      _showMenu(context, ref, null),
                },
          child: GestureDetector(
            onLongPressStart: busy
                ? null
                : (d) => _showMenu(context, ref, d.globalPosition),
            child: HRow(
              onTap: () =>
                  context.push(Routes.maintenanceDetail_(id: entry.id)),
              leading: HThumb(
                icon: HoomiModule.maintenance.glyph,
                hue: HoomiModule.maintenance.hue,
                size: 46,
              ),
              title: Text(entry.name),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        pill,
                        if (itemLine.isNotEmpty) Text(itemLine),
                        if (cost != null) Text(cost),
                      ],
                    ),
                    if (description.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          description,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: g.inkMuted),
                        ),
                      ),
                    if (done != null && !trailingDone)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: done,
                      ),
                  ],
                ),
              ),
              trailing: trailingDone ? done : null,
            ),
          ),
        );
      },
    );
  }

  Future<void> _showMenu(
    BuildContext context,
    WidgetRef ref,
    Offset? at,
  ) async {
    final box = context.findRenderObject() as RenderBox?;
    final overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox?;
    if (box == null || overlay == null) return;
    final anchor = at ?? box.localToGlobal(box.size.center(Offset.zero));
    final action = await showMenu<MaintenanceEntryAction>(
      context: context,
      position: RelativeRect.fromRect(
        anchor & const Size(1, 1),
        Offset.zero & overlay.size,
      ),
      items: maintenanceMenuItems(context, entry),
    );
    if (action == null || !context.mounted) return;
    await runMaintenanceAction(context, ref, entry, action);
  }
}
