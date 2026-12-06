// Shape sheet for one Home block (`HomeBlockSheet`, `hoomi-home.jsx:137`):
// app icon / small / wide, move earlier / later (the non-drag way to
// reorder) and remove.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/data/module_nav_tree.dart';
import '../../shell/data/shell_layout_controller.dart';
import '../../shell/models/shell_layout.dart';
import 'home_grid.dart';
import 'home_widget_registry.dart';

/// Opens the shape sheet for the Home block [blockId].
Future<void> showHomeBlockSheet(BuildContext context, String blockId) {
  final l10n = AppLocalizations.of(context)!;
  final spec = homeWidgetRegistry(l10n)[blockId];
  return showGlassSheet<void>(
    context,
    title: spec?.title(l10n) ?? blockId,
    builder: (_) => _HomeBlockSheet(blockId: blockId, spec: spec),
  );
}

/// The block's shape: null = icon.
typedef _Shape = HomeBlockSize?;

class _HomeBlockSheet extends ConsumerWidget {
  const _HomeBlockSheet({required this.blockId, required this.spec});

  final String blockId;
  final HomeWidgetSpec? spec;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final layout = ref.watch(shellLayoutControllerProvider);
    final c = ref.read(shellLayoutControllerProvider.notifier);
    final block = layout.home.firstWhere(
      (b) => b.id == blockId,
      orElse: () => HomeBlock.icon(blockId),
    );
    final _Shape current = block.kind == HomeBlockKind.icon
        ? null
        : block.size ?? HomeBlockSize.small;
    final sizes = spec?.sizes ?? const <HomeBlockSize>{};
    final options = <(_Shape, String, String, Widget)>[
      if (spec?.allowIcon ?? true)
        (
          null,
          l10n.homeBlockAppIcon,
          l10n.homeBlockAppIconDesc,
          const _MiniGrid(accent: (1, 1), others: 7),
        ),
      if (sizes.contains(HomeBlockSize.small))
        (
          HomeBlockSize.small,
          l10n.homeBlockSmall,
          l10n.homeBlockSmallDesc,
          const _MiniGrid(accent: (2, 2), others: 4),
        ),
      if (sizes.contains(HomeBlockSize.wide))
        (
          HomeBlockSize.wide,
          l10n.homeBlockWide,
          l10n.homeBlockWideDesc,
          const _MiniGrid(accent: (4, 2), others: 0),
        ),
    ];

    void pick(_Shape shape) {
      if (shape == null) {
        c.setHomeBlockShape(blockId, HomeBlockKind.icon);
      } else {
        c.setHomeBlockShape(blockId, HomeBlockKind.widget, shape);
      }
      Navigator.of(context).pop();
    }

    // Exact size, the non-drag way to resize (same limits as the handles).
    final columns = homeGridColumns(context.breakpoint);
    final minCols = homeMinCols(hasSmall: sizes.contains(HomeBlockSize.small));
    final span = homeBlockSpanOf(block, columns, specRows: spec?.rows ?? 2);
    void resize(int cols, int rows) =>
        c.resizeHomeBlock(blockId, cols, rows, homeSizeFor(sizes, cols));

    // Moves act on the order the user sees (hidden blocks keep their place
    // at the end, as with drag).
    final visible = [
      for (final b in visibleHome(
        layout,
        ref.watch(shellModulesProvider),
        kHomeRegisteredWidgetIds,
      ))
        b.id,
    ];
    final at = visible.indexOf(blockId);
    void move(int by) {
      final next = [...visible]
        ..removeAt(at)
        ..insert(at + by, blockId);
      c.reorderHome(next);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(bottom: 14),
          child: Text(
            l10n.homeBlockSheetPrompt,
            style: hText(context, 14.5, color: g.inkSoft),
          ),
        ),
        OptionCardGrid(
          children: [
            for (final o in options)
              OptionCard(
                selected: current == o.$1,
                title: o.$2,
                subtitle: o.$3,
                preview: o.$4,
                onTap: () => pick(o.$1),
              ),
          ],
        ),
        if (spec != null && block.kind == HomeBlockKind.widget) ...[
          const SizedBox(height: 12),
          _SpanStepper(
            label: l10n.homeBlockWidth,
            value: span.cols,
            min: minCols,
            max: columns,
            onChanged: (v) => resize(v, span.rows),
          ),
          _SpanStepper(
            label: l10n.homeBlockHeight,
            value: span.rows,
            min: kHomeMinRows,
            max: kHomeMaxRows,
            onChanged: (v) => resize(span.cols, v),
          ),
        ],
        if (at >= 0) ...[
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: HButton.ghost(
                  full: true,
                  icon: Icons.arrow_back_rounded,
                  label: l10n.homeMoveEarlier,
                  onPressed: at > 0 ? () => move(-1) : null,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: HButton.ghost(
                  full: true,
                  icon: Icons.arrow_forward_rounded,
                  label: l10n.homeMoveLater,
                  onPressed: at < visible.length - 1 ? () => move(1) : null,
                ),
              ),
            ],
          ),
        ],
        const SizedBox(height: 16),
        HButton.danger(
          full: true,
          icon: Icons.remove_circle_rounded,
          label: l10n.homeRemoveFromHome,
          onPressed: () {
            final name = spec?.title(l10n) ?? blockId;
            c.removeHomeBlock(blockId);
            final nav = Navigator.of(context)..pop();
            showHToast(nav.context, l10n.homeRemovedToast(name));
          },
        ),
      ],
    );
  }
}

/// One "Width" / "Height" row: label and a − / + stepper, in grid cells.
class _SpanStepper extends StatelessWidget {
  const _SpanStepper({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  final String label;
  final int value, min, max;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: hText(context, 15, color: g.ink)),
          ),
          // HStepper fills its width, so it needs a bounded one.
          SizedBox(
            width: 160,
            child: HStepper(
              value: value,
              min: min,
              semanticLabel: label,
              onChanged: (v) => onChanged(v.toInt().clamp(min, max)),
            ),
          ),
        ],
      ),
    );
  }
}

/// Shape preview (`hoomi-home.jsx:147-152`): 4 columns of 10 px cells, 3 px
/// gap; the block ([accent] span in cells) first, then [others] 1×1 cells
/// packed densely after it.
class _MiniGrid extends StatelessWidget {
  const _MiniGrid({required this.accent, required this.others});

  final (int, int) accent;
  final int others;

  static const _cell = 10.0, _gap = 3.0, _cols = 4;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final (w, h) = accent;
    // Row-major free cells beside and below the block.
    final free = <(int, int)>[];
    for (var i = 0; free.length < others; i++) {
      final (col, r) = (i % _cols, i ~/ _cols);
      if (col >= w || r >= h) free.add((col, r));
    }
    final rows = free.isEmpty || free.last.$2 < h ? h : free.last.$2 + 1;
    double px(int n) => n * _cell + (n - 1) * _gap;
    Widget cell(int col, int row, int cw, int ch, Color color) =>
        PositionedDirectional(
          start: col * (_cell + _gap),
          top: row * (_cell + _gap),
          width: px(cw),
          height: px(ch),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        );
    return ExcludeSemantics(
      child: SizedBox(
        width: px(_cols),
        height: px(rows),
        child: Stack(
          children: [
            cell(0, 0, w, h, g.accent),
            for (final (col, r) in free) cell(col, r, 1, 1, g.hair),
          ],
        ),
      ),
    );
  }
}
