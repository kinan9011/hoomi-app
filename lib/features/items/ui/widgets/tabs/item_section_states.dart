import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/permissions/auth_user_permissions.dart';
import '../../../../../core/theme/hoomi_glass.dart';
import '../../../../../core/widgets/glass/glass.dart';
import '../../../../auth/auth_controller.dart';
import '../../../data/item_tab_permissions.dart';

/// `items:edit`, or the legacy `items:write` alias (never granted by the
/// server). Gates every item-changing control on the detail page,
/// including Lend (Review Focus 4).
final canEditItemProvider = Provider.autoDispose<bool>(
  (ref) =>
      ref.watch(itemTabPermissionsProvider('items')).edit ||
      ref.watch(
        authControllerProvider.select(
          (s) => s.user?.can('items:write') ?? false,
        ),
      ),
);

/// Compact empty / error / no-permission card for an item detail section
/// (the full-height tab empty states don't fit a scrolling page).
class ItemSectionNotice extends StatelessWidget {
  const ItemSectionNotice({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: g.inkSoft),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: hText(context, 15, weight: FontWeight.w700),
                    ),
                    if (subtitle != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          subtitle!,
                          style: hText(context, 14, color: g.inkSoft),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          if (actionLabel != null)
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: HButton.tonal(
                  small: true,
                  label: actionLabel,
                  onPressed: onAction,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Section placeholder while its list loads.
class ItemSectionLoading extends StatelessWidget {
  const ItemSectionLoading({super.key});

  @override
  Widget build(BuildContext context) => const GlassCard(
    child: SizedBox(
      height: 48,
      child: Center(child: CircularProgressIndicator()),
    ),
  );
}
