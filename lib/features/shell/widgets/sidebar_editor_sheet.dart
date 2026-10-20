import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../data/module_nav_tree.dart';
import '../data/shell_layout_controller.dart';
import '../models/shell_layout.dart';

/// Opens the drawer/sidebar editor (D3): drag to reorder every app below the
/// fixed Items and Rooms rows, pin favourites, hide or show apps, reset.
/// No design screen; built from `SheetFrame`, `Glass` and `IconBtn`
/// (`hoomi-core.jsx`).
Future<void> showSidebarEditor(BuildContext context) => showGlassSheet<void>(
  context,
  title: AppLocalizations.of(context)!.shellEditMenu,
  tall: true,
  builder: (_) => const _SidebarEditor(),
);

/// Apps the editor lists: every openable module with a group except the
/// fixed rows, hidden ones included, in the order [sidebarSections] uses
/// (`sidebarOrder`, then the rest in [HoomiModule] order).
List<String> sidebarEditorIds(ShellLayout l, Set<String> usable) {
  const fixed = {'inventory', 'locations'};
  final order = {...l.sidebarOrder, for (final m in HoomiModule.values) m.id};
  return [
    for (final id in order)
      if (usable.contains(id) &&
          !fixed.contains(id) &&
          HoomiModule.fromId(id)?.group != null)
        id,
  ];
}

class _SidebarEditor extends ConsumerWidget {
  const _SidebarEditor();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final layout = ref.watch(shellLayoutControllerProvider);
    final ids = sidebarEditorIds(layout, ref.watch(shellModulesProvider));
    final c = ref.read(shellLayoutControllerProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 14),
          child: Text(
            l10n.shellEditorHint,
            style: hText(context, 14, color: g.inkSoft, height: 1.35),
          ),
        ),
        GlassCard(
          padding: const EdgeInsetsDirectional.fromSTEB(4, 2, 8, 2),
          child: ReorderableListView(
            // The sheet already scrolls; this list must not.
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            buildDefaultDragHandles: false,
            proxyDecorator: (child, _, _) =>
                Material(type: MaterialType.transparency, child: child),
            onReorder: (from, to) {
              final next = [...ids];
              final id = next.removeAt(from);
              next.insert(to > from ? to - 1 : to, id);
              // Modules off in this collection keep their stored places.
              final shown = next.iterator;
              final visible = ids.toSet();
              c.reorderSidebar([
                for (final id in {
                  ...layout.sidebarOrder,
                  for (final m in HoomiModule.values) m.id,
                })
                  if (!visible.contains(id))
                    id
                  else if (shown.moveNext())
                    shown.current,
              ]);
            },
            children: [
              for (var i = 0; i < ids.length; i++)
                _EditorRow(
                  key: ValueKey(ids[i]),
                  index: i,
                  module: HoomiModule.fromId(ids[i])!,
                  pinned: layout.sidebarPins.contains(ids[i]),
                  hidden: layout.sidebarHidden.contains(ids[i]),
                  onPin: () => c.togglePin(ids[i]),
                  onHide: () => c.setHidden(
                    ids[i],
                    !layout.sidebarHidden.contains(ids[i]),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: HButton.ghost(
            icon: Icons.restart_alt_rounded,
            label: l10n.shellReset,
            onPressed: c.resetSidebar,
          ),
        ),
      ],
    );
  }
}

class _EditorRow extends StatelessWidget {
  const _EditorRow({
    super.key,
    required this.index,
    required this.module,
    required this.pinned,
    required this.hidden,
    required this.onPin,
    required this.onHide,
  });

  final int index;
  final HoomiModule module;
  final bool pinned;
  final bool hidden;
  final VoidCallback onPin;
  final VoidCallback onHide;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final name = module.shortLabel(l10n);
    return DecoratedBox(
      decoration: BoxDecoration(
        border: index == 0 ? null : Border(top: BorderSide(color: g.hair)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            ReorderableDragStartListener(
              index: index,
              child: SizedBox(
                width: 44,
                height: 44,
                child: Icon(Icons.drag_indicator_rounded, color: g.inkMuted),
              ),
            ),
            Expanded(
              child: Opacity(
                opacity: hidden ? 0.45 : 1,
                child: Row(
                  children: [
                    ModIcon.module(module, size: 36),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: hText(context, 16, weight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            HIconButton(
              icon: pinned ? Icons.push_pin_rounded : Icons.push_pin_outlined,
              label: pinned ? l10n.shellUnpinApp(name) : l10n.shellPinApp(name),
              onPressed: onPin,
            ),
            const SizedBox(width: 6),
            HIconButton(
              icon: hidden
                  ? Icons.visibility_off_rounded
                  : Icons.visibility_rounded,
              label: hidden ? l10n.shellShowApp(name) : l10n.shellHideApp(name),
              onPressed: onHide,
            ),
          ],
        ),
      ),
    );
  }
}
