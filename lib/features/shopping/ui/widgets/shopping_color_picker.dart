import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';

class ShoppingColorPicker extends StatelessWidget {
  const ShoppingColorPicker({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final String value;
  final ValueChanged<String> onChanged;

  static const List<String> swatches = <String>[
    '#FF7043',
    '#FFB300',
    '#43A047',
    '#1E88E5',
    '#8E24AA',
    '#E91E63',
    '#6D4C41',
    '#546E7A',
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: HoomiSpacing.sm,
      runSpacing: HoomiSpacing.sm,
      children: [
        for (final hex in swatches)
          GestureDetector(
            onTap: () => onChanged(hex),
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: _parseHex(hex),
                shape: BoxShape.circle,
                border: Border.all(
                  width: hex.toUpperCase() == value.toUpperCase() ? 3 : 1,
                  color: hex.toUpperCase() == value.toUpperCase()
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).dividerColor,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Color _parseHex(String hex) {
    final cleaned = hex.replaceAll('#', '');
    final value = int.tryParse(cleaned, radix: 16) ?? 0;
    return Color(0xFF000000 | value);
  }
}