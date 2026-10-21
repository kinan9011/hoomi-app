import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../shell/data/module_nav_tree.dart';
import '../../../shell/data/shell_layout_controller.dart';
import '../../../shell/models/shell_layout.dart';
import '../../../shell/widgets/all_apps_sheet.dart';

/// Bottom-bar shortcut rows (`hoomi-screens2.jsx:296-305`): app icon, name,
/// move earlier, remove; "Add a shortcut" opens All apps in pin mode while
/// the bar has room. Lists only shortcuts the user can open here; writes go
/// through [ShellLayoutController].
class BarShortcutsEditor extends ConsumerWidget {
  const BarShortcutsEditor({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final layout = ref.watch(shellLayoutControllerProvider);
    final usable = ref.watch(shellModulesProvider);
    final controller = ref.read(shellLayoutControllerProvider.notifier);
    final slots = [
      for (final id in visibleBarSlots(layout, usable)) ?HoomiModule.fromId(id),
    ];

    void moveEarlier(int i) => controller.moveBarSlot(
      layout.barSlots.indexOf(slots[i].id),
      layout.barSlots.indexOf(slots[i - 1].id),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < slots.length; i++) ...[
          if (i > 0) const SizedBox(height: 8),
          _ShortcutRow(
            module: slots[i],
            onMoveEarlier: i == 0 ? null : () => moveEarlier(i),
            onRemove: () =>
                controller.toggleBarSlot(slots[i].id, usable: usable),
          ),
        ],
        if (slots.length < kMaxBarSlots) ...[
          if (slots.isNotEmpty) const SizedBox(height: 8),
          HButton.ghost(
            icon: Icons.add_rounded,
            label: l10n.appearanceAddShortcut,
            onPressed: () => showAllApps(context, pinMode: true),
          ),
        ],
      ],
    );
  }
}

class _ShortcutRow extends StatelessWidget {
  const _ShortcutRow({
    required this.module,
    required this.onMoveEarlier,
    required this.onRemove,
  });

  final HoomiModule module;
  final VoidCallback? onMoveEarlier;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final name = module.shortLabel(l10n);
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(8, 6, 6, 6),
      decoration: BoxDecoration(
        color: g.field,
        borderRadius: BorderRadius.circular(math.min(g.radius, 20)),
        border: Border.all(color: g.hair),
      ),
      child: Row(
        children: [
          ModIcon.module(module, size: 34),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: hText(context, 15, weight: FontWeight.w700),
            ),
          ),
          const SizedBox(width: 4),
          HIconButton(
            icon: Icons.arrow_upward_rounded,
            label: l10n.appearanceShortcutMoveEarlier(name),
            onPressed: onMoveEarlier,
          ),
          const SizedBox(width: 4),
          HIconButton(
            icon: Icons.close_rounded,
            label: l10n.appearanceShortcutRemove(name),
            onPressed: onRemove,
          ),
        ],
      ),
    );
  }
}
