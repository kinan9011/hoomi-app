// Shared titled card wrapper for item detail sections (Phase 3 attributes/
// purchase/location/photos/timeline/wear and Phase 4 care/wash/damage/
// lending). Extracted from the Phase 3 private `_SectionCard` so Phase 4's
// new section widgets can reuse the exact same visual shell.

import 'package:flutter/material.dart';

import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/hoomi_card.dart';

class WardrobeSectionCard extends StatelessWidget {
  const WardrobeSectionCard({
    super.key,
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          child,
        ],
      ),
    );
  }
}
