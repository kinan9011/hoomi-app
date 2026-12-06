import 'package:flutter/material.dart';

import '../../../../core/widgets/glass/glass.dart';

/// Single-choice picker for settings rows: glass [HChip]s.
///
/// Chips size to their label and wrap onto the next line, so long German or
/// Arabic labels never get squeezed into one letter per line the way the
/// equal-width segments of a [SegmentedButton] do on a phone.
class SettingsChoiceChips<T> extends StatelessWidget {
  const SettingsChoiceChips({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  /// `(value, label)` pairs, in display order.
  final List<(T, String)> options;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final (value, label) in options)
          HChip(
            label: label,
            selected: value == selected,
            onTap: () {
              if (value != selected) onSelected(value);
            },
          ),
      ],
    );
  }
}
