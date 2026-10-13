import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/providers.dart';
import '../../data/dashboard_layout_controller.dart';

/// Bottom sheet letting the user reorder and hide/show dashboard sections.
/// Only sections whose module is currently enabled are listed — a disabled
/// module's section is already absent regardless of its hidden flag.
///
/// Changes apply (and persist) immediately; "Done" just closes the sheet.
class CustomizeDashboardSheet extends ConsumerWidget {
  const CustomizeDashboardSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      useSafeArea: true,
      builder: (_) => const CustomizeDashboardSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final layout = ref.watch(dashboardLayoutControllerProvider);
    final layoutController = ref.read(
      dashboardLayoutControllerProvider.notifier,
    );
    final enabledModules = ref.watch(enabledModulesProvider);

    final available = layout.order
        .where((id) => id.isEnabledFor(enabledModules))
        .toList(growable: false);

    void onReorder(int oldIndex, int newIndex) {
      final reordered = [...available];
      if (newIndex > oldIndex) newIndex -= 1;
      final moved = reordered.removeAt(oldIndex);
      reordered.insert(newIndex, moved);
      // Sections whose module is currently disabled aren't shown here —
      // keep them, in their old relative order, after the ones the user
      // just reordered.
      final untouched = layout.order.where((id) => !available.contains(id));
      layoutController.setOrder([...reordered, ...untouched]);
    }

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.3,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                HoomiSpacing.md,
                0,
                HoomiSpacing.sm,
                HoomiSpacing.xs,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Semantics(
                      header: true,
                      child: Text(
                        l10n.dashboardCustomizeTitle,
                        style: theme.textTheme.titleLarge,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  // Flexible so a long translation ellipsizes instead of
                  // squeezing the title to a sliver.
                  Flexible(
                    child: TextButton(
                      onPressed: layoutController.reset,
                      child: Text(
                        l10n.dashboardCustomizeReset,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                HoomiSpacing.md,
                0,
                HoomiSpacing.md,
                HoomiSpacing.sm,
              ),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  l10n.dashboardCustomizeHint,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.inkSoft,
                  ),
                ),
              ),
            ),
            Expanded(
              child: ReorderableListView.builder(
                scrollController: scrollController,
                // Explicit handles: the default desktop handle overlays the
                // trailing switch, and the mobile long-press is invisible.
                buildDefaultDragHandles: false,
                itemCount: available.length,
                onReorder: onReorder,
                itemBuilder: (context, index) {
                  final id = available[index];
                  final visible = !layout.hidden.contains(id);
                  final label = id.label(l10n);
                  return _SectionTile(
                    key: ValueKey(id),
                    index: index,
                    icon: id.icon,
                    label: label,
                    dragHint: l10n.dashboardCustomizeDragHandle(label),
                    visible: visible,
                    onChanged: (value) =>
                        layoutController.setHidden(id, hidden: !value),
                  );
                },
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(l10n.dashboardCustomizeDone),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SectionTile extends StatelessWidget {
  const _SectionTile({
    super.key,
    required this.index,
    required this.icon,
    required this.label,
    required this.dragHint,
    required this.visible,
    required this.onChanged,
  });

  final int index;
  final IconData icon;
  final String label;
  final String dragHint;
  final bool visible;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Material(
      type: MaterialType.transparency,
      child: Row(
        children: [
          ReorderableDragStartListener(
            index: index,
            child: Tooltip(
              message: dragHint,
              child: SizedBox(
                width: 48,
                height: 48,
                child: Icon(Icons.drag_indicator, color: colors.inkMuted),
              ),
            ),
          ),
          Expanded(
            child: MergeSemantics(
              child: ListTile(
                contentPadding: const EdgeInsetsDirectional.only(
                  end: HoomiSpacing.md,
                ),
                leading: Icon(icon, color: visible ? null : colors.inkMuted),
                title: Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: visible ? null : TextStyle(color: colors.inkMuted),
                ),
                trailing: Switch(value: visible, onChanged: onChanged),
                onTap: () => onChanged(!visible),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
