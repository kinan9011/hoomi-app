import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';

/// Read-only field that opens a date picker. Uses [InputDecorator] so the
/// label/value/error layout matches the text fields above it and long
/// labels wrap instead of squeezing the value.
class ItemDateField extends StatelessWidget {
  const ItemDateField({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
    this.errorText,
    this.onClear,
  });

  final IconData icon;
  final String label;
  final String? value;
  final VoidCallback? onTap;
  final String? errorText;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      child: InputDecorator(
        isEmpty: value == null,
        decoration: InputDecoration(
          labelText: label,
          errorText: errorText,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
          enabled: onTap != null,
          suffixIcon: onClear == null
              ? null
              : IconButton(
                  icon: const Icon(Icons.clear),
                  tooltip: MaterialLocalizations.of(
                    context,
                  ).deleteButtonTooltip,
                  onPressed: onClear,
                ),
        ),
        child: Text(value ?? ''),
      ),
    );
  }
}
