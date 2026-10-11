import 'package:flutter/material.dart';

import 'one_ui.dart';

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
    return FilledButton.tonalIcon(
      onPressed: onPressed,
      icon: Badge(
        isLabelVisible: activeFilterCount > 0,
        label: Text(badgeLabel ?? '$activeFilterCount'),
        child: const Icon(Icons.tune_outlined),
      ),
      label: Text(label),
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
    return SegmentedButton<T>(
      segments: [
        for (final option in options)
          ButtonSegment<T>(
            value: option.value,
            icon: Icon(option.icon),
            label: showLabels ? Text(option.label) : null,
            tooltip: option.label,
          ),
      ],
      selected: {selected},
      onSelectionChanged: (selection) => onChanged(selection.first),
      showSelectedIcon: false,
      style: const ButtonStyle(
        minimumSize: WidgetStatePropertyAll(
          Size(HoomiOneUi.minimumTouchTarget, HoomiOneUi.minimumTouchTarget),
        ),
        // ponytail: VisualDensity.compact used to sit here too, but it
        // shrinks the segment's rendered size below minimumSize regardless
        // (measured 56x40) — dropping it is what actually keeps the 48dp
        // floor. tapTargetSize.padded alone did not help: it only pads the
        // invisible hit-test area, not the semantics/paint rect the a11y
        // guideline checks.
        tapTargetSize: MaterialTapTargetSize.padded,
      ),
    );
  }
}
