import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';

class ShoppingStoreHeaderCard extends StatelessWidget {
  const ShoppingStoreHeaderCard({
    super.key,
    required this.store,
    this.aisleCount,
    this.showTitle = true,
  });

  final StoreOut store;
  final int? aisleCount;
  final bool showTitle;

  Color _parseHex(String value, Color fallback) {
    final cleaned = value.replaceAll('#', '');
    if (cleaned.length != 6 && cleaned.length != 8) return fallback;
    final parsed = int.tryParse(cleaned, radix: 16);
    if (parsed == null) return fallback;
    return Color(cleaned.length == 6 ? parsed + 0xFF000000 : parsed);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final count = aisleCount ?? store.aisles.length;
    final storeColor = _parseHex(store.color, colors.accent);

    return Semantics(
      header: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
          border: Border.all(color: colors.hairlineSoft),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(height: 5, color: storeColor),
              Padding(
                padding: const EdgeInsets.all(HoomiSpacing.lg),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final compact = constraints.maxWidth < 520;
                    final icon = Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: storeColor.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusLg,
                        ),
                      ),
                      child: Icon(
                        Icons.storefront_outlined,
                        color: storeColor,
                        size: 34,
                      ),
                    );
                    final details = _StoreHeaderDetails(
                      store: store,
                      aisleCount: count,
                      showTitle: showTitle,
                    );

                    if (compact) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          icon,
                          const SizedBox(height: HoomiSpacing.md),
                          details,
                        ],
                      );
                    }

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        icon,
                        const SizedBox(width: HoomiSpacing.lg),
                        Expanded(child: details),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StoreHeaderDetails extends StatelessWidget {
  const _StoreHeaderDetails({
    required this.store,
    required this.aisleCount,
    required this.showTitle,
  });

  final StoreOut store;
  final int aisleCount;
  final bool showTitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showTitle) ...[
          Text(
            store.name,
            style: theme.textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: colors.ink,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
        ],
        _HeaderMeta(
          icon: Icons.view_agenda_outlined,
          label: l10n.shoppingAislesCount(aisleCount),
        ),
        if (store.address.isNotEmpty) ...[
          const SizedBox(height: HoomiSpacing.sm),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 18,
                color: colors.inkMuted,
              ),
              const SizedBox(width: HoomiSpacing.xs),
              Expanded(
                child: Text(
                  store.address,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.inkMuted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
        if (store.description.isNotEmpty) ...[
          const SizedBox(height: HoomiSpacing.md),
          Text(
            store.description,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: colors.inkMuted,
            ),
          ),
        ],
      ],
    );
  }
}

class _HeaderMeta extends StatelessWidget {
  const _HeaderMeta({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: colors.inkMuted),
        const SizedBox(width: HoomiSpacing.xs),
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colors.inkMuted,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}