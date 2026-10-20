import 'package:flutter/material.dart';

import '../theme/hoomi_glass.dart';
import 'glass/glass.dart';

/// Tonal "Filters" pill with an active-filter count badge.
///
/// Uses the regular 50 px [HButton] height (not `small`, 40 px) so it keeps
/// the 48 dp tap-target guideline.
class HoomiFilterButton extends StatelessWidget {
  const HoomiFilterButton({
    super.key,
    required this.label,
    required this.activeFilterCount,
    required this.onPressed,
    this.badgeLabel,
  });

  final String label;
  final int activeFilterCount;
  final String? badgeLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final button = HButton.tonal(
      icon: Icons.tune_rounded,
      label: label,
      onPressed: onPressed,
    );
    if (activeFilterCount <= 0) return button;
    // One node: "Filters, 2" like the old Material Badge.
    return MergeSemantics(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          button,
          PositionedDirectional(
            top: -4,
            end: -4,
            child: IgnorePointer(
              child: Container(
                constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
                padding: const EdgeInsets.symmetric(horizontal: 5),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: g.accent,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: g.glassBase, width: 2),
                ),
                child: Text(
                  badgeLabel ?? '$activeFilterCount',
                  style: hText(
                    context,
                    11,
                    weight: FontWeight.w800,
                    color: g.accentInk,
                    height: 1,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

@immutable
class HoomiViewOption<T> {
  const HoomiViewOption({
    required this.value,
    required this.icon,
    required this.label,
  });

  final T value;
  final IconData icon;
  final String label;
}

/// List / grid switch in the `Seg` look (`hoomi-core.jsx:239`,
/// `hoomi-screens1.jsx:34`).
///
/// Drawn locally instead of with `HSeg`: `HSeg` segments are 42 px high and
/// expand to fill the width, while this toggle sits unconstrained in
/// toolbars and must meet the 48 dp tap-target guideline.
class HoomiViewToggle<T> extends StatelessWidget {
  const HoomiViewToggle({
    super.key,
    required this.options,
    required this.selected,
    required this.showLabels,
    required this.onChanged,
  });

  final List<HoomiViewOption<T>> options;
  final T selected;
  final bool showLabels;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: g.field,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: g.hair),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < options.length; i++) ...[
            if (i > 0) const SizedBox(width: 2),
            _segment(context, g, options[i]),
          ],
        ],
      ),
    );
  }

  Widget _segment(BuildContext context, HoomiGlass g, HoomiViewOption<T> o) {
    final on = o.value == selected;
    final fg = on ? g.accentInk : g.ink;
    final pill = BorderRadius.circular(999);
    final seg = Semantics(
      button: true,
      selected: on,
      label: o.label,
      onTap: () => onChanged(o.value),
      excludeSemantics: true,
      child: Material(
        color: on ? g.accent : Colors.transparent,
        borderRadius: pill,
        child: InkWell(
          borderRadius: pill,
          onTap: () => onChanged(o.value),
          child: Container(
            constraints: const BoxConstraints(minHeight: 48, minWidth: 52),
            padding: EdgeInsets.symmetric(horizontal: showLabels ? 14 : 8),
            alignment: Alignment.center,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(o.icon, size: 20, color: fg),
                if (showLabels) ...[
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      o.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: hText(
                        context,
                        13.5,
                        weight: FontWeight.w700,
                        color: fg,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
    return showLabels ? seg : Tooltip(message: o.label, child: seg);
  }
}
