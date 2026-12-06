import 'package:flutter/material.dart';

import '../../../../core/widgets/hoomi_color_picker_field.dart';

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
    return HoomiColorPickerField(value: value, onChanged: onChanged);
  }
}
