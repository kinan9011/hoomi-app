import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/item_models.dart';

class ItemDetailHeader extends ConsumerWidget {
  const ItemDetailHeader({
    super.key,
    required this.item,
  });

  final ItemDetail item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final primaryPhoto = item.primaryPhoto;

    return SizedBox(
      height: 220,
      width: double.infinity,
      child: primaryPhoto != null
          ? Image.network(
              primaryPhoto.path,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return Container(
                  color: colors.surfaceVariant,
                  child: Center(
                    child: Icon(
                      Icons.image_outlined,
                      color: colors.onSurfaceVariant,
                      size: 48,
                    ),
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) => Container(
                color: colors.surfaceVariant,
                child: Center(
                  child: Icon(
                    Icons.image_outlined,
                    color: colors.onSurfaceVariant,
                    size: 48,
                  ),
                ),
              ),
            )
          : Container(
              color: colors.surfaceVariant,
              child: Center(
                child: Icon(
                  Icons.image_outlined,
                  color: colors.onSurfaceVariant,
                  size: 48,
                ),
              ),
            ),
    );
  }
}

/// Detail row with 28dp squared icon container and two-line label/value layout.
class ItemDetailRow extends StatelessWidget {
  const ItemDetailRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: colors.surfaceVariant,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          child: Center(
            child: Icon(icon, size: 16, color: colors.onSurfaceVariant),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: colors.onSurface,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
