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

/// Entries the editor lists: every openable module with a group except the
/// fixed rows, plus the sub-pages promoted to the main menu (route paths),
/// hidden ones included, in the order [sidebarSections] uses.
List<String> sidebarEditorIds(
  ShellLayout l,
  Set<String> usable, {
  List<ModuleNavNode> tree = const [],
}) => sidebarCandidates(l, usable, tree: tree);

class _SidebarEditor extends ConsumerWidget {
  const _SidebarEditor();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final layout = ref.watch(shellLayoutControllerProvider);
    final tree = ref.watch(moduleNavTreeProvider);
    final nodes = {for (final n in tree) n.module.id: n};
    final parentOf = {
      for (final n in tree)
        for (final c in n.children) c.route: (n, c),
    };
    final ids = sidebarEditorIds(
      layout,
      ref.watch(shellModulesProvider),
      tree: tree,
    );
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
            // ignore: deprecated_member_use, onReorderItem migration pending (newIndex semantics differ)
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
                  ...ids,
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
                if (parentOf[ids[i]] case (final parent, final child))
                  _EditorRow(
                    key: ValueKey(ids[i]),
                    index: i,
                    leading: Icon(child.icon, size: 22),
                    name: child.label(l10n),
                    subtitle: l10n.shellInModule(
                      parent.module.shortLabel(l10n),
                    ),
                    pinned: layout.sidebarPins.contains(ids[i]),
                    hidden: layout.sidebarHidden.contains(ids[i]),
                    onPin: () => c.togglePin(ids[i]),
                    onHide: () => c.setHidden(
                      ids[i],
                      !layout.sidebarHidden.contains(ids[i]),
                    ),
                    moveTooltip: l10n.shellMoveUnder(
                      child.label(l10n),
                      parent.module.shortLabel(l10n),
                    ),
                    moveIcon: Icons.subdirectory_arrow_right_rounded,
                    onMove: () => c.setChildPromoted(ids[i], false),
                  )
                else
                  _EditorRow(
                    key: ValueKey(ids[i]),
                    index: i,
                    leading: ModIcon.module(
                      HoomiModule.fromId(ids[i])!,
                      size: 36,
                    ),
                    name: HoomiModule.fromId(ids[i])!.shortLabel(l10n),
                    pinned: layout.sidebarPins.contains(ids[i]),
                    hidden: layout.sidebarHidden.contains(ids[i]),
                    onPin: () => c.togglePin(ids[i]),
                    onHide: () => c.setHidden(
                      ids[i],
                      !layout.sidebarHidden.contains(ids[i]),
                    ),
                    subpages: [
                      for (final ch in nodes[ids[i]]?.children ?? const [])
                        if (!layout.sidebarPromoted.contains(ch.route))
                          _SubpageRow(
                            child: ch,
                            hidden: layout.sidebarChildHidden.contains(
                              ch.route,
                            ),
                            onHide: () => c.setChildHidden(
                              ch.route,
                              !layout.sidebarChildHidden.contains(ch.route),
                            ),
                            onPromote: () => c.setChildPromoted(ch.route, true),
                          ),
                    ],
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

class _EditorRow extends StatefulWidget {
  const _EditorRow({
    super.key,
    required this.index,
    required this.leading,
    required this.name,
    required this.pinned,
    required this.hidden,
    required this.onPin,
    required this.onHide,
    this.subtitle,
    this.subpages = const [],
    this.moveTooltip,
    this.moveIcon,
    this.onMove,
  });

  final int index;
  final Widget leading;
  final String name;
  final String? subtitle;
  final bool pinned;
  final bool hidden;
  final VoidCallback onPin;
  final VoidCallback onHide;

  /// Sub-page rows shown under an expanded module.
  final List<Widget> subpages;

  /// "Move back under the parent" button of a promoted sub-page.
  final String? moveTooltip;
  final IconData? moveIcon;
  final VoidCallback? onMove;

  @override
  State<_EditorRow> createState() => _EditorRowState();
}

class _EditorRowState extends State<_EditorRow> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final name = widget.name;
    final hidden = widget.hidden;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: widget.index == 0
            ? null
            : Border(top: BorderSide(color: g.hair)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                ReorderableDragStartListener(
                  index: widget.index,
                  child: SizedBox(
                    width: 44,
                    height: 44,
                    child: Icon(
                      Icons.drag_indicator_rounded,
                      color: g.inkMuted,
                    ),
                  ),
                ),
                Expanded(
                  child: Opacity(
                    opacity: hidden ? 0.45 : 1,
                    child: Row(
                      children: [
                        SizedBox(
                          width: 36,
                          height: 36,
                          child: Center(child: widget.leading),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: hText(
                                  context,
                                  16,
                                  weight: FontWeight.w700,
                                ),
                              ),
                              if (widget.subtitle case final sub?)
                                Text(
                                  sub,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: hText(
                                    context,
                                    12.5,
                                    color: g.inkMuted,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                if (widget.subpages.isNotEmpty) ...[
                  HIconButton(
                    icon: _open
                        ? Icons.expand_less_rounded
                        : Icons.expand_more_rounded,
                    label: _open
                        ? l10n.shellHideSubpages(name)
                        : l10n.shellShowSubpages(name),
                    onPressed: () => setState(() => _open = !_open),
                  ),
                  const SizedBox(width: 6),
                ],
                if (widget.onMove != null) ...[
                  HIconButton(
                    icon: widget.moveIcon!,
                    label: widget.moveTooltip!,
                    onPressed: widget.onMove!,
                  ),
                  const SizedBox(width: 6),
                ],
                HIconButton(
                  icon: widget.pinned
                      ? Icons.push_pin_rounded
                      : Icons.push_pin_outlined,
                  label: widget.pinned
                      ? l10n.shellUnpinApp(name)
                      : l10n.shellPinApp(name),
                  onPressed: widget.onPin,
                ),
                const SizedBox(width: 6),
                HIconButton(
                  icon: hidden
                      ? Icons.visibility_off_rounded
                      : Icons.visibility_rounded,
                  label: hidden
                      ? l10n.shellShowApp(name)
                      : l10n.shellHideApp(name),
                  onPressed: widget.onHide,
                ),
              ],
            ),
            if (_open && widget.subpages.isNotEmpty)
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 44, top: 4),
                child: Column(children: widget.subpages),
              ),
          ],
        ),
      ),
    );
  }
}

/// A module sub-page inside an expanded editor row: show/hide under its
/// parent, or move it to the main menu.
class _SubpageRow extends StatelessWidget {
  const _SubpageRow({
    required this.child,
    required this.hidden,
    required this.onHide,
    required this.onPromote,
  });

  final ModuleNavChild child;
  final bool hidden;
  final VoidCallback onHide;
  final VoidCallback onPromote;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final name = child.label(l10n);
    return Row(
      children: [
        Expanded(
          child: Opacity(
            opacity: hidden ? 0.45 : 1,
            child: Row(
              children: [
                Icon(child.icon, size: 20, color: g.inkSoft),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: hText(context, 14.5, weight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
        ),
        HIconButton(
          icon: Icons.north_west_rounded,
          label: l10n.shellMoveToMain(name),
          onPressed: onPromote,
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
    );
  }
}
