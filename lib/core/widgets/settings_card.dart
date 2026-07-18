import 'package:flutter/material.dart';
import '../theme/hoomi_colors.dart';
import '../theme/hoomi_spacing.dart';

class SettingsCard extends StatelessWidget {
  const SettingsCard({
    super.key,
    required this.children,
    this.margin,
  });

  final List<Widget> children;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    
    return Card(
      color: colors.surfaceAlt,
      elevation: 0,
      margin: margin ?? EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: _buildChildrenWithDividers(colors),
        ),
      ),
    );
  }

  List<Widget> _buildChildrenWithDividers(HoomiColors colors) {
    if (children.isEmpty) return [];
    
    final List<Widget> withDividers = [];
    for (var i = 0; i < children.length; i++) {
      withDividers.add(children[i]);
      if (i < children.length - 1) {
        withDividers.add(Divider(height: 1, color: colors.hairlineSoft));
      }
    }
    return withDividers;
  }
}
